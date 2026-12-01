#if UNITY_EDITOR
using System;
using Object = UnityEngine.Object;

namespace GreenT.Modules.Addressables
{
    // Lets runtime assets add themselves to an Addressables group from OnValidate.
    // Runtime assemblies cannot reference GreenT.Modules.Editor, so the editor assembly installs the handler on load.
    public static class AddressablesEditorBridge
    {
        public static Action<Object, string, string, string> AddAssetToGroup { get; set; }

        public static void Add(Object asset, string group, string address, string label) =>
            AddAssetToGroup?.Invoke(asset, group, address, label);
    }
}
#endif
