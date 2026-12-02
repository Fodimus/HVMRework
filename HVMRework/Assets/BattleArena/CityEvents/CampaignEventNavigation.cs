using System;
using System.Linq;
using BattleArena.CityEvents;
using BattleArena.Arena.Training;
using BattleArena.Progression;
using UnityEngine;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignEventNavigation
    {

        readonly CampaignGame core;
        internal CampaignEventNavigation(CampaignGame core) => this.core = core;
        internal bool mailShowsEvents,valorFromMail,portLevels,valorChestOpen;
        internal int valorLevel=1,valorSelection,portTier=1,portPreview,portPoint,portRole;
        internal string openedMail;
        internal long eventControlsMinute=-1;
        internal string mailFingerprint;
        internal float nextCityEventCheck;

        internal void AddCityEventButtons()
        {
            var now=core.progress.CityEventProgress.CityEventNow;
            var season=CityEventCatalog.Load().Season(core.progress.Profile.teamLevel,now.ToUnixTimeSeconds());
            core.view.CityEventView.SetCityEventButtons(core.CampaignHireMailbox.CityLetters(now).Any(m=>m.CanTake),season!=null);
            eventControlsMinute=now.ToUnixTimeSeconds()/60;
        }

        internal void OpenCityMail()
        {
            if(core.current!=CampaignGameScreen.City) return;
            core.CampaignAudio.audioPlayer.Interface("tap_gui");
            var now=core.progress.CityEventProgress.CityEventNow;
            openedMail=null;
            core.CampaignHireMailbox.selectedMailTab=false;
            bool hasAction=CityEventCatalog.Load().Season(core.progress.Profile.teamLevel,now.ToUnixTimeSeconds())!=null;
            mailShowsEvents=hasAction && !core.CampaignHireMailbox.CityLetters(now).Any(m=>m.CanTake);
            DrawCityMail();
            core.CampaignHireMailbox.SyncHireMail().Forget();
        }

        internal string InboxState(DateTimeOffset now) => string.Join(",",core.CampaignHireMailbox.CityLetters(now)
            .Select(m=>m.Key+(m.CanTake?"+":"-")+m.Status))+"/"+CityEventCatalog.Load().Season(core.progress.Profile.teamLevel,now.ToUnixTimeSeconds())?.id;

        internal void DrawCityMail()
        {
            core.current=CampaignGameScreen.CityMail;
            var now=core.progress.CityEventProgress.CityEventNow;
            var season=CityEventCatalog.Load().Season(core.progress.Profile.teamLevel,now.ToUnixTimeSeconds());
            mailFingerprint=InboxState(now);
            core.view.CityEventView.ShowCityMail(mailShowsEvents,core.CampaignHireMailbox.CityLetters(now),openedMail,season,now.ToUnixTimeSeconds(),core.CampaignNavigation.ShowCity,
                actionTab=>{core.CampaignHireMailbox.selectedMailTab=true;mailShowsEvents=actionTab;openedMail=null;DrawCityMail();},
                id=>{openedMail=openedMail==id?null:id;DrawCityMail();},
                core.CampaignHireMailbox.TakeCityLetter,
                ()=>OpenCityValor(true));
        }

        internal void OpenCityValor(bool fromMail)
        {
            if(core.current!=CampaignGameScreen.City && core.current!=CampaignGameScreen.CityMail) return;
            valorFromMail=fromMail;valorLevel=1;valorSelection=0;
            DrawCityValor();
        }

        internal void DrawCityValor()
        {
            valorChestOpen=false;
            long now=core.progress.CityEventProgress.CityEventNow.ToUnixTimeSeconds();
            var season=core.progress.CityEventProgress.OpenValor(now);
            if(season==null) { CloseValor(); return; }
            core.current=CampaignGameScreen.CityValor;
            core.view.CityEventView.ShowCityValor(season,core.progress.Profile.valorJourney,valorLevel,valorSelection,now,CloseValor,
                delta=>{valorLevel+=delta;valorSelection=0;DrawCityValor();},
                id=>{valorSelection=id;ShowValorSelection();},
                id=>{core.progress.CityEventProgress.CollectValor(season.id,id,core.progress.CityEventProgress.CityEventNow.ToUnixTimeSeconds());
                    valorSelection=core.progress.Profile.valorJourney.chests?.Any(c=>c.node==id)==true?id:0;ShowValorSelection();},
                tier=>core.progress.Profile.HeroRunesComponent.HasSeasonRunePass(season,tier,now));
        }

        internal void ShowValorSelection()
        {
            var now=core.progress.CityEventProgress.CityEventNow.ToUnixTimeSeconds();
            var season=CityEventCatalog.Load().Season(core.progress.Profile.teamLevel,now);
            var node=season==null?null:CityEventCatalog.Load().Prizes(season).FirstOrDefault(r=>r.num==valorSelection);
            if(node?.type==43 && node.choose)
            {
                var condition=global::BattleArena.Progression.HeroRunes.ValorRuneCondition(core.progress.Profile,season,node,now);
                core.view.BagRunesView.ShowValorRuneChoice(node,condition,groups=>
                {
                    core.progress.HeroRunes.ClaimValorRunes(season.id,node.num,groups,core.progress.CityEventProgress.CityEventNow.ToUnixTimeSeconds());
                    valorSelection=0;
                    DrawCityValor();
                },()=>{valorSelection=0;DrawCityValor();});
                return;
            }
            var chest=core.progress.Profile.valorJourney.chests?.Find(c=>c.node==valorSelection);
            if(chest==null){DrawCityValor();return;}
            valorChestOpen=true;
            core.view.CityEventView.ShowValorChest(core.ProfileText(),core.progress.Profile.gems,core.CampaignBossRaid.ChestLootRows(chest.rewards),()=>{valorSelection=0;DrawCityValor();});
        }
        internal void CloseValor()
        {
            if(valorFromMail) DrawCityMail(); else core.CampaignNavigation.ShowCity();
        }

        internal void OpenSpaceport()
        {
            if(core.current!=CampaignGameScreen.City) return;
            core.current=CampaignGameScreen.Spaceport;
            portTier=1;portPreview=portPoint=0;
            core.CampaignNetworkSpaceport.portOnline=false;
            portLevels=core.progress.Profile.spaceportExpedition<=0;
            DrawSpaceport();
        }

        internal void DrawSpaceport()
        {
            core.current=CampaignGameScreen.Spaceport;
            core.CampaignNetworkSpaceport.portOnline=false;
            var rules=CityEventCatalog.Load();
            var profile=core.progress.Profile;
            if(profile.teamLevel<rules.spaceportLevel)
            {
                core.view.SpaceportView.ShowSpaceportGate(rules.spaceportLevel,core.CampaignNavigation.ShowCity);
                return;
            }
            if (portLevels)
            {
                core.view.SpaceportView.ShowSpaceportLevels(rules,Math.Max(1,profile.spaceportMaxLevel),profile.spaceportExpedition,portTier,portPreview,
                    () => { if(profile.spaceportExpedition>0){portLevels=false;DrawSpaceport();} else core.CampaignNavigation.ShowCity(); },
                    tier=>{portTier=tier;portPreview=0;DrawSpaceport();},
                    id=>{portPreview=id;DrawSpaceport();},
                    id=>{core.progress.CityEventProgress.StartSpaceportExpedition(id,core.progress.CityEventProgress.CityEventNow.ToUnixTimeSeconds());
                        portLevels=core.progress.Profile.spaceportExpedition==0;portPoint=0;DrawSpaceport();});
                if(portPreview==0)core.view.NetworkSpaceportView.AddPortNetworkButton(true,core.CampaignNetworkSpaceport.OpenPortNetwork);
                return;
            }
            var flight=rules.flights.Single(f=>f.id==profile.spaceportExpedition);
            var map=new SpaceportTerritories(flight.map_size,flight.opponents.Length,profile.spaceportSeed,profile.spaceportPracticeWins);
            var preview=portPoint>0 ? global::BattleArena.Progression.SpaceportPractice.PortPracticeOpponent(portPoint) : null;
            long coins=profile.eventCurrencies?.Find(c=>c.type==5)?.amount ?? 0;
            var enemies=preview?.Heroes.Select(h=>core.CampaignArena.ArenaCard(h.UnitId,h.Level)).ToArray();
            var avatar=preview!=null && core.fighters.TryGetFighter(preview.AvatarKey,out var fighter)?core.Portrait(fighter.UnitId):null;
            core.view.SpaceportView.ShowSpaceportMap(flight,profile.spaceportMapOffset,map,coins,portPoint,preview?.DisplayName,avatar,enemies,core.CampaignNavigation.ShowCity,
                id=>{portPoint=id;DrawSpaceport();},()=>{portLevels=true;portPreview=0;DrawSpaceport();},
                ()=>{portRole=0;DrawPortSquad();});
            if(portPoint==0)core.view.NetworkSpaceportView.AddPortNetworkButton(false,core.CampaignNetworkSpaceport.OpenPortNetwork);
        }

        internal void DrawPortSquad()
        {
            core.current=CampaignGameScreen.SpaceportSquad;
            var p=core.progress.Profile;
            var heroes=p.heroes.OrderBy(h=>core.CampaignFirstEpisode.EpisodeOrder(h.unitId)).Select(core.CampaignFirstEpisode.EpisodeHero).ToArray();
            if(core.CampaignNetworkSpaceport.editingPortTeam)
            {
                core.view.FirstEpisodePart.ShowEpisodeSquad(heroes,p.team,portRole,-1,core.progress.SpaceportNetworkProgress.PortSquadPower(p.team).ToString(),p.team.Length>0,
                    core.Toggle,role=>{portRole=role;DrawPortSquad();},
                    ()=>{core.CampaignNetworkSpaceport.CloseNetworkSquad();core.CampaignNetworkSpaceport.PortRequest(async()=>{await core.CampaignArena.OnlineClient.SpaceportNetworkClient.PublishPortDefense(core.CampaignNetworkSpaceport.PortParty());core.CampaignNetworkSpaceport.portNotice="Защитники обновлены.";}).Forget();},
                    core.CampaignNetworkSpaceport.CloseNetworkSquad,core.CampaignNetworkSpaceport.CloseNetworkSquad);
                return;
            }
            var enemies=global::BattleArena.Progression.SpaceportPractice.PortPracticeOpponent(portPoint).Heroes.Select(h=>core.CampaignArena.ArenaCard(h.UnitId,h.Level)).ToArray();
            core.view.FirstEpisodePart.ShowEpisodeSquad(heroes,p.team,portRole,-1,core.progress.AssignmentsProgress.PetAssignmentPower(p.team).ToString(),p.team.Length>0,
                core.Toggle,role=>{portRole=role;DrawPortSquad();},()=>StartPortDuel(portPoint),DrawSpaceport,DrawSpaceport,enemies);
        }

        internal void StartPortDuel(int sector)
        {
            try
            {
                var ticket=core.progress.SpaceportPractice.EnterPortPractice(sector);
                if(!ArenaTrainingCatalog.Load().TryGetOpponent(ticket.portOpponent,out var opponent))
                    throw new InvalidOperationException("Тренировочный отряд отсутствует.");
                portPoint=ticket.portSector;
                portLevels=false;
                core.CampaignArena.StartOfflineDuel(ticket,opponent);
            }
            catch(Exception e){core.ShowError(e);}
        }

        internal void FinishSpaceportPractice(bool won,bool draw)
        {
            var allies=core.progress.Profile.attempt.team.Select(id=>core.CampaignArena.ArenaCard(id,core.progress.Profile.Hero(id).level)).ToArray();
            var enemies=core.CampaignArena.trainingOpponent.Heroes.Select(h=>core.CampaignArena.ArenaCard(h.UnitId,h.Level)).ToArray();
            var result=core.progress.SpaceportPractice.FinishPortPractice(core.attemptToken,won,core.battle.Heroes.Count(h=>!h.IsSummon && !h.IsAlive));
            core.battle.EventRaised-=core.OnBattleEvent;
            core.current=CampaignGameScreen.SpaceportResult;
            string reward=result.victory?$"Опыт команды: +{result.experience}":"Сектор можно атаковать снова.";
            if(result.bonusGold>0)reward+=$"\nЭкспедиция пройдена! Золото: +{result.bonusGold:N0}";
            core.view.SpaceportView.ShowPortBattleResult(result.victory,draw,result.stars,"Тренировочный бой · сектор "+result.sector,
                reward,allies,core.CampaignArena.trainingOpponent.DisplayName,enemies,ReturnFromPortResult);
        }

        internal void ReturnFromPortResult()
        {
            if(core.CampaignNetworkSpaceport.portOnline){core.current=CampaignGameScreen.Spaceport;core.CampaignNetworkSpaceport.netPortMap=true;core.CampaignNetworkSpaceport.netPortPoint=0;core.CampaignNetworkSpaceport.netPortCandidate=null;core.CampaignNetworkSpaceport.PaintNetworkPort();return;}
            portPoint=0;
            portLevels=false;
            DrawSpaceport();
        }

        internal bool BackFromCityEvent()
        {
            if(core.current==CampaignGameScreen.CityMail) { core.CampaignNavigation.ShowCity(); return true; }
            if(core.current==CampaignGameScreen.CityValor) { if(valorChestOpen || valorSelection!=0){valorSelection=0;DrawCityValor();}else CloseValor(); return true; }
            if(core.current==CampaignGameScreen.SpaceportSquad) {if(core.CampaignNetworkSpaceport.editingPortTeam)core.CampaignNetworkSpaceport.CloseNetworkSquad();else DrawSpaceport();return true;}
            if(core.current==CampaignGameScreen.SpaceportResult) {ReturnFromPortResult();return true;}
            if(core.current!=CampaignGameScreen.Spaceport) return false;
            if(core.CampaignNetworkSpaceport.portOnline){if(core.CampaignNetworkSpaceport.portBusy)return true;if(core.CampaignNetworkSpaceport.netPortPoint!=0){core.CampaignNetworkSpaceport.netPortPoint=0;core.CampaignNetworkSpaceport.PaintNetworkPort();}else {core.CampaignNetworkSpaceport.portOnline=false;DrawSpaceport();}return true;}
            if(portPoint!=0 || portPreview!=0){portPoint=portPreview=0;DrawSpaceport();}
            else if(portLevels && core.progress.Profile.spaceportExpedition>0){portLevels=false;DrawSpaceport();}
            else core.CampaignNavigation.ShowCity();
            return true;
        }

        internal void UpdateCityEventWindows()
        {
            if(core.current is not (CampaignGameScreen.City or CampaignGameScreen.CityMail or CampaignGameScreen.CityValor or CampaignGameScreen.Spaceport or CampaignGameScreen.SpaceportSquad or CampaignGameScreen.SpaceportResult)) return;
            if(core.current!=CampaignGameScreen.City)
            {
#if ENABLE_INPUT_SYSTEM
                bool back=UnityEngine.InputSystem.Keyboard.current?.escapeKey.wasPressedThisFrame==true;
#else
                bool back=Input.GetKeyDown(KeyCode.Escape);
#endif
                if(back){BackFromCityEvent();return;}
            }
            if(Time.unscaledTime<nextCityEventCheck) return;
            nextCityEventCheck=Time.unscaledTime+1f;
            if(core.current==CampaignGameScreen.City || core.current==CampaignGameScreen.CityMail) core.CampaignHireMailbox.SyncHireMail().Forget();
            var now=core.progress.CityEventProgress.CityEventNow;
            long unix=now.ToUnixTimeSeconds();
            if(core.current==CampaignGameScreen.City && eventControlsMinute!=unix/60) AddCityEventButtons();
            if(core.current==CampaignGameScreen.CityMail && mailFingerprint!=InboxState(now)) DrawCityMail();
            if(core.current==CampaignGameScreen.CityValor && !core.view.CityEventView.TickCityValor(unix)) DrawCityValor();
        }
    }
}
