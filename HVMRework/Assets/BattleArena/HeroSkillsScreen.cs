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
    internal sealed class HeroSkillsScreen
    {

        readonly CampaignScene core;
        internal HeroSkillsScreen(CampaignScene core) => this.core = core;
        internal void ShowSkills(int heroId)
        {
            var p = core.progress.Profile;
            var hero = p.Hero(heroId);
            if (hero == null || !core.fighters.TryGetFighter(heroId, out var fighter)) return;
            core.inspectingHero = heroId;
            core.current = CampaignScreen.Skills;
            var cards = new List<HeroSkillCard>();
            for (int index = 0; index < fighter.AssignedSkills.Count; index++)
            {
                var assigned = fighter.AssignedSkills[index];
                if (assigned.SkillId == fighter.BasicSkillId || !core.fighters.TryGetSkill(assigned.SkillId, out var skill))
                    continue;
                if (!core.progress.SkillRules.TryGetUpgrade(heroId, index, hero.level, hero.rank,
                        hero.SkillLevelOverride(skill.Id), out var quote)) continue;
                bool affordable = p.coins >= quote.GoldCost && p.skillPoints >= quote.SkillPointCost;
                string reason = !quote.IsUnlocked ? $"Откроется на ранге {quote.UnlockedAtRank}"
                    : !quote.CanIncrease ? $"Предел уровня: {quote.MaximumLevel}"
                    : !affordable ? $"Требуется: {quote.GoldCost} золота, очки ×{quote.SkillPointCost}"
                    : $"Улучшить · {quote.GoldCost}";
                cards.Add(new HeroSkillCard { Slot = index, SkillId = skill.Id, Name = skill.DisplayName,
                    Description = Collection.HeroSkillDetails.ReadDescription(skill),
                    Icon = core.CampaignSkillDetails.AssignedSkillIcon(assigned), Level = quote.IsUnlocked ? quote.CurrentLevel : 0, Requirement = reason,
                    Available = quote.CanIncrease && affordable });
            }
            core.view.HeroSkillsView.ShowHeroSkills(core.CampaignFlow.ProfileText(), core.HeroCards.RosterCards(heroId), cards.ToArray(), p.skillPoints,
                core.progress.SkillRules.MaxSkillPoints);
        }
        internal void TrainSkill(int index)
        {
            if (core.current != CampaignScreen.Skills) return;
            try { core.progress.Train(core.inspectingHero, index); ShowSkills(core.inspectingHero); }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }
    }
}
