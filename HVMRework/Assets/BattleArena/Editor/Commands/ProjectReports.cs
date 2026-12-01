using System.IO;
using System.Linq;
using Unity.Pipeline.Commands;
using UnityEngine;

namespace BattleArena.Editor.Commands
{
    // Read-only project measurements the refactoring plan checks after each stage.
    static class ProjectReports
    {
        [CliCommand("ba_resources_report", "Report the size of every Resources folder under Assets and the remaining Resources.Load calls in game code.")]
        internal static ExitCode ResourcesReport(CommandContext cmd)
        {
            var assets = Application.dataPath;
            var folders = Directory.GetDirectories(assets, "Resources", SearchOption.AllDirectories)
                .Select(folder => new
                {
                    path = "Assets" + folder.Substring(assets.Length).Replace('\\', '/'),
                    bytes = Directory.GetFiles(folder, "*", SearchOption.AllDirectories)
                        .Where(file => !file.EndsWith(".meta"))
                        .Sum(file => new FileInfo(file).Length),
                })
                .OrderByDescending(folder => folder.bytes)
                .ToArray();

            var game = Path.Combine(assets, "BattleArena");
            var loads = Directory.GetFiles(game, "*.cs", SearchOption.AllDirectories)
                .Select(file => new
                {
                    path = "Assets" + file.Substring(assets.Length).Replace('\\', '/'),
                    count = File.ReadLines(file).Count(line => line.Contains("Resources.Load")),
                })
                .Where(file => file.count > 0)
                .ToArray();

            cmd.Result.Write(new
            {
                totalBytes = folders.Sum(folder => folder.bytes),
                folders,
                resourcesLoadCalls = loads.Sum(file => file.count),
                files = loads,
            });
            return ExitCode.Success;
        }
    }
}
