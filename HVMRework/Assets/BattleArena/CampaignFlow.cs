using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Items;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Ports;
using BattleArena.Progression;
using UnityEngine;
using Zenject;

namespace BattleArena
{
    internal sealed class CampaignFlow
    {

        readonly CampaignScene core;
        internal CampaignFlow(CampaignScene core) => this.core = core;
        internal void ShowError(Exception error)
        {
            if (error is IOException || error is InvalidOperationException)
                Debug.LogWarning(error.Message);
            else Debug.LogException(error);
            core.current = CampaignScreen.Result;
            core.view.CampaignMenuView.ShowResult(new ResultPage { StageName = core.stage?.DisplayName ?? "Кампания",
                Summary = error.Message, Reward = "", CanContinue = false });
        }
        // The top bar reads the balances from the wallet (GreenT Currency) after publishing the profile's values,
        // and its wording from the localization dictionary.
        internal string ProfileText()
        {
            var profile = core.progress.Profile;
            core.wallet.Publish(Currencies.Gold, profile.coins);
            core.wallet.Publish(Currencies.Gems, profile.gems);
            core.wallet.Publish(Currencies.Energy, profile.energy);
            var format = core.localization.TryGet("hud.profile", out var text) ? text : "Отряд · ур. {0}    Золото {1}    Энергия {2}";
            return string.Format(format, profile.teamLevel, core.wallet.Balance(Currencies.Gold), core.wallet.Balance(Currencies.Energy));
        }
        internal void ShowCampaign()
        {
            core.CampaignItemSourceScreen.sourceBattleStage = 0;
            core.CampaignHeroDetails.stageFromStoneSources=0;
            core.guilds?.Close();
            core.current = CampaignScreen.Campaign;
            core.progress.NavigationMapsComponent.RememberMap(LandingMap.Chapter,core.CampaignNavigation.SavedChapter,core.CampaignNavigation.SavedDifficulty);
            DrawChapterMap();
            core.CampaignChapterNoticesComponent.NoticeOnCampaignMap();
            core.CampaignMapStory.ShowBookOnMap();
        }
        internal void DrawChapterMap()
        {
            core.view.CampaignMenuView.FocusCampaignStage(core.CampaignNavigation.SavedChapter,core.CampaignNavigation.SavedDifficulty);
            if (core.CampaignFirstEpisode.OpeningChapterProfile()) core.CampaignFirstEpisode.OpeningArchipelago(true);
            else
            {
                var p=core.progress.Profile;
                core.campaign.TryGetTeamLevel(p.teamLevel,out var level);
                core.view.CampaignMenuView.ShowCampaign(new CampaignPage
                {
                    Stages=core.CampaignNavigation.CampaignStages(), Energy=p.energy+"/"+level.MaxEnergy, Gold=p.coins,
                    Muted=core.CampaignFirstEpisodeBattle.episodeMuted, ToggleSound=core.CampaignFirstEpisode.ToggleCampaignSound, Drops=core.CampaignFirstEpisode.CampaignPreviewDrops,
                    OpenSecretMission=p.forbiddenBookIntroduction>=5 ? () => core.CampaignMapStory.OpenSecretMission(true) : null,
                    SecretMissionTimeLeft=()=>core.progress.CampaignMapStoryComponent.SecretMissionSecondsLeft
                });
            }
        }
        internal void Back()
        {
            if(core.view.MissionHintsPart.CloseMissionHint()) return;
            if(core.current==CampaignScreen.CollectionHero && core.view.CollectionHeroTabs.CloseHeroRuneSummary()) return;
            if(core.current==CampaignScreen.CollectionHero && core.view.HeroAppearancesPart.CloseHeroAppearances()) return;
            if (core.CampaignMercenarySelection.ReturnFromHireChild()) return;
            if(core.current==CampaignScreen.Squad && core.view.CampaignSquadPetsView.CloseSquadPets()) return;
            if (core.current == CampaignScreen.Bag && core.CampaignBagRelics.choosingRelic != null) { core.CampaignBagRelics.ShowBagRelics(core.CampaignBagRelics.choosingRelic); return; }
            if(core.current == CampaignScreen.CampaignRaidReceipt) { core.CampaignAutoBattleComponent.CollectRaidReceipt(); return; }
            if(core.current is CampaignScreen.World or CampaignScreen.Campaign && core.view.RegionAtlasPart.CloseRegionLock()) return;
            if(core.current==CampaignScreen.ChapterNotice) { core.CampaignChapterNoticesComponent.dismissChapterNotice?.Invoke(); return; }
            if(core.current==CampaignScreen.Guilds && core.view.GuildView.BackFromGuildChild()) return;
            if (core.CampaignEventNavigation.BackFromCityEvent()) return;
            if (core.current is CampaignScreen.MapStory or CampaignScreen.SecretMission or CampaignScreen.SecretBook) return;
            if(core.current==CampaignScreen.Squad && core.CampaignFirstEpisode.episodeTeamVisible){ core.CampaignFirstEpisode.ShowEpisodeCard(); return; }
            if (core.CampaignTitans.BackFromTitans()) return;
            if (core.current == CampaignScreen.DungeonMarket) { core.DungeonMarketScreen.LeaveDungeonMarket(); return; }
            if (core.CampaignDungeon.BackFromDungeon()) return;
            if (core.current==CampaignScreen.LoginCalendar) { core.CampaignLoginCalendar.BackFromLoginCalendar(); return; }
            if (core.current == CampaignScreen.WorkshopLoot) { core.CampaignWorkshop.DrawWorkshop(""); return; }
            if (core.current == CampaignScreen.Workshop)
            {
                if (core.CampaignWorkshop.workshopFromDaily) core.CampaignQuestsScreen.ShowDailyQuests("",core.view.QuestView.LastQuestPosition); else core.CampaignNavigation.ShowCity();
                return;
            }
            if (core.current == CampaignScreen.DailyChestLoot) { core.CampaignQuestsScreen.ShowDailyQuests("",core.view.QuestView.LastQuestPosition); return; }
            if (core.CampaignQuestsScreen.guardianFromDailyQuest && (core.current == CampaignScreen.GuardianIsland || core.current == CampaignScreen.GuardianResult))
            {
                core.CampaignQuestsScreen.guardianFromDailyQuest=false;
                core.CampaignQuestsScreen.ShowDailyQuests("",core.view.QuestView.LastQuestPosition);
                return;
            }
            if (core.current == CampaignScreen.Pets) { core.CampaignPetBuilding.BackFromPets(); return; }
            if (core.current==CampaignScreen.AudioSettings) { core.CampaignAudio.SaveAudio(); core.CampaignNavigation.ShowCity(); return; }
            if (core.current==CampaignScreen.CityMarket || core.current==CampaignScreen.ArenaMarket) { core.CityMarketScreen.LeaveCityMarket(); return; }
            if (core.current==CampaignScreen.ArenaChests) { core.CampaignArenaChests.LeaveArenaChests(); return; }
            if (core.CampaignTrials.ReturnToTrialQuestJournal()) return;
            if (core.current==CampaignScreen.ArenaLadder) { core.CampaignArena.OpenArena(); return; }
            if (core.current==CampaignScreen.TrialSquad || core.current==CampaignScreen.TrialResult) { core.CampaignTrials.ShowTrialPortal(); return; }
            if (core.current==CampaignScreen.TrialPortal) { if (core.CampaignNavigation.trialFromCity) core.CampaignNavigation.ShowCity(); else core.CampaignActivitiesComponent.ShowActivities(); return; }
            if (core.current==CampaignScreen.GuardianSquad || core.current==CampaignScreen.GuardianResult) { core.CampaignGuardians.ShowGuardianIsland(); return; }
            if (core.current==CampaignScreen.GuardianIsland) { if (core.CampaignNavigation.guardianFromCity) core.CampaignNavigation.ShowCity(); else core.CampaignActivitiesComponent.ShowActivities(); return; }
            if (core.CampaignItemSourceScreen.LeaveEquipmentSourceRoute()) return;
            if (core.current == CampaignScreen.City) return;
            if (core.current == CampaignScreen.World) { core.CampaignNavigation.ShowCity(); return; }
            if (core.current == CampaignScreen.Campaign) { core.CampaignNavigation.ShowWorldMap(); return; }
            if (core.current == CampaignScreen.TimePortal && core.CampaignNavigation.portalFromCity) { core.CampaignNavigation.ShowCity(); return; }
            if (core.CampaignWindowNavigation.TryReturnFromWindow()) return;
            if (core.current == CampaignScreen.TrophyRoad || core.current == CampaignScreen.IntroQuests) { core.CampaignTrophyRoadScreen.ReturnFromCampaignTrophyRoad(); return; }
            if (core.current == CampaignScreen.HydraHub) { core.CampaignGuildHydra.ShowGuilds(); return; }
            if (core.current == CampaignScreen.HydraSquad || core.current == CampaignScreen.HydraResult || core.current == CampaignScreen.HydraRanking) { core.CampaignGuildHydra.OpenHydra(); return; }
            if (core.current == CampaignScreen.PortalSquad || core.current == CampaignScreen.PortalResult) { core.CampaignTimePortal.ShowTimePortal(); return; }
            if (core.current == CampaignScreen.BossRaidSquad || core.current == CampaignScreen.BossRaidResult || core.current == CampaignScreen.BossRaidChest) { core.CampaignBossRaid.ShowBossRaid(); return; }
            if (core.current == CampaignScreen.TimePortal || core.current == CampaignScreen.BossRaid) { core.CampaignActivitiesComponent.ShowActivities(); return; }
            if (core.current == CampaignScreen.QuantumExchange) { core.CampaignBagQuantum.ShowQuantumHeroes(core.CampaignBag.selectedBagItem); return; }
            if (core.current == CampaignScreen.ItemSale && core.CampaignBagRunes.runeSaleFromTools) { core.CampaignBagRunes.ShowRuneTools(2); return; }
            if (core.current == CampaignScreen.QuantumHeroes || core.current == CampaignScreen.ItemSale || core.current == CampaignScreen.BagPotion || core.current == CampaignScreen.BagFragments) { core.CampaignBag.ShowBag(core.CampaignBag.selectedBagItem); return; }
            if (core.current == CampaignScreen.Enchanting) { core.CampaignEnchanting.LeaveEnchanting(); return; }
            if (core.CampaignArena.IsArenaScreen()) { core.CampaignArena.LeaveArenaScreen(); return; }
            if (core.current==CampaignScreen.HeroSheet || core.current==CampaignScreen.StoneSources) { core.CampaignHeroDetails.ReturnToCollection(); return; }
            if (core.current==CampaignScreen.Squad && core.CampaignHeroDetails.stageFromStoneSources==core.stage?.Id)
            {
                core.CampaignHeroDetails.stageFromStoneSources=0;
                core.CampaignHeroDetails.ShowStoneSources();
                return;
            }
            if (core.progress == null || core.current == CampaignScreen.Battle || core.current == CampaignScreen.Campaign) return;
            if (core.current==CampaignScreen.RankResult) { core.HeroEquipmentScreen.ShowEquipment(core.inspectingHero); return; }
            if (core.current==CampaignScreen.Crafting) { core.CampaignCrafting.LeaveCrafting(); return; }
            if (core.current==CampaignScreen.Potions)
            {
                if (core.CampaignPotions.potionsFromSkills) core.HeroSkillsScreen.ShowSkills(core.inspectingHero); else core.HeroEquipmentScreen.ShowEquipment(core.inspectingHero);
                return;
            }
            if (core.current == CampaignScreen.EquipAll) { core.HeroEquipmentScreen.ShowEquipment(core.inspectingHero); return; }
            if (core.current == CampaignScreen.Result && !core.progress.CampaignMapStoryComponent.HasBookIntroduction && core.CampaignQuestsScreen.OpenEarnedReward()) return;
            core.CampaignNavigation.ReturnToMap();
        }
        internal void Continue()
        {
            if (core.current != CampaignScreen.Result || core.progress == null) return;
            if (core.progress.CampaignProgressCampaignChapterNotices.PendingChapterAnnouncement>0 && core.CampaignChapterNoticesComponent.ShowChapterAnnouncement(() => { core.current=CampaignScreen.Result; Continue(); })) return;
            if (core.CampaignItemSourceScreen.LeaveEquipmentSourceRoute()) return;
            if (core.progress.CampaignMapStoryComponent.HasBookIntroduction) ShowCampaign();
            else if (NeedsTutorialEquipment()) core.HeroEquipmentScreen.ShowEquipment(1);
            else if (core.CampaignQuestsScreen.OpenEarnedReward()) return;
            else if (core.stage != null && core.campaign.TryGetNextStage(core.stage.Id, out var next) && core.progress.IsUnlocked(next))
                core.SquadScreen.ShowSquad(next.Id);
            else ShowCampaign();
        }
        internal bool NeedsTutorialEquipment()
        {
            var p = core.progress.Profile;
            return p.introductoryBattleWon && p.Hero(1) != null && p.Hero(1).rank == 1 && !p.Hero(1).equipment.Contains(102)
                && p.items.Any(i => i.id == 102 && i.count > 0);
        }
        internal void Retry()
        {
            if (core.current == CampaignScreen.PortalResult) { core.CampaignTimePortal.ShowPortalSquad(core.stage.Id); return; }
            if (core.current == CampaignScreen.BossRaidResult) { core.CampaignBossRaid.ShowBossRaidSquad(core.stage.Id); return; }
            if (core.current == CampaignScreen.TrialResult) { core.CampaignTrials.ShowTrialSquad(core.stage.Id); return; }
            if (core.current == CampaignScreen.GuardianResult) { core.CampaignGuardians.ShowGuardianSquad(core.stage.Id); return; }
            if (core.current == CampaignScreen.Result && core.progress != null && core.stage != null) core.SquadScreen.ShowSquad(core.stage.Id);
        }
    }
}
