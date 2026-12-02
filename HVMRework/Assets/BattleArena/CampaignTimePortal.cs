using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Portals;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignTimePortal
    {

        readonly CampaignScene core;
        internal CampaignTimePortal(CampaignScene core) => this.core = core;
        internal long displayedPortalDay;
        internal         readonly System.Collections.Generic.Dictionary<int,int> selectedPortalTiers=new System.Collections.Generic.Dictionary<int,int>();

        internal void ShowTimePortal()
        {
            core.current = CampaignScreen.TimePortal;
            var catalog = TimePortalCatalog.Load();
            var p = core.progress.Profile;
            displayedPortalDay = core.progress.TimePortalProgress.PortalDay;
            var cards = catalog.Stages.Select(island =>
            {
                var (rule,_)=IslandRules.Get(island.ExerciseId);
                int tier=selectedPortalTiers.TryGetValue(rule.Id,out var choice) ? choice :
                    Math.Max(1,p.IslandJourneyComponent.IslandVisit(rule,displayedPortalDay).bestTier);
                var selected=rule.Stages[tier-1];
                var fight=IslandBattleCatalog.GetStage(selected.Id);
                ItemCatalog.Load().TryGetItem(selected.Rewards[0].ItemId, out var item);
                var finalWave = fight.Waves.Last();
                var boss = finalWave.Enemies.FirstOrDefault(enemy => enemy.IsBoss);
                string bossName = boss != null && core.fighters.TryGetFighter(boss.UnitId, out var fighter)
                    ? fighter.DisplayName : "";
                return new PortalIslandCard
                {
                    Id = fight.Id, NodeId=rule.Id, Tier=tier, TierCount=rule.Stages.Length, Name = rule.Name, BossName = bossName,
                    BossPortrait = boss == null ? null : core.HeroCards.Portrait(boss.UnitId),
                    WaveCount = fight.Waves.Length, EnemyLevel = finalWave.Enemies[0].Level,
                    RewardName = string.Join("    ·    ",selected.Rewards.Select(r=>r.Display)), RewardIcon = core.HeroCards.ItemIcon(item),
                    Remaining = global::BattleArena.Progression.IslandJourney.IslandAttemptsLeft(p, rule, displayedPortalDay),
                    Schedule=rule.Schedule, Gate=global::BattleArena.Progression.IslandJourney.IslandEntryRequirement(p,rule,selected,displayedPortalDay),
                    TeamXp=selected.TeamXp,HeroXp=selected.HeroXp,DailyLimit = rule.Limit
                };
            }).ToArray();
            core.view.TimePortalView.ShowTimePortal(core.CampaignFlow.ProfileText(), p.teamLevel, catalog.RequiredTeamLevel, cards,(node,tier)=>
            {
                selectedPortalTiers[node]=tier;
                ShowTimePortal();
            });
        }

        internal void ShowPortalSquad(int id)
        {
            var catalog = TimePortalCatalog.Load();
            if (core.progress.Profile.teamLevel < catalog.RequiredTeamLevel || !catalog.TryGetStage(id, out var island)) return;
            var (rule,tier)=IslandRules.Get(id);
            selectedPortalTiers[rule.Id]=tier.Tier;
            var p = core.progress.Profile;
            if (global::BattleArena.Progression.IslandJourney.IslandEntryRequirement(p,rule,tier,core.progress.TimePortalProgress.PortalDay)!=null) { ShowTimePortal(); return; }
            core.stage = island.Battle;
            core.current = CampaignScreen.PortalSquad;
            core.view.CampaignMenuView.ShowSquad(new SquadPage { StageName = core.stage.Name, Profile = core.CampaignFlow.ProfileText(), Capacity = 5,
                Boss = core.CampaignBossViewComponent.CampaignBossCard(core.stage), Fighters = core.SquadScreen.SquadCards(p), CanFight = p.team.Length > 0 });
        }

        internal void ResumeTimePortal()
        {
            if (!TimePortalCatalog.Load().TryGetStage(core.progress.Profile.attempt.stageId, out var island))
                throw new InvalidOperationException("Для сохранённой попытки не найден остров Портала времени.");
            core.stage = island.Battle;
            core.current = CampaignScreen.PortalSquad;
            core.BattleFlow.StartBattle();
        }

        internal void ConcludeTimePortal(bool won)
        {
            core.progress.TimePortalProgress.FinishTimePortal(core.stage.Id, core.attemptToken, won);
            var receipt=core.progress.IslandJourney.LastIslandReceipt;
            core.current = CampaignScreen.PortalResult;
            if (won && core.rewardSound) core.sound.PlayOneShot(core.rewardSound, .5f);
            core.view.CampaignMenuView.ShowResult(new ResultPage { Victory = won, StageName = core.stage.Name,
                Summary = $"Волна {core.battle.WaveNumber} из {core.battle.WaveCount}",
                Reward = won ? receipt.Text+(receipt.TeamExperience>0 ?
                    $"\nОпыт команды +{receipt.TeamExperience} · каждому герою +{receipt.HeroExperienceEach}" : "")
                    : "Можно повторить бой с другим отрядом.",
                BackText = core.CampaignTrials.trialFromDailyQuest ? "К заданию" : "К островам" });
        }
    }
}
