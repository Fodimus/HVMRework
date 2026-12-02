// Splits a partial class spread over many files into one core class (the part in the core file) and one
// component class per other file. Components hold a reference to the core; every reference to a member of the
// class is rewritten to its new owner (core.X, core.Component.X, Component.Static, outside: view.Component.X).
//
// usage: PartialSplit <Assembly-CSharp.csproj> <Full.Type.Name> <core file relative to project> [--apply]
using System.Collections.Immutable;
using System.Text.RegularExpressions;
using System.Xml.Linq;
using Microsoft.CodeAnalysis;
using Microsoft.CodeAnalysis.CSharp;
using Microsoft.CodeAnalysis.CSharp.Syntax;

static class Program
{
    static readonly HashSet<string> UnityMessages = new()
    {
        "Awake", "Start", "Update", "LateUpdate", "FixedUpdate", "OnEnable", "OnDisable", "OnDestroy",
        "OnGUI", "OnApplicationQuit", "OnApplicationFocus", "OnApplicationPause", "OnRectTransformDimensionsChange",
    };

    static int Main(string[] args)
    {
        var projectFile = Path.GetFullPath(args[0]);
        var typeName = args[1];
        var coreFile = Path.GetFullPath(Path.Combine(Path.GetDirectoryName(projectFile), args[2]));
        bool apply = args.Contains("--apply");
        bool keepFields = args.Contains("--keep-fields");
        PartReshaper.Fresh = args.Contains("--fresh");
        var root = Path.GetDirectoryName(projectFile);
        var project = XDocument.Load(projectFile);
        XNamespace ns = project.Root.Name.Namespace;
        var sources = project.Descendants(ns + "Compile").Select(e => Path.GetFullPath(Path.Combine(root, e.Attribute("Include").Value))).ToList();
        var defines = project.Descendants(ns + "DefineConstants").First().Value.Split(';', StringSplitOptions.RemoveEmptyEntries);
        var scriptAssemblies = Path.Combine(root, "Library", "ScriptAssemblies");
        var referencePaths = project.Descendants(ns + "HintPath").Select(e => e.Value)
            .Concat(project.Descendants(ns + "ProjectReference").Select(e => Path.Combine(scriptAssemblies,
                Path.GetFileNameWithoutExtension(e.Attribute("Include").Value) + ".dll")))
            .Concat(Directory.GetFiles(scriptAssemblies, "*.dll").Where(f => !Path.GetFileName(f).StartsWith("Assembly-CSharp") && !Path.GetFileName(f).StartsWith("BattleArena.")))
            .Concat(new[] { "LocalPackages/com.modesttree.zenject/Source/Usage/Zenject-usage.dll", "Assets/Plugins/Demigiant/DOTween/DOTween.dll" }.Select(f => Path.Combine(root, f)))
            .Concat(Directory.GetFiles(Path.Combine(root, "Library", "PackageCache"), "Newtonsoft.Json.dll", SearchOption.AllDirectories)
                .Where(f => !f.Contains("AOT")).Take(1))
            .Where(File.Exists).GroupBy(f => Path.GetFileName(f), StringComparer.OrdinalIgnoreCase).Select(g => g.First()).ToList();
        var references = referencePaths.Select(p => MetadataReference.CreateFromFile(p)).ToList();
        var parse = new CSharpParseOptions(LanguageVersion.CSharp9, preprocessorSymbols: defines);
        var trees = sources.Select(path => CSharpSyntaxTree.ParseText(File.ReadAllText(path), parse, path)).ToList();
        var compilation = CSharpCompilation.Create("Assembly-CSharp", trees, references,
            new CSharpCompilationOptions(OutputKind.DynamicallyLinkedLibrary, allowUnsafe: true));
        var errors = compilation.GetDiagnostics().Where(d => d.Severity == DiagnosticSeverity.Error).ToList();
        if (errors.Count > 0)
        {
            foreach (var e in errors.Take(20)) Console.Error.WriteLine(e);
            Console.Error.WriteLine($"{errors.Count} compile errors before the split; fix them first.");
            return 2;
        }
        var target = compilation.GetTypeByMetadataName(typeName) ?? throw new Exception("type not found " + typeName);
        var parts = target.DeclaringSyntaxReferences.Select(r => (ClassDeclarationSyntax)r.GetSyntax()).ToList();
        var coreParts = parts.Where(p => Path.GetFullPath(p.SyntaxTree.FilePath) == coreFile).ToList();
        if (coreParts.Count != 1) throw new Exception("core part not found in " + coreFile);

        // Component names from file names.
        var componentOf = new Dictionary<SyntaxTree, string>();
        var used = new HashSet<string>(compilation.GetSymbolsWithName(_ => true, SymbolFilter.Type).Select(s => s.Name));
        void CollectNames(INamespaceSymbol space)
        {
            foreach (var t in space.GetTypeMembers()) used.Add(t.Name);
            foreach (var child in space.GetNamespaceMembers()) CollectNames(child);
        }
        CollectNames(compilation.GlobalNamespace);
        foreach (var part in parts)
        {
            if (part == coreParts[0]) continue;
            var stem = Path.GetFileNameWithoutExtension(part.SyntaxTree.FilePath);
            if (stem.StartsWith(target.Name + ".")) stem = stem.Substring(target.Name.Length + 1) + "Part";
            stem = Regex.Replace(stem, "[^A-Za-z0-9_]", "");
            bool Taken(string n) => n == target.Name || used.Contains(n) || target.GetMembers(n).Length > 0;
            var name = stem;
            if (Taken(name)) name = stem + "Component";
            if (Taken(name)) name = target.Name + stem;
            for (int i = 2; Taken(name); i++) name = target.Name + stem + i;
            used.Add(name);
            componentOf[part.SyntaxTree] = name;
        }

        // Owner of every member and nested type declared by the target.
        var owner = new Dictionary<ISymbol, string>(SymbolEqualityComparer.Default);
        foreach (var member in target.GetMembers())
        {
            if (member.IsImplicitlyDeclared) continue;
            var tree = member.DeclaringSyntaxReferences.FirstOrDefault()?.SyntaxTree;
            if (tree == null) continue;
            owner[member] = member is INamedTypeSymbol ? Rewriter.Hoisted
                : keepFields && (member is IFieldSymbol || member is IMethodSymbol { MethodKind: MethodKind.Constructor or MethodKind.StaticConstructor }) ? null // data and construction stay in the core
                : componentOf.TryGetValue(tree, out var c) ? c : null; // null = core
        }
        // Fields declared in component parts, rewritten for the core, in the order the compiler saw them.
        var movedFields = new Dictionary<string, List<MemberDeclarationSyntax>>();
        if (keepFields)
            foreach (var part in parts)
            {
                if (part == coreParts[0]) continue;
                var partModel = compilation.GetSemanticModel(part.SyntaxTree);
                if (!movedFields.TryGetValue(part.SyntaxTree.FilePath, out var list)) movedFields[part.SyntaxTree.FilePath] = list = new();
                foreach (var field in part.Members.Where(m => m is FieldDeclarationSyntax || m is ConstructorDeclarationSyntax))
                    list.Add((MemberDeclarationSyntax)new Rewriter(partModel, target, owner, null, true, true).Visit(field));
            }
        PartReshaper.KeepFields = keepFields;
        PartReshaper.MovedFields = movedFields;
        PartReshaper.PartOrder = parts.Select(x => x.SyntaxTree.FilePath).Distinct().OrderBy(x => x.Replace(Path.DirectorySeparatorChar, '/'), StringComparer.Ordinal).ToList(); // Unity's compile order
        PartReshaper.CorePath = coreParts[0].SyntaxTree.FilePath;

        // Field-like events raised outside the part that declares them become delegate fields
        // (only the declaring class may raise an event); subscriptions with += keep working.
        var raisedElsewhere = new HashSet<string>();
        foreach (var tree in compilation.SyntaxTrees)
        {
            var model = compilation.GetSemanticModel(tree);
            componentOf.TryGetValue(tree, out var partName);
            bool inTarget = parts.Any(p => p.SyntaxTree == tree);
            foreach (var name in tree.GetRoot().DescendantNodes().OfType<SimpleNameSyntax>())
            {
                if (model.GetSymbolInfo(name).Symbol is not IEventSymbol ev) continue;
                if (!SymbolEqualityComparer.Default.Equals(ev.ContainingType?.OriginalDefinition, target)) continue;
                bool subscription = name.Parent is AssignmentExpressionSyntax a0 && a0.Left == name && a0.Kind() is SyntaxKind.AddAssignmentExpression or SyntaxKind.SubtractAssignmentExpression
                    || name.Parent is MemberAccessExpressionSyntax m0 && m0.Name == name && m0.Parent is AssignmentExpressionSyntax a1 && a1.Left == m0 && a1.Kind() is SyntaxKind.AddAssignmentExpression or SyntaxKind.SubtractAssignmentExpression;
                if (subscription) continue;
                owner.TryGetValue(ev, out var evOwner);
                if (!inTarget || evOwner != partName) raisedElsewhere.Add(ev.Name);
            }
        }
        Console.WriteLine("events turned into delegate fields: " + string.Join(", ", raisedElsewhere.OrderBy(n => n)));

        // Hoisted nested types keep their name unless another type anywhere (source or references) has it.
        var allTypeNames = new HashSet<string>();
        void Collect(INamespaceSymbol ns)
        {
            foreach (var t in ns.GetTypeMembers()) allTypeNames.Add(t.Name);
            foreach (var child in ns.GetNamespaceMembers()) Collect(child);
        }
        Collect(compilation.GlobalNamespace);
        foreach (var nested in target.GetTypeMembers())
        {
            bool clash = allTypeNames.Contains(nested.Name) || compilation.GetSymbolsWithName(nested.Name, SymbolFilter.Type)
                .Any(s => !SymbolEqualityComparer.Default.Equals(s, nested));
            if (clash) Rewriter.Renamed[nested.Name] = target.Name + nested.Name;
        }
        Console.WriteLine("renamed hoisted types: " + string.Join(", ", Rewriter.Renamed.Select(kv => kv.Key + "->" + kv.Value)));

        var changes = new Dictionary<string, string>();
        foreach (var tree in compilation.SyntaxTrees)
        {
            var model = compilation.GetSemanticModel(tree);
            componentOf.TryGetValue(tree, out var here); // component name if this file is a component part
            bool isPart = parts.Any(p => p.SyntaxTree == tree);
            var rewriter = new Rewriter(model, target, owner, here, isPart, coreParts[0].SyntaxTree == tree);
            var newRoot = rewriter.Visit(tree.GetRoot());
            if (isPart)
                newRoot = new EventToField(raisedElsewhere).Visit(newRoot);
            if (isPart)
                newRoot = new PartReshaper(target, here, componentOf.Values.ToList(), parts.Where(p => p.SyntaxTree == tree).ToList(),
                    UnityMessages, componentsWithMessages: ComponentsWithMessages(parts, componentOf, coreParts[0])).Visit(newRoot);
            if (rewriter.Changed || isPart) changes[tree.FilePath] = newRoot.ToFullString();
        }
        if (keepFields)
        {
            // The core now declares fields written in other files: it needs their using directives too.
            var corePath = coreParts[0].SyntaxTree.FilePath;
            var coreRoot = (CompilationUnitSyntax)CSharpSyntaxTree.ParseText(changes[corePath], parse, corePath).GetRoot();
            var present = new HashSet<string>(coreRoot.Usings.Select(u => u.ToString().Trim()));
            var missing = new List<UsingDirectiveSyntax>();
            foreach (var (path, fields) in movedFields)
            {
                if (fields.Count == 0) continue;
                var source = (CompilationUnitSyntax)parts.First(x => x.SyntaxTree.FilePath == path).SyntaxTree.GetRoot();
                foreach (var u in source.Usings)
                    if (present.Add(u.ToString().Trim())) missing.Add(u.WithoutTrivia().WithTrailingTrivia(SyntaxFactory.EndOfLine(Environment.NewLine)));
            }
            if (missing.Count > 0) changes[corePath] = coreRoot.AddUsings(missing.ToArray()).ToFullString();
        }
        Console.WriteLine($"{parts.Count - 1} components, {changes.Count} files changed");
        foreach (var (k, v) in componentOf) Console.WriteLine($"  {Path.GetFileName(k.FilePath)} -> {v}");
        var outIndex = Array.IndexOf(args, "--out");
        if (outIndex >= 0)
            foreach (var (path, text) in changes)
                File.WriteAllText(Path.Combine(args[outIndex + 1], Path.GetFileName(path)), text);
        if (apply)
            foreach (var (path, text) in changes) File.WriteAllText(path, text, new System.Text.UTF8Encoding(false));
        else
        {
            // Dry run: compile the rewritten sources and report errors.
            var newTrees = compilation.SyntaxTrees.Select(t => changes.TryGetValue(t.FilePath, out var text)
                ? CSharpSyntaxTree.ParseText(text, parse, t.FilePath) : t).ToList();
            var after = compilation.RemoveAllSyntaxTrees().AddSyntaxTrees(newTrees);
            var problems = after.GetDiagnostics().Where(d => d.Severity == DiagnosticSeverity.Error).ToList();
            foreach (var e in problems.Take(60)) Console.WriteLine(e);
            Console.WriteLine($"{problems.Count} errors after the split");
            return problems.Count == 0 ? 0 : 1;
        }
        return 0;
    }

