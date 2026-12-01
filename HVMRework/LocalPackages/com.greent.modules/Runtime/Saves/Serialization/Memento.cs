namespace GreenT.Modules.Saves.Serialization
{
    [System.Serializable]
    public abstract class Memento
    {
        public string UniqueKey { get; private set; }
        public string Version { get; private set; }
        public bool FirstSavedInThisSession { get; set; }

        public Memento(ISavableState savableState)
        {
            UniqueKey = savableState.UniqueKey();
            Version = UnityEngine.Application.version;
        }

        public void ChangeUniqueKey(string newUniqueKey)
        {
            UniqueKey = newUniqueKey;
        }
    }
}