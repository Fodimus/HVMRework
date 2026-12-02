using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using BattleArena.Combat;
using BattleArena.Campaign;
namespace BattleArena.Progression
{
    [Serializable] public sealed class PortNetworkJournal
    {
        public NetworkPortTicket ticket;
        public string request;
        public int requestFlight,requestSector;
        public int outcome;
        public NetworkPortOrder[] moves;
        public List<NetworkPortReceipt> receipts=new List<NetworkPortReceipt>();
    }
    internal sealed class SpaceportNetworkProgressComponent
    {

        readonly PlayerJourney core;
        internal SpaceportNetworkProgressComponent(PlayerJourney core) => this.core = core;
    }
    internal sealed class SpaceportNetworkProgress
    {

        readonly CampaignProgress core;
        internal SpaceportNetworkProgress(CampaignProgress core) => this.core = core;
        public int PortSquadPower(int[] team) => Math.Max(0,(int)Math.Floor((team??Array.Empty<int>())
            .Sum(id=>PortHeroPower(core.Profile,core.Profile.Hero(id)))));
        internal static double PortHeroPower(PlayerJourney p,HeroProgress hero) =>
            hero==null?0:SpaceportSquadRating.Member(FighterCatalog.Load(),
                NetworkArenaHero.FromProfile(hero,p.PlayerJourneyPetProgress.BattlePetBond(hero.unitId)).ToMember(),BattleSession.CurrentRulesVersion);
        public string PreparePortRequest(int flight,int sector)
        {
            core.Profile=core.store.Change(p=>
            {
                var journal=p.portNetwork??=new PortNetworkJournal();
                if(!string.IsNullOrEmpty(journal.request) && journal.requestFlight==flight && journal.requestSector==sector)return;
                if(CampaignProgress.Pending(p))throw new InvalidOperationException("Сначала завершите начатый бой.");
                journal.request=Guid.NewGuid().ToString("N");journal.requestFlight=flight;journal.requestSector=sector;
            });
            return core.Profile.portNetwork.request;
        }
        public void RememberPortTicket(NetworkPortTicket ticket)
        {
            if(!Guid.TryParseExact(ticket?.id,"N",out _)) throw new InvalidOperationException("Некорректная попытка.");
            core.Profile=core.store.Change(p=>
            {
                if(CampaignProgress.Pending(p) && (p.attempt.Kind!=StageAttemptKind.SpaceportNetwork || p.attempt.token!=ticket.id))
                    throw new InvalidOperationException("Уже начат другой бой.");
                var journal=p.portNetwork??=new PortNetworkJournal();
                if(journal.receipts?.Any(r=>r.id==ticket.id)==true) throw new InvalidOperationException("Бой уже завершён.");
                if(journal.ticket?.id==ticket.id && CampaignProgress.Pending(p)) return;
                journal.ticket=ticket;journal.outcome=0;
                p.attempt=new StageAttempt{kind=StageAttemptKind.SpaceportNetwork,token=ticket.id,portFlight=ticket.flight,portSector=ticket.sector,
                    team=ticket.attacker.player.heroes.Select(h=>h.unitId).ToArray()};
            });
        }
        public void RecordPortOutcome(string id,bool won,NetworkPortOrder[] moves)
        {
            core.Profile=core.store.Change(p=>
            {
                if(p.attempt?.Kind!=StageAttemptKind.SpaceportNetwork || p.attempt.token!=id) throw new InvalidOperationException("Бой не найден.");
                int outcome=won?1:2;
                if(p.portNetwork.outcome!=0 && p.portNetwork.outcome!=outcome) throw new InvalidOperationException("Результат уже записан.");
                p.portNetwork.outcome=outcome;p.portNetwork.moves=moves;
            });
        }
        public void ApplyPortReceipts(NetworkPortReceipt[] receipts)
        {
            if(receipts==null || receipts.Length==0) return;
            core.Profile=core.store.Change(p=>
            {
                var journal=p.portNetwork??=new PortNetworkJournal();
                journal.receipts??=new List<NetworkPortReceipt>();
                foreach(var r in receipts)
                {
                    if(!Guid.TryParseExact(r?.id,"N",out _) || r.experience<0 || r.gold<0) throw new InvalidOperationException("Некорректная квитанция.");
                    if(journal.receipts.Any(old=>old.id==r.id)) continue;
                    if(r.experience>0) core.GrantTeamExperience(p,r.experience);
                    p.coins=checked(p.coins+r.gold);
                    journal.receipts.Add(r);
                    if(p.attempt?.Kind==StageAttemptKind.SpaceportNetwork && p.attempt.token==r.id)
                    {p.attempt=null;journal.ticket=null;journal.outcome=0;journal.moves=null;}
                    if(journal.request==r.id) journal.request=null;
                }
            });
        }
    }
}
