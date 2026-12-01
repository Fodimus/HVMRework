using GreenT.Modules.Saves.Serialization;
using GreenT.Modules.Dates.Extensions;

namespace GreenT.Modules.Dates
{
    public class DateUnlockService
    {
        private readonly ISaver _saver;

        public DateUnlockService(ISaver saver)
        {
            _saver = saver;
        }

        public void Unlock(Date date)
        {
            date.SetState(EntityStatus.InProgress);
            
            if (!_saver.TryGetMemento(date.UniqueKey(), out var memento))
            {
                _saver.Add(date);
            }
        }
    }
}