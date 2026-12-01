using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Arena.Training;
using BattleArena.CityEvents;

namespace BattleArena.Progression
{
    [Serializable] public sealed class SpaceportPracticeReceipt
    {
        public string token;
        public int flight, sector, experience, bonusGold, stars;
        public bool victory;
    }

    public sealed partial class PlayerJourney
    {
        public List<int> spaceportPracticeWins;
        public SpaceportPracticeReceipt lastSpaceportPractice;
    }

    public sealed partial class CampaignProgress
    {
        public static ArenaTrainingOpponent PortPracticeOpponent(int sector)
        {
            var opponents=ArenaTrainingCatalog.Load().Opponents;
            return opponents[(sector-1)%opponents.Count];
        }

        public StageAttempt EnterPortPractice(int sector)
        {
            var rules=CityEventCatalog.Load();
            Profile=store.Change(p=>
            {
                if(Pending(p))
                {
                    var active=p.attempt;
                    if(active.Kind==StageAttemptKind.SpaceportPractice && active.portFlight==p.spaceportExpedition && active.portSector==sector) return;
                    throw new InvalidOperationException("Сначала завершите начатый бой.");
                }
                var flight=rules.flights.FirstOrDefault(f=>f.id==p.spaceportExpedition);
                if(p.teamLevel<rules.spaceportLevel || flight==null || sector<1 || sector>flight.opponents.Length)
                    throw new InvalidOperationException("Сектор недоступен.");
                var map=new SpaceportTerritories(flight.map_size,flight.opponents.Length,p.spaceportSeed,p.spaceportPracticeWins);
                if(map.Cleared[sector] || !map.Reachable[sector]) throw new InvalidOperationException("Сектор недоступен.");
                if(p.team==null || p.team.Length<1 || p.team.Length>5 || p.team.Distinct().Count()!=p.team.Length ||
                    p.team.Any(id=>p.Hero(id)==null)) throw new InvalidOperationException("Выберите отряд.");
                p.attempt=new StageAttempt {kind=StageAttemptKind.SpaceportPractice,token=Guid.NewGuid().ToString("N"),
                    team=(int[])p.team.Clone(),portFlight=flight.id,portSector=sector,portOpponent=PortPracticeOpponent(sector).Id};
            });
            return Profile.attempt;
        }

        public SpaceportPracticeReceipt FinishPortPractice(string token,bool won,int fallenHeroes)
        {
            if(string.IsNullOrEmpty(token)) throw new ArgumentException(nameof(token));
            var rules=CityEventCatalog.Load();
            Profile=store.Change(p=>
            {
                if(p.lastSpaceportPractice?.token==token) return;
                var attempt=p.attempt;
                if(attempt?.Kind!=StageAttemptKind.SpaceportPractice || attempt.token!=token || attempt.portFlight!=p.spaceportExpedition)
                    throw new InvalidOperationException("Тренировка уже завершена.");
                var flight=rules.flights.Single(f=>f.id==attempt.portFlight);
                var receipt=new SpaceportPracticeReceipt {token=token,flight=flight.id,sector=attempt.portSector,victory=won};
                if(won)
                {
                    p.spaceportPracticeWins ??=new List<int>();
                    if(p.spaceportPracticeWins.Contains(receipt.sector)) throw new InvalidOperationException("Сектор уже пройден.");
                    p.spaceportPracticeWins.Add(receipt.sector);
                    receipt.stars=Math.Clamp(3-fallenHeroes,1,3);
                    receipt.experience=rules.spaceportPracticeXp[flight.spaceport_complexity-1];
                    GrantTeamExperience(p,receipt.experience);
                    if(p.spaceportPracticeWins.Count==flight.opponents.Length)
                    {
                        receipt.bonusGold=flight.bonus_gold;
                        p.coins=checked(p.coins+receipt.bonusGold);
                        p.spaceportMaxLevel=Math.Min(flight.id+1,rules.flights.Last().id);
                    }
                }
                p.lastSpaceportPractice=receipt;
                p.attempt=null;
            });
            return Profile.lastSpaceportPractice;
        }
    }
}
