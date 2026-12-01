using System.Collections;
using System.Collections.Generic;
using System.Linq;
using GreenT.Modules.Saves;
using UnityEngine;

namespace GreenT.Modules.Saves.Serialization
{
    public sealed class Saver : ISaver
    {
        public bool SuppressSaving { get; private set; }

        readonly List<ISavableState> savableList = new List<ISavableState>();
        readonly Hashtable hashtable = new Hashtable();
        
        public void SetSuppressState(bool state)
        {
            SuppressSaving = state;
        }

        public void Add(ISavableState savable)
        {
            if (!savableList.Contains(savable))
            {
                savableList.Add(savable);
            }
            var state = GetMementoOrDefault(savable);
            if (state != null)
                savable.LoadState(state);
        }

        public bool Remove(ISavableState savable)
        {
            if (!savableList.Contains(savable)) return false;
            savableList.Remove(savable);
            return true;
        }

        public bool Delete(ISavableState savable)
        {
            var uniqKey = savable.UniqueKey();
            hashtable.Remove(uniqKey);
            return !Remove(savable);
        }

        public void LoadState(SavedData state)
        {
            if (state == null) return;
            
            LoadState(state.Data, savableList);
        }
        
        /// <summary>
        /// Use only at critical moment to partially update states. 
        /// </summary>
        public void LoadState(List<Memento> state, List<ISavableState> savableObjets)
        {
            if (state == null) return;
            
            foreach (var memento in state)                
                hashtable[memento.UniqueKey] = memento;
                
            for (int id = 0; id != savableObjets.Count; ++id)
                LoadState(savableObjets[id]);
        }

        public void ClearStates()
        {
            hashtable.Clear();
        }

        public List<Memento> GetState()
        {
            foreach (var savable in savableList)
                SaveCurrentState(savable);
            var list = hashtable.Values.OfType<Memento>().ToList();
            return list;
        }

        Memento GetMementoOrDefault(ISavableState savable)
        {
            var uniqKey = savable.UniqueKey();
            Memento memento = (Memento)hashtable[uniqKey];
            return memento;
        }

        public bool TryGetMemento(string uniqKey, out Memento memento)
        {
            if(hashtable.ContainsKey(uniqKey))
                memento = (Memento) hashtable[uniqKey];
            else
                memento = null;

            return memento != null;
        }
        
        void SaveCurrentState(ISavableState savable)
        {
            var currentState = savable.SaveState();
            hashtable[currentState.UniqueKey] = currentState;
        }

        void LoadState(ISavableState savable)
        {
            string key = savable.UniqueKey();
            var state = hashtable[key];
            if (state != null)
                savable.LoadState((Memento)state);
        }
    }
}
