using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using Newtonsoft.Json;
using NUnit.Framework;
using UnityEngine;

namespace BattleArena.Tests.Architecture
{
    // Enforces the assembly rules of the refactoring plan (Docs/Цели/Рефакторинг архитектуры.md):
    // the domain is engine-free C# that the guild service and the replay tools compile unchanged.
    public sealed class AssemblyGraphTests
    {
        [Serializable]
        sealed class AssemblyDefinition
        {
            public string name;
            public string[] references = Array.Empty<string>();
            public string[] precompiledReferences = Array.Empty<string>();
            public bool noEngineReferences;
            public bool overrideReferences;
        }

        static string Game => Path.Combine(Application.dataPath, "BattleArena");

        static Dictionary<string, AssemblyDefinition> Definitions() =>
            Directory.GetFiles(Game, "*.asmdef", SearchOption.AllDirectories)
                .Select(path => JsonConvert.DeserializeObject<AssemblyDefinition>(File.ReadAllText(path)))
                .ToDictionary(definition => definition.name);

        [Test]
        public void DomainIsEngineFreeAndSelfContained()
        {
            var domain = Definitions()["BattleArena.Domain"];
            Assert.IsTrue(domain.noEngineReferences, "BattleArena.Domain must set noEngineReferences.");
            Assert.IsEmpty(domain.references, "BattleArena.Domain must not reference other assemblies.");
            Assert.IsTrue(domain.overrideReferences && domain.precompiledReferences.Length == 0,
                "BattleArena.Domain must not pull precompiled libraries.");
        }

        [Test]
        public void DomainSourcesUseNoUnityApi()
        {
            var forbidden = new[] { "using UnityEngine", "UnityEngine.", "Mathf.", "Resources.Load", "JsonUtility", "[SerializeField]", "ScriptableObject", "Debug.Log" };
            var offenders = Directory.GetFiles(Path.Combine(Game, "Domain"), "*.cs", SearchOption.AllDirectories)
                .SelectMany(file => File.ReadLines(file).Select((line, index) => (file, line, index)))
                .Where(entry => !entry.line.TrimStart().StartsWith("//", StringComparison.Ordinal))
                .Where(entry => forbidden.Any(entry.line.Contains))
                .Select(entry => $"{Path.GetFileName(entry.file)}:{entry.index + 1}: {entry.line.Trim()}")
                .ToList();
            Assert.IsEmpty(offenders, string.Join("\n", offenders));
        }

        // Layer rules: Domain <- Application <- Infrastructure <- Composition, and Domain <- Application <- Game.
        // The game sees ports only: it never references Infrastructure, Composition or GreenT, and receives the
        // implementations through Zenject injection. Only Infrastructure and Composition may see GreenT.
        static readonly Dictionary<string, string[]> Allowed = new Dictionary<string, string[]>
        {
            ["BattleArena.Domain"] = new string[0],
            ["BattleArena.Application"] = new[] { "BattleArena.Domain", "UniTask" },
            ["BattleArena.Infrastructure"] = new[] { "BattleArena.Domain", "BattleArena.Application", "UniTask", "GreenT.Modules", "GreenT.Modules.Dates", "GreenT.Modules.Steam" },
            ["BattleArena.Testing"] = new[] { "BattleArena.Domain", "BattleArena.Application", "UniTask", "Zenject" },
            ["BattleArena.Presentation.Core"] = new[] { "BattleArena.Application", "UniTask", "UnityEngine.UI" },
            ["BattleArena.Composition"] = new[] { "BattleArena.Domain", "BattleArena.Application", "BattleArena.Infrastructure", "Zenject", "UniTask", "GreenT.Modules", "GreenT.Modules.Steam" },
            ["BattleArena.Game"] = new[] { "BattleArena.Domain", "BattleArena.Application", "BattleArena.Presentation.Core", "Zenject", "UniTask", "DOTween.Modules", "UnityEngine.UI", "Unity.InputSystem" },
        };

        [Test]
        public void LayersReferenceOnlyWhatTheyAreAllowedTo()
        {
            var definitions = Definitions();
            var offenders = new List<string>();
            foreach (var rule in Allowed)
            {
                Assert.IsTrue(definitions.ContainsKey(rule.Key), rule.Key + " is missing.");
                offenders.AddRange(definitions[rule.Key].references.Except(rule.Value).Select(reference => rule.Key + " -> " + reference));
            }
            Assert.IsEmpty(offenders, string.Join("\n", offenders));
        }

        [Test]
        public void NoGameAssemblyReferencesTestAssemblies()
        {
            var definitions = Definitions();
            var offenders = definitions.Values
                .Where(definition => !definition.name.EndsWith(".Tests", StringComparison.Ordinal))
                .SelectMany(definition => definition.references.Where(reference => reference.EndsWith(".Tests", StringComparison.Ordinal))
                    .Select(reference => definition.name + " -> " + reference))
                .ToList();
            Assert.IsEmpty(offenders, string.Join("\n", offenders));
        }

        // Every script under Assets belongs to an assembly definition (directly or through an .asmref), so nothing
        // compiles into Assembly-CSharp or Assembly-CSharp-Editor.
        [Test]
        public void NoScriptCompilesIntoAssemblyCSharp()
        {
            var assets = Path.GetFullPath(Application.dataPath);
            var offenders = Directory.GetFiles(assets, "*.cs", SearchOption.AllDirectories)
                .Where(file => !OwnedByAssemblyDefinition(Path.GetDirectoryName(file), assets))
                .Select(file => file.Substring(assets.Length + 1))
                .ToList();
            Assert.IsEmpty(offenders, string.Join("\n", offenders));
        }

        static bool OwnedByAssemblyDefinition(string directory, string assets)
        {
            for (var current = directory; current != null && current.Length >= assets.Length; current = Path.GetDirectoryName(current))
                if (Directory.GetFiles(current, "*.asmdef").Length > 0 || Directory.GetFiles(current, "*.asmref").Length > 0)
                    return true;
            return false;
        }

        [Test]
        public void ReplayToolsNoLongerShimUnityEngine()
        {
            var tools = Path.GetFullPath(Path.Combine(Application.dataPath, "..", "Tools"));
            var shims = Directory.GetFiles(tools, "*.cs", SearchOption.AllDirectories)
                .Where(file => File.ReadAllText(file).Contains("namespace UnityEngine"))
                .ToList();
            Assert.IsEmpty(shims, string.Join("\n", shims));
            Assert.IsFalse(File.Exists(Path.Combine(tools, "ArenaReplay", "UnityData.cs")));
        }
    }
}
