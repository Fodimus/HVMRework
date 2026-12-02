using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Pets;
namespace BattleArena.Progression
{
    internal sealed class AssignmentsProgress
    {

        readonly CampaignProgress core;
        internal AssignmentsProgress(CampaignProgress core) => this.core = core;
        internal         static long AssignmentDay(long now,AssignmentsCatalog rules) => (now-rules.ResetSeconds)/86400;
        internal long AssignmentNow(PlayerJourney p) => Math.Max(PetAssignmentClock.At(core.UnixNow),p.petAssignments?.observedAt ?? 0);

        // The source requires a minimum rating for each hero. The port derives its rating from the same stats as the hero sheet.
        internal 
        // The source requires a minimum rating for each hero. The port derives its rating from the same stats as the hero sheet.
        static int AssignmentHeroPower(PlayerJourney player, HeroProgress hero)
        {
            if (hero==null) return 0;
            if (CampaignProgress.assignmentFighters==null) CampaignProgress.assignmentFighters=FighterCatalog.Load();
            if (!CampaignProgress.assignmentFighters.TryGetFighter(hero.unitId,out var def) || def.UnitType!=1) return 0;
            var stats=new BattleFighter(CampaignProgress.assignmentFighters,def,1,hero.level,hero.stars,false,false,0,1,1,
                hero.equipment,default(CampaignRankStats),_=>false,hero.rank,(_,skill)=>hero.SkillLevelOverride(skill),
                petBond:player.PlayerJourneyPetProgress.BattlePetBond(hero.unitId));
            return Math.Max(1,(int)Math.Round(stats.MaxHealth/18f+
                Math.Max(stats.GetAttribute("PHYSICAL_DAMAGE"),stats.GetAttribute("MAGIC_STRENGTH"))+
                stats.GetAttribute("PHYSICAL_ARMOR")+stats.GetAttribute("MAGIC_RESISTANCE")));
        }

        public int PetAssignmentPower(int[] ids) =>
            ids==null || ids.Length==0 ? 0 : ids.Min(id=>AssignmentHeroPower(core.Profile,core.Profile.Hero(id)));

        internal 
        static bool AssignmentHeroBusy(PlayerJourney p,int id,long now) =>
            p.petAssignments?.tickets?.Any(t=>t.endsAt>now && t.heroes!=null && Array.IndexOf(t.heroes,id)>=0)==true;

        public bool PetAssignmentHeroBusy(int id) => AssignmentHeroBusy(core.Profile,id,AssignmentNow(core.Profile));

        internal 
        static string AssignmentStatus(PetAssignmentTicket t,long now)
        {
            if (t.claimed) return "claimed";
            if (t.endsAt>0) return now<t.endsAt ? "running" : "ready";
            return now<t.expiresAt ? "open" : "expired";
        }

        internal 
        static int AssignmentRandom(int seed,long day,int index,int salt,int limit)
        {
            unchecked
            {
                uint x=(uint)seed ^ ((uint)day*2654435761u) ^ ((uint)index*2246822519u) ^ (uint)salt;
                x ^= x>>16; x*=2246822519u; x ^= x>>13; x*=3266489917u; x ^= x>>16;
                return (int)(x%(uint)limit);
            }
        }

        internal 
        static void AddDailyAssignments(PlayerJourney p,AssignmentsCatalog rules,long now)
        {
            var ledger=p.petAssignments;
            if (ledger.issued>=rules.Limit) return;
            var occupied=new HashSet<int>(ledger.tickets.Select(t=>t.place));
            var places=rules.Places.Where(v=>!occupied.Contains(v)).ToList();
            if (places.Count==0) return;
            var powers=p.heroes.Select(h=>AssignmentHeroPower(p,h)).Where(v=>v>0).OrderByDescending(v=>v).Take(rules.Heroes).ToArray();
            int benchmark=powers.Length==0 ? 1 : powers[powers.Length-1];
            while (places.Count>0 && ledger.issued<rules.Limit)
            {
                int index=ledger.issued++;
                int offset=index;
                var difficulty=rules.Difficulties[0];
                foreach (var candidate in rules.Difficulties)
                {
                    difficulty=candidate;
                    if (offset<candidate.Count) break;
                    offset-=candidate.Count;
                }
                int picked=AssignmentRandom(ledger.seed,ledger.day,index,1,places.Count);
                if (index==0 && ledger.firstDay==ledger.day && places.Contains(rules.FirstPlace))
                    picked=places.IndexOf(rules.FirstPlace);
                int place=places[picked];
                places.RemoveAt(picked);
                int percent=difficulty.PowerPercent+AssignmentRandom(ledger.seed,ledger.day,index,2,2*rules.PowerVariation+1)-rules.PowerVariation;
                ledger.tickets.Add(new PetAssignmentTicket {
                    id=ledger.day.ToString(System.Globalization.CultureInfo.InvariantCulture)+"/"+(index+1),
                    day=ledger.day,place=place,difficulty=difficulty.Id,
                    requiredPower=Math.Max(1,(int)Math.Ceiling(benchmark*percent/100.0)),
                    expiresAt=Math.Min(now+difficulty.Lifetime,(ledger.day+1)*86400+rules.ResetSeconds)
                });
            }
        }

