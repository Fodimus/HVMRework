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
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignNetworkSpaceport
    {

        readonly CampaignGame core;
        internal CampaignNetworkSpaceport(CampaignGame core) => this.core = core;
        internal bool portOnline,portBusy,netPortMap,editingPortTeam,portResultRejected;
        internal int netPortPoint;
        internal string portNotice="";
        internal NetworkPortStatus netPortState;
        internal NetworkPortDefense netPortCandidate;
        internal         readonly List<NetworkPortOrder> portOrders=new List<NetworkPortOrder>();
        internal void QueueLocalDuelUltimate(int unit)
        {
            int tick=checked((int)core.battle.ArenaBattle.CurrentTick+1);
            if(core.battle.ArenaBattle.QueueArenaUltimate(tick,0,unit) && core.progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork)
                portOrders.Add(new NetworkPortOrder{tick=tick,unit=unit});
        }

        internal void OpenPortNetwork()
        {
            portOnline=true;netPortMap=false;netPortPoint=0;netPortCandidate=null;portNotice="";
            core.current=CampaignGameScreen.Spaceport;PaintNetworkPort();
            if(core.CampaignArena.OnlineClient.HasIdentity) PortRequest(RefreshNetworkPort).Forget();
        }
        internal         async UniTaskVoid PortRequest(Func<Task> task)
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
            finally {portBusy=false;if(core && portOnline && core.current==CampaignGameScreen.Spaceport)PaintNetworkPort();}
        }
        internal         async Task RefreshNetworkPort()
        {
            var previous=core.progress.Profile.portNetwork;
            var completedTicket=previous?.outcome>0?previous.ticket:null;
            var live=await core.CampaignArena.OnlineClient.SpaceportNetworkClient.PortState();
            core.progress.SpaceportNetworkProgress.ApplyPortReceipts(live.receipts);
            var pending=core.progress.Profile.portNetwork;
            if(pending?.outcome>0 && !string.IsNullOrEmpty(pending.ticket?.id))
            {
                var receipt=await core.CampaignArena.OnlineClient.SpaceportNetworkClient.FinishPort(pending.ticket.id,pending.outcome==1,pending.moves??Array.Empty<NetworkPortOrder>());
                core.progress.SpaceportNetworkProgress.ApplyPortReceipts(new[]{receipt});
                portNotice=PortReceiptText(receipt);
                live=await core.CampaignArena.OnlineClient.SpaceportNetworkClient.PortState();
            }
            portResultRejected=false;
            netPortState=live;
            if(!string.IsNullOrEmpty(live.pending?.id)) core.progress.SpaceportNetworkProgress.RememberPortTicket(live.pending);
            var settled=completedTicket==null?null:live.receipts?.FirstOrDefault(r=>r.id==completedTicket.id);
            if(settled!=null && core.current==CampaignGameScreen.Spaceport && portOnline) ShowNetworkPortResult(completedTicket,settled);
        }

        internal 
        async Task ForfeitRejectedPort()
        {
            var ticket=core.progress.Profile.portNetwork?.ticket;
            var id=ticket?.id;
            if(!portResultRejected || string.IsNullOrEmpty(id))return;
            var live=await core.CampaignArena.OnlineClient.SpaceportNetworkClient.PortState();
            var receipt=live.receipts?.FirstOrDefault(r=>r.id==id)??await core.CampaignArena.OnlineClient.SpaceportNetworkClient.FinishPort(id,false,Array.Empty<NetworkPortOrder>());
            core.progress.SpaceportNetworkProgress.ApplyPortReceipts(new[]{receipt});portNotice=PortReceiptText(receipt);
            await RefreshNetworkPort();
            ShowNetworkPortResult(ticket,receipt);
        }

        internal void ShowNetworkPortResult(NetworkPortTicket ticket,NetworkPortReceipt receipt)
        {
            var allies=ticket.attacker.player.heroes.Select(h=>core.CampaignArena.ArenaCard(h.unitId,h.level)).ToArray();
            var defender=ticket.defender.player;
            var enemies=defender.heroes.Select(h=>core.CampaignArena.ArenaCard(h.unitId,h.level)).ToArray();
            core.current=CampaignGameScreen.SpaceportResult;
            core.view.SpaceportView.ShowPortBattleResult(receipt.victory,false,receipt.stars,"Сетевая экспедиция · сектор "+receipt.sector,
                PortReceiptText(receipt),allies,defender.displayName,enemies,core.CampaignEventNavigation.ReturnFromPortResult);
        }

        internal 
        static string PortReceiptText(NetworkPortReceipt receipt)
        {
            if(!receipt.victory)return "Сектор можно атаковать снова.";
            string reward="Опыт команды: +"+receipt.experience+".";
            if(receipt.gold>0) reward+=" Золото: +"+receipt.gold.ToString("N0")+".";
            if(!string.IsNullOrEmpty(receipt.chestType)) reward+="\n"+global::BattleArena.Presentation.SpaceportView.PortChest(receipt.chestType)+" закреплён за сектором.";
            if(!string.IsNullOrEmpty(receipt.finalChestType)) reward+="\nЗа экспедицию: "+global::BattleArena.Presentation.SpaceportView.PortChest(receipt.finalChestType)+".";
            return reward;
        }
        internal NetworkPortPublish PortParty()
        {
            var p=core.progress.Profile;
            if(p.team?.Length<1)throw new InvalidOperationException("Выберите отряд.");
            return new NetworkPortPublish{teamLevel=p.teamLevel,power=core.progress.SpaceportNetworkProgress.PortSquadPower(p.team),squad=new NetworkArenaSquad{
                heroes=core.CampaignArena.Snapshot(p.team),rulesVersion=BattleSession.CurrentRulesVersion,
                companion=NetworkArenaCompanion.FromLoadout(p.PlayerJourneyPetProgress.SelectedCampaignPet())}};
        }
        internal void PaintNetworkPort()
        {
            if(!portOnline || core.current!=CampaignGameScreen.Spaceport)return;
            var run=netPortState?.run;
            bool inFlight=run!=null && run.flight>0;
            if(netPortMap && inFlight)
            {
                var flight=CityEventCatalog.Load().flights.Single(f=>f.id==run.flight);
                var map=new SpaceportTerritories(flight.map_size,flight.opponents.Length,run.seed,run.cleared);
                var entry=netPortCandidate?.player;
                var cards=entry?.heroes?.Select(h=>core.CampaignArena.ArenaCard(h.unitId,h.level)).ToArray();
                var clone=netPortCandidate?.cloneSource;
                string source=string.IsNullOrEmpty(clone?.sourceGuestId)?null:
                    $"Копия состава · мощность {netPortCandidate.power}\nЗдоровье {clone.hpMod}% · физический урон {clone.pdMod}%";
                core.view.SpaceportView.ShowSpaceportMap(flight,run.offset,map,0,netPortPoint,entry?.displayName,
                    cards?.FirstOrDefault()?.Portrait,cards,()=>{netPortMap=false;netPortPoint=0;PaintNetworkPort();},
                    InspectNetworkSector,()=>{netPortMap=false;netPortPoint=0;PaintNetworkPort();},
                    ()=>PortRequest(()=>StartNetworkSector(netPortPoint)).Forget(),true,portBusy?"Поиск отряда…":portNotice,source);
                return;
            }
            string status=portBusy?"Подключение…":portNotice;
            var pending=core.progress.Profile.portNetwork;
            bool inBattle=core.progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork;
            if(string.IsNullOrEmpty(status)) status=!core.CampaignArena.OnlineClient.HasIdentity?"Для публикации защитников нужен профиль службы игры.":
                inBattle?"Сохранена незавершённая попытка.":inFlight?"Сетевая экспедиция "+run.flight+". Пройдено секторов: "+run.cleared.Length+".":
                "Опубликуйте свой отряд и начните экспедицию. Секторы защищают отряды других игроков.";
            bool complete=inFlight && run.cleared.Length==CityEventCatalog.Load().flights.Single(f=>f.id==run.flight).opponents.Length;
            int max=CityEventCatalog.Load().flights.Last().id;
            string action=inBattle?(pending?.outcome>0?"Отправить результат":"Продолжить бой"):
                complete && run.flight<max?"Следующая экспедиция":inFlight?"Карта экспедиции":"Начать экспедицию";
            core.view.NetworkSpaceportView.ShowPortLobby(core.CampaignArena.OnlineClient.HasIdentity,portBusy,status,action,
                ()=>{if(!portBusy && !inBattle){portOnline=false;core.CampaignEventNavigation.DrawSpaceport();}},
                name=>PortRequest(async()=>{await core.CampaignArena.OnlineClient.Register(name);await RefreshNetworkPort();}).Forget(),
                ()=>PortRequest(async()=>
                {
                    if(inBattle) {await RefreshNetworkPort();if(core.progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork)ResumeNetworkPort();return;}
                    await core.CampaignArena.OnlineClient.SpaceportNetworkClient.PublishPortDefense(PortParty());
                    await RefreshNetworkPort();
                    var cur=netPortState.run;
                    int id=cur?.flight??0;
                    if(id==0 || (complete && id<max)) await core.CampaignArena.OnlineClient.SpaceportNetworkClient.StartPort(id+1);
                    await RefreshNetworkPort();netPortMap=true;netPortPoint=0;portNotice="";
                }).Forget(),()=>PortRequest(RefreshNetworkPort).Forget(),()=>{if(!inBattle){editingPortTeam=true;core.CampaignEventNavigation.portRole=0;core.CampaignEventNavigation.DrawPortSquad();}},
                inBattle,portResultRejected?()=>PortRequest(ForfeitRejectedPort).Forget():(Action)null);
        }
        internal void InspectNetworkSector(int sector)
        {
            if(portBusy)return;
            netPortPoint=sector;netPortCandidate=null;portNotice="";
            if(sector==0){PaintNetworkPort();return;}
            var run=netPortState.run;var f=CityEventCatalog.Load().flights.Single(v=>v.id==run.flight);
            var map=new SpaceportTerritories(f.map_size,f.opponents.Length,run.seed,run.cleared);
            if(map.Cleared[sector] || !map.Reachable[sector]){PaintNetworkPort();return;}
            PortRequest(async()=>
            {
                var result=await core.CampaignArena.OnlineClient.SpaceportNetworkClient.FindPortDefense(sector);
                if(result.status=="found") netPortCandidate=result.defender;
                else portNotice=result.status=="clone_source_unavailable"?
                    $"Клон отряда. Пока нет опубликованного состава мощностью {result.minimumPower}–{result.maximumPower}.":
                    "В этом диапазоне мощности пока нет защитников.";
            }).Forget();
        }
        internal         async Task StartNetworkSector(int sector)
        {
            var ticket=await core.CampaignArena.OnlineClient.SpaceportNetworkClient.BeginPort(sector,core.progress.SpaceportNetworkProgress.PreparePortRequest(netPortState.run.flight,sector));
            core.progress.SpaceportNetworkProgress.RememberPortTicket(ticket);ResumeNetworkPort();
        }
        internal void ResumeNetworkPort()
        {
            var journal=core.progress.Profile.portNetwork;var ticket=journal.ticket;
            portOnline=true;netPortMap=false;netPortPoint=0;
            if(journal.outcome>0){core.current=CampaignGameScreen.Spaceport;PaintNetworkPort();if(!portBusy)PortRequest(RefreshNetworkPort).Forget();return;}
            var enemy=ticket.defender.player;
            portOrders.Clear();
            core.CampaignArena.trainingOpponent=new ArenaTrainingOpponent{Id=ticket.sector,Name=enemy.displayName,AvatarKey="",TeamLevel=ticket.defender.teamLevel};
            var camp=ArenaTrainingCatalog.Load();
            var us=ticket.attacker.player.ToParty();var them=enemy.ToParty();them.IsBot=true;
            core.battle=global::BattleArena.Combat.ArenaBattle.CreateArena(core.fighters,us,them,(uint)ticket.seed,camp.TimeoutSeconds,camp.LeagueHpMultiplier,
                Math.Min(ticket.attacker.player.rulesVersion,enemy.rulesVersion));
            core.battle.EventRaised+=core.OnBattleEvent;core.attemptToken=ticket.id;core.CampaignArena.arenaSeat=0;core.CampaignArena.surrenderAsked=false;core.message="";
            core.current=CampaignGameScreen.ArenaTraining;core.CampaignArena.DrawArenaBattle();
        }
        internal void FinishNetworkPort(bool won)
        {
            core.progress.SpaceportNetworkProgress.RecordPortOutcome(core.attemptToken,won,portOrders.ToArray());core.battle.EventRaised-=core.OnBattleEvent;
            core.current=CampaignGameScreen.Spaceport;netPortMap=false;netPortPoint=0;portNotice="";
            PortRequest(RefreshNetworkPort).Forget();
        }
        internal void CloseNetworkSquad()
        {
            editingPortTeam=false;core.current=CampaignGameScreen.Spaceport;portNotice="";PaintNetworkPort();
        }
    }
}
