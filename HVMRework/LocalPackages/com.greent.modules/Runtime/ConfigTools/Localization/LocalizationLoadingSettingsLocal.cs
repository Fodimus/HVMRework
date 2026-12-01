using UnityEngine;

namespace GreenT.Modules.Configs
{
    [CreateAssetMenu(menuName = "GreenT/Connection Settings/Localization/Local")]
    public class LocalizationLoadingSettingsLocal : LocalizationLoadingSettingsBase
    {
        [SerializeField] private string _path;
        public override string GetLocalizationUrl(string key)=> $"{ConfigLocalLoadingSettings.AddPathToProject(_path)}/{key}.json";
    }
}