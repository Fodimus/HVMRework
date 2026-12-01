using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using BattleArena.Quests;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class IntroQuestLedger
    {
        public bool initialized;
        public List<int> claimed = new List<int>();
        public int points, wins, stones, energySpent, goldSpent, gemsSpent, arenaChestsOpened, dungeonBattles;
    }

    public sealed partial class PlayerJourney
    {
        public IntroQuestLedger introQuests;

        internal IntroQuestLedger IntroLedger()
        {
            if(introQuests?.initialized==true) return introQuests;
            // Unity may deserialize a missing nested record as an object with zeroed fields.
            var ledger=introQuests??new IntroQuestLedger();
            var catalog=IntroQuestCatalog.Load();
            int stoneTarget=catalog.Get(3).Target;
            // Old profiles retain proven individual stage victories and unspent personal stones.
            if(completedStages!=null && completedStages.Count>0)
                ledger.wins=Math.Min(catalog.Get(1).Target,completedStages.Distinct().Count(id=>CampaignCatalog.Load().TryGetStage(id,out _)));
            if(items!=null)
                foreach(var stack in items)
                    if(stack.count>0 && ItemCatalog.Load().TryGetItem(stack.id,out var item) && item.Category==4)
                        ledger.stones+= (int)Math.Min(stoneTarget-ledger.stones,stack.count);
            ledger.initialized=true;
            return introQuests=ledger;
        }

        public int OpenIntroGroup()
        {
            var ledger=IntroLedger();
            int group=1;
            var catalog=IntroQuestCatalog.Load();
            while(group<5 && catalog.All.Any(q=>q.Group==group && ledger.claimed?.Contains(q.Id)==true)) ++group;
            return group;
        }

        public int IntroTaskProgress(IntroQuest q)
        {
            var ledger=IntroLedger();
            int value=q.Id switch
            {
                1=>ledger.wins, 3=>ledger.stones, 4=>SkillPurchasesForQuests(),
                7=>ledger.energySpent, 9=>ledger.dungeonBattles, 11=>ledger.arenaChestsOpened, 12=>completedStages?.Contains(q.StageId)==true ? 1 : 0,
                14=>ledger.goldSpent, 16=>teamLevel, 22=>ledger.gemsSpent, _=>0
            };
            return Math.Min(q.Target,Math.Max(0,value));
        }

        internal void RecordIntroSpend(int id,int amount)
        {
            if(amount<=0) return;
            var q=IntroQuestCatalog.Load().Get(id);
            if(q.Group>OpenIntroGroup()) return;
            var ledger=IntroLedger();
            int Increase(int current) => (int)Math.Min(q.Target, current+(long)amount);
            switch(id)
            {
                case 7: ledger.energySpent=Increase(ledger.energySpent); break;
                case 14: ledger.goldSpent=Increase(ledger.goldSpent); break;
                case 22: ledger.gemsSpent=Increase(ledger.gemsSpent); break;
                default: throw new ArgumentOutOfRangeException(nameof(id));
            }
        }

        internal void RecordIntroWin()
        {
            var ledger=IntroLedger();
            ledger.wins=Math.Min(IntroQuestCatalog.Load().Get(1).Target,ledger.wins+1);
        }

        internal void RecordIntroDungeonBattle()
        {
            var quest=IntroQuestCatalog.Load().Get(9);
            if (quest.Group>OpenIntroGroup()) return;
            var ledger=IntroLedger();
            if (ledger.dungeonBattles<quest.Target) ++ledger.dungeonBattles;
        }

        internal void RecordIntroArenaChest()
        {
            var quest=IntroQuestCatalog.Load().Get(11);
            if (quest.Group>OpenIntroGroup()) return;
            var ledger=IntroLedger();
            ledger.arenaChestsOpened=Math.Min(quest.Target,ledger.arenaChestsOpened+1);
        }

        internal void RecordIntroItem(int id,int amount)
        {
            if(!ItemCatalog.Load().TryGetItem(id,out var item) || item.Category!=4) return;
            var ledger=IntroLedger();
            ledger.stones=(int)Math.Min(IntroQuestCatalog.Load().Get(3).Target,ledger.stones+(long)amount);
        }
    }

    public sealed partial class CampaignProgress
    {
        public bool ClaimIntroQuest(int id)
        {
            var q=IntroQuestCatalog.Load().Get(id);
            bool credited=false;
            Profile=store.Change(p=>
            {
                var ledger=p.IntroLedger();
                if(ledger.claimed?.Contains(id)==true) return;
                if(Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                if(!q.Supported || q.Group>p.OpenIntroGroup() || p.IntroTaskProgress(q)<q.Target)
                    throw new InvalidOperationException("Условия вступительной задачи ещё не выполнены.");
                p.coins=checked(p.coins+q.Gold);
                GrantTeamExperience(p,q.Experience);
                ledger.points=checked(ledger.points+q.Points);
                (ledger.claimed??=new List<int>()).Add(id);
                credited=true;
            });
            return credited;
        }
    }
}