    static bool IsOnlyThisFile(CSharpCompilation compilation, string name, SyntaxTree tree) => false;

    static Dictionary<string, List<string>> ComponentsWithMessages(List<ClassDeclarationSyntax> parts,
        Dictionary<SyntaxTree, string> componentOf, ClassDeclarationSyntax core)
    {
        var result = new Dictionary<string, List<string>>();
        foreach (var part in parts)
        {
            if (part == core) continue;
            foreach (var method in part.Members.OfType<MethodDeclarationSyntax>())
                if (UnityMessages.Contains(method.Identifier.Text) && method.ParameterList.Parameters.Count == 0)
                {
                    if (!result.TryGetValue(method.Identifier.Text, out var list)) result[method.Identifier.Text] = list = new();
                    list.Add(componentOf[part.SyntaxTree]);
                }
        }
        return result;
    }
}

// Rewrites simple references to members of the split class so they reach the member's new owner.
sealed class Rewriter : CSharpSyntaxRewriter
{
    public const string Hoisted = "<hoisted>";
    public static readonly Dictionary<string, string> Renamed = new();
    readonly SemanticModel model;
    readonly INamedTypeSymbol target;
    readonly Dictionary<ISymbol, string> owner;
    readonly string here;      // component of this file, or null for the core / other files
    readonly bool isPart;
    readonly bool isCore;
    public bool Changed;

