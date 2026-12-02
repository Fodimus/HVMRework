using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Presentation;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignNavigation
    {

        readonly CampaignScene core;
        internal CampaignNavigation(CampaignScene core) => this.core = core;
        internal bool portalFromCity, guardianFromCity, trialFromCity;
        internal int SavedChapter => Math.Max(1,core.progress.Profile.mapChapter);
        internal int SavedDifficulty => Math.Max(1,core.progress.Profile.mapDifficulty);

        internal void BindNavigation()
        {
            core.view.NavigationMapView.WorldMapRequested += ShowWorldMap;
            core.view.NavigationMapView.CityBuildingRequested += OpenCityBuilding;
            core.view.CityEventView.CityMailRequested += core.CampaignEventNavigation.OpenCityMail;
            core.view.CityEventView.CityValorRequested += () => core.CampaignEventNavigation.OpenCityValor(false);
            core.view.NavigationMapView.WorldChapterRequested += SelectWorldChapter;
            core.view.NavigationMapView.ChapterFocusChanged += (chapter, difficulty) =>
                core.progress.NavigationMapsComponent.RememberMap(LandingMap.Chapter,chapter,difficulty);
        }

        internal void ReturnToMap()
        {
            if(core.progress.Profile.openChapterAnnouncement>0 && core.progress.CampaignProgressCampaignChapterNotices.PendingChapterAnnouncement>0)
            {
                // A fresh Player process has no previous canvas under the pending modal.
                switch(core.progress.Profile.landingMap)
                {
                    case LandingMap.City: ShowCity(); return;
                    case LandingMap.World: core.current=CampaignScreen.World; DrawWorldMap(); break;
                    default: core.current=CampaignScreen.Campaign; core.CampaignFlow.DrawChapterMap(); break;
                }
                if(core.CampaignChapterNoticesComponent.ShowChapterAnnouncement(ReturnToMap)) return;
            }
            if (core.progress.CampaignMapStoryComponent.HasBookIntroduction)
            {
                core.CampaignFlow.ShowCampaign();
                return;
            }
            if (core.progress.CampaignMapStoryComponent.HasSideIntroduction)
            {
                ShowWorldMap();
                return;
            }
            switch (core.progress.Profile.landingMap)
            {
                case LandingMap.City: ShowCity(); break;
                case LandingMap.World: ShowWorldMap(); break;
                default: core.CampaignFlow.ShowCampaign(); break;
            }
        }

        internal void ShowCity()
        {
            core.guilds?.Close();
            core.current = CampaignScreen.City;
            portalFromCity = guardianFromCity = trialFromCity = false;
            core.progress.NavigationMapsComponent.RememberMap(LandingMap.City,SavedChapter,SavedDifficulty);
            var arena = core.progress.ArenaTrainingProgress.GetArenaTraining();
            string access(int id)
            {
                if(id==6 && core.progress.Profile.teamLevel<CampaignGuildHydra.GuildTeamLevel) return $"ур. {CampaignGuildHydra.GuildTeamLevel}";
                if (id==3 && core.progress.Profile.teamLevel<CityEvents.CityEventCatalog.Load().spaceportLevel)
                    return $"ур. {CityEvents.CityEventCatalog.Load().spaceportLevel}";
                if(id==28 && core.progress.Profile.teamLevel<Titans.TitanCollectionCatalog.OpenLevel)
                    return $"ур. {Titans.TitanCollectionCatalog.OpenLevel}";
                if(id==5 && core.progress.Profile.teamLevel<Items.EquipmentEnchantmentCatalog.Load().OpenLevel)
                    return $"ур. {Items.EquipmentEnchantmentCatalog.Load().OpenLevel}";
                if (id==2 && !arena.IsAccessible) return $"ур. {arena.RequiredTeamLevel}";
                int level = id==9 ? Market.CityMarketCatalog.Load().RequiredLevel : id==14 ? Trials.TrialPortalCatalog.Load().RequiredTeamLevel : id==15 ? Guardians.GuardianIslandCatalog.Load().RequiredTeamLevel : id==7 ? Portals.TimePortalCatalog.Load().RequiredTeamLevel :
                    id==18 ? Tournaments.TournamentCatalog.Load().RequiredTeamLevel : id==19 ? Dungeon.DungeonCatalog.Load().RequiredTeamLevel : id==22 ? Pets.PetCatalog.Load().OpenLevel : 1;
                return core.progress.Profile.teamLevel<level ? $"ур. {level}" : null;
            }
            core.view.NavigationMapView.ShowCityMap(core.CampaignFlow.ProfileText(),access,core.CampaignLoginCalendar.OpenLoginCalendar);
            core.CampaignEventNavigation.AddCityEventButtons();
            if(core.progress.CampaignProgressCampaignChapterNotices.PendingChapterAnnouncement>0) core.CampaignChapterNoticesComponent.ShowChapterAnnouncement(ShowCity);
        }

        internal void OpenCityBuilding(int id)
        {
            if (core.current!=CampaignScreen.City) return;
            string soundKey=id switch { 2=>"tap_arena",6=>"tap_aliance",7 or 14 or 15 or 19=>"tap_portal",9=>"tap_market",_=>"tap_gui" };
            core.CampaignAudio.audioPlayer.Interface(soundKey);
            switch (id)
            {
                case 1: ShowWorldMap(); break;
                case 2: core.CampaignTournament.tournamentOpen=false; core.CampaignArena.OpenArena(); break;
                case 3: core.CampaignEventNavigation.OpenSpaceport(); break;
                case 4: core.CampaignWorkshop.OpenWorkshop(false).Forget(); break;
                case 5: core.CampaignEnchanting.OpenEnchanting(CampaignScreen.City); break;
                case 6: core.CampaignGuildHydra.ShowGuilds(); break;
                case 7: portalFromCity=true; core.CampaignTimePortal.ShowTimePortal(); break;
                case 9: core.CityMarketScreen.OpenCityMarket(); break;
                case 14: trialFromCity=true; core.CampaignTrials.ShowTrialPortal(); break;
                case 15: guardianFromCity=true; core.CampaignGuardians.ShowGuardianIsland(); break;
                case 18: core.CampaignTournament.tournamentOpen=true; core.CampaignArena.OpenArena(); break;
                case 19: core.CampaignDungeon.ShowDungeon(); break;
                case 22: core.CampaignPetBuilding.OpenPetBuilding(); break;
                case 28: core.CampaignTitans.OpenTitanCollection(); break;
            }
        }

        internal void ShowWorldMap()
        {
            core.guilds?.Close();
            core.current=CampaignScreen.World;
            core.progress.NavigationMapsComponent.RememberMap(LandingMap.World,SavedChapter,SavedDifficulty);
            DrawWorldMap();
            core.CampaignChapterNoticesComponent.NoticeOnCampaignMap();
            if (core.progress.CampaignMapStoryComponent.HasSideIntroduction) core.CampaignMapStory.ShowSideIntroduction();
            else core.CampaignMapStory.ShowBookOnMap();
        }

        internal void DrawWorldMap()
        {
            if (core.CampaignFirstEpisode.OpeningChapterProfile()) core.CampaignFirstEpisode.OpeningArchipelago(false);
            else
            {
                var p=core.progress.Profile;
                core.campaign.TryGetTeamLevel(p.teamLevel,out var level);
                core.view.EpisodeMapPart.ShowOpeningArchipelago(CampaignStages(),p.energy+"/"+level.MaxEnergy,p.coins,SavedDifficulty,false,false,
                    false,core.CampaignFirstEpisodeBattle.episodeMuted,core.CampaignFirstEpisode.ToggleCampaignSound,null,null,ShowCity,chapterId:SavedChapter,matureMap:true);
            }
        }

        internal void SelectWorldChapter(int chapter)
        {
            if (core.current!=CampaignScreen.World || !core.campaign.Stages.Any(s=>s.ChapterId==chapter && core.progress.IsUnlocked(s))) return;
            int difficulty=chapter==SavedChapter ? SavedDifficulty : 1;
            if (!core.campaign.Stages.Any(s=>s.ChapterId==chapter && s.Level==difficulty && core.progress.IsUnlocked(s))) difficulty=1;
            core.progress.NavigationMapsComponent.RememberMap(LandingMap.Chapter,chapter,difficulty);
            core.CampaignFlow.ShowCampaign();
        }

        internal StageCard[] CampaignStages()
        {
            var p=core.progress.Profile;
            var task=p.introductoryBattleWon || p.completedStages.Contains(1)
                ? CampaignDialogueCatalog.Load().Next(p.completedStages) : null;
            return core.campaign.Stages.Select(s=>new StageCard {
                Id=s.Id, Name=s.DisplayName, Chapter=s.ChapterId, Number=s.StageNumber, ChapterName=s.ChapterName,
                Difficulty=s.Level, Unlocked=core.progress.IsUnlocked(s), Completed=p.completedStages.Contains(s.Id),
                Stars=p.CampaignStageStars.BestStageStars(s.Id), RegionLevelNeeded=RequiredTeamLevel(s.ChapterId),
                PrerequisiteDifficulty=core.campaign.TryGetStage(s.RequiredStageId,out var required) ? required.Level : 0,
                StoryBoss=s.Id==task?.StageId ? StoryBoss(s) : null
            }).ToArray();

            EpisodePortrait StoryBoss(CampaignStage selected)
            {
                var boss=selected.Waves.Select(w=>w.Enemies.FirstOrDefault(e=>e.ShowAsBoss)).LastOrDefault(e=>e!=null);
                return boss==null ? null : core.CampaignFirstEpisode.EpisodeUnit(boss.UnitId,boss.Level,boss.Stars);
            }

            int RequiredTeamLevel(int id)
            {
                int required=CampaignChapterNotices.Load().For(id)?.TeamLevel??0;
                return p.teamLevel<required && p.chapterAnnouncementsThrough<id ? required : 0;
            }
        }
    }
}
