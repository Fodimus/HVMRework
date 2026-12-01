using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Хранит задний фон шага свидания
    /// </summary>
    [CreateAssetMenu(fileName = "DateBackgroundData", menuName = "GreenT/SlutSquad/Date/DateBackgroundData")]
    public class DateBackgroundData : ScriptableObject
    {
        [field: SerializeField] public string ID { get; private set; }
        [field: SerializeField] public Sprite StaticBackground { get; private set; }
        [field: SerializeField] public GameObject AnimatedBackground { get; private set; }

#if UNITY_EDITOR
        private const string assetBundleRootPath = "dates/background_data/{0}";

        [ContextMenu("Assign to bundle")]
        private void AssignBundle()
        {
            var instanceID = GetInstanceID();
            var path = UnityEditor.AssetDatabase.GetAssetPath(instanceID);
            var importer = UnityEditor.AssetImporter.GetAtPath(path);
            if (importer == null) return;
            var newAssetBundleName = ID == default ? string.Empty : string.Format(assetBundleRootPath, ID);

            if (string.CompareOrdinal(
                    string.IsNullOrEmpty(importer.assetBundleName) ? importer.assetBundleName : string.Empty,
                    newAssetBundleName) == 0)
                return;

            importer.SetAssetBundleNameAndVariant(newAssetBundleName, string.Empty);
            UnityEditor.EditorUtility.SetDirty(this);
        }
#endif
    }
}