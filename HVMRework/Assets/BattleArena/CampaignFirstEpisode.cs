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

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        private static readonly int[] FirstSelections={2,1,45};
        private static readonly int[] FirstPortraitOrder={2,45,1};
        private static readonly int[] FirstEnemyPreviewOrder={108,168,117,19};
        private static readonly int[] SecondEnemyPreviewOrder={112,104,18};
        private readonly List<int> episodeSelection=new List<int>();
        private bool episodeTeamVisible,episodeTutorial;
        private int episodeRole;

        private bool OpeningChapterProfile()
        {
            var p=progress.Profile;
            bool openingMap = !p.completedStages.Contains(2)
                || (p.forbiddenBookStartedAt > 0 && !p.completedStages.Contains(3));
            return SavedChapter==1 && openingMap
                && p.heroes.Count==FirstSelections.Length && FirstSelections.All(id=>p.Hero(id)!=null);
        }

        private void OpeningArchipelago(bool list)
        {
            var p=progress.Profile;
            campaign.TryGetTeamLevel(p.teamLevel,out var teamLevel);
            view.EpisodeMapPart.ShowOpeningArchipelago(CampaignStages(),p.energy+"/"+teamLevel.MaxEnergy,p.coins,SavedDifficulty,list,
                !p.introductoryBattleWon && !p.completedStages.Contains(1),NeedsTutorialEquipment(),episodeMuted,
                ToggleCampaignSound,
                mode=>{progress.RememberMap(BattleArena.Campaign.LandingMap.Chapter,1,mode);ShowCampaign();},
                CampaignPreviewDrops,
                list?(Action)ShowWorldMap:ShowCity,p.forbiddenBookStartedAt>0 && !p.completedStages.Contains(3) ? 2 : 0);
        }

        bool ToggleCampaignSound()
        {
            episodeMuted=!episodeMuted;
            audioPlayer.Volume(episodeMuted?0:musicLevel,episodeMuted?0:effectsLevel);
            return episodeMuted;
        }

        EpisodeTrophy[] CampaignPreviewDrops(int id)
        {
            if(!campaign.TryGetStage(id,out var selected)) return Array.Empty<EpisodeTrophy>();
            var items=ItemCatalog.Load();
            var drops=selected.Rewards.Where(r=>r.Type==1).Select(r=>r.ItemId).Distinct();
            if(id>2)
                drops=drops.OrderByDescending(item=>Collection.HeroCollectionRules.Load().TryGetBySoulStone(item,out _))
                    .ThenByDescending(item=>items.TryGetItem(item,out var definition) ? definition.Quality : 0);
            return drops.Select(item=>EpisodeItem(item,1,true)).ToArray();
        }

        private EpisodePortrait EpisodeUnit(int id,int level,int stars)
        {
            fighters.TryGetFighter(id,out var def);
            Texture2D portrait=null;
            if(Array.IndexOf(FirstPortraitOrder,id)>=0)
                portrait=GameAssets.Load<Texture2D>("BattleArena/Presentation/EpisodeBattle/Portrait"+id);
            return new EpisodePortrait { Id=id,Level=level,Stars=stars,Name=def?.DisplayName,
                Role=def!=null && def.UnitFields.TryGetNumber("role",out var role) ? (int)role : 0,
                Image=portrait ? portrait : Portrait(id) };
        }

        private EpisodePortrait EpisodeHero(HeroProgress hero)
        {
            var result=EpisodeUnit(hero.unitId,hero.level,hero.stars);
            if(stage?.Id!=1) result.Image=OwnedHeroPortrait(hero.unitId);
            int threshold=progress.HeroExperienceRequired(hero.level);
            result.Experience=threshold>0 ? Mathf.Clamp01((float)hero.experience/threshold) : 1f;
            return result;
        }

        private EpisodeTrophy EpisodeItem(int id,long amount,bool preview=false)
        {
            ItemCatalog.Load().TryGetItem(id,out var item);
            var trophy=new EpisodeTrophy { Name=item?.Name ?? "№"+id, Description=item?.Description, Image=ItemIcon(item), Count=amount,
                Owned=progress.Profile.GetItemCount(id),Scroll=item?.Category==3 };
            if(preview && item!=null)
                trophy.Preview=Campaign.StageTrophyDetails.Read(item,progress.Profile);
            return trophy;
        }

        private void ShowEpisodeCard()
        {
            var p=progress.Profile;
            episodeTeamVisible=false;
            episodeTutorial=stage.Id==1 && !p.introductoryBattleWon && !p.completedStages.Contains(1)
                && p.heroes.Count==FirstSelections.Length && FirstSelections.All(id=>p.Hero(id)!=null);
            var groups=stage.Waves.SelectMany(w=>w.Enemies.Select(enemy=>(enemy,w.Id))).GroupBy(entry=>entry.enemy.UnitId);
            var preview=groups.Select(g=>{
                var entry=g.OrderByDescending(w=>w.enemy.ShowAsBoss).ThenByDescending(w=>w.enemy.Level).First();
                var e=entry.enemy;
                var row=EpisodeUnit(e.UnitId,e.Level,e.Stars);
                row.Opponent=true;
                row.Boss=stage.Id<=2 ? g.Any(s=>s.enemy.IsBoss) : g.Any(s=>s.enemy.ShowAsBoss);
                return (row,wave:g.Max(w=>w.Id));
            }).ToArray();
            EpisodePortrait[] enemies;
            if(stage.Id==1 || stage.Id==2)
            {
                var order=stage.Id==1 ? FirstEnemyPreviewOrder : SecondEnemyPreviewOrder;
                enemies=preview.OrderBy(e=>Array.IndexOf(order,e.row.Id)).Select(e=>e.row).ToArray();
            }
            else
            {
                bool withBoss=preview.Any(e=>e.row.Boss);
                enemies=preview.OrderByDescending(e=>e.row.Boss).ThenByDescending(e=>e.wave)
                    .Take(withBoss ? 5 : 6).Reverse().Select(e=>e.row).ToArray();
            }
            var offer=progress.GetStageAutoBattle(stage.Id);
            campaign.TryGetTeamLevel(p.teamLevel,out var teamLevel);
            view.FirstEpisodePart.ShowEpisodeCard("Эпизод "+stage.StageNumber+": "+stage.Name,stage.ChapterId,stage.ChapterName,stage.Level,
                p.energy,teamLevel.MaxEnergy,progress.EntryCost(stage),p.BestStageStars(stage.Id),enemies,
                CampaignPreviewDrops(stage.Id),
                episodeTutorial,offer.CanRun,offer.Unavailable,OpenEpisodeSquad,
                ()=>RunAutoBattle(offer.StageId,offer.Sequence),Back);
        }

        private void OpenEpisodeSquad()
        {
            episodeSelection.Clear();
            if(!episodeTutorial) episodeSelection.AddRange(progress.Profile.team);
            episodeRole=0;
            episodeTeamVisible=true;
            DrawEpisodeSquad();
            ResumeCampaignHire();
        }

        private int EpisodeOrder(int id)
        {
            int priority=Array.IndexOf(FirstPortraitOrder,id);
            return priority<0 ? FirstPortraitOrder.Length : priority;
        }

        internal CampaignSquadMemberRating CampaignHeroRating(HeroProgress hero,int teamLevel,int maxHeroLevel)
        {
            if(!fighters.TryGetFighter(hero.unitId,out var fighter)) throw new InvalidOperationException("Не найден герой "+hero.unitId);
            var rating=CollectionHeroRating.Measure(fighters,hero,ProjectCollectionHero(fighter,hero,hero.stars),teamLevel,maxHeroLevel);
            return new CampaignSquadMemberRating(hero.unitId,hero.level,rating.power,rating.maximum);
        }

        private void DrawEpisodeSquad()
        {
            var p=progress.Profile;
            var hire=p.ActiveCampaignHire;
            int cap=campaign.TryGetTeamLevel(p.teamLevel,out var teamLevel)?teamLevel.MaxHeroLevel:0;
            var ratings=p.heroes.Select(h=>CampaignHeroRating(h,p.teamLevel,episodeSelection.Contains(h.unitId)?cap:0)).ToList();
            if(hire!=null) ratings.Add(new CampaignSquadMemberRating(-hire.hero.unitId,hire.hero.level,hire.power,null));
            var roster=CampaignSquadMemberRating.Sort(ratings).Select(r=>r.Id<0?HiredPortrait(hire):EpisodeHero(p.Hero(r.Id))).ToArray();
            int required=episodeTutorial ? episodeSelection.Count<3 ? FirstSelections[episodeSelection.Count] : 0 : -1;
            var display=episodeSelection.OrderBy(EpisodeOrder).ToArray();
            if(p.FieldsMercenary) display=display.Append(-hire.hero.unitId).ToArray();
            var selected=ratings.Where(r=>display.Contains(r.Id)).ToList();
            var pet=p.GetPet(p.pets?.activePetId??0);
            if(pet!=null) selected.Add(Pets.PetSquadRating.Measure(pet,p.teamLevel));
            string power=CampaignSquadObservations.Read(stage.Id,p,episodeSelection)??CampaignSquadMemberRating.Caption(selected);
            bool ready=p.PendingCampaignHire==null && required<=0 && display.Length>0 && p.energy>=progress.EntryCost(stage);
            view.FirstEpisodePart.ShowEpisodeSquad(roster,display,episodeRole,required,power,ready,
                id=>ChooseEpisodeHero(id,required),role=>{episodeRole=role; DrawEpisodeSquad();},
                ()=>{if(ready) ConfirmEpisodeSquad();},ShowEpisodeCard,()=>{episodeTeamVisible=false;Back();},pet:CampaignSquadPet(p),
                hire:episodeTutorial ? null : OpenCampaignHire, canHire:p.teamLevel>=GuildTeamLevel &&
                    p.ActiveCampaignHire==null && p.PendingCampaignHire==null, availableSlots:AvailableCampaignSlots(p));
        }

        SquadPetSlot CampaignSquadPet(PlayerJourney p)
        {
            var catalogue=Pets.PetCatalog.Load();
            var pets=p.pets?.roster?.Where(r=>catalogue.TryGet(r.id,out _)).OrderByDescending(r=>r.level).ThenBy(r=>r.id)
                .Select(r=>new EpisodePortrait { Id=r.id, Name=catalogue.Get(r.id).Name, Tag=catalogue.Get(r.id).Tag,
                    Level=r.level, Stars=r.stars, Image=Portrait(r.id) }).ToArray() ?? Array.Empty<EpisodePortrait>();
            long revision=p.pets?.revision ?? 0;
            return new SquadPetSlot { Pets=pets, ActiveId=p.pets?.activePetId??0, UnlockLevel=catalogue.OpenLevel,
                Unlocked=p.teamLevel>=catalogue.OpenLevel || pets.Length>0, Select=id=>
                {
                    if(current!=Screen.Squad || !episodeTeamVisible) return;
                    try { progress.SelectActivePet(id,revision); DrawEpisodeSquad(); }
                    catch(InvalidOperationException error) { ShowError(error); }
                } };
        }

        private void ChooseEpisodeHero(int id,int required)
        {
            if(!episodeTeamVisible || (episodeTutorial && required!=id)) return;
            if(id<0)
            {
                if(progress.Profile.ActiveCampaignHire?.hero.unitId!=-id) return;
                try { progress.SelectHiredHero(!progress.Profile.FieldsMercenary); DrawEpisodeSquad(); }
                catch(InvalidOperationException error) { CampaignHireFailure(error.Message); }
                return;
            }
            if(!episodeSelection.Remove(id))
            {
                if(episodeSelection.Count+(progress.Profile.FieldsMercenary?1:0)>=5 || progress.Profile.Hero(id)==null ||
                    (progress.Profile.FieldsMercenary && progress.Profile.ActiveCampaignHire.hero.unitId==id)) return;
                episodeSelection.Add(id);
            }
            if (!episodeTutorial)
            {
                try { progress.Select(episodeSelection); }
                catch (Exception error) { ShowError(error); return; }
            }
            DrawEpisodeSquad();
        }

        private void ConfirmEpisodeSquad()
        {
            if(!episodeTeamVisible || (episodeSelection.Count==0 && !progress.Profile.FieldsMercenary) || (episodeTutorial && episodeSelection.Count<3)) return;
            var p=progress.Profile;
            int selected=episodeSelection.Count+(p.FieldsMercenary?1:0);
            if(selected<AvailableCampaignSlots(p))
            {
                view.ShortSquadPart.ConfirmShortCampaignSquad(EnterEpisodeBattle);
                return;
            }
            EnterEpisodeBattle();
        }

        static int AvailableCampaignSlots(PlayerJourney profile)
        {
            var hire=profile.ActiveCampaignHire;
            int mercenarySlot=hire!=null && profile.Hero(hire.hero.unitId)==null ? 1 : 0;
            return Math.Min(5,profile.heroes.Count+mercenarySlot);
        }

        private void EnterEpisodeBattle()
        {
            if(current!=Screen.Squad || !episodeTeamVisible) return;
            try
            {
                if (stage.Id==1) progress.Select(episodeSelection.OrderBy(EpisodeOrder).ToArray());
                episodeTeamVisible=false;
                StartBattle();
            }
            catch(Exception error){ShowError(error);}
        }

        private void ShowCampaignStageResult(StageOutcome award,bool won)
        {
            if(!won) { ShowCampaignDefeat(); return; }
            var p=progress.Profile;
            var heroes=p.team.OrderBy(EpisodeOrder).Select(p.Hero).Where(h=>h!=null).Select(EpisodeHero).ToArray();
            if(award.HiredAlly!=null) heroes=heroes.Append(HiredPortrait(award.HiredAlly)).ToArray();
            // Browser presents the first reward as claw, book scroll, rune.
            int[] order={101,116,102};
            var rewards=stage.Id==1
                ? award.Items.OrderBy(q=>{int index=Array.IndexOf(order,q.id);return index<0?order.Length:index;}).AsEnumerable()
                : award.Items;
            var items=rewards.Select(q=>EpisodeItem(q.id,q.count)).ToArray();
            view.FirstEpisodePart.ShowEpisodeVictory(award.Stars,heroes,items,award.Gold,award.TeamExperience,award.ExperiencePerHero,
                award.ReturnedEnergy,award.Introductory,()=>
                {
                    if(stage.Id!=1) { Continue(); return; }
                    if(LeaveEquipmentSourceRoute()) return;
                    if(NeedsTutorialEquipment()) FirstEpisodeEquipmentMap(items,award.Gold);
                    else ShowCampaign();
                },stage.Id>1 ? Back : null);
        }

        private void FirstEpisodeEquipmentMap(EpisodeTrophy[] earned=null,int gold=0)
        {
            if(!OpeningChapterProfile()){ ShowEquipment(1); return; }
            ShowWorldMap();
            view.FirstEpisodePart.ShowEpisodeEquipmentHint(()=>ShowEquipment(1),earned,gold);
        }
    }
}
