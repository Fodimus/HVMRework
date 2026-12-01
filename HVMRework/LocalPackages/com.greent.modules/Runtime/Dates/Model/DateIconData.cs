using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Хранит иконки для свиданий, который могут пригодиться при выдаче наград/другом месте
    /// </summary>
    [CreateAssetMenu(fileName = "DateIconData", menuName = "GreenT/SlutSquad/Date/DateIconData")]
    public class DateIconData : ScriptableObject
    {
        [field: SerializeField] public int ID { get; private set; }
        [field: SerializeField] public Sprite Icon { get; private set; }
        [field: SerializeField] public Sprite DiaryIcon { get; private set; }
#if UNITY_EDITOR
        private const string assetBundleRootPath = "dates/icon_data/{0}";

        [ContextMenu("Assign to bundle")]
        private void AssignBundle()
        {
            var instanceID = GetInstanceID();
            var path = UnityEditor.AssetDatabase.GetAssetPath(instanceID);
            var importer = UnityEditor.AssetImporter.GetAtPath(path);
            if (importer == null) return;
            var newAssetBundleName = ID == default ? string.Empty : string.Format(assetBundleRootPath, ID);

            if (string.CompareOrdinal(string.IsNullOrEmpty(importer.assetBundleName) ? importer.assetBundleName : string.Empty, newAssetBundleName) == 0)
                return;

            importer.SetAssetBundleNameAndVariant(newAssetBundleName, string.Empty);
            UnityEditor.EditorUtility.SetDirty(this);
        }
#endif
    }
}