        // Unity serializes a null inline class as an instance with zero fields. Early
        // saves could contain unstarted offers on that instance and no usable keys.
        internal 
        // Unity serializes a null inline class as an instance with zero fields. Early
        // saves could contain unstarted offers on that instance and no usable keys.
        static bool HasAssignmentJournal(PetAssignmentJournal ledger) =>
            ledger!=null && (ledger.initialized || ledger.firstDay!=0 || ledger.seed!=0 ||
                ledger.keys!=0 || ledger.nextKeyAt!=0 || ledger.tickets?.Any(t=>t.startedAt>0)==true);

        internal 
        static void PrepareAssignmentBoard(PlayerJourney p,AssignmentsCatalog rules,long now)
        {
            if (p.teamLevel<rules.RequiredLevel) return;
            p.PlayerJourneyPetProgress.EnsurePetSystem();
            long day=AssignmentDay(now,rules);
            var ledger=p.petAssignments;
            if (!HasAssignmentJournal(ledger))
                ledger=p.petAssignments=new PetAssignmentJournal {
                    initialized=true,day=day,firstDay=day,seed=BitConverter.ToInt32(Guid.NewGuid().ToByteArray(),0),keys=rules.MaxKeys
                };
            ledger.initialized=true;
            ledger.tickets ??= new List<PetAssignmentTicket>();
            ledger.observedAt=Math.Max(ledger.observedAt,now);
            if (day>ledger.day)
            {
                ledger.day=day;
                ledger.issued=0;
            }
            ledger.tickets.RemoveAll(t=>t.day<ledger.day && (t.endsAt==0 || t.claimed));
            if (ledger.keys<rules.MaxKeys && ledger.nextKeyAt>0 && now>=ledger.nextKeyAt)
            {
                long due=1+(now-ledger.nextKeyAt)/rules.Regeneration;
                int added=(int)Math.Min(due,rules.MaxKeys-ledger.keys);
                ledger.keys+=added;
                ledger.nextKeyAt=ledger.keys==rules.MaxKeys ? 0 : ledger.nextKeyAt+(long)added*rules.Regeneration;
            }
            AddDailyAssignments(p,rules,now);
        }

        internal 
        static PetAssignmentOffer AssignmentView(PetAssignmentTicket ticket,AssignmentsCatalog rules,long now)
        {
            var d=rules.Difficulties[ticket.difficulty-1];
            return new PetAssignmentOffer {Id=ticket.id,Name=d.Name,Status=AssignmentStatus(ticket,now),Place=ticket.place,
                Difficulty=d.Id,DurationSeconds=d.Duration,RequiredPower=ticket.requiredPower,RequiredHeroes=rules.Heroes,
                Scrolls=d.Scrolls,Stones=d.StoneChance==100?1:0,EndsAt=ticket.endsAt,ExpiresAt=ticket.expiresAt,
                HeroIds=ticket.heroes==null?Array.Empty<int>():(int[])ticket.heroes.Clone()};
        }

