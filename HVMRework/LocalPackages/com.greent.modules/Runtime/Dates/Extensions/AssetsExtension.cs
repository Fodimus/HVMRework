#if UNITY_EDITOR
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace GreenT.Modules.Dates.Extensions
{
    /// <summary>
    /// Editor утилиты для работы с ассетами
    /// </summary>
    static public class AssetsExtension
    {
        /// <summary>
        /// Автоматически находит и устанавливает ассет по ключевому слову в той же директории
        /// </summary>
        static public void SetDefaultIfEmpty<T>(this Object asset, out T property, string keyWord) where T : Object
        {
            property = default;
            var thisPath = System.IO.Path.GetDirectoryName(AssetDatabase.GetAssetPath(asset));
            if (!string.IsNullOrEmpty(thisPath))
            {
                var target = AssetDatabase.FindAssets(keyWord, new string[] { thisPath }).FirstOrDefault();
                if (target != null)
                {
                    var filePath = AssetDatabase.GUIDToAssetPath(target);
                    var barSprite = AssetDatabase.LoadAssetAtPath<T>(filePath);
                    property = barSprite;
                }
            }
            EditorUtility.SetDirty(asset);
        }

        /// <summary>
        /// Получить все ассеты указанного типа в проекте
        /// </summary>
        public static IEnumerable<T> GetAssetsByType<T>() where T : Object
        {
            var guids = AssetDatabase.FindAssets("t:" + typeof(T).Name);

            List<T> assets = new List<T>();

            foreach (var guid in guids)
            {
                assets.Add(AssetDatabase.LoadAssetAtPath<T>(AssetDatabase.GUIDToAssetPath(guid)));
            }

            return assets;
        }
    }
}
#endif
