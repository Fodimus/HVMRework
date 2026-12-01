using System;
using System.Collections.Generic;
using UnityEngine;

namespace BattleArena.Quests
{
    [Serializable]
    public sealed class IntroQuest
    {
        public int Id, Group, Target, StageId, Gold, Experience, Points;
        public string Objective, Label;
        public bool Supported => Id == 1 || Id == 3 || Id == 4 || Id == 7 || Id == 9 || Id == 11 || Id == 12 || Id == 14 ||
                                 Id == 16 || Id == 22;
        public string RewardText => $"{Gold:N0} золота · {Experience} опыта команды · {Points} очков";
    }

    public sealed class IntroQuestCatalog
    {
        [Serializable] sealed class Content { public IntroQuest[] Quests; }
        static IntroQuestCatalog instance;
        readonly IntroQuest[] rows;
        readonly Dictionary<int,IntroQuest> byId = new();
        IntroQuestCatalog(Content content)
        {
            rows=content.Quests;
            foreach (var q in rows) byId.Add(q.Id,q);
        }
        public IReadOnlyList<IntroQuest> All => rows;
        public IntroQuest Get(int id) => byId.TryGetValue(id,out var q) ? q :
            throw new InvalidOperationException("Вступительная задача не найдена.");
        public static IntroQuestCatalog Load()
        {
            if(instance!=null) return instance;
            var text=Resources.Load<TextAsset>("BattleArena/IntroQuests");
            if(text==null) throw new InvalidOperationException("Не найден каталог вступительных задач.");
            return instance=new IntroQuestCatalog(JsonUtility.FromJson<Content>(text.text));
        }
    }
}
