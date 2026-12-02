using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Portals;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        long displayedPortalDay;
        readonly System.Collections.Generic.Dictionary<int,int> selectedPortalTiers=new System.Collections.Generic.Dictionary<int,int>();

        void ShowTimePortal()
        {
            current = Screen.TimePortal;
            var catalog = TimePortalCatalog.Load();
            var p = progress.Profile;
            displayedPortalDay = CampaignProgress.PortalDay;
            var cards = catalog.Stages.Select(island =>
            {
                var (rule,_)=IslandRules.Get(island.ExerciseId);
                int tier=selectedPortalTiers.TryGetValue(rule.Id,out var choice) ? choice :
                    Math.Max(1,p.IslandVisit(rule,displayedPortalDay).bestTier);
                var selected=rule.Stages[tier-1];
                var fight=IslandBattleCatalog.GetStage(selected.Id);
                ItemCatalog.Load().TryGetItem(selected.Rewards[0].ItemId, out var item);
                var finalWave = fight.Waves.Last();
                var boss = finalWave.Enemies.FirstOrDefault(enemy => enemy.IsBoss);
                string bossName = boss != null && fighters.TryGetFighter(boss.UnitId, out var fighter)
                    ? fighter.DisplayName : "";
                return new PortalIslandCard
                {
                    Id = fight.Id, NodeId=rule.Id, Tier=tier, TierCount=rule.Stages.Length, Name = rule.Name, BossName = bossName,
                    BossPortrait = boss == null ? null : Portrait(boss.UnitId),
                    WaveCount = fight.Waves.Length, EnemyLevel = finalWave.Enemies[0].Level,
                    RewardName = string.Join("    ·    ",selected.Rewards.Select(r=>r.Display)), RewardIcon = ItemIcon(item),
                    Remaining = CampaignProgress.IslandAttemptsLeft(p, rule, displayedPortalDay),
                    Schedule=rule.Schedule, Gate=CampaignProgress.IslandEntryRequirement(p,rule,selected,displayedPortalDay),
                    TeamXp=selected.TeamXp,HeroXp=selected.HeroXp,DailyLimit = rule.Limit
                };
            }).ToArray();
            view.TimePortalView.ShowTimePortal(ProfileText(), p.teamLevel, catalog.RequiredTeamLevel, cards,(node,tier)=>
            {
                selectedPortalTiers[node]=tier;
                ShowTimePortal();
            });
        }

        void ShowPortalSquad(int id)
        {
            var catalog = TimePortalCatalog.Load();
            if (progress.Profile.teamLevel < catalog.RequiredTeamLevel || !catalog.TryGetStage(id, out var island)) return;
            var (rule,tier)=IslandRules.Get(id);
            selectedPortalTiers[rule.Id]=tier.Tier;
            var p = progress.Profile;
            if (CampaignProgress.IslandEntryRequirement(p,rule,tier,CampaignProgress.PortalDay)!=null) { ShowTimePortal(); return; }
            stage = island.Battle;
            current = Screen.PortalSquad;
            view.CampaignMenuView.ShowSquad(new SquadPage { StageName = stage.Name, Profile = ProfileText(), Capacity = 5,
                Boss = CampaignBossCard(stage), Fighters = SquadCards(p), CanFight = p.team.Length > 0 });
        }

        void ResumeTimePortal()
        {
            if (!TimePortalCatalog.Load().TryGetStage(progress.Profile.attempt.stageId, out var island))
                throw new InvalidOperationException("Для сохранённой попытки не найден остров Портала времени.");
            stage = island.Battle;
            current = Screen.PortalSquad;
            StartBattle();
        }

        void ConcludeTimePortal(bool won)
        {
            progress.FinishTimePortal(stage.Id, attemptToken, won);
            var receipt=progress.LastIslandReceipt;
            current = Screen.PortalResult;
            if (won && rewardSound) sound.PlayOneShot(rewardSound, .5f);
            view.CampaignMenuView.ShowResult(new ResultPage { Victory = won, StageName = stage.Name,
                Summary = $"Волна {battle.WaveNumber} из {battle.WaveCount}",
                Reward = won ? receipt.Text+(receipt.TeamExperience>0 ?
                    $"\nОпыт команды +{receipt.TeamExperience} · каждому герою +{receipt.HeroExperienceEach}" : "")
                    : "Можно повторить бой с другим отрядом.",
                BackText = trialFromDailyQuest ? "К заданию" : "К островам" });
        }
    }
}
