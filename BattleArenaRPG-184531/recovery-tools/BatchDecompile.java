import java.io.*;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import unluac.Configuration;
import unluac.Main;
import unluac.decompile.*;
import unluac.parse.BHeader;
import unluac.parse.LFunction;

/** Arguments: normalized chunks, extracted originals, output directory, verifier executable. */
public class BatchDecompile {
    private record Input(Path path, String output, boolean text) {}
    private record Result(String status, String mode, String detail) {}
    private static final Pattern UNBOUND_CAPTURE = Pattern.compile("\\b_UPVALUE[0-9]+_\\b");

    private static int priority(Input item) {
        String path = item.output();
        if (path.contains("/gamedata/scripts/")) return 0;
        if (path.contains("/specs/") || path.contains("/tables/")) return 1;
        if (path.contains("/scripts/")) return 2;
        return 3;
    }

    private static List<Input> inputs(Path normalized, Path original) throws IOException {
        List<Input> files = new ArrayList<>();
        try (Stream<Path> paths = Files.walk(normalized)) {
            for (Path p : paths.filter(f -> f.toString().endsWith(".luac")).toList()) {
                String name = normalized.relativize(p).toString().replace('\\', '/');
                files.add(new Input(p, name.substring(0, name.length() - 1), false));
            }
        }
        try (Stream<Path> paths = Files.walk(original)) {
            for (Path p : paths.filter(f -> f.toString().endsWith(".lua")).toList()) {
                try (InputStream in = Files.newInputStream(p)) {
                    if (in.read() == 27) continue;
                }
                files.add(new Input(p, original.relativize(p).toString().replace('\\', '/'), true));
            }
        }
        files.sort(Comparator.comparingInt(BatchDecompile::priority).thenComparing(Input::output));
        return files;
    }

    private static class Verifier implements Closeable {
        final Process process;
        final BufferedWriter request;
        final BufferedReader response;
        Verifier(String... command) throws IOException {
            process = new ProcessBuilder(command).redirectError(ProcessBuilder.Redirect.INHERIT).start();
            request = process.outputWriter(StandardCharsets.UTF_8);
            response = process.inputReader(StandardCharsets.UTF_8);
        }
        String check(Input input, Path candidate) throws IOException {
            request.write((input.text() ? "" : input.path().toString()) + "\t" + candidate + "\n");
            request.flush();
            String status = response.readLine();
            if (status == null) throw new EOFException("Lua verifier exited unexpectedly");
            return status;
        }
        public void close() throws IOException {
            request.close();
            response.close();
            process.destroy();
        }
    }

    private static void verifyListings(Path normalized, Path output, String program) throws Exception {
        Path listings = output.resolve("disassembly");
        if (!Files.exists(listings)) return;
        Path binary = Files.createTempFile("verify-listing-", ".luac");
        Path report = Files.createTempFile(output, ".disassembly-", ".tsv");
        try (Stream<Path> files = Files.walk(listings);
             Verifier verifier = new Verifier(program, "--chunks");
             BufferedWriter log = Files.newBufferedWriter(report)) {
            log.write("file\tverification\n");
            int count = 0;
            for (Path listing : files.filter(p -> p.toString().endsWith(".lua.disasm")).sorted().toList()) {
                String name = listings.relativize(listing).toString().replace('\\', '/');
                String source = name.substring(0, name.length() - ".disasm".length());
                Input input = new Input(normalized.resolve(source + "c"), source, false);
                Main.assemble(listing.toString(), binary.toString());
                String status = verifier.check(input, binary);
                if (!status.equals("bytecode-match"))
                    throw new IOException("Disassembly did not reproduce the normalized code: " + name);
                log.write(source + "\tbytecode-match\n");
                count++;
            }
            System.out.println("Reassembled listings verified: " + count);
        } finally {
            Files.deleteIfExists(binary);
        }
        Files.move(report, output.resolve("disassembly-verification.tsv"), StandardCopyOption.REPLACE_EXISTING);
    }

    private static void identifyMissingLocals(LFunction function) {
        if (function.locals.length == 0) function.stripped = true;
        for (LFunction child : function.functions) identifyMissingLocals(child);
    }

