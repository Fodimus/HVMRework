#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignEvolutionCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignEvolutionCheck(CampaignPlayerCheck core) => this.core = core;

        internal 
        static long RavenStones(PlayerJourney player) => player.items.FirstOrDefault(item => item.id == 127)?.count ?? 0;

        internal 
        static string EvolutionLabel(string parent, string name)
        {
            var label = global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).SingleOrDefault(text =>
                text.name == name && text.transform.parent.name == parent && text.isActiveAndEnabled);
            CampaignPlayerCheck.Require(label, "Missing displayed label " + parent + "/" + name);
            return label.text;
        }

        internal 
        static int SheetHealth(string column)
        {
            CampaignPlayerCheck.Require(EvolutionLabel("Stat0", "Name") == "Здоровье", "Health row missing from hero sheet.");
            return int.Parse(EvolutionLabel("Stat0", column), CultureInfo.GetCultureInfo("ru-RU"));
        }

        internal 
        static void CheckRavenHud(int expected)
        {
            CampaignPlayerCheck.Require(EvolutionLabel("Ultimate4", "Name") == "Ворон", "Raven is absent from the battle HUD.");
            string[] parts = EvolutionLabel("Ultimate4", "Health").Split('/');
            CampaignPlayerCheck.Require(parts.Length == 2 && int.TryParse(parts[1].Trim(), out int maxHp) && maxHp == expected,
                "Raven HUD max HP differs from the expected " + expected);
        }

        internal IEnumerator FinishEvolutionFight(string resultButton)
        {
            int[] team = core.Saved().team;
            float deadline = Time.realtimeSinceStartup + 100;
            Time.timeScale = 7;
            try
            {
                while (!CampaignPlayerCheck.ButtonNamed(resultButton) && Time.realtimeSinceStartup < deadline)
                {
                    foreach (int id in team)
                        if (CampaignPlayerCheck.ButtonNamed("Ultimate" + id)) CampaignPlayerCheck.Click("Ultimate" + id);
                    yield return null;
                }
            }
            finally { Time.timeScale = 1; }
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed(resultButton), "Fight did not reach its result in time.");
        }

        internal IEnumerator EvolutionScenario(string mode)
        {
            Application.runInBackground = true;
            bool restored = mode == "evolution-restore";
            CampaignPlayerCheck.Require(restored || mode == "evolution-path", "Unknown evolution scenario.");
            var path = Path.Combine(core.folder, "evolution-receipt.json");
            yield return CampaignPlayerCheck.AwaitButton("Collection");
            var initial = core.Saved();
            var receipt = restored ? JsonUtility.FromJson<EvolutionReceipt>(File.ReadAllText(path)) : new EvolutionReceipt();
            if (restored)
                CampaignPlayerCheck.Require(initial.Hero(4).stars == 2 && RavenStones(initial) == 2 && initial.coins == receipt.goldAfter &&
                    receipt.goldPaidFrom - receipt.goldAfter == 40000 && initial.claimedCampaignQuests.Contains(40013),
                    "Second process did not restore the paid evolution or its quest receipt.");
            else
                CampaignPlayerCheck.Require(initial.Hero(4).stars == 1 && RavenStones(initial) == 48 && initial.coins >= 40000 &&
                    initial.completedStages.Contains(54) && !initial.completedStages.Contains(55) &&
                    initial.claimedCampaignQuests.Contains(40012) && !initial.claimedCampaignQuests.Contains(40013) &&
                    !CampaignProgress.Pending(initial), "Expected the isolated pre-stage-55 evolution fixture.");

            CampaignPlayerCheck.Click("Collection"); yield return null;
            CampaignPlayerCheck.Click("CollectionHero4"); yield return null;
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PurchaseHero"), "An unfunded evolution is available.");
            CampaignPlayerCheck.Click("HeroStats"); yield return null;
            CampaignPlayerCheck.Require(EvolutionLabel("Identity", "HeroName") == "Ворон", "Wrong hero opened.");
            if (!restored)
            {
                receipt.oldHp = SheetHealth("Before");
                receipt.evolvedHp = SheetHealth("After");
                CampaignPlayerCheck.Require(EvolutionLabel("Attributes", "OldStars") == "1 ★" && EvolutionLabel("Attributes", "NewStars") == "2 ★" &&
                    receipt.oldHp == 3442 && receipt.evolvedHp == 4090, "Incorrect Raven evolution preview.");
                yield return new WaitForEndOfFrame();
                core.Capture("evolution-01-raven-preview.png");
            }
            else
            {
                CampaignPlayerCheck.Require(EvolutionLabel("Attributes", "OldStars") == "2 ★" && SheetHealth("Before") == receipt.evolvedHp,
                    "Reopened sheet has incorrect current stars or health.");
                yield return new WaitForEndOfFrame();
                core.Capture("evolution-07-restored-raven.png");
            }
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null;

            if (!restored)
            {
                CampaignPlayerCheck.Click("QuestSource"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StoneStage55") && !CampaignPlayerCheck.ButtonNamed("StoneClaim40013") &&
                    EvolutionLabel("StoneHero", "Balance").EndsWith("48"), "Incorrect stage-55 stone source.");
                yield return new WaitForEndOfFrame();
                core.Capture("evolution-02-quest-stage55.png");
                CampaignPlayerCheck.Click("StoneStage55"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle"), "Stage link did not open the squad.");
                CampaignPlayerCheck.Click("Back"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StoneStage55") && !CampaignProgress.Pending(core.Saved()), "Back did not restore the stone sources.");
                CampaignPlayerCheck.Click("StoneStage55"); yield return null;
                CampaignPlayerCheck.Click("StartBattle"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().attempt?.stageId == 55, "Wrong campaign stage entered.");
                CheckRavenHud(receipt.oldHp);
                yield return new WaitForEndOfFrame();
                core.Capture("evolution-03-stage55-battle.png");
                var fight = FinishEvolutionFight("Campaign");
                while (fight.MoveNext()) yield return fight.Current;
                CampaignPlayerCheck.Require(core.Saved().completedStages.Contains(55), "Stage 55 was not won.");
                yield return new WaitForEndOfFrame();
                core.Capture("evolution-04-stage55-victory.png");
                CampaignPlayerCheck.Click("Campaign"); yield return null;
                while (CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) { core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null; }
                CampaignPlayerCheck.Click("Collection"); yield return null;
                CampaignPlayerCheck.Click("CollectionHero4"); yield return null;
                CampaignPlayerCheck.Click("QuestSource"); yield return null;
                CampaignPlayerCheck.Click("StoneClaim40013"); yield return null;
                var claimed = core.Saved();
                CampaignPlayerCheck.Require(RavenStones(claimed) == 52 && claimed.claimedCampaignQuests.Contains(40013) &&
                    !CampaignPlayerCheck.ButtonNamed("StoneClaim40013") && EvolutionLabel("StoneHero", "Balance").EndsWith("52"),
                    "Quest 40013 did not grant four Raven stones exactly once.");
                yield return new WaitForEndOfFrame();
                core.Capture("evolution-05-quest-claimed.png");
                CampaignPlayerCheck.Click("Back"); yield return null;
                receipt.goldPaidFrom = claimed.coins;
                CampaignPlayerCheck.Click("PurchaseHero"); yield return null;
                var paid = core.Saved();
                var oldHero = claimed.Hero(4);
                var hero = paid.Hero(4);
                receipt.goldAfter = paid.coins;
                CampaignPlayerCheck.Require(receipt.goldAfter == receipt.goldPaidFrom - 40000 && RavenStones(paid) == 2 && hero.stars == 2 &&
                    hero.level == oldHero.level && hero.experience == oldHero.experience && hero.rank == oldHero.rank &&
                    hero.equipment.SequenceEqual(oldHero.equipment) && hero.trainedSkills.Count == oldHero.trainedSkills.Count &&
                    oldHero.trainedSkills.All(skill => hero.SkillLevelOverride(skill.skillId) == skill.level),
                    "Evolution payment, stars or retained upgrades differ after settlement.");
                CampaignPlayerCheck.Require(EvolutionLabel("Attributes", "OldStars") == "1 ★" && EvolutionLabel("Attributes", "NewStars") == "2 ★" &&
                    SheetHealth("Before") == receipt.oldHp && SheetHealth("After") == receipt.evolvedHp,
                    "Evolution result differs from its preview.");
                yield return new WaitForEndOfFrame();
                core.Capture("evolution-06-raven-evolved.png");
                CampaignPlayerCheck.Click("HeroSheetClose"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HeroStats") && !CampaignPlayerCheck.ButtonNamed("PurchaseHero"), "Evolution result did not close to Raven.");
                File.WriteAllText(path, JsonUtility.ToJson(receipt));
                yield break;
            }

            CampaignPlayerCheck.Click("QuestSource"); yield return null;
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("StoneClaim40013") && EvolutionLabel("StoneHero", "Balance").EndsWith("2"),
                "Reopening restored a spent stack or repeated quest.");
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Click("Stage1"); yield return null;
            CampaignPlayerCheck.Click("StartBattle"); yield return null;
            CheckRavenHud(receipt.evolvedHp);
            yield return new WaitForEndOfFrame();
            core.Capture("evolution-08-restored-battle-hud.png");
            var replay = FinishEvolutionFight("Campaign");
            while (replay.MoveNext()) yield return replay.Current;
            CampaignPlayerCheck.Click("Campaign"); yield return null;
            while (CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) { core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null; }
            CampaignPlayerCheck.Click("Arena"); yield return null;
            CampaignPlayerCheck.Click("ArenaTrain"); yield return null;
            // The training multiplier acts on 4089.6 unrounded HP for this fixture.
            CheckRavenHud(8179);
            yield return new WaitForEndOfFrame();
            core.Capture("evolution-09-restored-training-hud.png");
            var training = FinishEvolutionFight("ArenaReturn");
            while (training.MoveNext()) yield return training.Current;
            CampaignPlayerCheck.Require(core.Saved().lastArenaTrainingResult.victory && core.Saved().Hero(4).stars == 2 && RavenStones(core.Saved()) == 2,
                "The evolved Raven did not finish a real training fight.");
            CampaignPlayerCheck.Click("ArenaReturn"); yield return null;
        }
    }

    [Serializable]
internal         sealed class EvolutionReceipt
        {
            public int oldHp, evolvedHp;
            public long goldPaidFrom, goldAfter;
        }
}
#endif
