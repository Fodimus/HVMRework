using UnityEngine;

namespace GreenT.Modules.Configs
{
    [CreateAssetMenu(menuName = "GreenT/Connection Settings/Config/Local", order = 1)]

    public class ConfigLocalLoadingSettings: ScriptableObject
    {

        [SerializeField] protected string rootPath;
        [SerializeField] protected string configBatch;
        public string GetConfigUrl() => AddPathToProject(rootPath)+'/'+configBatch;
        static public string AddPathToProject(string path)
#if UNITY_EDITOR_OSX
            => "file://" + ExtensionMethods.PathCombineUnixStyle(Application.dataPath, path);
#else
            => ExtensionMethods.PathCombineUnixStyle("file://", Application.dataPath, path);
#endif
    }
}