    public Rewriter(SemanticModel model, INamedTypeSymbol target, Dictionary<ISymbol, string> owner, string here, bool isPart, bool isCore)
    {
        this.model = model; this.target = target; this.owner = owner; this.here = here; this.isPart = isPart; this.isCore = isCore;
    }

    ISymbol OwnedSymbol(SyntaxNode node)
    {
        var info = model.GetSymbolInfo(node);
        var symbol = info.Symbol ?? info.CandidateSymbols.FirstOrDefault();
        if (symbol == null) return null;
        if (symbol is IMethodSymbol m && m.ReducedFrom != null) symbol = m.ReducedFrom;
        symbol = symbol.OriginalDefinition;
        return symbol;
    }

    bool IsTargetMember(ISymbol s) => s != null && SymbolEqualityComparer.Default.Equals(s.ContainingType?.OriginalDefinition, target);

    bool IsInheritedMember(ISymbol s) =>
        s != null && s.ContainingType != null && !IsTargetMember(s) && s is not INamedTypeSymbol &&
        InheritsFrom(target, s.ContainingType);

    static bool InheritsFrom(INamedTypeSymbol type, INamedTypeSymbol baseType)
    {
        for (var t = type.BaseType; t != null; t = t.BaseType)
            if (SymbolEqualityComparer.Default.Equals(t.OriginalDefinition, baseType.OriginalDefinition)) return true;
        return false;
    }

