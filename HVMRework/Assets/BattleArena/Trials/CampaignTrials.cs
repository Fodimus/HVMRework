using System;
using BattleArena.Combat;
using BattleArena.Presentation;
using BattleArena.Progression;
using BattleArena.Trials;

namespace BattleArena
{
    internal sealed class CampaignTrials
    {

        readonly CampaignGame core;
        internal CampaignTrials(CampaignGame core) => this.core = core;
        internal int selectedTrialStage;
        internal long displayedTrialDay;
        internal bool trialFromDailyQuest;
        internal void BindTrialPortal()
        {
            core.view.TrialPortalView.TrialPortalRequested += () => { trialFromDailyQuest=false; ShowTrialPortal(); };
            core.view.QuestView.DailyTrialRequested += islandId =>
            {
                if (core.current!=CampaignGameScreen.Quests || !core.CampaignQuestsScreen.dailyQuestTab) return;
                var timePortal=Portals.TimePortalCatalog.Load();
                if (timePortal.TryGetStage(islandId,out _) && timePortal.IsUnlocked(core.progress.Profile.teamLevel))
                {
                    trialFromDailyQuest=true;
                    core.CampaignNavigation.portalFromCity=false;
                    core.CampaignTimePortal.ShowPortalSquad(islandId);
                    return;
                }
                if (!core.progress.TrialPortalProgress.CanEnterTrial(core.progress.Profile,islandId)) return;
                trialFromDailyQuest=true;
                core.CampaignNavigation.trialFromCity=false;
                selectedTrialStage=islandId;
                ShowTrialPortal();
            };
            core.view.TrialPortalView.TrialStageSelected += id => { selectedTrialStage=id; ShowTrialPortal(); };
            core.view.TrialPortalView.TrialFightSelected += ShowTrialSquad;
        }

        internal bool ReturnToTrialQuestJournal()
        {
            if (!trialFromDailyQuest || core.current!=CampaignGameScreen.TrialPortal && core.current!=CampaignGameScreen.TrialResult &&
                core.current!=CampaignGameScreen.PortalSquad && core.current!=CampaignGameScreen.PortalResult && core.current!=CampaignGameScreen.TimePortal) return false;
            trialFromDailyQuest=false;
            core.CampaignQuestsScreen.ShowDailyQuests("",core.view.QuestView.LastQuestPosition);
            return true;
        }

        internal void ShowTrialPortal()
        {
            core.current = CampaignGameScreen.TrialPortal;
            var catalog = TrialPortalCatalog.Load();
            if (!catalog.TryGetStage(selectedTrialStage,out var island,out var selected))
            {
                island = catalog.Islands[0]; selected=island.Stages[0];
            }
            selectedTrialStage=selected.Id;
            displayedTrialDay=core.progress.TrialPortalProgress.TrialDay;
            core.view.TrialPortalView.ShowTrialPortal(core.ProfileText(),core.progress.Profile,catalog,island,selected,displayedTrialDay);
        }

        internal void ShowTrialSquad(int id)
        {
            if (!core.progress.TrialPortalProgress.CanEnterTrial(core.progress.Profile,id) ||
                !TrialPortalCatalog.Load().TryGetStage(id,out var island,out core.stage)) return;
            core.current=CampaignGameScreen.TrialSquad; selectedTrialStage=id;
            var final = core.stage.Waves[core.stage.Waves.Length-1].Enemies;
            var boss = Array.Find(final,e=>e.IsBoss) ?? final[0];
            core.view.CampaignMenuView.ShowSquad(new SquadPage {StageName=$"{island.Name} · ступень {core.stage.Level}",Profile=core.ProfileText(),
                Capacity=5,Boss=core.CampaignArena.ArenaCard(boss.UnitId,boss.Level),Fighters=core.SquadCards(core.progress.Profile),
                CanFight=core.progress.Profile.team.Length>0});
        }

        internal void ResumeTrial()
        {
            selectedTrialStage=core.progress.Profile.attempt.stageId;
            if (!TrialPortalCatalog.Load().TryGetStage(selectedTrialStage,out _,out core.stage))
                throw new InvalidOperationException("Не найдена сохранённая ступень испытания.");
            core.current=CampaignGameScreen.TrialSquad;
            core.StartBattle();
        }

        internal void ShowTrialImpact(BattleEvent e)
        {
            if (e.Target==null || core.progress?.Profile.attempt?.Kind!=StageAttemptKind.TrialPortal) return;
            var wave=core.stage.Waves[core.battle.WaveNumber-1];
            if (e.Kind==BattleEventKind.Damage && e.Actor==null && wave.TrialHealthSupply<0)
                core.view.TrialPortalView.ShowTrialEffect(true,core.SideIndex(e.Target),"Яд −"+Math.Ceiling(e.Amount));
            else if (e.Kind==BattleEventKind.Absorb && e.Target.IsEnemy && wave.TrialImmuneDamageType!=0 &&
                core.fighters.TryGetSkill(e.SkillId,out var skill) && skill.Fields.TryGetNumber("damage_type",out double type) &&
                type==wave.TrialImmuneDamageType)
                core.view.TrialPortalView.ShowTrialEffect(false,core.SideIndex(e.Target),"Иммунитет");
        }

        internal void ConcludeTrial(bool won)
        {
            TrialPortalCatalog.Load().TryGetStage(core.stage.Id,out var island,out _);
            int amount=core.progress.TrialPortalProgress.FinishTrial(core.stage.Id,core.attemptToken,won);
            core.current=CampaignGameScreen.TrialResult;
            if (won && core.rewardSound) core.sound.PlayOneShot(core.rewardSound,.5f);
            var receipt=core.progress.IslandJourney.LastIslandReceipt;
            string reward = amount>0 ? receipt.Text :
                won ? "Награда за эту ступень уже получена сегодня." : "Попробуйте другой состав отряда.";
            if (won && receipt.TeamExperience>0) reward+=$"\nОпыт команды +{receipt.TeamExperience} · каждому герою +{receipt.HeroExperienceEach}";
            core.view.CampaignMenuView.ShowResult(new ResultPage {Victory=won,StageName=island.Name,Summary=$"Ступень {core.stage.Level}  ·  Волна {core.battle.WaveNumber}/3",
                Reward=reward,BackText=trialFromDailyQuest?"К заданию":"К испытаниям"});
        }
    }
}
