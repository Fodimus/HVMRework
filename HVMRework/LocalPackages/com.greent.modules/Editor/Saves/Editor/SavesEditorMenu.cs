#if UNITY_EDITOR
using System.IO;
using UnityEditor;
using UnityEngine;

namespace GreenT.Modules.Saves.Editor
{
    public static class SavesEditorMenu
    {
        private const string SaveFileName = "save.scc";

        [MenuItem("GreenT/Saves/Delete Save File", false, 1)]
        private static void DeleteSaveFile()
        {
            var path = Path.Combine(Application.persistentDataPath, SaveFileName);

            if (!File.Exists(path))
            {
                EditorUtility.DisplayDialog("Saves", "Save file not found:\n" + path, "OK");
                return;
            }

            if (EditorUtility.DisplayDialog("Saves",
                "Delete save file?\n" + path, "Delete", "Cancel"))
            {
                File.Delete(path);
                Debug.Log("[Saves] Save file deleted: " + path);
            }
        }

        [MenuItem("GreenT/Saves/Open Save Folder", false, 2)]
        private static void OpenSaveFolder()
        {
            EditorUtility.RevealInFinder(Application.persistentDataPath);
        }

        [MenuItem("GreenT/Saves/Show Save Info", false, 3)]
        private static void ShowSaveInfo()
        {
            var path = Path.Combine(Application.persistentDataPath, SaveFileName);

            if (!File.Exists(path))
            {
                EditorUtility.DisplayDialog("Saves", "Save file not found:\n" + path, "OK");
                return;
            }

            var info = new FileInfo(path);
            var message = string.Format(
                "Path: {0}\nSize: {1} bytes\nLast modified: {2}",
                path, info.Length, info.LastWriteTime);

            EditorUtility.DisplayDialog("Save Info", message, "OK");
        }
    }
}
#endif
