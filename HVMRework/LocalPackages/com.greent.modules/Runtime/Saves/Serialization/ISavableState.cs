namespace GreenT.Modules.Saves.Serialization
{
    //Memento pattern
    public interface ISavableState
    {
        string UniqueKey();
        Memento SaveState();
        void LoadState(Memento memento);
    }

    public interface IPrioritizedSavableState : ISavableState
    {
        SavableStatePriority Priority { get; }
    }

    public enum SavableStatePriority
    {
        Base = 1,
        BoosterStorage = 2,
    }
}