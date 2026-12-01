using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.CityEvents;
using BattleArena.BossRaids;

namespace BattleArena.Progression
{
    [Serializable] public sealed class MailReceipt { public int id; public long day; }
    [Serializable] public sealed class EventCurrency { public int type; public long amount; }
    [Serializable] public sealed class ValorChestReceipt
    {
        public int node;
        public List<BossRaidChestReward> rewards;
    }
    [Serializable] public sealed class ValorJournal
    {
        public int season, points;
        public List<int> collected=new List<int>();
        public List<ValorChestReceipt> chests;
    }
    public sealed partial class PlayerJourney
    {
        public List<MailReceipt> cityMailReceipts;
        public List<EventCurrency> eventCurrencies;
        public ValorJournal valorJourney;
        public int spaceportExpedition, spaceportMaxLevel;
        public long spaceportLaunchedAt;
        public int spaceportMapOffset,spaceportSeed;

        internal void CreditCityPrize(int type,int id,int amount,string tag=null)
        {
            if(amount<=0) throw new InvalidOperationException("Некорректная награда.");
            switch(type)
            {
                case 1: AddItem(id,amount); break;
                case 3: coins=checked(coins+amount); break;
                case 9: energy=checked(energy+amount); break;
                case 13: CreditHeroRelic(new HeroRelicStack { variantId=id, tag=tag }, amount); break;
                case 18: tournamentTickets=checked(tournamentTickets+amount); break;
                case 40:
                case 41:
                    pets ??=new Pets.PetLedger();
                    if(type==40) pets.summonStones=checked(pets.summonStones+amount);
                    else pets.powerScrolls=checked(pets.powerScrolls+amount);
                    pets.revision=checked(pets.revision+1);
                    break;
                case 107: skillPoints=checked(skillPoints+amount); break;
                default:
                    eventCurrencies ??= new List<EventCurrency>();
                    var balance=eventCurrencies.Find(c=>c.type==type);
                    if(balance==null) eventCurrencies.Add(balance=new EventCurrency{type=type});
                    balance.amount=checked(balance.amount+amount);
                    break;
            }
        }

        internal ValorJournal OpenValor(ValorSeason season)
        {
            if(valorJourney?.season!=season.id)
            {
                var first=CityEventCatalog.Load().Prizes(season).First(r=>r.prev_rewards.Length==0);
                valorJourney=new ValorJournal{season=season.id,points=first.points};
            }
            return valorJourney;
        }

        internal void CreditQuestValor(int questId, int level, long now)
        {
            // All locally implemented daily objectives have the valor_tree modifier in the published quests_daily table.
            var rules=CityEventCatalog.Load();
            if(!rules.valorDailyQuests.Contains(questId)) return;
            var season=rules.Season(level,now);
            if(season==null) return;
            var journal=OpenValor(season);
            journal.points=checked(journal.points+season.points_by_quest);
        }
    }

    public sealed partial class CampaignProgress
    {
        internal static DateTimeOffset CityEventNow
        {
            get
            {
#if DEVELOPMENT_BUILD || UNITY_EDITOR
                if(CityEventTestTime.HasValue) return CityEventTestTime.Value;
#endif
                return DateTimeOffset.Now;
            }
        }
#if DEVELOPMENT_BUILD || UNITY_EDITOR
        internal static DateTimeOffset? CityEventTestTime;
#endif
        static long MailDay(DateTimeOffset local) => (local.Date.Ticks / TimeSpan.TicksPerDay);
        static long MailToken(MailOffer offer,DateTimeOffset now)
        {
            // The free converter stone is issued once per converter event.
            if(offer.id==311) return CityEventCatalog.Load().mailSeasons.FirstOrDefault(s=>s.trigger==14 &&
                s.start<=now.ToUnixTimeSeconds() && s.end>=now.ToUnixTimeSeconds())?.start ?? 0;
            return MailDay(now);
        }

        static bool MailAvailable(PlayerJourney p,MailOffer offer,DateTimeOffset now,bool claiming)
        {
            int sec=(int)now.TimeOfDay.TotalSeconds;
            long unix=now.ToUnixTimeSeconds();
            if(p.teamLevel<offer.Value(4) || offer.Prize(p.teamLevel)==null ||
                sec<offer.show_time.start || sec>=offer.show_time.stop ||
                p.cityMailReceipts?.Any(r=>r.id==offer.id && r.day>=MailToken(offer,now))==true) return false;
            foreach(var t in offer.triggers)
            {
                if(t.type==15) return false; // Requires the purchased assignment pass.
                if(t.type is 13 or 14 or 16 && !CityEventCatalog.Load().mailSeasons.Any(s=>s.trigger==t.type &&
                    s.level<=p.teamLevel && unix>=s.start && unix<=s.end)) return false;
            }
            return !claiming || (sec>offer.Value(2,-1) && sec<offer.Value(3,86400));
        }

