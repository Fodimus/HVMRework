using GreenT.Modules.Saves.Serialization;
using System.Linq;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Восстанавливает данные сохранений для свиданий
    /// </summary>
    public class DateSaveRestoreService
    {
        private readonly DateProvider _dateProvider;
        private readonly ISaver _saver;

        public DateSaveRestoreService(DateProvider dateProvider, ISaver saver)
        {
            _dateProvider = dateProvider;
            _saver = saver;
        }

        public void RestoreDatesSave()
        {
            foreach (var date in _dateProvider.Collection)
            {
                if (_saver.TryGetMemento(date.UniqueKey(), out var memento))
                {
                    _saver.Add(date);
                }
            }
        }
    }
}