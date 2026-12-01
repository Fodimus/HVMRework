using GreenT.Modules.Analytics.Collections;

namespace GreenT.Modules.Analytics
{
    /// <summary>
    /// Для механик, в которых отслеживаются измененения множества моделей.
    /// </summary>
    /// <typeparam name="T"></typeparam>
    public abstract class BaseEntityAnalytic<T> : BaseAnalytic<T>
    {
        protected DisposeDictionary itemsStreams = new DisposeDictionary();

        public BaseEntityAnalytic(IAmplitudeSender<AmplitudeEvent> amplitude) : base(amplitude)
        {
        }

        protected virtual void ClearStreams()
        {
            foreach (var registration in onNewStream) registration.Dispose();
            onNewStream.Clear();
            itemsStreams.ClearStreams();
        }

        protected void FreeStream(int id) => itemsStreams.FreeStream(id);
        public override void Dispose()
        {
            ClearStreams();
            base.Dispose();
        }
    }
}
