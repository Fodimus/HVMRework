using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Dungeon;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class DungeonBattleResult
    {
        public int floor, coins, teamExperience, returnedEnergy;
        public string token;
        public bool victory;
        public float damage, progress;
    }

    [Serializable]
    public sealed class DungeonHeroVitals
    {
        public int id;
        public float healthFraction, energy;
    }

    [Serializable]
    public sealed class DungeonLedger
    {
        public int floor, floorCoinsEarned, openedChests, revision;
        public long lastResetDay;
        public bool floorCleared, hasTeam;
        public int[] team;
        public List<DungeonHeroVitals> heroes;
        public float[] enemyHealth, enemyMaxHealth;
        public DungeonReward[] chestRewards;
        public List<int> claimedMilestones;
        public DungeonBattleResult lastBattle;
        public int OpenedChestCount => (openedChests & 1) + ((openedChests >> 1) & 1) + ((openedChests >> 2) & 1);
    }

    public sealed partial class PlayerJourney
    {
        public long dungeonCoins;
        public DungeonLedger dungeon;
        public int DungeonFloorNumber => Math.Max(1, dungeon?.floor ?? 0);
        public int DungeonClearedThrough => DungeonFloorNumber - 1 + (dungeon?.floorCleared == true ? 1 : 0);
        public bool DungeonMilestoneClaimed(int floor) => dungeon?.claimedMilestones?.Contains(floor) == true;
        public int DungeonRevision => dungeon?.revision ?? 0;
        public float DungeonHeroHealthFraction(int id) => dungeon?.heroes?.Find(h=>h.id==id)?.healthFraction ?? 1f;
        public float DungeonHeroEnergy(int id) => dungeon?.heroes?.Find(h=>h.id==id)?.energy ?? 0f;
        public int[] DungeonSelectedTeam =>
            ((dungeon?.hasTeam==true ? dungeon.team : team) ?? Array.Empty<int>()).Where(id=>DungeonHeroHealthFraction(id)>0).ToArray();
    }

    public sealed partial class CampaignProgress
    {
        public const int DungeonResetPrice = 100;
        const long DungeonResetBoundary = 19 * 60 * 60;
        static long DungeonDay(long unix) => (unix-DungeonResetBoundary)/86400;
        static int DungeonRefreshCost(DungeonLedger state,long unix) =>
            state!=null && state.lastResetDay>0 && DungeonDay(unix)>state.lastResetDay ? 0 : DungeonResetPrice;
        public int DungeonResetCost => DungeonRefreshCost(Profile.dungeon,DateTimeOffset.UtcNow.ToUnixTimeSeconds());
        public long DungeonNextFreeResetUnix
        {
            get
            {
                long now=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                return DungeonRefreshCost(Profile.dungeon,now)==0 ? now : (DungeonDay(now)+1)*86400+DungeonResetBoundary;
            }
        }

        static DungeonFloor DungeonFloorData(int number)
        {
            if (!DungeonCatalog.Load().TryGetFloor(number,out var floor))
                throw new InvalidOperationException("Данные этого этажа пока недоступны.");
            return floor;
        }

        public void SelectDungeonTeam(IReadOnlyList<int> team)
        {
            Profile=store.Change(p =>
            {
                if (Pending(p) || p.teamLevel<DungeonCatalog.Load().RequiredTeamLevel || team==null ||
                    team.Count>5 || team.Distinct().Count()!=team.Count || team.Any(id=>p.Hero(id)==null || p.DungeonHeroHealthFraction(id)<=0))
                    throw new InvalidOperationException("Этот состав недоступен для Подземелья.");
                p.dungeon ??= new DungeonLedger();
                p.dungeon.hasTeam=true;
                p.dungeon.team=team.ToArray();
            });
        }

        public StageAttempt EnterDungeon(int floor)
        {
            var definition=DungeonFloorData(floor);
            Profile=store.Change(p =>
            {
                if (Pending(p))
                {
                    if (p.attempt.Kind==StageAttemptKind.Dungeon && p.attempt.stageId==floor) return;
                    throw new InvalidOperationException("Сначала завершите начатый бой.");
                }
                if (p.teamLevel<DungeonCatalog.Load().RequiredTeamLevel || floor!=p.DungeonFloorNumber ||
                    p.dungeon?.floorCleared==true)
                    throw new InvalidOperationException("Этот этаж сейчас недоступен.");
                var chosen=p.DungeonSelectedTeam;
                if (chosen.Length==0 || chosen.Length>5 || chosen.Distinct().Count()!=chosen.Length ||
                    chosen.Any(id=>p.Hero(id)==null))
                    throw new InvalidOperationException("Выберите героев для боя.");
                Regenerate(p);
                if (p.energy<definition.EnergyCost) throw new InvalidOperationException("Недостаточно энергии.");
                p.dungeon ??= new DungeonLedger();
                p.dungeon.floor=floor;
                if (p.dungeon.lastResetDay<=0) p.dungeon.lastResetDay=DungeonDay(DateTimeOffset.UtcNow.ToUnixTimeSeconds());
                p.dungeon.hasTeam=true;
                p.dungeon.team=chosen;
                p.energy-=definition.EnergyCost;
                p.RecordIntroSpend(7,definition.EnergyCost);
                p.attempt=new StageAttempt {kind=StageAttemptKind.Dungeon,stageId=floor,token=Guid.NewGuid().ToString("N"),
                    energyPaid=definition.EnergyCost,team=(int[])chosen.Clone()};
            });
            return Profile.attempt;
        }

        public DungeonBattleResult FinishDungeon(int floor,string token,bool victory,IReadOnlyList<float> enemyHealth,
            IReadOnlyList<float> enemyMaxHealth,IReadOnlyList<float> heroHealth,IReadOnlyList<float> heroMaxHealth,
            IReadOnlyList<float> heroEnergy=null)
        {
            var definition=DungeonFloorData(floor);
            DungeonBattleResult result=null;
            Profile=store.Change(p =>
            {
                var ledger=p.dungeon;
                if (!Pending(p) && !string.IsNullOrEmpty(token) && ledger?.lastBattle?.token==token && ledger.lastBattle.floor==floor)
                {
                    result=ledger.lastBattle;
                    return;
                }
                if (!Pending(p) || p.attempt.Kind!=StageAttemptKind.Dungeon || p.attempt.stageId!=floor ||
                    p.attempt.token!=token || ledger==null || ledger.floor!=floor || ledger.floorCleared)
                    throw new InvalidOperationException("Попытка Подземелья уже закрыта.");
                int count=definition.Stage.Waves.Sum(w=>w.Enemies.Length);
                if (count<=0 || enemyHealth==null || enemyMaxHealth==null || enemyHealth.Count!=count || enemyMaxHealth.Count!=count)
                    throw new InvalidOperationException("Неполный состав противников.");
                bool repeating=ledger.enemyHealth?.Length>0;
                if (repeating && (ledger.enemyHealth.Length!=count || ledger.enemyMaxHealth?.Length!=count))
                    throw new InvalidOperationException("Сохранённый состав противников изменился.");
                var remaining=new float[count];
                double capacity=0, health=0, dealt=0;
                for (int i=0;i<count;i++)
                {
                    float max=enemyMaxHealth[i], end=enemyHealth[i];
                    if (float.IsNaN(max) || float.IsInfinity(max) || max<=0 || float.IsNaN(end) ||
                        float.IsInfinity(end) || end<0 || end>max ||
                        repeating && Math.Abs(max-ledger.enemyMaxHealth[i])>.01f)
                        throw new InvalidOperationException("Некорректное здоровье защитника.");
                    float start=repeating ? ledger.enemyHealth[i] : max;
                    remaining[i]=end;
                    capacity+=max;
                    health+=end;
                    dealt+=Math.Max(0,start-end);
                }
                if (victory && health>0) throw new InvalidOperationException("На этаже остались живые защитники.");
                double fraction=(capacity-health)/capacity;
                // The original loss at 9% paid zero; a win after 183 prior damage paid all 10.
                // Between observed thresholds the port grants the integer share once per floor.
                int targetCoins=victory?definition.VictoryCoins:(int)Math.Floor(definition.VictoryCoins*fraction);
                int delta=Math.Max(0,targetCoins-ledger.floorCoinsEarned);
                result=new DungeonBattleResult {floor=floor,token=token,victory=victory,damage=(float)dealt,progress=(float)fraction,
                    coins=delta,teamExperience=victory?definition.TeamExperience:0};
                SaveDungeonHeroes(p,heroHealth,heroMaxHealth,heroEnergy);
                p.RecordDailyQuestEvent(Quests.DailyQuestCatalog.DungeonBattles);
                p.RecordIntroDungeonBattle();
                p.dungeonCoins=checked(p.dungeonCoins+delta);
                ledger.floorCoinsEarned+=delta;
                ledger.enemyHealth=remaining;
                ledger.enemyMaxHealth=enemyMaxHealth.ToArray();
                if (victory)
                {
                    ledger.floorCleared=true;
                    ledger.chestRewards=DungeonCatalog.RollFloorChests(definition,unchecked((int)Convert.ToUInt32(token.Substring(0,8),16)));
                    if (ledger.chestRewards?.Length!=3) throw new InvalidOperationException("Нужны три награды этажа.");
                    GrantTeamExperience(p,result.teamExperience);
                }
                else
                {
                    result.returnedEnergy=Math.Min(p.attempt.energyPaid,Math.Max(0,definition.Stage.EnergyReturn));
                    p.energy=checked(p.energy+result.returnedEnergy);
                }
                ledger.lastBattle=result;
                ledger.revision=checked(ledger.revision+1);
                p.attempt=null;
            });
            return result;
        }

        static void SaveDungeonHeroes(PlayerJourney p,IReadOnlyList<float> health,IReadOnlyList<float> maxHealth,
            IReadOnlyList<float> energy)
        {
            int[] party=p.attempt.team;
            if (health==null || maxHealth==null || health.Count!=party.Length || maxHealth.Count!=party.Length ||
                energy!=null && energy.Count!=party.Length)
                throw new InvalidOperationException("Неполное состояние своего отряда.");
            var heroes=p.dungeon.heroes ??= new List<DungeonHeroVitals>();
            for (int i=0;i<party.Length;i++)
            {
                float hp=health[i],max=maxHealth[i],mp=energy?[i]??0;
                if (float.IsNaN(hp)||float.IsNaN(max)||float.IsInfinity(max)||max<=0||hp<0||hp>max ||
                    float.IsNaN(mp)||float.IsInfinity(mp)||mp<0)
                    throw new InvalidOperationException("Некорректное состояние своего героя.");
                var hero=heroes.Find(h=>h.id==party[i]);
                if (hero==null) heroes.Add(hero=new DungeonHeroVitals{id=party[i]});
                hero.healthFraction=hp/max;
                hero.energy=hp>0 ? mp : 0;
            }
            p.dungeon.team=p.DungeonSelectedTeam;
        }

        public void ResetDungeonFloor(int floor,int expectedRevision,int expectedCost=-1)
        {
            Profile=store.Change(p =>
            {
                var s=p.dungeon;
                if (Pending(p) || s==null || s.floor!=floor || s.floorCleared || s.revision!=expectedRevision ||
                    p.teamLevel<DungeonCatalog.Load().RequiredTeamLevel)
                    throw new InvalidOperationException("Этаж изменился. Откройте подтверждение заново.");
                // The web timer points to 19:00 UTC. The Unity port makes that refresh optional,
                // so passing the boundary cannot erase saved damage or spend the free refresh.
                long now=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                int cost=DungeonRefreshCost(s,now);
                if (expectedCost>=0 && cost!=expectedCost) throw new InvalidOperationException("Цена обновления изменилась.");
                if (p.gems<cost) throw new InvalidOperationException("Недостаточно кристаллов.");
                p.gems-=cost;
                if (cost>0) p.RecordIntroSpend(22,cost);
                s.lastResetDay=DungeonDay(now);
                s.heroes=null;
                s.enemyHealth=null;
                s.enemyMaxHealth=null;
                s.revision=checked(s.revision+1);
            });
        }

        public DungeonReward OpenDungeonChest(int floor,int index,int expectedOpened=-1)
        {
            var definition=DungeonFloorData(floor);
            DungeonReward reward=null;
            Profile=store.Change(p =>
            {
                var ledger=p.dungeon;
                if (Pending(p) || ledger==null || !ledger.floorCleared || ledger.floor!=floor ||
                    index<0 || index>2 || ledger.chestRewards?.Length!=3)
                    throw new InvalidOperationException("Этот сундук сейчас недоступен.");
                int bit=1<<index;
                reward=ledger.chestRewards[index];
                if ((ledger.openedChests & bit)!=0) return;
                int opened=ledger.OpenedChestCount;
                if (expectedOpened>=0 && expectedOpened!=opened) throw new InvalidOperationException("Цена открытия изменилась.");
                if (definition.ChestPrices==null || opened>=definition.ChestPrices.Length || definition.ChestPrices[opened]<0)
                    throw new InvalidOperationException("Цена этого сундука пока неизвестна.");
                int cost=definition.ChestPrices[opened];
                if (p.gems<cost) throw new InvalidOperationException("Недостаточно кристаллов.");
                ApplyDungeonReward(p,reward);
                p.gems-=cost;
                if (cost>0) p.RecordIntroSpend(22,cost);
                ledger.openedChests|=bit;
            });
            return reward;
        }

        public int AdvanceDungeon(int floor)
        {
            var next=checked(floor+1);
            Profile=store.Change(p =>
            {
                var ledger=p.dungeon;
                if (Pending(p) || ledger==null || !ledger.floorCleared || ledger.floor!=floor || ledger.openedChests==0)
                    throw new InvalidOperationException("Завершите этаж и откройте бесплатный сундук.");
                ledger.floor=next;
                ledger.floorCleared=false;
                ledger.floorCoinsEarned=0;
                ledger.openedChests=0;
                ledger.chestRewards=null;
                ledger.enemyHealth=null;
                ledger.enemyMaxHealth=null;
                // On floor three the defeated Archer remained dead; surviving heroes entered
                // with full green bars and empty energy bars. Missing entries represent fresh heroes.
                ledger.heroes?.RemoveAll(h=>h.healthFraction>0);
                ledger.revision=checked(ledger.revision+1);
            });
            return next;
        }

        public DungeonReward[] ClaimDungeonMilestone(int floor)
        {
            if (!DungeonCatalog.Load().TryGetMilestone(floor,out var rewards))
                throw new InvalidOperationException("Для этого рубежа нет награды.");
            Profile=store.Change(p =>
            {
                if (Pending(p) || floor>p.DungeonClearedThrough || rewards==null || rewards.Length==0 ||
                    p.DungeonMilestoneClaimed(floor))
                    throw new InvalidOperationException("Награда рубежа недоступна или уже получена.");
                foreach (var prize in rewards) ApplyDungeonReward(p,prize);
                (p.dungeon.claimedMilestones ??= new List<int>()).Add(floor);
            });
            return rewards;
        }

        static void ApplyDungeonReward(PlayerJourney p,DungeonReward reward)
        {
            if (reward==null || reward.Amount<=0) throw new InvalidOperationException("Неверная награда Подземелья.");
            switch (reward.Type)
            {
                case 21: p.dungeonCoins=checked(p.dungeonCoins+reward.Amount); break;
                case 9: p.energy=checked(p.energy+reward.Amount); break;
                case 1 when reward.ItemId>0: p.AddItem(reward.ItemId,reward.Amount); break;
                default: throw new InvalidOperationException("Тип награды Подземелья пока недоступен.");
            }
        }
    }
}