    public override SyntaxNode VisitIdentifierName(IdentifierNameSyntax node) => RewriteSimple(node, base.VisitIdentifierName(node));
    public override SyntaxNode VisitGenericName(GenericNameSyntax node) => RewriteSimple(node, base.VisitGenericName(node));

    SyntaxNode RewriteSimple(SimpleNameSyntax original, SyntaxNode visited)
    {
        if (original is IdentifierNameSyntax { IsVar: true }) return visited;
        if (Renamed.Count > 0 && visited is SimpleNameSyntax simpleVisited && Renamed.TryGetValue(original.Identifier.Text, out var newName))
        {
            var bound = OwnedSymbol(original);
            if (bound is INamedTypeSymbol nt && IsTargetMember(nt))
            {
                Changed = true;
                visited = simpleVisited.WithIdentifier(SyntaxFactory.Identifier(newName).WithTriviaFrom(simpleVisited.Identifier));
            }
        }
        var parent = original.Parent;
        // Only bare names: not the right side of x.Name, not a declaration, not a named argument.
        if (parent is MemberAccessExpressionSyntax ma && ma.Name == original) return RewriteQualified(ma, original, visited);
        if (parent is QualifiedNameSyntax qn && qn.Right == original) return RewriteQualifiedName(qn, original, visited);
        if (parent is MemberBindingExpressionSyntax) return visited;
        if (parent is NameColonSyntax || parent is NameEqualsSyntax) return visited;
        if (parent is AssignmentExpressionSyntax a && a.Parent is InitializerExpressionSyntax init &&
            init.Kind() is SyntaxKind.ObjectInitializerExpression or SyntaxKind.WithInitializerExpression && a.Left == original) return visited;
        if (!isPart) return visited;
        var symbol = OwnedSymbol(original);
        if (symbol == null) return visited;
        if (IsTargetMember(symbol))
        {
            if (!owner.TryGetValue(symbol, out var memberOwner)) return visited;
            if (memberOwner == Hoisted) return visited;
            bool nested = InsideNestedType(original);
            if (memberOwner == here && !(nested && symbol.IsStatic)) return visited;
            ExpressionSyntax prefix;
            if (symbol.IsStatic || symbol is INamedTypeSymbol)
                prefix = SyntaxFactory.IdentifierName(memberOwner ?? target.Name);
            else if (here == null)
                prefix = SyntaxFactory.IdentifierName(memberOwner); // core -> its component property
            else
                prefix = memberOwner == null ? (ExpressionSyntax)SyntaxFactory.IdentifierName("core")
                    : SyntaxFactory.MemberAccessExpression(SyntaxKind.SimpleMemberAccessExpression, SyntaxFactory.IdentifierName("core"), SyntaxFactory.IdentifierName(memberOwner));
            return Qualify(original, visited, prefix, symbol is INamedTypeSymbol);
        }
        if (here != null && IsInheritedMember(symbol))
        {
            Changed = true;
            ExpressionSyntax prefix = symbol.IsStatic
                ? SyntaxFactory.ParseExpression(symbol.ContainingType.ToDisplayString(
                    SymbolDisplayFormat.FullyQualifiedFormat.RemoveMiscellaneousOptions(SymbolDisplayMiscellaneousOptions.UseSpecialTypes)))
                : SyntaxFactory.IdentifierName("core");
            return Qualify(original, visited, prefix, false);
        }
        return visited;
    }

    string Global(string name) => "global::" + target.ContainingNamespace.ToDisplayString() + "." + name;

    bool InsideNestedType(SyntaxNode node)
    {
        for (var n = node.Parent; n != null; n = n.Parent)
        {
            if (n is ClassDeclarationSyntax c && c.Identifier.Text == target.Name && c.Parent is BaseNamespaceDeclarationSyntax) return false;
            if (n is BaseTypeDeclarationSyntax) return true;
        }
        return false;
    }

    SyntaxNode Qualify(SimpleNameSyntax original, SyntaxNode visited, ExpressionSyntax prefix, bool isType)
    {
        Changed = true;
        var name = ((SimpleNameSyntax)visited).WithoutTrivia();
        SyntaxNode qualified = isType && IsInTypeContext(original)
            ? SyntaxFactory.QualifiedName((NameSyntax)SyntaxFactory.ParseName(prefix.ToString()), name)
            : SyntaxFactory.MemberAccessExpression(SyntaxKind.SimpleMemberAccessExpression, prefix, name);
        return qualified.WithTriviaFrom(visited);
    }