        public MailOffer[] Inbox(DateTimeOffset now) => CityEventCatalog.Load().mail.Where(o=>MailAvailable(Profile,o,now,false)).ToArray();
        public bool CanTakeMail(MailOffer offer,DateTimeOffset now) => MailAvailable(Profile,offer,now,true);
        public void TakeMail(int id,DateTimeOffset now)
        {
            var offer=CityEventCatalog.Load().mail.Single(o=>o.id==id);
            Profile=store.Change(p=>
            {
                if(Pending(p) || !MailAvailable(p,offer,now,true)) return;
                var prize=offer.Prize(p.teamLevel);
                GrantCityPrize(p,prize.type,0,prize.amount);
                p.cityMailReceipts ??=new List<MailReceipt>();
                var receipt=p.cityMailReceipts.Find(r=>r.id==id);
                if(receipt==null) p.cityMailReceipts.Add(receipt=new MailReceipt{id=id});
                receipt.day=MailToken(offer,now);
            });
        }

        void GrantCityPrize(PlayerJourney p,int type,int id,int amount,string tag=null)
        {
            if(type==9) Regenerate(p);
            p.CreditCityPrize(type,id,amount,tag);
            if(type==9 && campaign.TryGetTeamLevel(p.teamLevel,out var team) && p.energy>=team.MaxEnergy)
                p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
        }

        public ValorSeason OpenValor(long now)
        {
            Profile=store.Load();
            var season=CityEventCatalog.Load().Season(Profile.teamLevel,now);
            if(season!=null && Profile.valorJourney?.season!=season.id)
                Profile=store.Change(p=>p.OpenValor(season));
            return season;
        }

        public static bool CanBuyValor(ValorJournal journal,ValorPrize prize) =>
            journal!=null && !prize.pass_lock && !prize.choose && prize.type is not (43 or 100)
            && (prize.type!=0 || prize.tag=="legend")
            && journal.points>=prize.points && !journal.collected.Contains(prize.num)
            && (prize.prev_rewards.Length==0 || prize.prev_rewards.Any(journal.collected.Contains));

        public void CollectValor(int seasonId,int num,long now)
        {
            Profile=store.Change(p=>
            {
                var rules=CityEventCatalog.Load();
                var season=rules.Season(p.teamLevel,now);
                if(Pending(p) || season?.id!=seasonId) return;
                var prize=rules.Prizes(season).Single(r=>r.num==num);
                var journal=p.OpenValor(season);
                if(!CanBuyValor(journal,prize)) return;
                if(prize.type==0 && prize.tag=="legend")
                {
                    const int legend=45;
                    var offer=WorkshopCatalog.Offers.Single(o=>o.ChestId==legend);
                    var card=p.WorkshopCard(offer,now);
                    var chest=new ValorChestReceipt {node=prize.num,rewards=new List<BossRaidChestReward>()};
                    var random=new Random(Guid.NewGuid().GetHashCode());
                    for(int i=0;i<prize.amount;i++) chest.rewards.AddRange(BossRaidChestCatalog.Load().Roll(legend,now,random,card.Level,card.FeaturedHeroes));
                    p.GrantChestLoot(chest.rewards);
                    (journal.chests ??=new List<ValorChestReceipt>()).Add(chest);
                }
                else GrantCityPrize(p,prize.type,prize.id,prize.amount,prize.tag);
                journal.points-=prize.points;
                journal.collected.Add(num);
            });
        }

        public void StartSpaceportExpedition(int id,long now)
        {
            var rules=CityEventCatalog.Load();
            var level=rules.flights.Single(f=>f.id==id);
            Profile=store.Change(p=>
            {
                if(Pending(p) || p.teamLevel<rules.spaceportLevel || id!=Math.Max(1,p.spaceportMaxLevel) || p.spaceportExpedition==id) return;
                if(p.spaceportExpedition!=0 && id!=p.spaceportExpedition+1) return;
                p.spaceportExpedition=id;
                p.spaceportLaunchedAt=now;
                var random=new Random();
                p.spaceportMapOffset=random.Next(1+rules.hexRows[0].row.Length-level.map_size);
                p.spaceportSeed=random.Next();
                p.spaceportPracticeWins=new List<int>();
            });
        }
    }
}
