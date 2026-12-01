#if UNITY_EDITOR
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace GreenT.Modules.Configs.Editor
{
    [CustomEditor(typeof(ConfigSettings))]
    public class ConfigSettingsEditor : UnityEditor.Editor
    {
        public override void OnInspectorGUI()
        {
            var settings = (ConfigSettings)target;

            if (settings.configurationFiles == null)
                settings.configurationFiles = new ConfigurationFilesDictionary();

            EditorGUILayout.LabelField("Configuration Files", EditorStyles.boldLabel);
            EditorGUILayout.Space(4);

            // Add entry (above the list)
            var available = System.Enum.GetValues(typeof(RequestType))
                .Cast<RequestType>()
                .Where(rt => !settings.configurationFiles.ContainsKey(rt))
                .ToArray();

            EditorGUILayout.BeginHorizontal();
            if (available.Length > 0)
            {
                int selected = 0;
                var names = available.Select(a => a.ToString()).ToArray();
                selected = EditorGUILayout.Popup(selected, names);

                if (GUILayout.Button("+", GUILayout.Width(22)))
                {
                    Undo.RecordObject(settings, "Add config entry");
                    settings.configurationFiles[available[selected]] = null;
                    EditorUtility.SetDirty(settings);
                }
            }
            else
            {
                EditorGUILayout.LabelField("All RequestTypes added");
            }
            EditorGUILayout.EndHorizontal();

            EditorGUILayout.Space(4);

            // List entries
            RequestType toRemoveKey = default(RequestType);
            RequestType toChangeOldKey = default(RequestType);
            RequestType toChangeNewKey = default(RequestType);
            bool removeFlag = false;
            bool changeFlag = false;

            var keys = settings.configurationFiles.Keys.ToList();
            foreach (var key in keys)
            {
                EditorGUILayout.BeginHorizontal();

                var newKey = (RequestType)EditorGUILayout.EnumPopup(key, GUILayout.Width(150));
                if (!newKey.Equals(key) && !settings.configurationFiles.ContainsKey(newKey))
                {
                    toChangeOldKey = key;
                    toChangeNewKey = newKey;
                    changeFlag = true;
                }

                var newValue = (TextAsset)EditorGUILayout.ObjectField(
                    settings.configurationFiles[key], typeof(TextAsset), false);

                if (newValue != settings.configurationFiles[key])
                {
                    Undo.RecordObject(settings, "Change config file");
                    settings.configurationFiles[key] = newValue;
                    EditorUtility.SetDirty(settings);
                }

                if (GUILayout.Button("-", GUILayout.Width(22)))
                {
                    toRemoveKey = key;
                    removeFlag = true;
                }

                EditorGUILayout.EndHorizontal();
            }

            if (changeFlag)
            {
                Undo.RecordObject(settings, "Change config entry key");
                var value = settings.configurationFiles[toChangeOldKey];
                settings.configurationFiles.Remove(toChangeOldKey);
                settings.configurationFiles[toChangeNewKey] = value;
                EditorUtility.SetDirty(settings);
            }

            if (removeFlag)
            {
                Undo.RecordObject(settings, "Remove config entry");
                settings.configurationFiles.Remove(toRemoveKey);
                EditorUtility.SetDirty(settings);
            }
        }
    }
}
#endif