    static bool IsInTypeContext(SyntaxNode node)
    {
        var parent = node.Parent;
        return parent is VariableDeclarationSyntax || parent is TypeArgumentListSyntax || parent is ParameterSyntax ||
               parent is ObjectCreationExpressionSyntax || parent is ArrayTypeSyntax || parent is NullableTypeSyntax ||
               parent is MethodDeclarationSyntax || parent is PropertyDeclarationSyntax || parent is CastExpressionSyntax ||
               parent is TypeOfExpressionSyntax || parent is DeclarationExpressionSyntax || parent is BaseTypeSyntax ||
               parent is DefaultExpressionSyntax || parent is TypeConstraintSyntax || parent is LocalFunctionStatementSyntax ||
               parent is DelegateDeclarationSyntax || parent is IsPatternExpressionSyntax || parent is DeclarationPatternSyntax ||
               parent is RecursivePatternSyntax || parent is TypePatternSyntax || parent is ForEachStatementSyntax ||
               parent is BinaryExpressionSyntax b && (b.IsKind(SyntaxKind.AsExpression) || b.IsKind(SyntaxKind.IsExpression)) && b.Right == node ||
               parent is EventFieldDeclarationSyntax || parent is IndexerDeclarationSyntax || parent is OperatorDeclarationSyntax ||
               parent is ConversionOperatorDeclarationSyntax || parent is CatchDeclarationSyntax || parent is ArrayCreationExpressionSyntax;
    }

    // x.Member where Member moved to a component: x.Component.Member (outside files and core/components alike).
    SyntaxNode RewriteQualified(MemberAccessExpressionSyntax access, SimpleNameSyntax original, SyntaxNode visited)
    {
        var symbol = OwnedSymbol(original);
        if (!IsTargetMember(symbol) || !owner.TryGetValue(symbol, out var memberOwner) || memberOwner == null) return visited;
        if (symbol.IsStatic || symbol is INamedTypeSymbol)
        {
            // CampaignCanvas.Static -> Component.Static (handled at the parent: replace the whole expression)
            return visited;
        }
        // instance access: receiver.Member -> receiver.Component.Member, unless the receiver is already a component.
        var receiverType = model.GetTypeInfo(access.Expression).Type;
        if (!SymbolEqualityComparer.Default.Equals(receiverType?.OriginalDefinition, target)) return visited;
        if (access.Expression is ThisExpressionSyntax && here == memberOwner) return visited;
        Changed = true;
        return visited; // the parent MemberAccess is rebuilt in VisitMemberAccessExpression
    }

    public override SyntaxNode VisitMemberAccessExpression(MemberAccessExpressionSyntax node)
    {
        var symbol = OwnedSymbol(node.Name);
        var visited = (MemberAccessExpressionSyntax)base.VisitMemberAccessExpression(node);
        if (!IsTargetMember(symbol) || !owner.TryGetValue(symbol, out var memberOwner)) return visited;
        if (symbol.IsStatic || symbol is INamedTypeSymbol)
        {
            var receiver = model.GetSymbolInfo(node.Expression).Symbol;
            if (memberOwner == Hoisted && receiver is INamedTypeSymbol h && SymbolEqualityComparer.Default.Equals(h.OriginalDefinition, target))
            {
                Changed = true;
                return isPart ? visited.Name.WithTriviaFrom(node)
                    : SyntaxFactory.ParseExpression(Global(visited.Name.ToString())).WithTriviaFrom(node);
            }
            if (receiver is INamedTypeSymbol t && SymbolEqualityComparer.Default.Equals(t.OriginalDefinition, target) && memberOwner != null)
            {
                Changed = true;
                ExpressionSyntax owned = isPart ? SyntaxFactory.IdentifierName(memberOwner) : SyntaxFactory.ParseExpression(Global(memberOwner));
                return SyntaxFactory.MemberAccessExpression(SyntaxKind.SimpleMemberAccessExpression,
                    owned.WithTriviaFrom(node.Expression), visited.Name);
            }
            return visited;
        }
        if (memberOwner == null) return visited;
        var receiverType = model.GetTypeInfo(node.Expression).Type;
        if (!SymbolEqualityComparer.Default.Equals(receiverType?.OriginalDefinition, target)) return visited;
        if (node.Expression is ThisExpressionSyntax)
        {
            if (here == memberOwner) return visited.WithExpression(SyntaxFactory.ThisExpression().WithTriviaFrom(node.Expression));
            Changed = true;
            ExpressionSyntax prefix = here == null ? SyntaxFactory.IdentifierName(memberOwner)
                : SyntaxFactory.ParseExpression("core." + memberOwner);
            return visited.WithExpression(prefix.WithTriviaFrom(node.Expression));
        }
        Changed = true;
        return visited.WithExpression(SyntaxFactory.MemberAccessExpression(SyntaxKind.SimpleMemberAccessExpression,
            visited.Expression, SyntaxFactory.IdentifierName(memberOwner)));
    }

