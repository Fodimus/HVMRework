namespace GreenT.Modules.Saves.Serialization
{
    public interface ISaver
    {
        /// <summary>
        /// Add savable object to tracking
        /// </summary>
        /// <param name="savable"></param>
        void Add(ISavableState savable);
        /// <summary>
        /// Remove savable from tracking but still hold the state
        /// </summary>
        /// <param name="savable"></param>
        /// <returns></returns>
        bool Remove(ISavableState savable);
        /// <summary>
        /// Remove savable from track list and delete any state from storage
        /// </summary>
        /// <param name="savable"></param>
        /// <returns></returns>
        bool Delete(ISavableState savable);
        bool TryGetMemento(string uniqKey, out Memento memento);
    }
}