using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Collection;
namespace BattleArena.Progression
{

    internal sealed class LoginCalendarProgressComponent { 
        readonly PlayerJourney core;
        internal LoginCalendarProgressComponent(PlayerJourney core) => this.core = core;
}

    internal sealed class LoginCalendarProgress
    {

        readonly CampaignProgress core;
        internal LoginCalendarProgress(CampaignProgress core) => this.core = core;
        public void RecordLoginVisit() => RecordLoginVisitAt(LoginCalendarClock.At(core.UnixNow));
        internal void RecordLoginVisitAt(long now)
        {
            if (now < 86400) throw new ArgumentOutOfRangeException(nameof(now));
            long day = now / 86400;
            if (core.Profile.loginCalendar?.lastDay >= day) return;
            core.Profile = core.store.Change(p =>
            {
                var l = p.loginCalendar ??= new LoginCalendarLedger();
                l.EnsureLists();
                if (l.lastDay >= day) return;
                var date = DateTimeOffset.FromUnixTimeSeconds(now);
                int month = date.Year * 100 + date.Month;
                if (month != l.monthKey) { l.monthKey = month; l.visits = 0; }
                l.streak = l.lastDay > 0 && day - l.lastDay == 1 ? l.streak % 10 + 1 : 1;
                l.lastDay = day;
                l.gifts.Add(new CalendarGift { day = day, visit = ++l.visits });
                if (l.streak == 10) l.streakPrizes.Add(new CalendarStreakPrize { day = day });
            });
        }

        public CalendarGift ClaimCalendarGift(long earnedDay)
        {
            CalendarGift taken = null;
            core.Profile = core.store.Change(p =>
            {
                taken = p.loginCalendar?.gifts?.Find(g => g.day == earnedDay);
                if (taken == null) throw new InvalidOperationException("Этот подарок ещё недоступен.");
                if (taken.claimed) return;
                var date = DateTimeOffset.FromUnixTimeSeconds(earnedDay * 86400);
                var catalog = LoginCalendarCatalog.Load();
                var month = catalog.Month(date.Year, date.Month);
                var definition = catalog.Days(month).Single(g => g.day == taken.visit);
                var rewards = new List<BossRaidChestReward>();
                int count = definition.count; // The ported profile currently has VIP 0.
                if (definition.reward_type == 100)
                {
                    var pair = catalog.Pair(definition.reward_id);
                    var options = HeroCollectionRules.Load().Heroes.Where(h => BossRaidChestCatalog.CanDropStone(h, date.ToUnixTimeSeconds()+86399))
                        .Select(h => h.UnitId).OrderBy(id => id).ToList();
                    if (options.Count < 2 * pair.rounds) throw new InvalidDataException("Недостаточно героев для выбора квантов.");
                    var rng = new Random(Guid.NewGuid().GetHashCode());
                    taken.offered = new int[pair.rounds * 2];
                    for (int i = 0; i < taken.offered.Length; i++)
                    {
                        int index = rng.Next(options.Count);
                        taken.offered[i] = options[index];
                        options.RemoveAt(index);
                    }
                    taken.pairId = pair.id;
                    taken.chosen = new int[pair.rounds];
                    CampaignTrophyRoadProgressComponent.AddQuantity(ref p.teamRewardPairChests,pair.id,1);
                }
                else if (definition.drop_type == 20)
                {
                    p.energy = checked(p.energy + count);
                    if (core.campaign.TryGetTeamLevel(p.teamLevel,out var team) && p.energy >= team.MaxEnergy)
                        p.energyUpdatedAt = LoginCalendarClock.At(core.UnixNow);
                    rewards.Add(new BossRaidChestReward { type=9, amount=count });
                }
                else
                {
                    if (definition.drop_type == 31)
                    {
                        // Both the collected 100 and the 150 preview in the original calendar
                        // explicitly list all five currencies in equal amounts.
                        if (count % 5 != 0) throw new InvalidDataException("Некорректный набор знаков календаря.");
                        for (int id=22; id<=26; id++)
                            rewards.Add(new BossRaidChestReward { type=29, itemId=id, amount=count/5 });
                    }
                    else if (definition.drop_type == 12) rewards.Add(new BossRaidChestReward { type=10,amount=count });
                    else rewards.Add(new BossRaidChestReward { type=1,itemId=catalog.ItemId(definition,month),amount=count });
                    p.BossRaidChestOpeningComponent.GrantChestLoot(rewards);
                }
                taken.rewards = rewards;
                taken.claimed = true;
            });
            return taken;
        }

        public CalendarGift ChooseCalendarHero(long earnedDay, int step, int unitId)
        {
            CalendarGift taken = null;
            core.Profile=core.store.Change(p =>
            {
                taken=p.loginCalendar?.gifts?.Find(g=>g.day==earnedDay);
                if (taken?.offered == null || step < 0 || step >= taken.offered.Length/2)
                    throw new InvalidOperationException("Этот выбор недоступен.");
                if (step < taken.step && taken.chosen[step]==unitId) return;
                if (step != taken.step || taken.offered[step*2]!=unitId && taken.offered[step*2+1]!=unitId)
                    throw new InvalidOperationException("Выберите одного из предложенных героев.");
                if (!HeroCollectionRules.Load().TryGetHero(unitId,out var hero))
                    throw new InvalidDataException("Нет героя в коллекции.");
                if (step == 0)
                {
                    var chest=p.teamRewardPairChests?.Find(c=>c.id==taken.pairId && c.count>0);
                    if (chest==null) throw new InvalidOperationException("Сундук уже израсходован.");
                    chest.count--;
                }
                int copies=LoginCalendarCatalog.Load().Pair(taken.pairId).amount;
                p.AddItem(hero.SoulStoneId,copies);
                (taken.rewards ??= new List<BossRaidChestReward>()).Add(new BossRaidChestReward{type=1,itemId=hero.SoulStoneId,amount=copies});
                taken.chosen[step]=unitId;
                taken.step++;
            });
            return taken;
        }

        public CalendarStreakPrize ClaimCalendarStreak(long earnedDay)
        {
            CalendarStreakPrize taken=null;
            core.Profile=core.store.Change(p =>
            {
                taken=p.loginCalendar?.streakPrizes?.Find(r=>r.day==earnedDay);
                if (taken==null) throw new InvalidOperationException("Для сундука нужны десять посещений подряд.");
                if (taken.Claimed) return;
                long now=LoginCalendarClock.At(core.UnixNow);
                var offer=WorkshopCatalog.Offers.Single(o=>o.ChestId==45);
                var card=p.WorkshopProgressComponent.WorkshopCard(offer,now);
                var loot=BossRaidChestCatalog.Load().Roll(45,now,new Random(Guid.NewGuid().GetHashCode()),card.Level,card.FeaturedHeroes);
                p.BossRaidChestOpeningComponent.GrantChestLoot(loot);
                taken.rewards=loot;
            });
            return taken;
        }
    }
}
