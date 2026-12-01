using System;
using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace BattleArena.Editor
{
    public static class HeroPrefabs
    {
        public const string Folder = "Assets/BattleArena/Prefabs/Heroes";
        private const string PortraitFolder = "Assets/BattleArena/Resources/BattleArena/Portraits";

        [MenuItem("Tools/Battle Arena/Generate hero prefabs")]
        public static void Generate()
        {
            var catalog = FighterCatalog.Load();
            if (catalog == null) throw new InvalidOperationException("Import the Fighters catalog first.");
            if (!AssetDatabase.IsValidFolder("Assets/BattleArena/Prefabs"))
                AssetDatabase.CreateFolder("Assets/BattleArena", "Prefabs");
            if (!AssetDatabase.IsValidFolder(Folder))
                AssetDatabase.CreateFolder("Assets/BattleArena/Prefabs", "Heroes");

            using (new AssetDatabase.AssetEditingScope())
            {
                foreach (var hero in catalog.Fighters)
                {
                    if (hero.UnitType != 1 || string.IsNullOrEmpty(hero.PortraitPath)) continue;
                    var path = PortraitFolder + "/" + Path.GetFileName(hero.PortraitPath);
                    var importer = AssetImporter.GetAtPath(path) as TextureImporter;
                    if (importer == null) throw new InvalidDataException("Missing hero portrait: " + path);
                    if (importer.textureType == TextureImporterType.Sprite &&
                        importer.spriteImportMode == SpriteImportMode.Single && !importer.mipmapEnabled) continue;
                    importer.textureType = TextureImporterType.Sprite;
                    importer.spriteImportMode = SpriteImportMode.Single;
                    importer.mipmapEnabled = false;
                    importer.SaveAndReimport();
                }
            }

            var preview = EditorSceneManager.NewPreviewScene();
            try
            {
                using (new AssetDatabase.AssetEditingScope())
                {
                    foreach (var hero in catalog.Fighters)
                        if (hero.UnitType == 1) SaveHero(hero, preview);
                }
            }
            finally
            {
                EditorSceneManager.ClosePreviewScene(preview);
            }
        }

        private static void SaveHero(FighterDefinition hero, Scene preview)
        {
            var path = Folder + "/" + hero.SourceKey + ".prefab";
            bool existing = AssetDatabase.LoadAssetAtPath<GameObject>(path) != null;
            var root = existing ? PrefabUtility.LoadPrefabContents(path) : new GameObject(hero.SourceKey);
            if (!existing) SceneManager.MoveGameObjectToScene(root, preview);
            try
            {
                if (!root.TryGetComponent<FighterBinding>(out var binding))
                    binding = root.AddComponent<FighterBinding>();
                binding.UnitId = hero.UnitId;
                if (!string.IsNullOrEmpty(hero.PortraitPath))
                {
                    var imagePath = PortraitFolder + "/" + Path.GetFileName(hero.PortraitPath);
                    var portrait = AssetDatabase.LoadAssetAtPath<Sprite>(imagePath);
                    if (portrait == null) throw new InvalidDataException("Missing imported sprite: " + imagePath);
                    if (!root.TryGetComponent<SpriteRenderer>(out var renderer))
                        renderer = root.AddComponent<SpriteRenderer>();
                    renderer.sprite = portrait;
                }
                PrefabUtility.SaveAsPrefabAsset(root, path, out bool saved);
                if (!saved) throw new IOException("Unable to save hero prefab: " + path);
            }
            finally
            {
                if (existing) PrefabUtility.UnloadPrefabContents(root);
                else UnityEngine.Object.DestroyImmediate(root);
            }
        }
    }
}
