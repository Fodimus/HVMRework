#if UNITY_EDITOR
using System.Collections.Generic;
using GreenT.Modules.Dates.Extensions;
using UnityEngine;

namespace GreenT.Modules.Dates.Editor
{
    /// <summary>
    /// Утилита для работы с AssetDatabase
    /// </summary>
    public static class AssetDatabaseUtility
    {
        /// <summary>
        /// Получить все ассеты указанного типа в проекте
        /// </summary>
        public static IEnumerable<T> GetAssets<T>() where T : Object
        {
            return AssetsExtension.GetAssetsByType<T>();
        }
    }
}
#endif
