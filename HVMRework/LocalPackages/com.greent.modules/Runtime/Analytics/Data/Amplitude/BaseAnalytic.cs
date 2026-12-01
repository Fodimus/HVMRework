using System;

using System.Collections.Generic;

namespace GreenT.Modules.Analytics
{
    public abstract class BaseAnalytic<T> : BaseAnalytic
    {
        protected BaseAnalytic(IAmplitudeSender<AmplitudeEvent> amplitude) : base(amplitude)
        {
        }

        public void SendEventIfIsValid(T enity)
        {
            if (IsValid(enity))
                SendEventByPass(enity);
        }
        protected virtual bool IsValid(T entity) => true;
        public virtual void SendEventByPass(T entity) { }
    }

    public abstract class BaseAnalytic : IDisposable
    {
        protected IAmplitudeSender<AmplitudeEvent> amplitude;

        protected readonly List<IDisposable> onNewStream = new();

        public BaseAnalytic(IAmplitudeSender<AmplitudeEvent> amplitude)
        {
            this.amplitude = amplitude;
        }
        public virtual void Track() { }

        public virtual void Dispose()
        {
            foreach (var registration in onNewStream) registration.Dispose();
            onNewStream.Clear();
        }
    }
}
