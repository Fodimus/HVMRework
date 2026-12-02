using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Arena.Training;
using BattleArena.CityEvents;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool portOnline,portBusy,netPortMap,editingPortTeam,portResultRejected;
        int netPortPoint;
        string portNotice="";
        NetworkPortStatus netPortState;
        NetworkPortDefense netPortCandidate;
        readonly List<NetworkPortOrder> portOrders=new List<NetworkPortOrder>();
        void QueueLocalDuelUltimate(int unit)
        {
            int tick=checked((int)battle.CurrentTick+1);
            if(battle.QueueArenaUltimate(tick,0,unit) && progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork)
                portOrders.Add(new NetworkPortOrder{tick=tick,unit=unit});
        }

        void OpenPortNetwork()
        {
            portOnline=true;netPortMap=false;netPortPoint=0;netPortCandidate=null;portNotice="";
            current=Screen.Spaceport;PaintNetworkPort();
            if(OnlineClient.HasIdentity) PortRequest(RefreshNetworkPort);
        }
        async void PortRequest(Func<Task> task)
        {
            if(portBusy)return;
            portBusy=true;PaintNetworkPort();
            try {await task();}
            catch(GuildServiceFailure e) when(e.Code=="port_replay_mismatch")
            {
                portResultRejected=true;
                portNotice=e.Message+" Вы можете завершить попытку как поражение.";
            }
            catch(Exception e){portNotice="Служба космопорта: "+e.Message;}
            finally {portBusy=false;if(this && portOnline && current==Screen.Spaceport)PaintNetworkPort();}
        }
        async Task RefreshNetworkPort()
        {
            var previous=progress.Profile.portNetwork;
            var completedTicket=previous?.outcome>0?previous.ticket:null;
            var live=await OnlineClient.PortState();
            progress.ApplyPortReceipts(live.receipts);
            var pending=progress.Profile.portNetwork;
            if(pending?.outcome>0 && !string.IsNullOrEmpty(pending.ticket?.id))
            {
                var receipt=await OnlineClient.FinishPort(pending.ticket.id,pending.outcome==1,pending.moves??Array.Empty<NetworkPortOrder>());
                progress.ApplyPortReceipts(new[]{receipt});
                portNotice=PortReceiptText(receipt);
                live=await OnlineClient.PortState();
            }
            portResultRejected=false;
            netPortState=live;
            if(!string.IsNullOrEmpty(live.pending?.id)) progress.RememberPortTicket(live.pending);
            var settled=completedTicket==null?null:live.receipts?.FirstOrDefault(r=>r.id==completedTicket.id);
            if(settled!=null && current==Screen.Spaceport && portOnline) ShowNetworkPortResult(completedTicket,settled);
        }

        async Task ForfeitRejectedPort()
        {
            var ticket=progress.Profile.portNetwork?.ticket;
            var id=ticket?.id;
            if(!portResultRejected || string.IsNullOrEmpty(id))return;
            var live=await OnlineClient.PortState();
            var receipt=live.receipts?.FirstOrDefault(r=>r.id==id)??await OnlineClient.FinishPort(id,false,Array.Empty<NetworkPortOrder>());
            progress.ApplyPortReceipts(new[]{receipt});portNotice=PortReceiptText(receipt);
            await RefreshNetworkPort();
            ShowNetworkPortResult(ticket,receipt);
        }

        void ShowNetworkPortResult(NetworkPortTicket ticket,NetworkPortReceipt receipt)
        {
            var allies=ticket.attacker.player.heroes.Select(h=>ArenaCard(h.unitId,h.level)).ToArray();
            var defender=ticket.defender.player;
            var enemies=defender.heroes.Select(h=>ArenaCard(h.unitId,h.level)).ToArray();
            current=Screen.SpaceportResult;
            view.SpaceportView.ShowPortBattleResult(receipt.victory,false,receipt.stars,"Сетевая экспедиция · сектор "+receipt.sector,
                PortReceiptText(receipt),allies,defender.displayName,enemies,ReturnFromPortResult);
        }

        static string PortReceiptText(NetworkPortReceipt receipt)
        {
            if(!receipt.victory)return "Сектор можно атаковать снова.";
            string reward="Опыт команды: +"+receipt.experience+".";
            if(receipt.gold>0) reward+=" Золото: +"+receipt.gold.ToString("N0")+".";
            if(!string.IsNullOrEmpty(receipt.chestType)) reward+="\n"+global::BattleArena.Presentation.SpaceportView.PortChest(receipt.chestType)+" закреплён за сектором.";
            if(!string.IsNullOrEmpty(receipt.finalChestType)) reward+="\nЗа экспедицию: "+global::BattleArena.Presentation.SpaceportView.PortChest(receipt.finalChestType)+".";
            return reward;
        }
        NetworkPortPublish PortParty()
        {
            var p=progress.Profile;
            if(p.team?.Length<1)throw new InvalidOperationException("Выберите отряд.");
            return new NetworkPortPublish{teamLevel=p.teamLevel,power=progress.PortSquadPower(p.team),squad=new NetworkArenaSquad{
                heroes=Snapshot(p.team),rulesVersion=BattleSession.CurrentRulesVersion,
                companion=NetworkArenaCompanion.FromLoadout(p.SelectedCampaignPet())}};
        }
        void PaintNetworkPort()
        {
            if(!portOnline || current!=Screen.Spaceport)return;
            var run=netPortState?.run;
            bool inFlight=run!=null && run.flight>0;
            if(netPortMap && inFlight)
            {
                var flight=CityEventCatalog.Load().flights.Single(f=>f.id==run.flight);
                var map=new SpaceportTerritories(flight.map_size,flight.opponents.Length,run.seed,run.cleared);
                var entry=netPortCandidate?.player;
                var cards=entry?.heroes?.Select(h=>ArenaCard(h.unitId,h.level)).ToArray();
                var clone=netPortCandidate?.cloneSource;
                string source=string.IsNullOrEmpty(clone?.sourceGuestId)?null:
                    $"Копия состава · мощность {netPortCandidate.power}\nЗдоровье {clone.hpMod}% · физический урон {clone.pdMod}%";
                view.SpaceportView.ShowSpaceportMap(flight,run.offset,map,0,netPortPoint,entry?.displayName,
                    cards?.FirstOrDefault()?.Portrait,cards,()=>{netPortMap=false;netPortPoint=0;PaintNetworkPort();},
                    InspectNetworkSector,()=>{netPortMap=false;netPortPoint=0;PaintNetworkPort();},
                    ()=>PortRequest(()=>StartNetworkSector(netPortPoint)),true,portBusy?"Поиск отряда…":portNotice,source);
                return;
            }
            string status=portBusy?"Подключение…":portNotice;
            var pending=progress.Profile.portNetwork;
            bool inBattle=progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork;
            if(string.IsNullOrEmpty(status)) status=!OnlineClient.HasIdentity?"Для публикации защитников нужен профиль службы игры.":
                inBattle?"Сохранена незавершённая попытка.":inFlight?"Сетевая экспедиция "+run.flight+". Пройдено секторов: "+run.cleared.Length+".":
                "Опубликуйте свой отряд и начните экспедицию. Секторы защищают отряды других игроков.";
            bool complete=inFlight && run.cleared.Length==CityEventCatalog.Load().flights.Single(f=>f.id==run.flight).opponents.Length;
            int max=CityEventCatalog.Load().flights.Last().id;
            string action=inBattle?(pending?.outcome>0?"Отправить результат":"Продолжить бой"):
                complete && run.flight<max?"Следующая экспедиция":inFlight?"Карта экспедиции":"Начать экспедицию";
            view.NetworkSpaceportView.ShowPortLobby(OnlineClient.HasIdentity,portBusy,status,action,
                ()=>{if(!portBusy && !inBattle){portOnline=false;DrawSpaceport();}},
                name=>PortRequest(async()=>{await OnlineClient.Register(name);await RefreshNetworkPort();}),
                ()=>PortRequest(async()=>
                {
                    if(inBattle) {await RefreshNetworkPort();if(progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork)ResumeNetworkPort();return;}
                    await OnlineClient.PublishPortDefense(PortParty());
                    await RefreshNetworkPort();
                    var cur=netPortState.run;
                    int id=cur?.flight??0;
                    if(id==0 || (complete && id<max)) await OnlineClient.StartPort(id+1);
                    await RefreshNetworkPort();netPortMap=true;netPortPoint=0;portNotice="";
                }),()=>PortRequest(RefreshNetworkPort),()=>{if(!inBattle){editingPortTeam=true;portRole=0;DrawPortSquad();}},
                inBattle,portResultRejected?()=>PortRequest(ForfeitRejectedPort):(Action)null);
        }
        void InspectNetworkSector(int sector)
        {
            if(portBusy)return;
            netPortPoint=sector;netPortCandidate=null;portNotice="";
            if(sector==0){PaintNetworkPort();return;}
            var run=netPortState.run;var f=CityEventCatalog.Load().flights.Single(v=>v.id==run.flight);
            var map=new SpaceportTerritories(f.map_size,f.opponents.Length,run.seed,run.cleared);
            if(map.Cleared[sector] || !map.Reachable[sector]){PaintNetworkPort();return;}
            PortRequest(async()=>
            {
                var result=await OnlineClient.FindPortDefense(sector);
                if(result.status=="found") netPortCandidate=result.defender;
                else portNotice=result.status=="clone_source_unavailable"?
                    $"Клон отряда. Пока нет опубликованного состава мощностью {result.minimumPower}–{result.maximumPower}.":
                    "В этом диапазоне мощности пока нет защитников.";
            });
        }
        async Task StartNetworkSector(int sector)
        {
            var ticket=await OnlineClient.BeginPort(sector,progress.PreparePortRequest(netPortState.run.flight,sector));
            progress.RememberPortTicket(ticket);ResumeNetworkPort();
        }
        void ResumeNetworkPort()
        {
            var journal=progress.Profile.portNetwork;var ticket=journal.ticket;
            portOnline=true;netPortMap=false;netPortPoint=0;
            if(journal.outcome>0){current=Screen.Spaceport;PaintNetworkPort();if(!portBusy)PortRequest(RefreshNetworkPort);return;}
            var enemy=ticket.defender.player;
            portOrders.Clear();
            trainingOpponent=new ArenaTrainingOpponent{Id=ticket.sector,Name=enemy.displayName,AvatarKey="",TeamLevel=ticket.defender.teamLevel};
            var camp=ArenaTrainingCatalog.Load();
            var us=ticket.attacker.player.ToParty();var them=enemy.ToParty();them.IsBot=true;
            battle=BattleSession.CreateArena(fighters,us,them,(uint)ticket.seed,camp.TimeoutSeconds,camp.LeagueHpMultiplier,
                Math.Min(ticket.attacker.player.rulesVersion,enemy.rulesVersion));
            battle.EventRaised+=OnBattleEvent;attemptToken=ticket.id;arenaSeat=0;surrenderAsked=false;message="";
            current=Screen.ArenaTraining;DrawArenaBattle();
        }
        void FinishNetworkPort(bool won)
        {
            progress.RecordPortOutcome(attemptToken,won,portOrders.ToArray());battle.EventRaised-=OnBattleEvent;
            current=Screen.Spaceport;netPortMap=false;netPortPoint=0;portNotice="";
            PortRequest(RefreshNetworkPort);
        }
        void CloseNetworkSquad()
        {
            editingPortTeam=false;current=Screen.Spaceport;portNotice="";PaintNetworkPort();
        }
    }
}
