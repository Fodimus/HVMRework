#if UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading;
using BattleArena.Ports;
using BattleArena.Tables;
using Cysharp.Threading.Tasks;
using UnityEditor;
using UnityEngine;
using Object = UnityEngine.Object;

namespace BattleArena.Infrastructure
{
    // Content for editor tools, importers and edit-mode tests, which run without the Zenject container and without
    // Addressables play mode: the asset at Assets/BattleArena/**/Content/<address>.<extension> is the asset at <address>,
    // exactly as ba_addressables_assign names the Addressables entries.
    public sealed class EditorAssetProvider : IAssetProvider
    {
        private readonly Dictionary<string, List<string>> paths;

        public EditorAssetProvider()
        {
            paths = new Dictionary<string, List<string>>(StringComparer.Ordinal);
            var game = Path.Combine(Application.dataPath, "BattleArena");
            var root = Application.dataPath.Replace('\\', '/');
            foreach (var file in Directory.GetFiles(game, "*", SearchOption.AllDirectories))
            {
                if (file.EndsWith(".meta", StringComparison.Ordinal)) continue;
                var normalized = file.Replace('\\', '/');
                int content = normalized.IndexOf("/Content/", StringComparison.Ordinal);
                if (content < 0 || normalized.Split('/').Any(part => part.EndsWith("~", StringComparison.Ordinal) || part.StartsWith(".", StringComparison.Ordinal))) continue;
                var address = normalized.Substring(content + "/Content/".Length);
                address = address.Substring(0, address.Length - Path.GetExtension(address).Length);
                if (!paths.TryGetValue(address, out var list)) paths[address] = list = new List<string>();
                list.Add("Assets" + normalized.Substring(root.Length));
            }
        }

        public T Load<T>(string address) where T : Object =>
            address != null && paths.TryGetValue(address, out var candidates)
                ? candidates.Select(AssetDatabase.LoadAssetAtPath<T>).FirstOrDefault(asset => asset != null)
                : null;

        public UniTask<T> LoadAsync<T>(string address, CancellationToken cancellationToken) where T : Object =>
            UniTask.FromResult(Load<T>(address));

        public void Release(Object asset) { }
    }

    static class EditorContentInstaller
    {
        [InitializeOnLoadMethod]
        static void Install()
        {
            var assets = new EditorAssetProvider();
            GameAssets.Provider ??= assets;
            try { GameData.Source ??= new ConfigToolsGameDataSource(new AssetTableReader(assets)); }
            catch (InvalidOperationException error) { Debug.LogWarning(error.Message + " Run ba_config_manifest."); }
        }
    }
}
#endif
