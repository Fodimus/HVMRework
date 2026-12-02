#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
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
        void PrepareMerlinBeamCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            PrepareCombatEnergyCheck();
            var store = ProfileStores.OpenJourney(folder, () => throw new InvalidDataException("Missing prepared stage 39 profile."));
            store.Change(p =>
            {
                p.heroes.Add(new HeroProgress { unitId = 516, level = 32, rank = 4, stars = 3 });
                p.SetTeam(new[] { 516, 16, 8, 501, 687 });
            });
        }

        IEnumerator MerlinBeamScenario()
        {
            Application.runInBackground = true;
            yield return AwaitButton("NextChapter");
            Click("NextChapter");
            yield return AwaitButton("Stage39");
            Click("Stage39");
            yield return AwaitButton("StartBattle");
            Click("StartBattle");
            var battle = FindFirstObjectByType<CampaignGame>()?.CampaignCombatEnergyCheck.CombatCheckBattle;
            Require(battle != null && battle.Heroes[0].UnitId == 516 && Saved().attempt?.stageId == 39,
                "Merlin's squad did not enter stage 39.");
            BattleEvent link = default;
            void Watch(BattleEvent e)
            {
                if (e.Kind == BattleEventKind.Damage && e.SkillId == 5163) link = e;
            }
            battle.EventRaised += Watch;
            float oldScale = Time.timeScale;
            try
            {
                Time.timeScale = .35f;
                bool first = false, bounce = false;
                float deadline = Time.realtimeSinceStartup + 100;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    // Inspect the finished frame, after the effect coroutine has assigned its
                    // UVs. The next frame can then start paused at exactly this simulation tick.
                    yield return new WaitForEndOfFrame();
                    if (battle.Status == BattleStatus.Running && link.BeamOrigin != null)
                    {
                        bool launch = link.BeamOrigin == link.Actor;
                        if ((launch ? !first : first && !bounce) && FindVisibleBeam(link, out var beam))
                        {
                            long pausedTick = battle.CurrentTick;
                            Time.timeScale = 0;
                            yield return new WaitForSecondsRealtime(.15f);
                            yield return new WaitForEndOfFrame();
                            Require(battle.CurrentTick == pausedTick && beam && FindVisibleBeam(link, out var held) && held == beam,
                                "Beam frame, combatants or simulation tick changed during capture.");
                            Capture(launch ? "merlin-01-cast.png" : "merlin-02-ricochet.png");
                            Debug.Log($"MERLIN_BEAM_PICTURE {pausedTick} {link.BeamOrigin.UnitId}/{link.BeamOrigin.Slot} -> {link.Target.UnitId}/{link.Target.Slot} frame=7/8 length={beam.rectTransform.sizeDelta.x:F0}");
                            if (launch) first = true; else bounce = true;
                            Time.timeScale = bounce ? 5 : .35f;
                        }
                    }
                }
                Require(first && bounce && battle.Status == BattleStatus.Victory && Saved().completedStages.Contains(39),
                    "Expected a visible caster-to-enemy beam, an enemy-to-enemy ricochet and a settled victory.");
            }
            finally
            {
                Time.timeScale = oldScale;
                battle.EventRaised -= Watch;
            }
        }

        static Vector2? BeamFighterCenter(BattleFighter fighter)
        {
            string name = (fighter.IsEnemy ? "Enemy" : "Ally") + (fighter.Slot - 1);
            var root = GameObject.Find(name)?.GetComponent<RectTransform>();
            if (!root) return null;
            return root.anchoredPosition + new Vector2(root.sizeDelta.x / 2, -45 - (root.sizeDelta.y - 49) * .48f);
        }

        static bool FindVisibleBeam(BattleEvent link, out RawImage beam)
        {
            var from = BeamFighterCenter(link.BeamOrigin);
            var to = BeamFighterCenter(link.Target);
            beam = null;
            if (!from.HasValue || !to.HasValue) return false;
            beam = FindObjectsByType<RawImage>(FindObjectsSortMode.None).FirstOrDefault(image =>
            {
                // Row 7 of 8 is the final bright frame (0.150–0.175 s). The last row fades.
                if (image.name != "MerlinBeam5163" || !image.texture || image.texture.name != "MerlinBeam5163" ||
                    image.uvRect.y != .125f) return false;
                var tr = image.rectTransform;
                if (link.BeamOrigin != link.Actor && tr.sizeDelta.x < 180) return false;
                Vector2 end = tr.anchoredPosition + (Vector2)(tr.localRotation * Vector3.right) * tr.sizeDelta.x;
                return Vector2.Distance(tr.anchoredPosition, from.Value) < 6 && Vector2.Distance(end, to.Value) < 6;
            });
            return beam != null;
        }
    }
}
#endif
