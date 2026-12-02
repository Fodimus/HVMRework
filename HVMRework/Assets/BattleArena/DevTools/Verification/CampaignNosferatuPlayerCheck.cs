#if DEVELOPMENT_BUILD || UNITY_EDITOR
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
    internal sealed class CampaignNosferatuPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignNosferatuPlayerCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareNosferatuPlayerCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetStage(112,out var stage),"Missing stage 112");
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>{
                p.introductoryBattleWon=true;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=95;
                p.energy=100;p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,111).ToList();
                p.landingMap=LandingMap.Chapter;p.mapChapter=stage.ChapterId;p.mapDifficulty=1;
                p.heroes=new List<HeroProgress>{new HeroProgress {unitId=700,level=80,stars=5,rank=7}};
                p.Hero(700).trainedSkills.Add(new LearnedSkill{skillId=7002,level=21});
                if(!p.claimedCampaignQuests.Contains(40001))p.claimedCampaignQuests.Add(40001);
                p.SetTeam(new[]{700});
            });
        }

        internal IEnumerator NosferatuPlayerScenario()
        {
            Debug.Log(CombatNosferatuCheck.RunNosferatu());
            if(!CampaignPlayerCheck.ButtonNamed("Stage112"))
            {
                yield return CampaignPlayerCheck.AwaitButton("WorldMap");CampaignPlayerCheck.Click("WorldMap");
                yield return CampaignPlayerCheck.AwaitButton("WorldChapter9");CampaignPlayerCheck.Click("WorldChapter9");
            }
            yield return CampaignPlayerCheck.AwaitButton("Stage112");CampaignPlayerCheck.Click("Stage112");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var fight=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            var caster=fight.Heroes.Single();
            var catalog=FighterCatalog.Load();
            CampaignPlayerCheck.Require(caster.UnitId==700 && catalog.TryGetSkill(7002,out var skill) && skill.DisplayName=="Крылатая смерть" &&
                caster.TryGetAbility(7002,out var learned) && learned.Level==21,"Wrong hero or skill");
            var rows=new List<string>{"tick\twave\tbat\trecipient_slot\trecipient_id\tresult\ttarget_hp_before\ttarget_hp_after\tlost_hp\tcaster_hp_before\trestored_hp\tcaster_hp_after"};
            var targets=new HashSet<int>();
            long cast=-1;int bat=0,contacts=0,heals=0,triples=0,full=0,capped=0;float returned=0,before=0,ownerBefore=0,lost=0,due=0;
            bool distinct=false,seen=false;string failure=null;
            BattleFighter target=null;
            void Row(string kind,float amount)
            {
                rows.Add(FormattableString.Invariant($"{fight.ArenaBattle.CurrentTick}\t{fight.WaveNumber}\t{bat}\t{target.Slot}\t{target.UnitId}\t{kind}\t{before:R}\t{target.Health:R}\t{lost:R}\t{ownerBefore:R}\t{amount:R}\t{caster.Health:R}"));
            }
            void Watch(BattleEvent e)
            {
                if(e.Actor!=caster || e.SkillId!=7002)return;
                switch(e.Kind)
                {
                    case BattleEventKind.Attack:
                        cast=fight.ArenaBattle.CurrentTick;bat=0;targets.Clear();break;
                    case BattleEventKind.BatContact:
                        target=e.Target;before=target.Health;ownerBefore=caster.Health;lost=0;
                        if(Math.Abs(due)>.01f || fight.ArenaBattle.CurrentTick-cast!=21 || ++bat!=(int)e.Amount || !target.IsAlive || bat>3)
                            failure="Incorrect release tick, bat or preceding payment.";
                        targets.Add(target.Slot);contacts++;if(bat==3)triples++;
                        distinct|=targets.Count>1;break;
                    case BattleEventKind.Miss:
                        Row("miss",0);break;
                    case BattleEventKind.Damage:
                        lost=e.Amount;
                        if(e.Target!=target || Math.Abs(before-target.Health-lost)>.01f) failure="Incorrect bat victim HP.";
                        due=lost;
                        float modifier=caster.GetAttribute("HEAL_MOD");
                        if(modifier!=0)due=Mathf.Round(due*Math.Max(0,1+modifier));
                        due=Math.Min(due,caster.MaxHealth-ownerBefore);
                        if(due<=0)Row("hit",0);
                        break;
                    case BattleEventKind.Heal:
                        if(!e.IsLifeSteal || e.Target!=caster || due<=0 ||
                            Math.Abs(e.Amount-due)>.01f || Math.Abs(caster.Health-ownerBefore-e.Amount)>.01f)
                            failure="Incorrect or duplicate bat heal.";
                        if(Math.Abs(e.Amount-lost)<.01f)full++;else if(e.Amount<lost)capped++;
                        heals++;returned+=e.Amount;due=0;Row("hit+heal",e.Amount);break;
                }
            }
            float speed=Time.timeScale;fight.EventRaised+=Watch;
            try
            {
                Time.timeScale=1.5f;float deadline=Time.realtimeSinceStartup+145;
                while(fight.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if(!seen && full>0 && global::UnityEngine.Object.FindObjectsByType<RawImage>(FindObjectsSortMode.None)
                        .Any(x=>x.name.StartsWith("BatImpact7002-",StringComparison.Ordinal) && x.texture &&
                            x.uvRect.y==.5f && x.uvRect.x>=.5f) &&
                        global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.name=="LifeStealAmount"&&t.color.a>.6f))
                    {core.Capture("nosferatu-stage112-bats.png");seen=true;}
                    CampaignPlayerCheck.Require(failure==null,failure);
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                var saved=core.Saved();
                CampaignPlayerCheck.Require(fight.Status==BattleStatus.Victory && distinct && seen && full>0 && capped>0 && triples>0 && due==0 && failure==null &&
                    saved.completedStages.Count(id=>id==112)==1 && !CampaignProgress.Pending(saved),
                    $"Nosferatu {fight.Status}, contacts {contacts}, heals {heals}, triples {triples}, visible {seen}, {failure}");
                Debug.Log($"NOSFERATU_STAGE112 contacts={contacts} full_flocks={triples} heals={heals} full={full} capped={capped} returned={returned} saved=1");
            }
            finally
            {
                Time.timeScale=speed;fight.EventRaised-=Watch;
                File.WriteAllLines(Path.Combine(core.folder,"nosferatu-stage112.tsv"),rows);
            }
        }
    }
}
#endif
