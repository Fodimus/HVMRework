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
    public sealed partial class CampaignPlayerCheck
    {
        const int JokerStage=112;

        void PrepareJokerPlayerCheck()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.introductoryBattleWon=true; p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=90;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,JokerStage-1).ToList();
                int[] ids={578,1,2,45,4};
                p.heroes=ids.Select(id=>new HeroProgress{unitId=id,level=90,rank=id==578?12:10,stars=2}).ToList();
                p.heroes[0].trainedSkills.Add(new LearnedSkill{skillId=5785,level=61});
                p.claimedCampaignQuests.Add(40001); p.SetTeam(ids);
            });
        }

        IEnumerator JokerPlayerScenario()
        {
            JokerRuptureCheck.Run(FighterCatalog.Load());
            yield return AwaitButton("Collection"); Click("Collection");
            yield return AwaitButton("CollectionHero578"); Click("CollectionHero578");
            yield return AwaitButton("InspectSkill5785"); Click("InspectSkill5785");
            yield return null;
            Require(SkillDetailText("SkillName")=="Поддержка" && SkillDetailText("Description").Contains("при промахе") &&
                SkillDetailText("Opening").Contains("Ранг открытия 12"),"Unexpected support detail.");
            Capture("joker-support.png");
            Click("Back"); yield return null; Click("Back"); yield return null;
            for(int page=0;page<24 && !ButtonNamed("Stage"+JokerStage) && ButtonNamed("NextChapter");page++)
            { Click("NextChapter"); yield return null; }
            yield return AwaitButton("Stage"+JokerStage); Click("Stage"+JokerStage);
            yield return AwaitButton("StartBattle"); Click("StartBattle");
            yield return ArenaWait(()=>FindFirstObjectByType<CampaignGame>()?.battle!=null,12);
            var battle=FindFirstObjectByType<CampaignGame>().battle;
            var actor=battle.Heroes.Single(h=>h.UnitId==578);
            Require(actor.TryGetAbility(5785,out var support) && support.Level==61,"Missing learned support.");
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
                trace.Add(FormattableString.Invariant($"{battle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Target?.UnitId??0}\t{e.Amount:R}\t{e.Target?.Health:R}"));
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
                    if(ButtonNamed("Ultimate578")) Click("Ultimate578");
                    var figure=FindObjectsByType<RawImage>(FindObjectsSortMode.None)
                        .FirstOrDefault(image=>image.name=="AnimatedFigure" && image.texture && image.texture.name=="5780");
                    if(figure)
                    {
                        renderedFrames.Add(figure.uvRect);
                        if(renderedFrames.Count==14 && !File.Exists(Path.Combine(folder,"joker-rupture-animation.png")))
                            Capture("joker-rupture-animation.png");
                    }
                    if(!visibleHit && lastAmount>0 && FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Any(t=>t.name=="Amount" && t.color.a>.25f && t.text=="−"+Mathf.CeilToInt(lastAmount)))
                    { visibleHit=true; Capture("joker-rupture-contact.png"); }
                    Require(failure==null,failure);
                }
                yield return AwaitButton("Campaign");
                Require(battle.Status==BattleStatus.Victory && Saved().completedStages.Contains(JokerStage) &&
                    casts>0 && largestSeries==3 && visibleHit && renderedFrames.Count>=14 && failure==null,
                    $"Joker battle {battle.Status}, casts {casts}, largest series {largestSeries}, frames {renderedFrames.Count}, damage visible {visibleHit}: {failure}");
                Capture("joker-rupture-victory.png");
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=previous;
                File.WriteAllLines(Path.Combine(folder,"joker-rupture-events.tsv"),trace);
            }
        }
    }
}
#endif
