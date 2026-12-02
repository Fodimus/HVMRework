using System;
using BattleArena.Combat;
using BattleArena.Presentation;
using BattleArena.Progression;
using BattleArena.Trials;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int selectedTrialStage;
        long displayedTrialDay;
        bool trialFromDailyQuest;
        void BindTrialPortal()
        {
            view.TrialPortalView.TrialPortalRequested += () => { trialFromDailyQuest=false; ShowTrialPortal(); };
            view.QuestView.DailyTrialRequested += islandId =>
            {
                if (current!=Screen.Quests || !dailyQuestTab) return;
                var timePortal=Portals.TimePortalCatalog.Load();
                if (timePortal.TryGetStage(islandId,out _) && timePortal.IsUnlocked(progress.Profile.teamLevel))
                {
                    trialFromDailyQuest=true;
                    portalFromCity=false;
                    ShowPortalSquad(islandId);
                    return;
                }
                if (!CampaignProgress.CanEnterTrial(progress.Profile,islandId)) return;
                trialFromDailyQuest=true;
                trialFromCity=false;
                selectedTrialStage=islandId;
                ShowTrialPortal();
            };
            view.TrialPortalView.TrialStageSelected += id => { selectedTrialStage=id; ShowTrialPortal(); };
            view.TrialPortalView.TrialFightSelected += ShowTrialSquad;
        }

        bool ReturnToTrialQuestJournal()
        {
            if (!trialFromDailyQuest || current!=Screen.TrialPortal && current!=Screen.TrialResult &&
                current!=Screen.PortalSquad && current!=Screen.PortalResult && current!=Screen.TimePortal) return false;
            trialFromDailyQuest=false;
            ShowDailyQuests("",view.QuestView.LastQuestPosition);
            return true;
        }

        void ShowTrialPortal()
        {
            current = Screen.TrialPortal;
            var catalog = TrialPortalCatalog.Load();
            if (!catalog.TryGetStage(selectedTrialStage,out var island,out var selected))
            {
                island = catalog.Islands[0]; selected=island.Stages[0];
            }
            selectedTrialStage=selected.Id;
            displayedTrialDay=CampaignProgress.TrialDay;
            view.TrialPortalView.ShowTrialPortal(ProfileText(),progress.Profile,catalog,island,selected,displayedTrialDay);
        }

        void ShowTrialSquad(int id)
        {
            if (!CampaignProgress.CanEnterTrial(progress.Profile,id) ||
                !TrialPortalCatalog.Load().TryGetStage(id,out var island,out stage)) return;
            current=Screen.TrialSquad; selectedTrialStage=id;
            var final = stage.Waves[stage.Waves.Length-1].Enemies;
            var boss = Array.Find(final,e=>e.IsBoss) ?? final[0];
            view.CampaignMenuView.ShowSquad(new SquadPage {StageName=$"{island.Name} · ступень {stage.Level}",Profile=ProfileText(),
                Capacity=5,Boss=ArenaCard(boss.UnitId,boss.Level),Fighters=SquadCards(progress.Profile),
                CanFight=progress.Profile.team.Length>0});
        }

        void ResumeTrial()
        {
            selectedTrialStage=progress.Profile.attempt.stageId;
            if (!TrialPortalCatalog.Load().TryGetStage(selectedTrialStage,out _,out stage))
                throw new InvalidOperationException("Не найдена сохранённая ступень испытания.");
            current=Screen.TrialSquad;
            StartBattle();
        }

        void ShowTrialImpact(BattleEvent e)
        {
            if (e.Target==null || progress?.Profile.attempt?.Kind!=StageAttemptKind.TrialPortal) return;
            var wave=stage.Waves[battle.WaveNumber-1];
            if (e.Kind==BattleEventKind.Damage && e.Actor==null && wave.TrialHealthSupply<0)
                view.TrialPortalView.ShowTrialEffect(true,SideIndex(e.Target),"Яд −"+Math.Ceiling(e.Amount));
            else if (e.Kind==BattleEventKind.Absorb && e.Target.IsEnemy && wave.TrialImmuneDamageType!=0 &&
                fighters.TryGetSkill(e.SkillId,out var skill) && skill.Fields.TryGetNumber("damage_type",out double type) &&
                type==wave.TrialImmuneDamageType)
                view.TrialPortalView.ShowTrialEffect(false,SideIndex(e.Target),"Иммунитет");
        }

        void ConcludeTrial(bool won)
        {
            TrialPortalCatalog.Load().TryGetStage(stage.Id,out var island,out _);
            int amount=progress.FinishTrial(stage.Id,attemptToken,won);
            current=Screen.TrialResult;
            if (won && rewardSound) sound.PlayOneShot(rewardSound,.5f);
            var receipt=progress.LastIslandReceipt;
            string reward = amount>0 ? receipt.Text :
                won ? "Награда за эту ступень уже получена сегодня." : "Попробуйте другой состав отряда.";
            if (won && receipt.TeamExperience>0) reward+=$"\nОпыт команды +{receipt.TeamExperience} · каждому герою +{receipt.HeroExperienceEach}";
            view.CampaignMenuView.ShowResult(new ResultPage {Victory=won,StageName=island.Name,Summary=$"Ступень {stage.Level}  ·  Волна {battle.WaveNumber}/3",
                Reward=reward,BackText=trialFromDailyQuest?"К заданию":"К испытаниям"});
        }
    }
}
