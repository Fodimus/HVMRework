using System.Linq;
using System.Collections.Generic;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
namespace BattleArena
{
    internal sealed class CampaignQuestBattleDialogue
    {

        readonly CampaignScene core;
        internal CampaignQuestBattleDialogue(CampaignScene core) => this.core = core;
        internal CampaignBattleDialogue PendingQuestDialogue
        {
            get
            {
                var player=core.progress.Profile;
                if (player.attempt?.Kind!=StageAttemptKind.Campaign || core.stage?.Id!=player.attempt.stageId ||
                    (!player.introductoryBattleWon && !player.completedStages.Contains(1))) return null;
                var next=CampaignDialogueCatalog.Load().Next(player.completedStages);
                return next!=null && next.StageId==core.stage.Id && player.attempt.questDialogueLinesRead<next.Lines.Length
                    ? next : null;
            }
        }

        internal bool HasPendingQuestDialogue => PendingQuestDialogue!=null;

        internal void TickUntilQuestDialogue(float seconds)
        {
            // A long render frame can span several simulation steps. Stop precisely at
            // the wave boundary, before any fighter can make its first attack.
            var story=PendingQuestDialogue;
            while (seconds>0 && core.CampaignFirstEpisodeBattle.travelSeconds<=0 && core.battle.WaveNumber<story.Wave && core.battle.Status==BattleStatus.Running)
            {
                float step=Mathf.Min(seconds,1f/BattleSession.ArenaTicksPerSecond);
                core.battle.Tick(step);
                seconds-=step;
            }
            if (core.CampaignFirstEpisodeBattle.travelSeconds>0 || core.battle.WaveNumber!=story.Wave || core.battle.Status!=BattleStatus.Running) return;
            if (seconds<=0 || !core.battle.ApproachDialoguePositions(seconds))
            {
                core.BattleFlow.PositionBattleActors();
                return;
            }
            core.BattleFlow.DrawBattle();
            ShowQuestDialogueLine();
        }

        internal void ShowQuestDialogueLine()
        {
            int page=core.progress.Profile.attempt.questDialogueLinesRead;
            var line=PendingQuestDialogue.Lines[page];
            BattleFighter Participant(IReadOnlyList<BattleFighter> side,int preferred)
                => side.FirstOrDefault(f=>f.UnitId==preferred && f.IsAlive) ?? side.First(f=>f.IsAlive);
            var ally=Participant(core.battle.Heroes,line.AllySpeaks ? line.SpeakerId : line.OtherId);
            var opponent=Participant(core.battle.Enemies,line.AllySpeaks ? line.OtherId : line.SpeakerId);
            string token=core.attemptToken;
            core.view.EpisodeBattlePart.EpisodeFrozen=true;
            core.view.EpisodeModalPart.ShowQuestStoryLine(!line.AllySpeaks,line.Text,ally.UnitId,ally.Name,
                core.HeroCards.Portrait(ally.UnitId),opponent.UnitId,opponent.Name,core.HeroCards.Portrait(opponent.UnitId),()=>
            {
                if (core.current!=CampaignScreen.Battle || token!=core.attemptToken || !HasPendingQuestDialogue
                    || core.progress.Profile.attempt.questDialogueLinesRead!=page) return;
                core.progress.CampaignQuestBattleDialogueComponent.ReadQuestBattleLine(token,core.stage.Id,page);
                if (HasPendingQuestDialogue) ShowQuestDialogueLine();
                else
                {
                    core.view.EpisodeModalPart.CloseEpisodeModal();
                    core.view.EpisodeBattlePart.EpisodeFrozen=false;
                }
            });
        }
    }
}
