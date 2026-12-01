using System;

namespace GreenT.Modules.Steam
{
    /// <summary>
    /// Game lifecycle starter interface consumed by Steam achievements tracking (typed C# event, no UniRx).
    /// </summary>
    public interface IGameStarter
    {
        bool IsGameActive { get; }
        event Action<bool> GameActiveChanged;
    }
}
