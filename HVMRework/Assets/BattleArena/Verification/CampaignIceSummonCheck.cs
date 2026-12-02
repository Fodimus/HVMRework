#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        static readonly int[] IceSummonTeam = { 518, 16, 8, 501, 687 };

        void PrepareIceSummonCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            PrepareCombatEnergyCheck();
            var store = ProfileStores.OpenJourney(folder, () => throw new InvalidDataException("Missing stage 39 fixture."));
            store.Change(p =>
            {
                var king = new HeroProgress { unitId = 518, level = 32, rank = 4, stars = 3 };
                king.trainedSkills.Add(new LearnedSkill { skillId = 5182, level = 21 });
                p.heroes.Add(king);
                p.SetTeam(IceSummonTeam);
            });
        }

        IEnumerator IceSummonScenario()
        {
            Application.runInBackground = true;
            yield return AwaitButton("NextChapter");
            Click("NextChapter");
            yield return AwaitButton("Stage39");
            Click("Stage39");
            yield return AwaitButton("StartBattle");
            yield return new WaitForEndOfFrame();
            Capture("ice-01-squad.png");
            Click("StartBattle");
            var battle = FindFirstObjectByType<CampaignGame>()?.CampaignCombatEnergyCheck.CombatCheckBattle;
            Require(battle != null && !battle.IsArena && Saved().attempt?.stageId == 39 &&
                battle.Heroes.Select(f => f.UnitId).SequenceEqual(IceSummonTeam), "Wrong campaign stage or starting party.");

            var born = new HashSet<BattleFighter>();
            var removed = new HashSet<BattleFighter>();
            var attackers = new HashSet<BattleFighter>();
            var firstWave = new List<BattleFighter>();
            var events = new List<string> { "tick\twave\tevent\tactorSlot\ttargetSlot\tamount" };
            void Observe(BattleEvent e)
            {
                if (e.Kind == BattleEventKind.Summoned || e.Kind == BattleEventKind.Despawned)
                {
                    Require(e.SkillId == 5182 && e.Actor == battle.Heroes[0] && e.Target.Summoner == e.Actor &&
                        e.Target.UnitId == 1013 && e.Target.Level == 21, "Unexpected summon identity, owner or level.");
                    if (e.Kind == BattleEventKind.Summoned)
                    {
                        Require(born.Add(e.Target), "Duplicate summon instance.");
                        if (battle.WaveNumber == 1) firstWave.Add(e.Target);
                    }
                    else Require(born.Contains(e.Target) && removed.Add(e.Target), "Unmatched despawn.");
                }
                else if (e.Kind == BattleEventKind.Damage && e.SkillId == 100013)
                {
                    Require(born.Contains(e.Actor) && !removed.Contains(e.Actor) && e.Target.IsEnemy && e.Amount > 0,
                        "The skeleton's attack did not damage a live opponent.");
                    attackers.Add(e.Actor);
                }
                else return;
                events.Add($"{battle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.Actor.Slot}\t{e.Target.Slot}\t{e.Amount}");
            }

            battle.EventRaised += Observe;
            float previousScale = Time.timeScale;
            try
            {
                Time.timeScale = 1.5f;
                bool sawPair = false, sawStrikes = false, sawClear = false;
                float deadline = Time.realtimeSinceStartup + 90;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return null;
                    bool firstPair = !sawPair && firstWave.Count == 2;
                    bool bothStruck = sawPair && !sawStrikes && firstWave.All(attackers.Contains);
                    bool advanced = sawStrikes && !sawClear && battle.WaveNumber == 2;
                    if (!firstPair && !bothStruck && !advanced) continue;
                    Time.timeScale = 0;
                    yield return new WaitForSecondsRealtime(.18f);
                    yield return new WaitForEndOfFrame();
                    if (advanced)
                    {
                        Require(firstWave.All(removed.Contains) && battle.Heroes.Count == IceSummonTeam.Length &&
                            GameObject.Find("Ally5") == null && GameObject.Find("Ally6") == null,
                            "First-wave skeletons survived on the field or HUD.");
                        Capture("ice-04-next-wave.png");
                        sawClear = true;
                    }
                    else
                    {
                        Require(battle.WaveNumber == 1 && battle.Heroes.Count == 7 && GameObject.Find("Ultimate1013") == null,
                            "Expected five party members and two additional autonomous skeletons.");
                        for (int i = 5; i < 7; i++)
                        {
                            var figure = GameObject.Find("Ally" + i)?.transform.Find("Actor/AnimatedFigure")?.GetComponent<RawImage>();
                            var name = GameObject.Find("AllyStatus" + i)?.transform.Find("NamePlate/Name")?.GetComponent<Text>();
                            Require(figure && figure.texture && (figure.texture.name == "1013_idle" || figure.texture.name == "1013_atk") &&
                                name && name.text == "Ледяной скелет", "Missing original skeleton animation or nameplate at " + i);
                            if (firstPair)
                            {
                                var king = GameObject.Find("Ally0").GetComponent<RectTransform>();
                                var skeleton = GameObject.Find("Ally" + i).GetComponent<RectTransform>();
                                float ownerX = king.anchoredPosition.x + king.rect.width * .5f;
                                float skeletonX = skeleton.anchoredPosition.x + skeleton.rect.width * .5f;
                                Require(battle.Heroes[i].PositionX > battle.Heroes[0].PositionX && skeletonX > ownerX,
                                    "A freshly raised skeleton was displayed behind its summoner.");
                            }
                        }
                        Capture(firstPair ? "ice-02-summoned.png" : "ice-03-strikes.png");
                        if (firstPair) sawPair = true; else sawStrikes = true;
                    }
                    Time.timeScale = sawClear ? 5 : 1.5f;
                }
                Require(sawPair && sawStrikes && sawClear && battle.Status == BattleStatus.Victory &&
                    born.Count >= 6 && born.SetEquals(removed), "Missing a field checkpoint, later summon, victory or final cleanup.");
                var profile = Saved();
                Require(profile.completedStages.Contains(39) && profile.team.SequenceEqual(IceSummonTeam) && profile.Hero(1013) == null,
                    "Campaign victory or persistent party is incorrect.");
                yield return AwaitButton("Campaign");
                yield return new WaitForEndOfFrame();
                Capture("ice-05-victory.png");
                Debug.Log($"ICE_SUMMON stage=39 born={born.Count} attackers={attackers.Count} removed={removed.Count} finishTick={battle.CurrentTick}");
            }
            finally
            {
                battle.EventRaised -= Observe;
                Time.timeScale = previousScale;
                File.WriteAllLines(Path.Combine(folder, "ice-summon-events.tsv"), events);
            }
        }
    }
}
#endif