    private static void render(Path chunk, Path out, String mode) throws IOException {
        Configuration config = new Configuration();
        if (mode.equals("nodebug")) config.variable = Configuration.VariableMode.NODEBUG;
        if (mode.equals("finder")) config.variable = Configuration.VariableMode.FINDER;
        ByteBuffer bytes = ByteBuffer.wrap(Files.readAllBytes(chunk)).order(ByteOrder.LITTLE_ENDIAN);
        LFunction function = new BHeader(bytes, config).main;
        if (mode.equals("finder")) identifyMissingLocals(function);
        try (FileOutputStream sink = new FileOutputStream(out.toFile())) {
            Output output = new Output(new FileOutputProvider(sink));
            if (mode.equals("disasm")) {
                new Disassembler(function).disassemble(output);
            } else {
                Decompiler decompiler = new Decompiler(function);
                decompiler.print(decompiler.decompile(), output);
            }
            output.finish();
        }
    }

    private static Result decompile(Input input, Path outputRoot, Path candidate, Verifier verifier) throws IOException {
        Path dest = outputRoot.resolve(input.output());
        String reason = "";
        for (String mode : (input.text() ? List.of("original") : List.of("debug", "finder", "nodebug"))) {
            try {
                if (input.text()) {
                    Files.copy(input.path(), candidate, StandardCopyOption.REPLACE_EXISTING);
                } else {
                    render(input.path(), candidate, mode);
                }
            } catch (RuntimeException | StackOverflowError e) {
                reason = mode + " " + e.toString();
                continue;
            }
            String verdict = verifier.check(input, candidate);
            if (verdict.equals("syntax-only") && UNBOUND_CAPTURE.matcher(
                    Files.readString(candidate, StandardCharsets.ISO_8859_1)).find()) {
                reason = mode + " contains an unresolved capture";
                continue;
            }
            if (!List.of("bytecode-match", "syntax-only", "original-text").contains(verdict)) {
                reason = mode + " " + verdict;
                continue;
            }
            Files.createDirectories(dest.getParent());
            Files.move(candidate, dest, StandardCopyOption.REPLACE_EXISTING);
            Files.deleteIfExists(outputRoot.resolve("disassembly").resolve(input.output() + ".disasm"));
            return new Result(verdict, mode, "");
        }
        if (!input.text()) {
            Path listing = outputRoot.resolve("disassembly").resolve(input.output() + ".disasm");
            Files.createDirectories(listing.getParent());
            render(input.path(), candidate, "disasm");
            Files.move(candidate, listing, StandardCopyOption.REPLACE_EXISTING);
            Files.deleteIfExists(dest);
        }
        return new Result("failed", "", reason);
    }

    public static void main(String[] args) throws Exception {
        if (args.length == 4 && args[0].equals("--check-listings")) {
            verifyListings(Path.of(args[1]), Path.of(args[2]), args[3]);
            return;
        }
        if (args.length != 4) throw new IllegalArgumentException("normalized extracted output verifier");
        Path normalized = Path.of(args[0]).toAbsolutePath();
        Path original = Path.of(args[1]).toAbsolutePath();
        Path output = Path.of(args[2]).toAbsolutePath();
        Files.createDirectories(output);
        Path candidate = Files.createTempFile(output, ".candidate-", ".tmp");
        Path report = Files.createTempFile(output, ".verification-", ".tsv");
        List<Input> queue = inputs(normalized, original);
        Map<String, Integer> totals = new TreeMap<>();
        try (Verifier verifier = new Verifier(args[3]);
             BufferedWriter log = Files.newBufferedWriter(report)) {
            log.write("file\tverification\tmode\tdetail\n");
            int count = 0;
            for (Input item : queue) {
                Result result = decompile(item, output, candidate, verifier);
                String detail = result.detail().replaceAll("[\\r\\n\\t]+", " ");
                log.write(item.output() + "\t" + result.status() + "\t" + result.mode() + "\t" + detail + "\n");
                totals.merge(result.status(), 1, Integer::sum);
                if (++count % 250 == 0) {
                    log.flush();
                    System.out.println(count + "/" + queue.size() + " " + totals);
                }
            }
        } finally {
            Files.deleteIfExists(candidate);
        }
        Files.move(report, output.resolve("verification.tsv"), StandardCopyOption.REPLACE_EXISTING);
        System.out.println("Complete " + totals);
        verifyListings(normalized, output, args[3]);
    }
}
