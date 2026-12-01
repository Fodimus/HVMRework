using System.Collections.Generic;
using System.Linq;
using DG.Tweening.Plugins.Core.PathCore;
using GreenT.Modules.Dates.Focus;
using UnityEditor;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus.Editor
{
    [CustomPropertyDrawer(typeof(PathSettings))]
    public class PathSettingsPropertyDrawer : PropertyDrawer
    {
        public override void OnGUI(Rect position, SerializedProperty property, GUIContent label)
        {
            EditorGUI.PropertyField(position, property, label, true);

            if (GUI.Button(new Rect(position.xMin + 30f, position.yMax - 60, position.width - 30, 20), "Edit Path"))
            {
                var pathArray = property.FindPropertyRelative("Path");
                var pathList = new List<Vector3>();

                for (int i = 0; i < pathArray.arraySize; i++)
                {
                    pathList.Add(pathArray.GetArrayElementAtIndex(i).vector3Value);
                }

                PathEditor.EditPath(pathList);
            }

            if (GUI.Button(new Rect(position.xMin + 30f, position.yMax - 40, position.width - 30, 20), "Save Path"))
            {
                ClearPath(property);

                UpdatePath(property);
                
                PathEditor.StopEdit();
            }

            if (GUI.Button(new Rect(position.xMin + 30f, position.yMax - 20, position.width - 30, 20), "Clear Path"))
            {
                ClearPath(property);
                
                PathEditor.StopEdit();
            }
        }

        private void ClearPath(SerializedProperty property)
        {
            var path = property.FindPropertyRelative("Path");
            path.ClearArray();

            path.serializedObject.ApplyModifiedProperties();
        }

        private void UpdatePath(SerializedProperty property)
        {
            var path = property.FindPropertyRelative("Path");

            var newPath = PathEditor.SavePath().ToArray();

            for (int i = 0; i < newPath.Length; i++)
            {
                path.InsertArrayElementAtIndex(i);
                var arrayElement = path.GetArrayElementAtIndex(i);
                var newPathElement = newPath[i];
                newPathElement.z = 0;
                arrayElement.vector3Value = newPathElement;
            }

            path.serializedObject.ApplyModifiedProperties();
        }

        public override float GetPropertyHeight(SerializedProperty property, GUIContent label)
        {
            if (property.isExpanded)
                return EditorGUI.GetPropertyHeight(property, label) + 60;
            return EditorGUI.GetPropertyHeight(property, label);
        }
    }
}