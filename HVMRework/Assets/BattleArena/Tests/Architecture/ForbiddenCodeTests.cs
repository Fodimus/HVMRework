using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using NUnit.Framework;
using UnityEngine;

namespace BattleArena.Tests.Architecture
{
    // The bans of the refactoring plan («Запреты в коде игры») and readiness criterion 2, checked over the sources.
    // Outside the scan: DevTools, Editor folders, Composition and the permanent paths of «Исключения архитектуры.md».
    public sealed class ForbiddenCodeTests
    {
        static readonly (string Name, Regex Pattern)[] Banned =
        {
            ("Resources.Load", new Regex(@"\bResources\.Load\b")),
            ("new HttpClient", new Regex(@"\bnew\s+HttpClient\b")),
            ("UnityWebRequest", new Regex(@"\bUnityWebRequest\b(?!Exception)")),
            ("DateTime.Now/UtcNow", new Regex(@"\bDateTime\.(Now|UtcNow|Today)\b")),
            ("async void", new Regex(@"\basync\s+void\b")),
            ("StartCoroutine", new Regex(@"\bStartCoroutine\b")),
            ("IEnumerator coroutine", new Regex(@"\bIEnumerator\s+\w+\s*\(")),
            ("FindObjectOfType", new Regex(@"\bFind(Object|Objects|AnyObject|FirstObject)(s)?(OfType|ByType)\b")),
            ("PlayerPrefs", new Regex(@"\bPlayerPrefs\b")),
            ("JsonUtility", new Regex(@"\bJsonUtility\b")),
            ("partial type", new Regex(@"\bpartial\s+(class|struct|interface|record)\b")),
            ("CampaignGame/CampaignView", new Regex(@"\b(class|struct)\s+(CampaignGame|CampaignView)\b")),
            ("enum Screen", new Regex(@"\benum\s+Screen\b")),
        };

        static string Game => Path.Combine(Application.dataPath, "BattleArena");

        // Permanent exceptions: the first column of the «Постоянные» table, as paths under the project root.
        static List<string> PermanentExceptions()
        {
            var doc = Path.GetFullPath(Path.Combine(Application.dataPath, "..", "Docs", "Цели", "Исключения архитектуры.md"));
            var lines = File.ReadAllLines(doc);
            int start = Array.FindIndex(lines, l => l.StartsWith("## Постоянные", StringComparison.Ordinal));
            Assert.GreaterOrEqual(start, 0, "The exceptions document has no «Постоянные» section.");
            return lines.Skip(start + 1).TakeWhile(l => !l.StartsWith("## ", StringComparison.Ordinal))
                .Select(l => Regex.Match(l, @"^\|\s*`([^`]+)`"))
                .Where(m => m.Success)
                .Select(m => m.Groups[1].Value.Replace("/**", "/").Replace('\\', '/'))
                .ToList();
        }

        static bool Excluded(string relative, List<string> exceptions)
        {
            var path = "Assets/BattleArena/" + relative;
            return relative.StartsWith("DevTools/", StringComparison.Ordinal) || relative.StartsWith("Composition/", StringComparison.Ordinal) ||
                   relative.StartsWith("Editor/", StringComparison.Ordinal) || relative.Contains("/Editor/") ||
                   exceptions.Any(e => e.EndsWith("/", StringComparison.Ordinal) ? path.StartsWith(e, StringComparison.Ordinal) : path == e);
        }

        [Test]
        public void GameCodeUsesNoBannedApi()
        {
            var exceptions = PermanentExceptions();
            var offenders = new List<string>();
            foreach (var file in Directory.GetFiles(Game, "*.cs", SearchOption.AllDirectories))
            {
                var relative = file.Substring(Game.Length + 1).Replace('\\', '/');
                if (relative.Contains("~/") || Excluded(relative, exceptions)) continue;
                var lines = File.ReadAllLines(file);
                for (int i = 0; i < lines.Length; i++)
                {
                    var code = lines[i].TrimStart();
                    if (code.StartsWith("//", StringComparison.Ordinal)) continue;
                    foreach (var (name, pattern) in Banned)
                    {
                        // [UnityTest] methods are IEnumerator coroutines by the test framework's contract.
                        if (name == "IEnumerator coroutine" && relative.StartsWith("Tests/", StringComparison.Ordinal)) continue;
                        if (pattern.IsMatch(lines[i])) offenders.Add($"{relative}:{i + 1}: {name}: {code}");
                    }
                }
            }
            Assert.IsEmpty(offenders, string.Join("\n", offenders));
        }

        [Test]
        public void ExceptionsDocumentListsExistingPaths()
        {
            var root = Path.GetFullPath(Path.Combine(Application.dataPath, ".."));
            var missing = PermanentExceptions()
                .Where(e => e.EndsWith("/", StringComparison.Ordinal) ? !Directory.Exists(Path.Combine(root, e)) : !File.Exists(Path.Combine(root, e)))
                .ToList();
            Assert.IsEmpty(missing, "Stale exceptions:\n" + string.Join("\n", missing));
        }
    }
}
