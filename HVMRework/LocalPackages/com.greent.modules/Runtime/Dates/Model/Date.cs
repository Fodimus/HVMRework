using System;
using System.Collections.Generic;
using GreenT.Modules.Dates.Extensions;
using GreenT.Modules.Saves.Serialization;

namespace GreenT.Modules.Dates
{
    public class Date : ISavableState
    {
        public int ID { get; }
        public int DateNumber { get; private set; }
        public Queue<DatePhrase> Steps { get; } = new Queue<DatePhrase>();

        public EntityStatus State { get; private set; } = EntityStatus.Blocked;
        public event Action<EntityStatus> StateChanged;

        public DateIconData IconData { get; private set; }

        public Date(int id, IEnumerable<DatePhrase> steps)
        {
            ID = id;
            AddSteps(steps);
        }

        public void SetDateNumber(int dateNumber)
        {
            DateNumber = dateNumber;
        }

        public void SetState(EntityStatus status)
        {
            if (State is EntityStatus.Rewarded)
                return;

            if (State == status)
                return;

            State = status;
            StateChanged?.Invoke(State);
        }

        public void SetBundleData(DateIconData iconData)
        {
            IconData = iconData;
        }

        private void AddSteps(IEnumerable<DatePhrase> steps)
        {
            foreach (var step in steps)
            {
                AddStep(step);
            }
        }

        private void AddStep(DatePhrase phrase)
        {
            Steps.Enqueue(phrase);
        }

        #region Savable

        private const string SaveKey = "date.{0}";

        public string UniqueKey()
            => string.Format(SaveKey, ID);

        public Memento SaveState()
            => new DateMemento(this);

        public void LoadState(Memento memento)
        {
            var mem = (DateMemento)memento;
            if (State == mem.State) return;
            State = mem.State;
            StateChanged?.Invoke(State);
        }

        [Serializable]
        public class DateMemento : Memento
        {
            public EntityStatus State;

            public DateMemento(Date date) : base(date)
            {
                State = date.State;
            }
        }

        #endregion
    }
}
