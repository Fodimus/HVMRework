using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Presentation;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool portalFromCity, guardianFromCity, trialFromCity;
        int SavedChapter => Math.Max(1,progress.Profile.mapChapter);
        int SavedDifficulty => Math.Max(1,progress.Profile.mapDifficulty);

        void BindNavigation()
        {
            view.NavigationMapView.WorldMapRequested += ShowWorldMap;
            view.NavigationMapView.CityBuildingRequested += OpenCityBuilding;
            view.CityEventView.CityMailRequested += OpenCityMail;
            view.CityEventView.CityValorRequested += () => OpenCityValor(false);
            view.NavigationMapView.WorldChapterRequested += SelectWorldChapter;
            view.NavigationMapView.ChapterFocusChanged += (chapter, difficulty) =>
                progress.RememberMap(LandingMap.Chapter,chapter,difficulty);
        }

        void ReturnToMap()
        {
            if(progress.Profile.openChapterAnnouncement>0 && progress.PendingChapterAnnouncement>0)
            {
                // A fresh Player process has no previous canvas under the pending modal.
                switch(progress.Profile.landingMap)
                {
                    case LandingMap.City: ShowCity(); return;
                    case LandingMap.World: current=Screen.World; DrawWorldMap(); break;
                    default: current=Screen.Campaign; DrawChapterMap(); break;
                }
                if(ShowChapterAnnouncement(ReturnToMap)) return;
            }
            if (progress.HasBookIntroduction)
            {
                ShowCampaign();
                return;
            }
            if (progress.HasSideIntroduction)
            {
                ShowWorldMap();
                return;
            }
            switch (progress.Profile.landingMap)
            {
                case LandingMap.City: ShowCity(); break;
                case LandingMap.World: ShowWorldMap(); break;
                default: ShowCampaign(); break;
            }
        }

        void ShowCity()
        {
            guilds?.Close();
            current = Screen.City;
            portalFromCity = guardianFromCity = trialFromCity = false;
            progress.RememberMap(LandingMap.City,SavedChapter,SavedDifficulty);
            var arena = progress.GetArenaTraining();
            string access(int id)
            {
                if(id==6 && progress.Profile.teamLevel<GuildTeamLevel) return $"ур. {GuildTeamLevel}";
                if (id==3 && progress.Profile.teamLevel<CityEvents.CityEventCatalog.Load().spaceportLevel)
                    return $"ур. {CityEvents.CityEventCatalog.Load().spaceportLevel}";
                if(id==28 && progress.Profile.teamLevel<Titans.TitanCollectionCatalog.OpenLevel)
                    return $"ур. {Titans.TitanCollectionCatalog.OpenLevel}";
                if(id==5 && progress.Profile.teamLevel<Items.EquipmentEnchantmentCatalog.Load().OpenLevel)
                    return $"ур. {Items.EquipmentEnchantmentCatalog.Load().OpenLevel}";
                if (id==2 && !arena.IsAccessible) return $"ур. {arena.RequiredTeamLevel}";
                int level = id==9 ? Market.CityMarketCatalog.Load().RequiredLevel : id==14 ? Trials.TrialPortalCatalog.Load().RequiredTeamLevel : id==15 ? Guardians.GuardianIslandCatalog.Load().RequiredTeamLevel : id==7 ? Portals.TimePortalCatalog.Load().RequiredTeamLevel :
                    id==18 ? Tournaments.TournamentCatalog.Load().RequiredTeamLevel : id==19 ? Dungeon.DungeonCatalog.Load().RequiredTeamLevel : id==22 ? Pets.PetCatalog.Load().OpenLevel : 1;
                return progress.Profile.teamLevel<level ? $"ур. {level}" : null;
            }
            view.NavigationMapView.ShowCityMap(ProfileText(),access,OpenLoginCalendar);
            AddCityEventButtons();
            if(progress.PendingChapterAnnouncement>0) ShowChapterAnnouncement(ShowCity);
        }

        void OpenCityBuilding(int id)
        {
            if (current!=Screen.City) return;
            string soundKey=id switch { 2=>"tap_arena",6=>"tap_aliance",7 or 14 or 15 or 19=>"tap_portal",9=>"tap_market",_=>"tap_gui" };
            audioPlayer.Interface(soundKey);
            switch (id)
            {
                case 1: ShowWorldMap(); break;
                case 2: tournamentOpen=false; OpenArena(); break;
                case 3: OpenSpaceport(); break;
                case 4: OpenWorkshop(false); break;
                case 5: OpenEnchanting(Screen.City); break;
                case 6: ShowGuilds(); break;
                case 7: portalFromCity=true; ShowTimePortal(); break;
                case 9: OpenCityMarket(); break;
                case 14: trialFromCity=true; ShowTrialPortal(); break;
                case 15: guardianFromCity=true; ShowGuardianIsland(); break;
                case 18: tournamentOpen=true; OpenArena(); break;
                case 19: ShowDungeon(); break;
                case 22: OpenPetBuilding(); break;
                case 28: OpenTitanCollection(); break;
            }
        }

        void ShowWorldMap()
        {
            guilds?.Close();
            current=Screen.World;
            progress.RememberMap(LandingMap.World,SavedChapter,SavedDifficulty);
            DrawWorldMap();
            NoticeOnCampaignMap();
            if (progress.HasSideIntroduction) ShowSideIntroduction();
            else ShowBookOnMap();
        }

        void DrawWorldMap()
        {
            if (OpeningChapterProfile()) OpeningArchipelago(false);
            else
            {
                var p=progress.Profile;
                campaign.TryGetTeamLevel(p.teamLevel,out var level);
                view.EpisodeMapPart.ShowOpeningArchipelago(CampaignStages(),p.energy+"/"+level.MaxEnergy,p.coins,SavedDifficulty,false,false,
                    false,episodeMuted,ToggleCampaignSound,null,null,ShowCity,chapterId:SavedChapter,matureMap:true);
            }
        }

        void SelectWorldChapter(int chapter)
        {
            if (current!=Screen.World || !campaign.Stages.Any(s=>s.ChapterId==chapter && progress.IsUnlocked(s))) return;
            int difficulty=chapter==SavedChapter ? SavedDifficulty : 1;
            if (!campaign.Stages.Any(s=>s.ChapterId==chapter && s.Level==difficulty && progress.IsUnlocked(s))) difficulty=1;
            progress.RememberMap(LandingMap.Chapter,chapter,difficulty);
            ShowCampaign();
        }

        StageCard[] CampaignStages()
        {
            var p=progress.Profile;
            var task=p.introductoryBattleWon || p.completedStages.Contains(1)
                ? CampaignDialogueCatalog.Load().Next(p.completedStages) : null;
            return campaign.Stages.Select(s=>new StageCard {
                Id=s.Id, Name=s.DisplayName, Chapter=s.ChapterId, Number=s.StageNumber, ChapterName=s.ChapterName,
                Difficulty=s.Level, Unlocked=progress.IsUnlocked(s), Completed=p.completedStages.Contains(s.Id),
                Stars=p.BestStageStars(s.Id), RegionLevelNeeded=RequiredTeamLevel(s.ChapterId),
                PrerequisiteDifficulty=campaign.TryGetStage(s.RequiredStageId,out var required) ? required.Level : 0,
                StoryBoss=s.Id==task?.StageId ? StoryBoss(s) : null
            }).ToArray();

            EpisodePortrait StoryBoss(CampaignStage selected)
            {
                var boss=selected.Waves.Select(w=>w.Enemies.FirstOrDefault(e=>e.ShowAsBoss)).LastOrDefault(e=>e!=null);
                return boss==null ? null : EpisodeUnit(boss.UnitId,boss.Level,boss.Stars);
            }

            int RequiredTeamLevel(int id)
            {
                int required=CampaignChapterNotices.Load().For(id)?.TeamLevel??0;
                return p.teamLevel<required && p.chapterAnnouncementsThrough<id ? required : 0;
            }
        }
    }
}
