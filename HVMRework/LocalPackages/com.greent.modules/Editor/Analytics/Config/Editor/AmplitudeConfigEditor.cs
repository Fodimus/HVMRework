using UnityEditor;
using UnityEngine;

namespace GreenT.Modules.Analytics.Config.Editor
{
    [CustomEditor(typeof(AmplitudeConfig))]
    public class AmplitudeConfigEditor : UnityEditor.Editor
    {
        public override void OnInspectorGUI()
        {
            var config = (AmplitudeConfig)target;

            EditorGUILayout.HelpBox(
                "Configure Amplitude analytics settings here.\n\n" +
                "API Key: Your Amplitude API key\n" +
                "Server Proxy: Optional custom server URL (leave empty for direct Amplitude API)",
                MessageType.Info);

            EditorGUILayout.Space();

            DrawDefaultInspector();

            EditorGUILayout.Space();
            EditorGUILayout.LabelField("Event URL Preview:", EditorStyles.boldLabel);
            EditorGUILayout.HelpBox(config.GetEventUrl(), MessageType.None);

            if (string.IsNullOrEmpty(config.apiKey))
            {
                EditorGUILayout.Space();
                EditorGUILayout.HelpBox("⚠ API Key is required!", MessageType.Warning);
            }
        }
    }
}