    SyntaxNode RewriteQualifiedName(QualifiedNameSyntax qn, SimpleNameSyntax original, SyntaxNode visited) => visited;

    public override SyntaxNode VisitMemberBindingExpression(MemberBindingExpressionSyntax node)
    {
        var symbol = OwnedSymbol(node.Name);
        var visited = (MemberBindingExpressionSyntax)base.VisitMemberBindingExpression(node);
        if (!IsTargetMember(symbol) || symbol.IsStatic || symbol is INamedTypeSymbol) return visited;
        if (!owner.TryGetValue(symbol, out var memberOwner) || memberOwner == null || memberOwner == Hoisted) return visited;
        var conditional = node.Ancestors().OfType<ConditionalAccessExpressionSyntax>().FirstOrDefault();
        var receiverType = conditional == null ? null : model.GetTypeInfo(conditional.Expression).Type;
        if (!SymbolEqualityComparer.Default.Equals(receiverType?.OriginalDefinition, target)) return visited;
        Changed = true;
        return SyntaxFactory.MemberAccessExpression(SyntaxKind.SimpleMemberAccessExpression,
            SyntaxFactory.MemberBindingExpression(SyntaxFactory.IdentifierName(memberOwner)), visited.Name).WithTriviaFrom(visited);
    }

    public override SyntaxNode VisitQualifiedName(QualifiedNameSyntax node)
    {
        var symbol = OwnedSymbol(node.Right);
        var visited = (QualifiedNameSyntax)base.VisitQualifiedName(node);
        if (symbol is INamedTypeSymbol && IsTargetMember(symbol) && owner.TryGetValue(symbol, out var memberOwner) && memberOwner != null)
        {
            Changed = true;
            if (memberOwner == Hoisted)
                return isPart ? visited.Right.WithTriviaFrom(node) : SyntaxFactory.ParseName(Global(visited.Right.ToString())).WithTriviaFrom(node);
            NameSyntax left = isPart ? SyntaxFactory.IdentifierName(memberOwner) : SyntaxFactory.ParseName(Global(memberOwner));
            return SyntaxFactory.QualifiedName(left.WithTriviaFrom(node.Left), visited.Right);
        }
        return visited;
    }

    public override SyntaxNode VisitThisExpression(ThisExpressionSyntax node)
    {
        // In a component, a bare `this` that means the old class (passed as an argument, compared) becomes the core.
        var enclosing = node.Ancestors().OfType<TypeDeclarationSyntax>().FirstOrDefault();
        bool inTargetPart = enclosing is ClassDeclarationSyntax cls && cls.Identifier.Text == target.Name &&
                            cls.Modifiers.Any(SyntaxKind.PartialKeyword);
        if (here != null && inTargetPart && node.Parent is not MemberAccessExpressionSyntax)
        {
            Changed = true;
            return SyntaxFactory.IdentifierName("core").WithTriviaFrom(node);
        }
        return base.VisitThisExpression(node);
    }
}

// Turns each part into its class: the core keeps the partial's identity (minus partial) and gains component
// properties and Unity message forwarding; components become sealed classes with a core reference.
sealed class PartReshaper : CSharpSyntaxRewriter
{
    readonly INamedTypeSymbol target;
    readonly string here;
    readonly List<string> components;
    readonly List<ClassDeclarationSyntax> mine;
    readonly HashSet<string> messages;
    readonly Dictionary<string, List<string>> componentsWithMessages;

    public PartReshaper(INamedTypeSymbol target, string here, List<string> components, List<ClassDeclarationSyntax> mine,
        HashSet<string> messages, Dictionary<string, List<string>> componentsWithMessages)
    {
        this.target = target; this.here = here; this.components = components; this.mine = mine;
        this.messages = messages; this.componentsWithMessages = componentsWithMessages;
    }

    public override SyntaxNode VisitNamespaceDeclaration(NamespaceDeclarationSyntax node)
    {
        var updated = new List<MemberDeclarationSyntax>();
        foreach (var member in node.Members)
        {
            if (member is ClassDeclarationSyntax c && c.Identifier.Text == target.Name && c.Modifiers.Any(SyntaxKind.PartialKeyword))
            {
                var nested = c.Members.OfType<BaseTypeDeclarationSyntax>().Cast<MemberDeclarationSyntax>()
                    .Concat(c.Members.OfType<DelegateDeclarationSyntax>()).ToList();
                var reshaped = (ClassDeclarationSyntax)VisitClassDeclaration(c.RemoveNodes(nested, SyntaxRemoveOptions.KeepNoTrivia));
                updated.Add(reshaped);
                foreach (var type in nested) updated.Add(OpenAccess(RenameDeclaration(type)).WithLeadingTrivia(SyntaxFactory.EndOfLine("\n"), SyntaxFactory.Whitespace("    ")));
            }
            else updated.Add(member);
        }
        return node.WithMembers(SyntaxFactory.List(updated));
    }

    public static bool KeepFields, Fresh;
    public static Dictionary<string, List<MemberDeclarationSyntax>> MovedFields = new();
    public static List<string> PartOrder = new();
    public static string CorePath;

