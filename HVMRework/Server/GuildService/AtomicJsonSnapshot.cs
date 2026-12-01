using System.Text.Json;

namespace BattleArena.Guilds;

internal static class AtomicJsonSnapshot
{
    public static void Write<T>(string path, T value)
    {
        string temporary = path + ".tmp";
        for (int attempt = 0; ; attempt++)
        {
            try
            {
                using (var file = new FileStream(temporary, FileMode.Create, FileAccess.Write, FileShare.None))
                {
                    JsonSerializer.Serialize(file, value);
                    file.Flush(flushToDisk: true);
                }
                File.Move(temporary, path, overwrite: true);
                return;
            }
            catch (Exception error) when (OperatingSystem.IsWindows() && attempt < 4 &&
                (error is IOException && (error.HResult & 0xffff) is 32 or 33 ||
                 error is UnauthorizedAccessException && (error.HResult & 0xffff) == 5))
            {
                Thread.Sleep(20 << attempt);
            }
        }
    }
}
