#if UNITY_EDITOR
using UnityEditor;
using UnityEngine;

namespace GreenT.Modules.Configs.Editor
{
    [CustomPropertyDrawer(typeof(ConfigurationFilesDictionary), true)]
    [CustomPropertyDrawer(typeof(ConfigSettingsDictionary), true)]
    [CustomPropertyDrawer(typeof(StringUrlResolverDictionary), true)]
    public class SerializableDictionaryPropertyDrawer : PropertyDrawer
    {
        private const float ButtonWidth = 22f;
        private const float Padding = 2f;

        public override void OnGUI(Rect position, SerializedProperty property, GUIContent label)
        {
            EditorGUI.BeginProperty(position, label, property);

            var keysProp = property.FindPropertyRelative("m_keys");
            var valuesProp = property.FindPropertyRelative("m_values");

            if (keysProp == null || valuesProp == null)
            {
                EditorGUI.LabelField(position, label.text, "Error: m_keys or m_values not found");
                EditorGUI.EndProperty();
                return;
            }

            // Sync array sizes
            while (valuesProp.arraySize < keysProp.arraySize)
                valuesProp.InsertArrayElementAtIndex(valuesProp.arraySize);
            while (keysProp.arraySize < valuesProp.arraySize)
                keysProp.InsertArrayElementAtIndex(keysProp.arraySize);

            var foldoutRect = new Rect(position.x, position.y, position.width - ButtonWidth - Padding, EditorGUIUtility.singleLineHeight);
            var addRect = new Rect(position.xMax - ButtonWidth, position.y, ButtonWidth, EditorGUIUtility.singleLineHeight);

            property.isExpanded = EditorGUI.Foldout(foldoutRect, property.isExpanded, label, true);

            if (GUI.Button(addRect, "+"))
            {
                keysProp.arraySize++;
                valuesProp.arraySize++;
                property.serializedObject.ApplyModifiedProperties();
            }

            if (!property.isExpanded)
            {
                EditorGUI.EndProperty();
                return;
            }

            EditorGUI.indentLevel++;

            int count = keysProp.arraySize;
            int toRemove = -1;

            for (int i = 0; i < count; i++)
            {
                var keyProp = keysProp.GetArrayElementAtIndex(i);
                var valueProp = valuesProp.GetArrayElementAtIndex(i);

                float rowHeight = Mathf.Max(
                    EditorGUI.GetPropertyHeight(keyProp, GUIContent.none, true),
                    EditorGUI.GetPropertyHeight(valueProp, GUIContent.none, true));

                float y = GetRowY(property, i);
                float totalWidth = position.width - ButtonWidth - Padding;
                float keyWidth = totalWidth * 0.35f;
                float valueWidth = totalWidth - keyWidth - Padding;

                var keyRect = new Rect(position.x, y, keyWidth, rowHeight);
                var valueRect = new Rect(position.x + keyWidth + Padding, y, valueWidth, rowHeight);
                var removeRect = new Rect(position.xMax - ButtonWidth, y, ButtonWidth, EditorGUIUtility.singleLineHeight);

                EditorGUI.PropertyField(keyRect, keyProp, GUIContent.none, true);
                EditorGUI.PropertyField(valueRect, valueProp, GUIContent.none, true);

                if (GUI.Button(removeRect, "-"))
                    toRemove = i;
            }

            if (toRemove >= 0)
            {
                // For object references, DeleteArrayElementAtIndex first sets to null, then removes
                if (valuesProp.GetArrayElementAtIndex(toRemove).propertyType == SerializedPropertyType.ObjectReference
                    && valuesProp.GetArrayElementAtIndex(toRemove).objectReferenceValue != null)
                {
                    valuesProp.GetArrayElementAtIndex(toRemove).objectReferenceValue = null;
                }
                keysProp.DeleteArrayElementAtIndex(toRemove);
                valuesProp.DeleteArrayElementAtIndex(toRemove);
                property.serializedObject.ApplyModifiedProperties();
            }

            EditorGUI.indentLevel--;
            EditorGUI.EndProperty();
        }

        public override float GetPropertyHeight(SerializedProperty property, GUIContent label)
        {
            if (!property.isExpanded)
                return EditorGUIUtility.singleLineHeight;

            var keysProp = property.FindPropertyRelative("m_keys");
            var valuesProp = property.FindPropertyRelative("m_values");
            int count = keysProp != null ? keysProp.arraySize : 0;

            float total = EditorGUIUtility.singleLineHeight + Padding; // foldout row
            for (int i = 0; i < count; i++)
            {
                float rowHeight = EditorGUIUtility.singleLineHeight;
                if (keysProp != null && valuesProp != null && i < valuesProp.arraySize)
                {
                    rowHeight = Mathf.Max(
                        EditorGUI.GetPropertyHeight(keysProp.GetArrayElementAtIndex(i), GUIContent.none, true),
                        EditorGUI.GetPropertyHeight(valuesProp.GetArrayElementAtIndex(i), GUIContent.none, true));
                }
                total += rowHeight + Padding;
            }

            return total;
        }

        private float GetRowY(SerializedProperty property, int rowIndex)
        {
            var keysProp = property.FindPropertyRelative("m_keys");
            var valuesProp = property.FindPropertyRelative("m_values");

            float y = EditorGUIUtility.singleLineHeight + Padding; // after foldout
            for (int i = 0; i < rowIndex; i++)
            {
                float rowHeight = EditorGUIUtility.singleLineHeight;
                if (keysProp != null && valuesProp != null && i < keysProp.arraySize && i < valuesProp.arraySize)
                {
                    rowHeight = Mathf.Max(
                        EditorGUI.GetPropertyHeight(keysProp.GetArrayElementAtIndex(i), GUIContent.none, true),
                        EditorGUI.GetPropertyHeight(valuesProp.GetArrayElementAtIndex(i), GUIContent.none, true));
                }
                y += rowHeight + Padding;
            }
            return y;
        }
    }
}
#endif
