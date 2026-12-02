using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Ports;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignFirstEpisode
    {

        readonly CampaignScene core;
        internal CampaignFirstEpisode(CampaignScene core) => this.core = core;
        internal static readonly int[] FirstSelections={2,1,45};
        internal static readonly int[] FirstPortraitOrder={2,45,1};
        internal static readonly int[] FirstEnemyPreviewOrder={108,168,117,19};
        internal static readonly int[] SecondEnemyPreviewOrder={112,104,18};
        internal readonly List<int> episodeSelection=new List<int>();
        internal bool episodeTeamVisible,episodeTutorial;
        internal int episodeRole;

        internal bool OpeningChapterProfile()
        {
            var p=core.progress.Profile;
            bool openingMap = !p.completedStages.Contains(2)
                || (p.forbiddenBookStartedAt > 0 && !p.completedStages.Contains(3));
            return core.CampaignNavigation.SavedChapter==1 && openingMap
                && p.heroes.Count==FirstSelections.Length && FirstSelections.All(id=>p.Hero(id)!=null);
        }

        internal void OpeningArchipelago(bool list)
        {
            var p=core.progress.Profile;
            core.campaign.TryGetTeamLevel(p.teamLevel,out var teamLevel);
            core.view.EpisodeMapPart.ShowOpeningArchipelago(core.CampaignNavigation.CampaignStages(),p.energy+"/"+teamLevel.MaxEnergy,p.coins,core.CampaignNavigation.SavedDifficulty,list,
                !p.introductoryBattleWon && !p.completedStages.Contains(1),core.CampaignFlow.NeedsTutorialEquipment(),core.CampaignFirstEpisodeBattle.episodeMuted,
                ToggleCampaignSound,
                mode=>{core.progress.NavigationMapsComponent.RememberMap(BattleArena.Campaign.LandingMap.Chapter,1,mode);core.CampaignFlow.ShowCampaign();},
                CampaignPreviewDrops,
                list?(Action)core.CampaignNavigation.ShowWorldMap:core.CampaignNavigation.ShowCity,p.forbiddenBookStartedAt>0 && !p.completedStages.Contains(3) ? 2 : 0);
        }

        internal bool ToggleCampaignSound()
        {
            core.CampaignFirstEpisodeBattle.episodeMuted=!core.CampaignFirstEpisodeBattle.episodeMuted;
            core.CampaignAudio.audioPlayer.Volume(core.CampaignFirstEpisodeBattle.episodeMuted?0:core.CampaignAudio.musicLevel,core.CampaignFirstEpisodeBattle.episodeMuted?0:core.CampaignAudio.effectsLevel);
            return core.CampaignFirstEpisodeBattle.episodeMuted;
        }

        internal EpisodeTrophy[] CampaignPreviewDrops(int id)
        {
            if(!core.campaign.TryGetStage(id,out var selected)) return Array.Empty<EpisodeTrophy>();
            var items=ItemCatalog.Load();
            var drops=selected.Rewards.Where(r=>r.Type==1).Select(r=>r.ItemId).Distinct();
            if(id>2)
                drops=drops.OrderByDescending(item=>Collection.HeroCollectionRules.Load().TryGetBySoulStone(item,out _))
                    .ThenByDescending(item=>items.TryGetItem(item,out var definition) ? definition.Quality : 0);
            return drops.Select(item=>EpisodeItem(item,1,true)).ToArray();
        }

        internal EpisodePortrait EpisodeUnit(int id,int level,int stars)
        {
            core.fighters.TryGetFighter(id,out var def);
            Texture2D portrait=null;
            if(Array.IndexOf(FirstPortraitOrder,id)>=0)
                portrait=GameAssets.Load<Texture2D>("BattleArena/Presentation/EpisodeBattle/Portrait"+id);
            return new EpisodePortrait { Id=id,Level=level,Stars=stars,Name=def?.DisplayName,
                Role=def!=null && def.UnitFields.TryGetNumber("role",out var role) ? (int)role : 0,
                Image=portrait ? portrait : core.HeroCards.Portrait(id) };
        }

        internal EpisodePortrait EpisodeHero(HeroProgress hero)
        {
            var result=EpisodeUnit(hero.unitId,hero.level,hero.stars);
            if(core.stage?.Id!=1) result.Image=core.CampaignCollection.OwnedHeroPortrait(hero.unitId);
            int threshold=core.progress.HeroExperienceRequired(hero.level);
            result.Experience=threshold>0 ? Mathf.Clamp01((float)hero.experience/threshold) : 1f;
            return result;
        }

        internal EpisodeTrophy EpisodeItem(int id,long amount,bool preview=false)
        {
            ItemCatalog.Load().TryGetItem(id,out var item);
            var trophy=new EpisodeTrophy { Name=item?.Name ?? "№"+id, Description=item?.Description, Image=core.HeroCards.ItemIcon(item), Count=amount,
                Owned=core.progress.Profile.GetItemCount(id),Scroll=item?.Category==3 };
            if(preview && item!=null)
                trophy.Preview=Campaign.StageTrophyDetails.Read(item,core.progress.Profile);
            return trophy;
        }

        internal void ShowEpisodeCard()
        {
            var p=core.progress.Profile;
            episodeTeamVisible=false;
            episodeTutorial=core.stage.Id==1 && !p.introductoryBattleWon && !p.completedStages.Contains(1)
                && p.heroes.Count==FirstSelections.Length && FirstSelections.All(id=>p.Hero(id)!=null);
            var groups=core.stage.Waves.SelectMany(w=>w.Enemies.Select(enemy=>(enemy,w.Id))).GroupBy(entry=>entry.enemy.UnitId);
            var preview=groups.Select(g=>{
                var entry=g.OrderByDescending(w=>w.enemy.ShowAsBoss).ThenByDescending(w=>w.enemy.Level).First();
                var e=entry.enemy;
                var row=EpisodeUnit(e.UnitId,e.Level,e.Stars);
                row.Opponent=true;
                row.Boss=core.stage.Id<=2 ? g.Any(s=>s.enemy.IsBoss) : g.Any(s=>s.enemy.ShowAsBoss);
                return (row,wave:g.Max(w=>w.Id));
            }).ToArray();
            EpisodePortrait[] enemies;
            if(core.stage.Id==1 || core.stage.Id==2)
            {
                var order=core.stage.Id==1 ? FirstEnemyPreviewOrder : SecondEnemyPreviewOrder;
                enemies=preview.OrderBy(e=>Array.IndexOf(order,e.row.Id)).Select(e=>e.row).ToArray();
            }
            else
            {
                bool withBoss=preview.Any(e=>e.row.Boss);
                enemies=preview.OrderByDescending(e=>e.row.Boss).ThenByDescending(e=>e.wave)
                    .Take(withBoss ? 5 : 6).Reverse().Select(e=>e.row).ToArray();
            }
            var offer=core.progress.StageAutoBattle.GetStageAutoBattle(core.stage.Id);
            core.campaign.TryGetTeamLevel(p.teamLevel,out var teamLevel);
            core.view.FirstEpisodePart.ShowEpisodeCard("Эпизод "+core.stage.StageNumber+": "+core.stage.Name,core.stage.ChapterId,core.stage.ChapterName,core.stage.Level,
                p.energy,teamLevel.MaxEnergy,core.progress.EntryCost(core.stage),p.CampaignStageStars.BestStageStars(core.stage.Id),enemies,
                CampaignPreviewDrops(core.stage.Id),
                episodeTutorial,offer.CanRun,offer.Unavailable,OpenEpisodeSquad,
                ()=>core.CampaignAutoBattleComponent.RunAutoBattle(offer.StageId,offer.Sequence),core.CampaignFlow.Back);
        }

        internal void OpenEpisodeSquad()
        {
            episodeSelection.Clear();
            if(!episodeTutorial) episodeSelection.AddRange(core.progress.Profile.team);
            episodeRole=0;
            episodeTeamVisible=true;
            DrawEpisodeSquad();
            core.CampaignHiredParty.ResumeCampaignHire().Forget();
        }

        internal int EpisodeOrder(int id)
        {
            int priority=Array.IndexOf(FirstPortraitOrder,id);
            return priority<0 ? FirstPortraitOrder.Length : priority;
        }

        internal CampaignSquadMemberRating CampaignHeroRating(HeroProgress hero,int teamLevel,int maxHeroLevel)
        {
            if(!core.fighters.TryGetFighter(hero.unitId,out var fighter)) throw new InvalidOperationException("Не найден герой "+hero.unitId);
            var rating=CollectionHeroRating.Measure(core.fighters,hero,core.CampaignHeroDetails.ProjectCollectionHero(fighter,hero,hero.stars),teamLevel,maxHeroLevel);
            return new CampaignSquadMemberRating(hero.unitId,hero.level,rating.power,rating.maximum);
        }

        internal void DrawEpisodeSquad()
        {
            var p=core.progress.Profile;
            var hire=p.CampaignMercenaryProgressComponent.ActiveCampaignHire;
            int cap=core.campaign.TryGetTeamLevel(p.teamLevel,out var teamLevel)?teamLevel.MaxHeroLevel:0;
            var ratings=p.heroes.Select(h=>CampaignHeroRating(h,p.teamLevel,episodeSelection.Contains(h.unitId)?cap:0)).ToList();
            if(hire!=null) ratings.Add(new CampaignSquadMemberRating(-hire.hero.unitId,hire.hero.level,hire.power,null));
            var roster=CampaignSquadMemberRating.Sort(ratings).Select(r=>r.Id<0?core.CampaignHiredParty.HiredPortrait(hire):EpisodeHero(p.Hero(r.Id))).ToArray();
            int required=episodeTutorial ? episodeSelection.Count<3 ? FirstSelections[episodeSelection.Count] : 0 : -1;
            var display=episodeSelection.OrderBy(EpisodeOrder).ToArray();
            if(p.CampaignMercenaryProgressComponent.FieldsMercenary) display=display.Append(-hire.hero.unitId).ToArray();
            var selected=ratings.Where(r=>display.Contains(r.Id)).ToList();
            var pet=p.PlayerJourneyPetProgress.GetPet(p.pets?.activePetId??0);
            if(pet!=null) selected.Add(Pets.PetSquadRating.Measure(pet,p.teamLevel));
            string power=CampaignSquadObservations.Read(core.stage.Id,p,episodeSelection)??CampaignSquadMemberRating.Caption(selected);
            bool ready=p.CampaignMercenaryProgressComponent.PendingCampaignHire==null && required<=0 && display.Length>0 && p.energy>=core.progress.EntryCost(core.stage);
            core.view.FirstEpisodePart.ShowEpisodeSquad(roster,display,episodeRole,required,power,ready,
                id=>ChooseEpisodeHero(id,required),role=>{episodeRole=role; DrawEpisodeSquad();},
                ()=>{if(ready) ConfirmEpisodeSquad();},ShowEpisodeCard,()=>{episodeTeamVisible=false;core.CampaignFlow.Back();},pet:CampaignSquadPet(p),
                hire:episodeTutorial ? null : ()=>core.CampaignMercenarySelection.OpenCampaignHire().Forget(), canHire:p.teamLevel>=CampaignGuildHydra.GuildTeamLevel &&
                    p.CampaignMercenaryProgressComponent.ActiveCampaignHire==null && p.CampaignMercenaryProgressComponent.PendingCampaignHire==null, availableSlots:AvailableCampaignSlots(p));
        }

        internal SquadPetSlot CampaignSquadPet(PlayerJourney p)
        {
            var catalogue=Pets.PetCatalog.Load();
            var pets=p.pets?.roster?.Where(r=>catalogue.TryGet(r.id,out _)).OrderByDescending(r=>r.level).ThenBy(r=>r.id)
                .Select(r=>new EpisodePortrait { Id=r.id, Name=catalogue.Get(r.id).Name, Tag=catalogue.Get(r.id).Tag,
                    Level=r.level, Stars=r.stars, Image=core.HeroCards.Portrait(r.id) }).ToArray() ?? Array.Empty<EpisodePortrait>();
            long revision=p.pets?.revision ?? 0;
            return new SquadPetSlot { Pets=pets, ActiveId=p.pets?.activePetId??0, UnlockLevel=catalogue.OpenLevel,
                Unlocked=p.teamLevel>=catalogue.OpenLevel || pets.Length>0, Select=id=>
                {
                    if(core.current!=CampaignScreen.Squad || !episodeTeamVisible) return;
                    try { core.progress.PetProgressComponent.SelectActivePet(id,revision); DrawEpisodeSquad(); }
                    catch(InvalidOperationException error) { core.CampaignFlow.ShowError(error); }
                } };
        }

        internal void ChooseEpisodeHero(int id,int required)
        {
            if(!episodeTeamVisible || (episodeTutorial && required!=id)) return;
            if(id<0)
            {
                if(core.progress.Profile.CampaignMercenaryProgressComponent.ActiveCampaignHire?.hero.unitId!=-id) return;
                try { core.progress.CampaignMercenaryProgress.SelectHiredHero(!core.progress.Profile.CampaignMercenaryProgressComponent.FieldsMercenary); DrawEpisodeSquad(); }
                catch(InvalidOperationException error) { core.CampaignMercenarySelection.CampaignHireFailure(error.Message); }
                return;
            }
            if(!episodeSelection.Remove(id))
            {
                if(episodeSelection.Count+(core.progress.Profile.CampaignMercenaryProgressComponent.FieldsMercenary?1:0)>=5 || core.progress.Profile.Hero(id)==null ||
                    (core.progress.Profile.CampaignMercenaryProgressComponent.FieldsMercenary && core.progress.Profile.CampaignMercenaryProgressComponent.ActiveCampaignHire.hero.unitId==id)) return;
                episodeSelection.Add(id);
            }
            if (!episodeTutorial)
            {
                try { core.progress.Select(episodeSelection); }
                catch (Exception error) { core.CampaignFlow.ShowError(error); return; }
            }
            DrawEpisodeSquad();
        }

        internal void ConfirmEpisodeSquad()
        {
            if(!episodeTeamVisible || (episodeSelection.Count==0 && !core.progress.Profile.CampaignMercenaryProgressComponent.FieldsMercenary) || (episodeTutorial && episodeSelection.Count<3)) return;
            var p=core.progress.Profile;
            int selected=episodeSelection.Count+(p.CampaignMercenaryProgressComponent.FieldsMercenary?1:0);
            if(selected<AvailableCampaignSlots(p))
            {
                core.view.ShortSquadPart.ConfirmShortCampaignSquad(EnterEpisodeBattle);
                return;
            }
            EnterEpisodeBattle();
        }

        internal 
        static int AvailableCampaignSlots(PlayerJourney profile)
        {
            var hire=profile.CampaignMercenaryProgressComponent.ActiveCampaignHire;
            int mercenarySlot=hire!=null && profile.Hero(hire.hero.unitId)==null ? 1 : 0;
            return Math.Min(5,profile.heroes.Count+mercenarySlot);
        }

        internal void EnterEpisodeBattle()
        {
            if(core.current!=CampaignScreen.Squad || !episodeTeamVisible) return;
            try
            {
                if (core.stage.Id==1) core.progress.Select(episodeSelection.OrderBy(EpisodeOrder).ToArray());
                episodeTeamVisible=false;
                core.BattleFlow.StartBattle();
            }
            catch(Exception error){core.CampaignFlow.ShowError(error);}
        }

        internal void ShowCampaignStageResult(StageOutcome award,bool won)
        {
            if(!won) { core.CampaignDefeat.ShowCampaignDefeat(); return; }
            var p=core.progress.Profile;
            var heroes=p.team.OrderBy(EpisodeOrder).Select(p.Hero).Where(h=>h!=null).Select(EpisodeHero).ToArray();
            if(award.HiredAlly!=null) heroes=heroes.Append(core.CampaignHiredParty.HiredPortrait(award.HiredAlly)).ToArray();
            // Browser presents the first reward as claw, book scroll, rune.
            int[] order={101,116,102};
            var rewards=core.stage.Id==1
                ? award.Items.OrderBy(q=>{int index=Array.IndexOf(order,q.id);return index<0?order.Length:index;}).AsEnumerable()
                : award.Items;
            var items=rewards.Select(q=>EpisodeItem(q.id,q.count)).ToArray();
            core.view.FirstEpisodePart.ShowEpisodeVictory(award.Stars,heroes,items,award.Gold,award.TeamExperience,award.ExperiencePerHero,
                award.ReturnedEnergy,award.Introductory,()=>
                {
                    if(core.stage.Id!=1) { core.CampaignFlow.Continue(); return; }
                    if(core.CampaignItemSourceScreen.LeaveEquipmentSourceRoute()) return;
                    if(core.CampaignFlow.NeedsTutorialEquipment()) FirstEpisodeEquipmentMap(items,award.Gold);
                    else core.CampaignFlow.ShowCampaign();
                },core.stage.Id>1 ? core.CampaignFlow.Back : null);
        }

        internal void FirstEpisodeEquipmentMap(EpisodeTrophy[] earned=null,int gold=0)
        {
            if(!OpeningChapterProfile()){ core.HeroEquipmentScreen.ShowEquipment(1); return; }
            core.CampaignNavigation.ShowWorldMap();
            core.view.FirstEpisodePart.ShowEpisodeEquipmentHint(()=>core.HeroEquipmentScreen.ShowEquipment(1),earned,gold);
        }
    }
}
