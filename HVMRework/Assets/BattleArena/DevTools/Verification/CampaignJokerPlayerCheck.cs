#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignJokerPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignJokerPlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareJokerPlayerCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.introductoryBattleWon=true; p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=90;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.JokerStage-1).ToList();
                int[] ids={578,1,2,45,4};
                p.heroes=ids.Select(id=>new HeroProgress{unitId=id,level=90,rank=id==578?12:10,stars=2}).ToList();
                p.heroes[0].trainedSkills.Add(new LearnedSkill{skillId=5785,level=61});
                p.claimedCampaignQuests.Add(40001); p.SetTeam(ids);
            });
        }

        internal IEnumerator JokerPlayerScenario()
        {
            JokerRuptureCheck.Run(FighterCatalog.Load());
            yield return CampaignPlayerCheck.AwaitButton("Collection"); CampaignPlayerCheck.Click("Collection");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero578"); CampaignPlayerCheck.Click("CollectionHero578");
            yield return CampaignPlayerCheck.AwaitButton("InspectSkill5785"); CampaignPlayerCheck.Click("InspectSkill5785");
            yield return null;
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("SkillName")=="Поддержка" && CampaignCollectionSkillCheck.SkillDetailText("Description").Contains("при промахе") &&
                CampaignCollectionSkillCheck.SkillDetailText("Opening").Contains("Ранг открытия 12"),"Unexpected support detail.");
            core.Capture("joker-support.png");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back"); yield return null;
            for(int page=0;page<24 && !CampaignPlayerCheck.ButtonNamed("Stage"+CampaignPlayerCheck.JokerStage) && CampaignPlayerCheck.ButtonNamed("NextChapter");page++)
            { CampaignPlayerCheck.Click("NextChapter"); yield return null; }
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.JokerStage); CampaignPlayerCheck.Click("Stage"+CampaignPlayerCheck.JokerStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            var actor=battle.Heroes.Single(h=>h.UnitId==578);
            CampaignPlayerCheck.Require(actor.TryGetAbility(5785,out var support) && support.Level==61,"Missing learned support.");
            var trace=new List<string>{"tick\twave\tevent\tskill\ttarget\tamount\tremaining_hp"};
            int casts=0, contacts=0, largestSeries=0;
            bool visibleHit=false;
            var renderedFrames=new HashSet<Rect>();
            BattleFighter chosen=null;
            float lastAmount=0;
            string failure=null;
            void Observe(BattleEvent e)
            {
                if(e.Actor!=actor || (e.SkillId!=5780 && e.SkillId!=5785)) return;
                if(e.Kind==BattleEventKind.Ultimate) { casts++; contacts=0; chosen=e.Target; }
                if(e.SkillId==5780 && (e.Kind==BattleEventKind.Damage || e.Kind==BattleEventKind.Miss))
                {
                    if(++contacts>3 || chosen!=e.Target) failure="Changed target or more than three strikes.";
                    largestSeries=Math.Max(largestSeries,contacts);
                    if(e.Kind==BattleEventKind.Damage) lastAmount=e.Amount;
                }
                trace.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Target?.UnitId??0}\t{e.Amount:R}\t{e.Target?.Health:R}"));
            }
            float previous=Time.timeScale;
            battle.EventRaised+=Observe;
            try
            {
                Time.timeScale=2;
                float deadline=Time.realtimeSinceStartup+155;
                while(battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if(CampaignPlayerCheck.ButtonNamed("Ultimate578")) CampaignPlayerCheck.Click("Ultimate578");
                    var figure=global::UnityEngine.Object.FindObjectsByType<RawImage>(FindObjectsSortMode.None)
                        .FirstOrDefault(image=>image.name=="AnimatedFigure" && image.texture && image.texture.name=="5780");
                    if(figure)
                    {
                        renderedFrames.Add(figure.uvRect);
                        if(renderedFrames.Count==14 && !File.Exists(Path.Combine(core.folder,"joker-rupture-animation.png")))
                            core.Capture("joker-rupture-animation.png");
                    }
                    if(!visibleHit && lastAmount>0 && global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Any(t=>t.name=="Amount" && t.color.a>.25f && t.text=="−"+Mathf.CeilToInt(lastAmount)))
                    { visibleHit=true; core.Capture("joker-rupture-contact.png"); }
                    CampaignPlayerCheck.Require(failure==null,failure);
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(CampaignPlayerCheck.JokerStage) &&
                    casts>0 && largestSeries==3 && visibleHit && renderedFrames.Count>=14 && failure==null,
                    $"Joker battle {battle.Status}, casts {casts}, largest series {largestSeries}, frames {renderedFrames.Count}, damage visible {visibleHit}: {failure}");
                core.Capture("joker-rupture-victory.png");
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=previous;
                File.WriteAllLines(Path.Combine(core.folder,"joker-rupture-events.tsv"),trace);
            }
        }
    }
}
#endif
