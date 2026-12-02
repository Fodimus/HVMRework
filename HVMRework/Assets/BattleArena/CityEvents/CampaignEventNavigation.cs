using System;
using System.Linq;
using BattleArena.CityEvents;
using BattleArena.Arena.Training;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool mailShowsEvents,valorFromMail,portLevels,valorChestOpen;
        int valorLevel=1,valorSelection,portTier=1,portPreview,portPoint,portRole;
        string openedMail;
        long eventControlsMinute=-1;
        string mailFingerprint;
        float nextCityEventCheck;

        void AddCityEventButtons()
        {
            var now=CampaignProgress.CityEventNow;
            var season=CityEventCatalog.Load().Season(progress.Profile.teamLevel,now.ToUnixTimeSeconds());
            view.CityEventView.SetCityEventButtons(CityLetters(now).Any(m=>m.CanTake),season!=null);
            eventControlsMinute=now.ToUnixTimeSeconds()/60;
        }

        void OpenCityMail()
        {
            if(current!=Screen.City) return;
            audioPlayer.Interface("tap_gui");
            var now=CampaignProgress.CityEventNow;
            openedMail=null;
            selectedMailTab=false;
            bool hasAction=CityEventCatalog.Load().Season(progress.Profile.teamLevel,now.ToUnixTimeSeconds())!=null;
            mailShowsEvents=hasAction && !CityLetters(now).Any(m=>m.CanTake);
            DrawCityMail();
            SyncHireMail();
        }

        string InboxState(DateTimeOffset now) => string.Join(",",CityLetters(now)
            .Select(m=>m.Key+(m.CanTake?"+":"-")+m.Status))+"/"+CityEventCatalog.Load().Season(progress.Profile.teamLevel,now.ToUnixTimeSeconds())?.id;

        void DrawCityMail()
        {
            current=Screen.CityMail;
            var now=CampaignProgress.CityEventNow;
            var season=CityEventCatalog.Load().Season(progress.Profile.teamLevel,now.ToUnixTimeSeconds());
            mailFingerprint=InboxState(now);
            view.CityEventView.ShowCityMail(mailShowsEvents,CityLetters(now),openedMail,season,now.ToUnixTimeSeconds(),ShowCity,
                actionTab=>{selectedMailTab=true;mailShowsEvents=actionTab;openedMail=null;DrawCityMail();},
                id=>{openedMail=openedMail==id?null:id;DrawCityMail();},
                TakeCityLetter,
                ()=>OpenCityValor(true));
        }

        void OpenCityValor(bool fromMail)
        {
            if(current!=Screen.City && current!=Screen.CityMail) return;
            valorFromMail=fromMail;valorLevel=1;valorSelection=0;
            DrawCityValor();
        }

        void DrawCityValor()
        {
            valorChestOpen=false;
            long now=CampaignProgress.CityEventNow.ToUnixTimeSeconds();
            var season=progress.OpenValor(now);
            if(season==null) { CloseValor(); return; }
            current=Screen.CityValor;
            view.CityEventView.ShowCityValor(season,progress.Profile.valorJourney,valorLevel,valorSelection,now,CloseValor,
                delta=>{valorLevel+=delta;valorSelection=0;DrawCityValor();},
                id=>{valorSelection=id;ShowValorSelection();},
                id=>{progress.CollectValor(season.id,id,CampaignProgress.CityEventNow.ToUnixTimeSeconds());
                    valorSelection=progress.Profile.valorJourney.chests?.Any(c=>c.node==id)==true?id:0;ShowValorSelection();},
                tier=>progress.Profile.HasSeasonRunePass(season,tier,now));
        }

        void ShowValorSelection()
        {
            var now=CampaignProgress.CityEventNow.ToUnixTimeSeconds();
            var season=CityEventCatalog.Load().Season(progress.Profile.teamLevel,now);
            var node=season==null?null:CityEventCatalog.Load().Prizes(season).FirstOrDefault(r=>r.num==valorSelection);
            if(node?.type==43 && node.choose)
            {
                var condition=CampaignProgress.ValorRuneCondition(progress.Profile,season,node,now);
                view.BagRunesView.ShowValorRuneChoice(node,condition,groups=>
                {
                    progress.ClaimValorRunes(season.id,node.num,groups,CampaignProgress.CityEventNow.ToUnixTimeSeconds());
                    valorSelection=0;
                    DrawCityValor();
                },()=>{valorSelection=0;DrawCityValor();});
                return;
            }
            var chest=progress.Profile.valorJourney.chests?.Find(c=>c.node==valorSelection);
            if(chest==null){DrawCityValor();return;}
            valorChestOpen=true;
            view.CityEventView.ShowValorChest(ProfileText(),progress.Profile.gems,ChestLootRows(chest.rewards),()=>{valorSelection=0;DrawCityValor();});
        }
        void CloseValor()
        {
            if(valorFromMail) DrawCityMail(); else ShowCity();
        }

        void OpenSpaceport()
        {
            if(current!=Screen.City) return;
            current=Screen.Spaceport;
            portTier=1;portPreview=portPoint=0;
            portOnline=false;
            portLevels=progress.Profile.spaceportExpedition<=0;
            DrawSpaceport();
        }

        void DrawSpaceport()
        {
            current=Screen.Spaceport;
            portOnline=false;
            var rules=CityEventCatalog.Load();
            var profile=progress.Profile;
            if(profile.teamLevel<rules.spaceportLevel)
            {
                view.SpaceportView.ShowSpaceportGate(rules.spaceportLevel,ShowCity);
                return;
            }
            if (portLevels)
            {
                view.SpaceportView.ShowSpaceportLevels(rules,Math.Max(1,profile.spaceportMaxLevel),profile.spaceportExpedition,portTier,portPreview,
                    () => { if(profile.spaceportExpedition>0){portLevels=false;DrawSpaceport();} else ShowCity(); },
                    tier=>{portTier=tier;portPreview=0;DrawSpaceport();},
                    id=>{portPreview=id;DrawSpaceport();},
                    id=>{progress.StartSpaceportExpedition(id,CampaignProgress.CityEventNow.ToUnixTimeSeconds());
                        portLevels=progress.Profile.spaceportExpedition==0;portPoint=0;DrawSpaceport();});
                if(portPreview==0)view.NetworkSpaceportView.AddPortNetworkButton(true,OpenPortNetwork);
                return;
            }
            var flight=rules.flights.Single(f=>f.id==profile.spaceportExpedition);
            var map=new SpaceportTerritories(flight.map_size,flight.opponents.Length,profile.spaceportSeed,profile.spaceportPracticeWins);
            var preview=portPoint>0 ? CampaignProgress.PortPracticeOpponent(portPoint) : null;
            long coins=profile.eventCurrencies?.Find(c=>c.type==5)?.amount ?? 0;
            var enemies=preview?.Heroes.Select(h=>ArenaCard(h.UnitId,h.Level)).ToArray();
            var avatar=preview!=null && fighters.TryGetFighter(preview.AvatarKey,out var fighter)?Portrait(fighter.UnitId):null;
            view.SpaceportView.ShowSpaceportMap(flight,profile.spaceportMapOffset,map,coins,portPoint,preview?.DisplayName,avatar,enemies,ShowCity,
                id=>{portPoint=id;DrawSpaceport();},()=>{portLevels=true;portPreview=0;DrawSpaceport();},
                ()=>{portRole=0;DrawPortSquad();});
            if(portPoint==0)view.NetworkSpaceportView.AddPortNetworkButton(false,OpenPortNetwork);
        }

        void DrawPortSquad()
        {
            current=Screen.SpaceportSquad;
            var p=progress.Profile;
            var heroes=p.heroes.OrderBy(h=>EpisodeOrder(h.unitId)).Select(EpisodeHero).ToArray();
            if(editingPortTeam)
            {
                view.FirstEpisodePart.ShowEpisodeSquad(heroes,p.team,portRole,-1,progress.PortSquadPower(p.team).ToString(),p.team.Length>0,
                    Toggle,role=>{portRole=role;DrawPortSquad();},
                    ()=>{CloseNetworkSquad();PortRequest(async()=>{await OnlineClient.PublishPortDefense(PortParty());portNotice="Защитники обновлены.";});},
                    CloseNetworkSquad,CloseNetworkSquad);
                return;
            }
            var enemies=CampaignProgress.PortPracticeOpponent(portPoint).Heroes.Select(h=>ArenaCard(h.UnitId,h.Level)).ToArray();
            view.FirstEpisodePart.ShowEpisodeSquad(heroes,p.team,portRole,-1,progress.PetAssignmentPower(p.team).ToString(),p.team.Length>0,
                Toggle,role=>{portRole=role;DrawPortSquad();},()=>StartPortDuel(portPoint),DrawSpaceport,DrawSpaceport,enemies);
        }

        void StartPortDuel(int sector)
        {
            try
            {
                var ticket=progress.EnterPortPractice(sector);
                if(!ArenaTrainingCatalog.Load().TryGetOpponent(ticket.portOpponent,out var opponent))
                    throw new InvalidOperationException("Тренировочный отряд отсутствует.");
                portPoint=ticket.portSector;
                portLevels=false;
                StartOfflineDuel(ticket,opponent);
            }
            catch(Exception e){ShowError(e);}
        }

        void FinishSpaceportPractice(bool won,bool draw)
        {
            var allies=progress.Profile.attempt.team.Select(id=>ArenaCard(id,progress.Profile.Hero(id).level)).ToArray();
            var enemies=trainingOpponent.Heroes.Select(h=>ArenaCard(h.UnitId,h.Level)).ToArray();
            var result=progress.FinishPortPractice(attemptToken,won,battle.Heroes.Count(h=>!h.IsSummon && !h.IsAlive));
            battle.EventRaised-=OnBattleEvent;
            current=Screen.SpaceportResult;
            string reward=result.victory?$"Опыт команды: +{result.experience}":"Сектор можно атаковать снова.";
            if(result.bonusGold>0)reward+=$"\nЭкспедиция пройдена! Золото: +{result.bonusGold:N0}";
            view.SpaceportView.ShowPortBattleResult(result.victory,draw,result.stars,"Тренировочный бой · сектор "+result.sector,
                reward,allies,trainingOpponent.DisplayName,enemies,ReturnFromPortResult);
        }

        void ReturnFromPortResult()
        {
            if(portOnline){current=Screen.Spaceport;netPortMap=true;netPortPoint=0;netPortCandidate=null;PaintNetworkPort();return;}
            portPoint=0;
            portLevels=false;
            DrawSpaceport();
        }

        bool BackFromCityEvent()
        {
            if(current==Screen.CityMail) { ShowCity(); return true; }
            if(current==Screen.CityValor) { if(valorChestOpen || valorSelection!=0){valorSelection=0;DrawCityValor();}else CloseValor(); return true; }
            if(current==Screen.SpaceportSquad) {if(editingPortTeam)CloseNetworkSquad();else DrawSpaceport();return true;}
            if(current==Screen.SpaceportResult) {ReturnFromPortResult();return true;}
            if(current!=Screen.Spaceport) return false;
            if(portOnline){if(portBusy)return true;if(netPortPoint!=0){netPortPoint=0;PaintNetworkPort();}else {portOnline=false;DrawSpaceport();}return true;}
            if(portPoint!=0 || portPreview!=0){portPoint=portPreview=0;DrawSpaceport();}
            else if(portLevels && progress.Profile.spaceportExpedition>0){portLevels=false;DrawSpaceport();}
            else ShowCity();
            return true;
        }

        void UpdateCityEventWindows()
        {
            if(current is not (Screen.City or Screen.CityMail or Screen.CityValor or Screen.Spaceport or Screen.SpaceportSquad or Screen.SpaceportResult)) return;
            if(current!=Screen.City)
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
            if(current==Screen.City || current==Screen.CityMail) SyncHireMail();
            var now=CampaignProgress.CityEventNow;
            long unix=now.ToUnixTimeSeconds();
            if(current==Screen.City && eventControlsMinute!=unix/60) AddCityEventButtons();
            if(current==Screen.CityMail && mailFingerprint!=InboxState(now)) DrawCityMail();
            if(current==Screen.CityValor && !view.CityEventView.TickCityValor(unix)) DrawCityValor();
        }
    }
}
