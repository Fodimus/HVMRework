#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using System.Reflection;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignSkillFigureCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignSkillFigureCheck(CampaignPlayerCheck core) => this.core = core;
        internal int[] FigureParty => core.checkMode=="skill-figure-detail" ? CampaignPlayerCheck.DetailedFigureParty : CampaignPlayerCheck.StarterFigureParty;

        internal void PrepareSkillFigureCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(1, out var level), "Missing first team level");
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, level.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                foreach (int id in FigureParty)
                    if (p.Hero(id) == null) p.heroes.Add(new HeroProgress { unitId = id });
                p.introductoryBattleWon = true;
                p.completedStages=Enumerable.Range(1,4).ToList();
                p.SetTeam(FigureParty);
                p.landingMap=LandingMap.Chapter;
                p.mapChapter=p.mapDifficulty=1;
            });
            var progress = ProfileStores.OpenProgress(campaign,core.folder);
            progress.CampaignQuestProgress.ClaimCampaignQuest(40001);
            if(progress.Profile.Hero(4)==null) progress.HeroRecruitment.PurchaseHero(4,0);
        }

        internal static Vector2 Feet(RawImage figure, float footX, float footY)
        {
            var rect = figure.rectTransform;
            return rect.anchoredPosition + new Vector2(footX * rect.sizeDelta.x, -footY * rect.sizeDelta.y);
        }

        internal IEnumerator SkillFigureScenario()
        {
            Application.runInBackground = true;
            yield return CampaignPlayerCheck.AwaitButton("Stage1");
            CampaignPlayerCheck.Click("Stage1");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CampaignPlayerCheck.Click("StartBattle");
            yield return null;
            var game = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            var battle = (BattleSession)typeof(CampaignScene).GetField("battle", BindingFlags.NonPublic |
                BindingFlags.Instance).GetValue(game);
            CampaignPlayerCheck.Require(battle != null && battle.Heroes.Select(h => h.UnitId).SequenceEqual(FigureParty),
                "Use a fresh verification GUID for skill-figures");

            var idle = JsonUtility.FromJson<global::BattleArena.Presentation.FigureClips>(GameAssets.Load<TextAsset>(
                "BattleArena/Presentation/Actors/Clips").text).actors.ToDictionary(c => c.unitId);
            var skills = JsonUtility.FromJson<global::BattleArena.Presentation.SkillFigureClips>(GameAssets.Load<TextAsset>(
                "BattleArena/Presentation/SkillActors/Clips").text).clips
                .Where(c=>battle.Heroes.Any(hero=>hero.UnitId==c.unitId && hero.UltimateSkillId==c.skillId)).ToDictionary(c=>c.unitId);
            var moves=JsonUtility.FromJson<global::BattleArena.Presentation.MotionClips>(GameAssets.Load<TextAsset>(
                "BattleArena/Presentation/ActorMotion/Clips").text).clips.ToDictionary(c=>c.texture);
            var figures = battle.Heroes.Select((h, i) => GameObject.Find("Ally" + i).transform
                .Find("Actor/AnimatedFigure").GetComponent<RawImage>()).ToArray();
            Vector2 CurrentFeet(RawImage pic,int id) => moves.TryGetValue(pic.texture.name,out var motion)
                ? Feet(pic,motion.footX,motion.footY) : Feet(pic,idle[id].footX,idle[id].footY);
            var anchors = figures.Select((pic, i) => CurrentFeet(pic,FigureParty[i])).ToArray();
            var impacts = new int[figures.Length];
            var frames = figures.Select(_ => new System.Collections.Generic.HashSet<Rect>()).ToArray();
            var displayed = new Texture[figures.Length];
            var details = new RawImage[figures.Length];
            var detailTextures = new Texture[figures.Length];
            var durations = new float[figures.Length];
            var catalog = FighterCatalog.Load();
            // Durable stationary targets and charged casters isolate presentation within this verification battle.
            foreach (var target in battle.Enemies)
            {
                target.Health = 100000;
                target.StunRemaining = 40;
                target.PositionX = 40;
                target.PositionY = 0;
            }
            foreach (var actor in battle.Heroes)
            {
                actor.Energy = actor.MaxEnergy;
                actor.UltimateTimer = 0;
                actor.PositionX = -40;
                actor.PositionY = 0;
            }
            foreach (int id in FigureParty) yield return CampaignPlayerCheck.AwaitButton("Ultimate" + id);
            battle.EventRaised += CountImpact;
            void CountImpact(BattleEvent e)
            {
                if (e.Actor == null || e.Actor.IsEnemy ||
                    (e.Kind != BattleEventKind.Heal && e.Kind != BattleEventKind.Damage)) return;
                int index = Array.IndexOf(FigureParty, e.Actor.UnitId);
                if (index >= 0 && e.SkillId == skills[e.Actor.UnitId].skillId) impacts[index]++;
            }
            try
            {
                float begin = Time.time;
                for (int i = 0; i < figures.Length; i++)
                {
                    int id = FigureParty[i];
                    var clip = skills[id];
                    CampaignPlayerCheck.Require(catalog.TryGetSkill(clip.skillId, out var row) && row.Fields.TryGetText("actions[1]", out var key)
                        && string.Equals(key, clip.action, StringComparison.Ordinal), "Wrong published action for " + id);
                    CampaignPlayerCheck.Click("Ultimate" + id);
                    displayed[i] = figures[i].texture;
                    durations[i] = battle.Heroes[i].CastTime;
                    var outfit=moves.Values.FirstOrDefault(c=>c.unitId==id && c.firstEpisodeLook && c.action==clip.action);
                    var expected=outfit==null ? clip.skillId.ToString() : outfit.texture;
                    CampaignPlayerCheck.Require(displayed[i] && displayed[i].name == expected, "Cast did not select its sheet: " + id);
                    if (core.checkMode=="skill-figure-detail")
                    {
                        details[i] = figures[i].transform.Find("CasterDetail")?.GetComponent<RawImage>();
                        CampaignPlayerCheck.Require(details[i] && details[i].enabled && details[i].texture &&
                            details[i].texture.name==clip.skillId+"_detail" && clip.detailSize>0 &&
                            Mathf.Abs(details[i].rectTransform.sizeDelta.x/figures[i].rectTransform.sizeDelta.x-clip.detailSize)<.001f,
                            "Missing high resolution cast layer: "+id);
                        detailTextures[i] = details[i].texture;
                    }
                    CampaignPlayerCheck.Require(Vector2.Distance(anchors[i], Feet(figures[i], outfit?.footX??clip.footX,outfit?.footY??clip.footY)) < .04f,
                        "Cast moved the footprint of " + id);
                }
                bool captured = false;
                while (Time.time - begin < durations.Max() + .6f)
                {
                    yield return new WaitForEndOfFrame();
                    float age = Time.time - begin;
                    for (int i = 0; i < figures.Length; i++)
                    {
                        var clip = skills[FigureParty[i]];
                        if (age >= durations[i] - .12f) continue;
                        CampaignPlayerCheck.Require(figures[i].texture == displayed[i], "An impact replaced the active sheet for " + clip.unitId);
                        if (details[i]) CampaignPlayerCheck.Require(details[i].enabled && details[i].uvRect==figures[i].uvRect,
                            "Outer and caster frames lost sync: "+clip.unitId);
                        frames[i].Add(figures[i].uvRect);
                    }
                    if (!captured && age >= .95f)
                    {
                        captured = true;
                        core.Capture(core.checkMode=="skill-figure-detail" ? "five-detailed-casts.png" : "five-ultimate-clips.png");
                    }
                }
                for (int i = 0; i < figures.Length; i++)
                {
                    int id = FigureParty[i];
                    CampaignPlayerCheck.Require(impacts[i] > 0 && frames[i].Count >= 3 && figures[i].texture != displayed[i] &&
                        Vector2.Distance(anchors[i], CurrentFeet(figures[i],id)) < .04f,
                        "Incomplete cast/impact/return sequence for " + id);
                }
            }
            finally { battle.EventRaised -= CountImpact; }

            Time.timeScale = 6;
            try
            {
                float deadline = Time.realtimeSinceStartup + 30;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    foreach (var target in battle.Enemies) if (target.IsAlive) target.Health = 1;
                    yield return null;
                }
            }
            finally { Time.timeScale = 1; }
            yield return CampaignPlayerCheck.AwaitButton("Campaign");
            CampaignPlayerCheck.Click("Campaign");
            yield return null;
            CampaignPlayerCheck.Require(displayed.All(texture => !texture), "Skill sheets stayed loaded after leaving the battle");
            CampaignPlayerCheck.Require(detailTextures.All(texture => !texture), "Caster detail stayed loaded after leaving the battle");
            Debug.Log("SKILL_FIGURES_VERIFIED 5 casts / 160 source poses. Hits " + string.Join(",", impacts));
        }
    }
}
#endif
