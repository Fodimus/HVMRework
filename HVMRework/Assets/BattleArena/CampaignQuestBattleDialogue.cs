using System.Linq;
using System.Collections.Generic;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        CampaignBattleDialogue PendingQuestDialogue
        {
            get
            {
                var player=progress.Profile;
                if (player.attempt?.Kind!=StageAttemptKind.Campaign || stage?.Id!=player.attempt.stageId ||
                    (!player.introductoryBattleWon && !player.completedStages.Contains(1))) return null;
                var next=CampaignDialogueCatalog.Load().Next(player.completedStages);
                return next!=null && next.StageId==stage.Id && player.attempt.questDialogueLinesRead<next.Lines.Length
                    ? next : null;
            }
        }

        bool HasPendingQuestDialogue => PendingQuestDialogue!=null;

        void TickUntilQuestDialogue(float seconds)
        {
            // A long render frame can span several simulation steps. Stop precisely at
            // the wave boundary, before any fighter can make its first attack.
            var story=PendingQuestDialogue;
            while (seconds>0 && travelSeconds<=0 && battle.WaveNumber<story.Wave && battle.Status==BattleStatus.Running)
            {
                float step=Mathf.Min(seconds,1f/BattleSession.ArenaTicksPerSecond);
                battle.Tick(step);
                seconds-=step;
            }
            if (travelSeconds>0 || battle.WaveNumber!=story.Wave || battle.Status!=BattleStatus.Running) return;
            if (seconds<=0 || !battle.ApproachDialoguePositions(seconds))
            {
                PositionBattleActors();
                return;
            }
            DrawBattle();
            ShowQuestDialogueLine();
        }

        void ShowQuestDialogueLine()
        {
            int page=progress.Profile.attempt.questDialogueLinesRead;
            var line=PendingQuestDialogue.Lines[page];
            BattleFighter Participant(IReadOnlyList<BattleFighter> side,int preferred)
                => side.FirstOrDefault(f=>f.UnitId==preferred && f.IsAlive) ?? side.First(f=>f.IsAlive);
            var ally=Participant(battle.Heroes,line.AllySpeaks ? line.SpeakerId : line.OtherId);
            var opponent=Participant(battle.Enemies,line.AllySpeaks ? line.OtherId : line.SpeakerId);
            string token=attemptToken;
            view.EpisodeFrozen=true;
            view.ShowQuestStoryLine(!line.AllySpeaks,line.Text,ally.UnitId,ally.Name,
                Portrait(ally.UnitId),opponent.UnitId,opponent.Name,Portrait(opponent.UnitId),()=>
            {
                if (current!=Screen.Battle || token!=attemptToken || !HasPendingQuestDialogue
                    || progress.Profile.attempt.questDialogueLinesRead!=page) return;
                progress.ReadQuestBattleLine(token,stage.Id,page);
                if (HasPendingQuestDialogue) ShowQuestDialogueLine();
                else
                {
                    view.CloseEpisodeModal();
                    view.EpisodeFrozen=false;
                }
            });
        }
    }
}

namespace BattleArena.Progression
{
    public sealed partial class CampaignProgress
    {
        internal void ReadQuestBattleLine(string token,int stageId,int expectedPage)
        {
            Profile=store.Change(p=>
            {
                var ticket=p.attempt;
                if (ticket?.Kind==StageAttemptKind.Campaign && ticket.stageId==stageId && ticket.token==token
                    && ticket.questDialogueLinesRead==expectedPage) ticket.questDialogueLinesRead++;
            });
        }
    }
}