    public override SyntaxNode VisitClassDeclaration(ClassDeclarationSyntax node)
    {
        if (node.Identifier.Text != target.Name || !node.Modifiers.Any(SyntaxKind.PartialKeyword) ||
            node.Parent != null && node.Parent is not BaseNamespaceDeclarationSyntax)
            return base.VisitClassDeclaration(node);
        var members = node.Members.Select(OpenAccess).ToList();
        if (KeepFields && here != null) members = members.Where(m => m is not FieldDeclarationSyntax && m is not ConstructorDeclarationSyntax).ToList();
        if (KeepFields && here == null)
        {
            var own = members.OfType<FieldDeclarationSyntax>().Cast<MemberDeclarationSyntax>().ToList();
            int at = own.Count > 0 ? members.IndexOf(own[0]) : 0;
            members = members.Where(m => m is not FieldDeclarationSyntax).ToList();
            var ordered = new List<MemberDeclarationSyntax>();
            foreach (var path in PartOrder)
                ordered.AddRange(path == CorePath ? own
                    : MovedFields.TryGetValue(path, out var list) ? list.OfType<FieldDeclarationSyntax>().Select(OpenAccess) : Enumerable.Empty<MemberDeclarationSyntax>());
            members.InsertRange(Math.Min(at, members.Count), ordered);
            members.AddRange(MovedFields.Values.SelectMany(l => l.OfType<ConstructorDeclarationSyntax>()).Select(OpenConstructor));
        }
        if (here == null)
        {
            var extra = new List<MemberDeclarationSyntax>();
            foreach (var component in components)
            {
                var field = char.ToLowerInvariant(component[0]) + component.Substring(1) + "Component";
                if (Fresh)
                {
                    extra.Add(SyntaxFactory.ParseMemberDeclaration("internal " + component + " " + component + " => new " + component + "(this);" + Environment.NewLine));
                    continue;
                }
                extra.Add(SyntaxFactory.ParseMemberDeclaration("[System.NonSerialized] " + component + " " + field + ";" + Environment.NewLine));
                extra.Add(SyntaxFactory.ParseMemberDeclaration("internal " + component + " " + component + " => " + field + " ??= new " + component + "(this);" + Environment.NewLine));
                continue;
                extra.Add(SyntaxFactory.ParseMemberDeclaration($"{component} {field};\n"));
                extra.Add(SyntaxFactory.ParseMemberDeclaration($"internal {component} {component} => {field} ??= new {component}(this);\n"));
            }
            foreach (var (message, list) in componentsWithMessages)
            {
                var calls = string.Concat(list.Select(c => $"{c}.{message}(); "));
                var existing = members.OfType<MethodDeclarationSyntax>().FirstOrDefault(m => m.Identifier.Text == message && m.ParameterList.Parameters.Count == 0);
                if (existing != null)
                {
                    var body = existing.Body ?? SyntaxFactory.Block(SyntaxFactory.ExpressionStatement(existing.ExpressionBody.Expression));
                    var forwarded = existing.WithExpressionBody(null).WithSemicolonToken(default)
                        .WithBody(body.AddStatements(SyntaxFactory.ParseStatement(calls)));
                    members[members.IndexOf(existing)] = forwarded;
                }
                else extra.Add(SyntaxFactory.ParseMemberDeclaration($"void {message}() {{ {calls}}}\n"));
            }
            var modifiers = SyntaxFactory.TokenList(node.Modifiers.Where(m => !m.IsKind(SyntaxKind.PartialKeyword)));
            return node.WithModifiers(modifiers).WithMembers(SyntaxFactory.List(members.Concat(extra)));
        }
        var indent = SyntaxFactory.Whitespace("        ");
        var header = SyntaxFactory.ParseMemberDeclaration($"readonly {target.Name} core;").WithLeadingTrivia(SyntaxFactory.EndOfLine("\n"), indent).WithTrailingTrivia(SyntaxFactory.EndOfLine("\n"));
        var ctor = SyntaxFactory.ParseMemberDeclaration($"internal {here}({target.Name} core) => this.core = core;").WithLeadingTrivia(indent).WithTrailingTrivia(SyntaxFactory.EndOfLine("\n"));
        var first = node.Modifiers.Count > 0 ? node.Modifiers[0].LeadingTrivia : node.Keyword.LeadingTrivia;
        var componentModifiers = SyntaxFactory.TokenList(
            SyntaxFactory.Token(SyntaxKind.InternalKeyword).WithLeadingTrivia(first).WithTrailingTrivia(SyntaxFactory.Space),
            SyntaxFactory.Token(SyntaxKind.SealedKeyword).WithTrailingTrivia(SyntaxFactory.Space));
        return node.WithAttributeLists(default)
            .WithModifiers(componentModifiers)
            .WithKeyword(node.Keyword.WithLeadingTrivia())
            .WithIdentifier(SyntaxFactory.Identifier(here).WithTriviaFrom(node.Identifier))
            .WithBaseList(null)
            .WithMembers(SyntaxFactory.List(new[] { header, ctor }.Concat(members)));
    }

