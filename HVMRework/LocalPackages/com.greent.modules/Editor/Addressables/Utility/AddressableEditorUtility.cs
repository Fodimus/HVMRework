#if UNITY_EDITOR
using UnityEditor;
using UnityEditor.AddressableAssets;
using UnityEditor.AddressableAssets.Settings;
using UnityEngine;

namespace GreenT.Modules.Addressables
{
    public static class AddressableEditorUtility
    {
        [InitializeOnLoadMethod]
        static void InstallRuntimeBridge() =>
            AddressablesEditorBridge.AddAssetToGroup = (asset, group, address, label) =>
                AddAssetToGroup(AssetDatabase.GetAssetPath(asset), group, address, label);

        public static AddressableAssetEntry AddAssetToGroup(
            string assetPath,
            string groupName,
            string address,
            string label)
        {
            var settings = AddressableAssetSettingsDefaultObject.Settings;
            if (settings == null)
            {
                Debug.LogError("AddressableAssetSettings not found.");
                return null;
            }

            var group = settings.FindGroup(groupName);
            if (group == null)
            {
                group = settings.CreateGroup(groupName, false, false, true,
                    settings.DefaultGroup.Schemas);
                Debug.Log($"Addressables group '{groupName}' created automatically.");
            }

            var guid = AssetDatabase.AssetPathToGUID(assetPath);
            if (string.IsNullOrEmpty(guid))
            {
                Debug.LogError($"Asset not found at path: {assetPath}");
                return null;
            }

            var existingEntry = settings.FindAssetEntry(guid);
            
            if (existingEntry != null)
            {
                if (existingEntry.address != address)
                {
                    existingEntry.address = address;
                }

                if (existingEntry.parentGroup != group)
                {
                    existingEntry.parentGroup = group;
                }
                
                existingEntry.labels.Add(label);
                
                return existingEntry;
            }

            var entry = settings.CreateOrMoveEntry(guid, group);
            entry.address = address;

            if (!string.IsNullOrEmpty(label))
            {
                settings.AddLabel(label);
                entry.SetLabel(label, true);
            }

            settings.SetDirty(AddressableAssetSettings.ModificationEvent.EntryMoved, entry, true);
            EditorUtility.SetDirty(group);

            return entry;
        }

        public static AddressableAssetEntry AddAssetToGroup(
            Object asset,
            string groupName,
            string address,
            string label)
        {
            var assetPath = AssetDatabase.GetAssetPath(asset);
            if (string.IsNullOrEmpty(assetPath))
            {
                Debug.LogError("Could not resolve asset path.");
                return null;
            }

            return AddAssetToGroup(assetPath, groupName, address, label);
        }
    }
}
#endif