using System;
using System.Collections.Generic;
using UnityEngine;
using Zenject;

namespace GreenT.Modules.Saves
{
    public abstract class SaveEvent : MonoBehaviour, IDisposable
    {
        protected readonly List<IDisposable> saveStreams = new();

        SaveController saveController = null;

        [Inject]
        void Init(SaveController saveController)
        {
            this.saveController = saveController;
        }

        public abstract void Track();

        public virtual void StopTrack()
        {
            foreach (var registration in saveStreams) registration.Dispose();
            saveStreams.Clear();
        }

        protected void Save()
        {
            SaveToLocal();
        }

        protected void SaveToLocal()
        {
            saveController.SaveToLocal();
        }

        public void Dispose()
        {
            StopTrack();
        }
    }
}