        public PetAssignmentBoard GetPetAssignmentBoard()
        {
            var rules=AssignmentsCatalog.Load();
            core.Profile=core.store.Load();
            long now=AssignmentNow(core.Profile);
            var ledger=core.Profile.petAssignments;
            bool unlocked=core.Profile.teamLevel>=rules.RequiredLevel;
            if (unlocked && (!HasAssignmentJournal(ledger) || AssignmentDay(now,rules)>ledger.day ||
                (ledger.nextKeyAt>0 && ledger.nextKeyAt<=now)))
            {
                core.Profile=core.store.Change(p=>PrepareAssignmentBoard(p,rules,AssignmentNow(p)));
                ledger=core.Profile.petAssignments;
                now=AssignmentNow(core.Profile);
            }
            return new PetAssignmentBoard {Unlocked=unlocked,Now=now,ResetsAt=(AssignmentDay(now,rules)+1)*86400+rules.ResetSeconds,
                Keys=unlocked?ledger.keys:0,MaxKeys=rules.MaxKeys,StartCost=rules.Cost,NextKeyAt=unlocked?ledger.nextKeyAt:0,
                Offers=unlocked?ledger.tickets.Select(t=>AssignmentView(t,rules,now)).ToArray():Array.Empty<PetAssignmentOffer>()};
        }

        internal 
        static string AssignmentRequirement(PlayerJourney p,AssignmentsCatalog rules,PetAssignmentTicket ticket,int[] heroes,long now)
        {
            if (p.teamLevel<rules.RequiredLevel) return $"Требуется уровень команды {rules.RequiredLevel}.";
            if (ticket==null || AssignmentStatus(ticket,now)!="open") return "Поручение недоступно.";
            if (p.petAssignments.keys<rules.Cost) return "Недостаточно ключей поручений.";
            if (heroes==null || heroes.Length!=rules.Heroes || heroes.Distinct().Count()!=heroes.Length)
                return $"Выберите разных героев: {rules.Heroes}.";
            foreach (int id in heroes)
            {
                var hero=p.Hero(id);
                if (hero==null) return "Герой ещё не открыт.";
                if (AssignmentHeroBusy(p,id,now)) return "Герой уже выполняет другое поручение.";
                if (AssignmentHeroPower(p,hero)<ticket.requiredPower) return $"Каждому герою требуется мощь {ticket.requiredPower}.";
            }
            return "";
        }

        public string PetAssignmentRequirement(string offerId,int[] heroIds)
        {
            var t=core.Profile.petAssignments?.tickets?.Find(o=>o.id==offerId);
            return AssignmentRequirement(core.Profile,AssignmentsCatalog.Load(),t,heroIds,AssignmentNow(core.Profile));
        }

        public bool TryStartPetAssignment(string offerId,int[] heroIds)
        {
            var rules=AssignmentsCatalog.Load();
            bool started=false;
            core.Profile=core.store.Change(p=>{
                long now=AssignmentNow(p);
                PrepareAssignmentBoard(p,rules,now);
                var ledger=p.petAssignments;
                var t=ledger?.tickets.Find(o=>o.id==offerId);
                if (AssignmentRequirement(p,rules,t,heroIds,now).Length!=0) return;
                if (ledger.keys==rules.MaxKeys) ledger.nextKeyAt=now+rules.Regeneration;
                ledger.keys-=rules.Cost;
                t.startedAt=now; t.endsAt=now+rules.Difficulties[t.difficulty-1].Duration;
                t.heroes=(int[])heroIds.Clone();
                started=true;
            });
            return started;
        }

        public bool TryClaimPetAssignment(string offerId,out PetAssignmentReceipt receipt)
        {
            var rules=AssignmentsCatalog.Load();
            PetAssignmentReceipt result=null;
            core.Profile=core.store.Change(p=>{
                long now=AssignmentNow(p);
                PrepareAssignmentBoard(p,rules,now);
                var t=p.petAssignments?.tickets.Find(o=>o.id==offerId);
                if (t==null || AssignmentStatus(t,now)!="ready") return;
                var d=rules.Difficulties[t.difficulty-1];
                int stones=d.StoneChance==100 ? 1 : 0;
                p.PlayerJourneyPetProgress.AddPetResources(stones,d.Scrolls);
                t.claimed=true;
                result=new PetAssignmentReceipt {Id=t.id,Scrolls=d.Scrolls,Stones=stones};
                // A prior day's unclaimed ticket may have occupied the last available place.
                PrepareAssignmentBoard(p,rules,now);
            });
            receipt=result;
            return result!=null;
        }
    }
}
