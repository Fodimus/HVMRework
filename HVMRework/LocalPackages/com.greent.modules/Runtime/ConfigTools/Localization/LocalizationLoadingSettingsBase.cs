using UnityEngine;

namespace GreenT.Modules.Configs
{
    public abstract class LocalizationLoadingSettingsBase : ScriptableObject
    {
        public abstract string GetLocalizationUrl(string key);
        public virtual void SetBackupURL() { }
    }
}