    static MemberDeclarationSyntax RenameDeclaration(MemberDeclarationSyntax type)
    {
        if (type is not BaseTypeDeclarationSyntax declaration || !Rewriter.Renamed.TryGetValue(declaration.Identifier.Text, out var name)) return type;
        var oldName = declaration.Identifier.Text;
        if (declaration is TypeDeclarationSyntax withMembers)
        {
            var ctors = withMembers.Members.OfType<ConstructorDeclarationSyntax>().Where(c => c.Identifier.Text == oldName).ToList();
            withMembers = withMembers.ReplaceNodes(ctors, (o, n) => n.WithIdentifier(SyntaxFactory.Identifier(name).WithTriviaFrom(n.Identifier)));
            declaration = withMembers;
        }
        return declaration.WithIdentifier(SyntaxFactory.Identifier(name).WithTriviaFrom(declaration.Identifier));
    }

    // A constructor moved into the core from another part stays reachable from that part's component.
    static MemberDeclarationSyntax OpenConstructor(ConstructorDeclarationSyntax ctor)
    {
        if (ctor.Modifiers.Any(SyntaxKind.PublicKeyword) || ctor.Modifiers.Any(SyntaxKind.InternalKeyword) || ctor.Modifiers.Any(SyntaxKind.StaticKeyword)) return ctor;
        var leading = ctor.GetLeadingTrivia();
        var kept = ctor.Modifiers.Where(m => !m.IsKind(SyntaxKind.PrivateKeyword)).Select(m => m.WithLeadingTrivia()).ToList();
        kept.Insert(0, SyntaxFactory.Token(SyntaxKind.InternalKeyword).WithTrailingTrivia(SyntaxFactory.Space));
        return ctor.WithoutLeadingTrivia().WithModifiers(SyntaxFactory.TokenList(kept)).WithLeadingTrivia(leading);
    }

    // A private accessor (private set) becomes reachable from the other components and the core.
    static MemberDeclarationSyntax OpenAccessors(MemberDeclarationSyntax member)
    {
        if (member is not BasePropertyDeclarationSyntax property || property.AccessorList == null) return member;
        bool isPublic = property.Modifiers.Any(SyntaxKind.PublicKeyword) || property.Modifiers.Any(SyntaxKind.ProtectedKeyword);
        var accessors = property.AccessorList.Accessors.Select(a =>
        {
            if (!a.Modifiers.Any(SyntaxKind.PrivateKeyword)) return a;
            var kept = a.Modifiers.Where(m => !m.IsKind(SyntaxKind.PrivateKeyword)).ToList();
            if (isPublic) kept.Insert(0, SyntaxFactory.Token(SyntaxKind.InternalKeyword).WithTrailingTrivia(SyntaxFactory.Space));
            var leading = a.GetLeadingTrivia();
            return a.WithoutLeadingTrivia().WithModifiers(SyntaxFactory.TokenList(kept)).WithLeadingTrivia(leading);
        });
        return property.WithAccessorList(property.AccessorList.WithAccessors(SyntaxFactory.List(accessors)));
    }

    // private (explicit or implicit) -> internal, so other components and the core can reach the member.
    static MemberDeclarationSyntax OpenAccess(MemberDeclarationSyntax member)
    {
        member = OpenAccessors(member);
        var mods = member.Modifiers;
        if (mods.Any(SyntaxKind.PublicKeyword) || mods.Any(SyntaxKind.InternalKeyword) || mods.Any(SyntaxKind.ProtectedKeyword)) return member;
        if (member is ConstructorDeclarationSyntax || member is DestructorDeclarationSyntax) return member;
        if (member is MethodDeclarationSyntax m && m.ExplicitInterfaceSpecifier != null) return member;
        var withoutPrivate = SyntaxFactory.TokenList(mods.Where(t => !t.IsKind(SyntaxKind.PrivateKeyword)));
        var internalToken = SyntaxFactory.Token(SyntaxKind.InternalKeyword).WithTrailingTrivia(SyntaxFactory.Space);
        var leading = member.GetLeadingTrivia();
        var updated = member.WithoutLeadingTrivia().WithModifiers(withoutPrivate.Insert(0, internalToken));
        return updated.WithLeadingTrivia(leading);
    }
}

// event Action X; -> Action X; for events raised outside their declaring part.
sealed class EventToField : CSharpSyntaxRewriter
{
    readonly HashSet<string> names;
    public EventToField(HashSet<string> names) => this.names = names;

    public override SyntaxNode VisitEventFieldDeclaration(EventFieldDeclarationSyntax node)
    {
        var variables = node.Declaration.Variables;
        if (!variables.Any(v => names.Contains(v.Identifier.Text))) return node;
        return SyntaxFactory.FieldDeclaration(node.AttributeLists, node.Modifiers, node.Declaration, node.SemicolonToken)
            .WithLeadingTrivia(node.GetLeadingTrivia())
            .WithModifiers(SyntaxFactory.TokenList(node.Modifiers))
            .WithDeclaration(node.Declaration.WithLeadingTrivia(node.EventKeyword.LeadingTrivia).WithType(
                node.Declaration.Type.WithLeadingTrivia(SyntaxFactory.Space)));
    }
}
