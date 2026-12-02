using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Ports;
using BattleArena.Tables;
using GreenT.Modules.Dates;

namespace BattleArena.Infrastructure
{
    // Battle dialogues as GreenT Dates: each scene of CampaignDialogues becomes a Date (ordered by its task) whose
    // phrases carry the speaker, the other participant, the text and the speaker's side (as the phrase name).
    // The stage and wave of a scene stay beside it.
    public sealed class DatesDialogueService : IDialogueService
    {
        readonly IGameDataSource data;
        DateProvider dates;
        Dictionary<int, CampaignBattleDialogue> scenes;

        public DatesDialogueService(IGameDataSource data) => this.data = data ?? throw new ArgumentNullException(nameof(data));

        public CampaignBattleDialogue NextBattleDialogue(ICollection<int> completedStages)
        {
            if (dates == null) Load();
            foreach (var date in dates.Collection)
            {
                var scene = scenes[date.ID];
                if (!completedStages.Contains(scene.StageId)) return Read(date, scene);
            }
            return null;
        }

        void Load()
        {
            var catalog = data.Read<CampaignDialogueCatalog>("BattleArena/CampaignDialogues")
                          ?? throw new InvalidOperationException("Game data 'BattleArena/CampaignDialogues' is missing.");
            var ordered = catalog.Scenes.OrderBy(s => s.TaskId).ToList();
            scenes = ordered.ToDictionary(s => s.TaskId);
            dates = new DateProvider();
            dates.AddRange(ordered.Select(s => new Date(s.TaskId, s.Lines.Select((line, step) => new DatePhrase(step, s.TaskId, false,
                new int[0, 0], line.SpeakerId, new[] { line.SpeakerId, line.OtherId }, line.Text, line.AllySpeaks ? "ally" : "enemy", null)))));
        }

        // The game draws the conversation from the Date's phrases.
        static CampaignBattleDialogue Read(Date date, CampaignBattleDialogue scene) => new CampaignBattleDialogue
        {
            TaskId = date.ID, StageId = scene.StageId, Wave = scene.Wave,
            Lines = date.Steps.Select(p => new CampaignDialogueLine
            {
                AllySpeaks = p.Name == "ally", SpeakerId = p.CharacterID, OtherId = p.CharactersView[1], Text = p.Text,
            }).ToArray(),
        };
    }
}
