using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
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
                .Select(path => JsonUtility.FromJson<AssemblyDefinition>(File.ReadAllText(path)))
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

        // Layer rules: Domain <- Application <- Infrastructure <- Composition. Only Composition, the editor
        // tooling and tests may see Zenject; only Infrastructure and Composition may see GreenT.
        static readonly Dictionary<string, string[]> Allowed = new Dictionary<string, string[]>
        {
            ["BattleArena.Domain"] = new string[0],
            ["BattleArena.Application"] = new[] { "BattleArena.Domain", "UniTask" },
            ["BattleArena.Infrastructure"] = new[] { "BattleArena.Domain", "BattleArena.Application", "UniTask", "GreenT.Modules", "GreenT.Modules.Steam" },
            ["BattleArena.Testing"] = new[] { "BattleArena.Domain", "BattleArena.Application", "Zenject" },
            ["BattleArena.Presentation.Core"] = new[] { "BattleArena.Application", "UniTask", "UnityEngine.UI" },
            ["BattleArena.Composition"] = new[] { "BattleArena.Domain", "BattleArena.Application", "BattleArena.Infrastructure", "Zenject", "UniTask", "GreenT.Modules", "GreenT.Modules.Steam" },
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
