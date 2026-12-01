using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.CityEvents;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HeroRuneStack
    {
        public int group, quality, level;
        public long count;
        public bool Matches(int family,int grade,int rank) => group==family && quality==grade && level==rank;
        public bool Valid => group>=1 && group<=7 && quality>=1 && quality<=8 && level>=1 && count>0;
        public int SparkId => 4009+quality;
        public string Name => Names[group-1];
        public string Description => "Примените на героя, чтобы повысить его " + Attributes[group-1] + ".";
        static readonly string[] Names={"Руна здоровья","Руна силы","Руна магии","Руна физической защиты",
            "Руна магической защиты","Руна магического пробития","Руна физического пробития"};
        static readonly string[] Attributes={"здоровье","физическую атаку","магическую атаку","физическую защиту",
            "магическую защиту","магический критический удар","физический критический удар"};
        public static string FamilyName(int group) => Names[group-1];
    }

    [Serializable]
    public sealed class ValorPassPurchase
    {
        public int donateId;
        public long lastPurchasedAt;
    }

    public sealed partial class PlayerJourney
    {
        public List<HeroRuneStack> heroRunes;
        public long runeBagRevision;
        public List<ValorPassPurchase> valorPassPurchases;

        public long LooseRuneCount(int group,int quality,int level) =>
            heroRunes?.Where(r=>r!=null && r.Valid && r.Matches(group,quality,level)).Sum(r=>r.count) ?? 0;

        internal void AddLooseRune(int group,int quality,int level,long count)
        {
            var incoming=new HeroRuneStack{group=group,quality=quality,level=level,count=count};
            if(!incoming.Valid) throw new InvalidOperationException("Некорректная руна.");
            _=checked(LooseRuneCount(group,quality,level)+count);
            heroRunes ??= new List<HeroRuneStack>();
            var stack=heroRunes.Find(r=>r!=null && r.Valid && r.Matches(group,quality,level));
            if(stack==null) heroRunes.Add(incoming);
            else stack.count=checked(stack.count+count);
            runeBagRevision=checked(runeBagRevision+1);
        }

        internal bool HasSeasonRunePass(ValorSeason season,int tier,long now)
        {
            if(season==null || tier<1 || tier>7 || valorPassPurchases==null ||
                season.pass_config is not ("default_1" or "default_2" or "default_3")) return false;
            // The published three rune trees each require the contiguous sequence 58101..58107.
            for(int i=1;i<=tier;i++)
                if(!valorPassPurchases.Any(p=>p!=null && p.donateId==58100+i &&
                    p.lastPurchasedAt>season.start_at && p.lastPurchasedAt<=now)) return false;
            return true;
        }
    }

    public sealed partial class CampaignProgress
    {
        public HeroRuneStack[] LooseRunes()
        {
            Profile=store.Load();
            if(Profile.heroRunes==null) return Array.Empty<HeroRuneStack>();
            return Profile.heroRunes.Where(r=>r!=null && r.Valid).GroupBy(r=>(r.group,r.quality,r.level))
                .Select(g=>new HeroRuneStack{group=g.Key.group,quality=g.Key.quality,level=g.Key.level,count=g.Sum(r=>r.count)})
                .OrderByDescending(r=>r.quality).ThenBy(r=>r.group).ThenByDescending(r=>r.level).ToArray();
        }

        public void DissolveLooseRunes(HeroRuneStack shown,long quantity,long revision)
        {
            Profile=store.Change(p=>
            {
                if(shown==null || !shown.Valid || shown.level!=1 || quantity<1 || quantity>shown.count || Pending(p))
                    throw new InvalidOperationException("Распыление недоступно.");
                if(p.runeBagRevision!=revision || p.LooseRuneCount(shown.group,shown.quality,shown.level)!=shown.count)
                    throw new InvalidOperationException("Количество рун изменилось. Откройте распыление ещё раз.");
                // A level-one rune has no invested sparks and always returns exactly one matching spark.
                p.AddItem(shown.SparkId,quantity);
                long remaining=quantity;
                foreach(var r in p.heroRunes.Where(r=>r!=null && r.Valid && r.Matches(shown.group,shown.quality,shown.level)))
                {
                    long spend=Math.Min(remaining,r.count);
                    r.count-=spend;
                    remaining-=spend;
                    if(remaining==0) break;
                }
                p.heroRunes.RemoveAll(r=>r!=null && r.count==0 && r.Matches(shown.group,shown.quality,shown.level));
                p.runeBagRevision=checked(p.runeBagRevision+1);
            });
        }

        public static string ValorRuneCondition(PlayerJourney p,ValorSeason season,ValorPrize node,long now)
        {
            var journal=p.valorJourney;
            if(season==null || !season.IsOpen(p.teamLevel,now) || journal?.season!=season.id ||
                node?.type!=43 || !node.choose) return "Событие завершено";
            if(journal.collected.Contains(node.num)) return "Получено";
            if(node.pass_lock && !p.HasSeasonRunePass(season,node.level,now)) return "Требуется пропуск";
            if(node.prev_rewards.Length>0 && !node.prev_rewards.Any(journal.collected.Contains)) return "Откройте предыдущую награду";
            if(journal.points<node.points) return "Недостаточно очков доблести";
            return Pending(p) ? "Сначала завершите бой" : null;
        }

        public bool ClaimValorRunes(int seasonId,int number,int[] selected,long now)
        {
            bool granted=false;
            Profile=store.Change(p=>
            {
                var catalog=CityEventCatalog.Load();
                var season=catalog.Season(p.teamLevel,now);
                if(season?.id!=seasonId) return;
                var node=catalog.Prizes(season).FirstOrDefault(r=>r.num==number);
                if(ValorRuneCondition(p,season,node,now)!=null || selected==null || selected.Length!=node.amount ||
                    selected.Distinct().Count()!=node.amount || selected.Any(group=>group<1 || group>7) ||
                    !int.TryParse(node.tag,out int quality) || quality<1 || quality>8) return;
                foreach(int family in selected) p.AddLooseRune(family,quality,1,1);
                p.valorJourney.points-=node.points;
                p.valorJourney.collected.Add(number);
                granted=true;
            });
            return granted;
        }
    }
}
