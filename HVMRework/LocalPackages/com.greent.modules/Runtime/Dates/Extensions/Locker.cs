using System;

namespace GreenT.Modules.Dates.Extensions
{
    public interface ILocker
    {
        bool IsOpen { get; }
        event Action<bool> OpenChanged;
    }

    /// <summary>
    /// Base locker controlling access to date entities via typed C# events (no UniRx).
    /// </summary>
    public abstract class Locker : ILocker, IDisposable
    {
        protected bool isOpen;

        public bool IsOpen => isOpen;
        public event Action<bool> OpenChanged;

        protected void SetOpen(bool open)
        {
            if (isOpen == open) return;
            isOpen = open;
            OpenChanged?.Invoke(isOpen);
        }

        public virtual void Initialize()
        {
            SetOpen(false);
        }

        public virtual void Dispose()
        {
            OpenChanged = null;
        }

        public override string ToString()
        {
            return base.ToString() + " Status: " + (isOpen ? "Open" : "Locked");
        }
    }
}
