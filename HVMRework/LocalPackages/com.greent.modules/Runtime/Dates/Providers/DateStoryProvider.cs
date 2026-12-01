using System;
using System.Collections.Generic;
using System.Linq;
using GreenT.Modules.Dates.Infrastructure.Collections;
using JetBrains.Annotations;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    public class DateStoryProvider : DateListManager<DateCharacterStories>
    {
        public DateCharacterStories Get(int characterId, int viewId)
        {
            var view = collection.Find(x => x != null && x.CharacterID == characterId && x.ViewID == viewId);
            if (view == null)
                Debug.LogError($"Can't find view for date story with ids: {characterId},{viewId}");
            return view;
        }

        public IEnumerable<DateCharacterStories> GetMultiple(IEnumerable<int> characters, IEnumerable<int> views)
        {
            return characters
                .Zip(views, (character, view) => new { character, view })
                .Select(x => Get(x.character, x.view));
        }
        
        public void Clear()
        {
            collection.Clear();
        }
    }
}