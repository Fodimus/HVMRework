using UnityEngine;

namespace GreenT.Modules.Configs
{
    [CreateAssetMenu(menuName = "GreenT/Editor/Config/Config Files Settings")]
    public class ConfigSettings : ScriptableObject
    {
        public ConfigurationFilesDictionary configurationFiles;
    }
}