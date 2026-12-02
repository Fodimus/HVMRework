using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using BattleArena.Portals;
using BattleArena.Trials;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class TrialPortalVerification
    {
        public static string Run()
        {
            using var sunday=IslandRules.UseVerificationDay(20786);
            var catalog=TrialPortalCatalog.Load();
            Require(catalog.RequiredTeamLevel==25 && catalog.Islands.Count==3,"gate and islands");
            var campaign=CampaignCatalog.Load();
            var fighters=FighterCatalog.Load();
            foreach (var island in catalog.Islands)
            {
                Require(island.Stages.Length==102,"102 stages");
                foreach (var s in island.Stages)
                {
                    Require(s.Waves.Length==3 && IslandRules.Get(s.Id).stage.Tier==s.Level && s.Waves.All(w=>w.Enemies.Length>0),"waves");
                    foreach (var w in s.Waves)
                        Require(island.NodeId==20005 ? w.TrialHealthSupply<0 :
                            w.TrialImmuneDamageType==(island.NodeId==20003 ? 1 : 2),"three native markers");
                }
                CheckBattle(fighters,campaign,island.Stages[7]);
            }
            CheckWallet(catalog,campaign);
            return "trial-portal-ok";
        }

        static void CheckBattle(FighterCatalog fighters,CampaignCatalog campaign,CampaignStage stage)
        {
            var battle=new BattleSession(fighters,campaign,stage,new[]{1,2,45,4,39},id=>160,id=>Array.Empty<int>(),
                id=>12,(id,skill)=>-1,id=>7);
            battle.AutoPartyUltimates=true;
            int immune=stage.Waves[0].TrialImmuneDamageType,poison=-stage.Waves[0].TrialHealthSupply;
            int absorbed=0,pulses=0,hits=0;
            var seen=new bool[3];
            long firstPoison=0;
            battle.EventRaised+=e=>
            {
                if (e.Kind==BattleEventKind.WaveStarted) seen[battle.WaveNumber-1]=true;
                if (e.Kind==BattleEventKind.Damage && e.Actor==null)
                {
                    Require(poison>0 && !e.Target.IsEnemy && e.Amount>0 && e.Amount<=poison,"poison recipients/amount");
                    if (pulses++==0) firstPoison=battle.ArenaBattle.CurrentTick;
                }
                if (e.Actor==null || e.Target==null || !e.Target.IsEnemy || !fighters.TryGetSkill(e.SkillId,out var skill) ||
                    !skill.Fields.TryGetNumber("damage_type",out double type)) return;
                if(e.Kind==BattleEventKind.Absorb && immune>0 && (int)type==immune) absorbed++;
                if(e.Kind==BattleEventKind.Damage && e.Amount>0)
                {
                    Require(immune==0 || (int)type!=immune,"an immune enemy lost health to the prohibited damage");
                    hits++;
                }
            };
            for (int tick=0; tick<180*30+1 && battle.Status==BattleStatus.Running;tick++) battle.Tick(1f/30);
            Require(seen.All(v=>v) && battle.Status==BattleStatus.Victory && hits>0,"normal victory in all three waves");
            Require(immune==0 ? pulses>0 && firstPoison==30 : absorbed>0 && pulses==0,"observable wave effect");
        }

        static void CheckWallet(TrialPortalCatalog catalog,CampaignCatalog campaign)
        {
            string path=Path.Combine(Path.GetTempPath(),"ba-trials-test-"+Guid.NewGuid().ToString("N"));
            try
            {
                var store=ProfileStores.OpenJourney(path,()=>PlayerJourney.Create(campaign,30, BattleArena.Infrastructure.ProfileStores.Now));
                store.Change(p=>{p.teamLevel=24; p.coins=1000;});
                var a=ProfileStores.OpenProgress(campaign,path);
                Reject(()=>a.TrialPortalProgress.EnterTrial(20003));
                store.Change(p=>p.teamLevel=25);
                Reject(()=>a.TrialPortalProgress.EnterTrial(21003));
                string first=a.TrialPortalProgress.EnterTrial(20003).token;
                Require(a.TrialPortalProgress.EnterTrial(20003).token==first,"duplicate start");
                Reject(()=>a.TrialPortalProgress.EnterTrial(20004));
                Reject(()=>a.TrialPortalProgress.FinishTrial(20003,"different",true));
                var b=ProfileStores.OpenProgress(campaign,path);
                Require(b.TrialPortalProgress.EnterTrial(20003).token==first && b.TrialPortalProgress.FinishTrial(20003,first,false)==0,"resume and defeat");
                Reject(()=>a.TrialPortalProgress.FinishTrial(20003,first,true));
                var rule=IslandRules.Get(20003).island;
                Require(global::BattleArena.Progression.IslandJourney.IslandAttemptsLeft(b.Profile,rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now))==4,"loss consumed one attempt");
                string token=a.TrialPortalProgress.EnterTrial(20003).token;
                b.TrialPortalProgress.FinishTrial(20003,token,true);
                Reject(()=>a.TrialPortalProgress.FinishTrial(20003,token,true));
                Require(b.Profile.GetItemCount(273)==1 && b.Profile.teamExperience==3,"actual first-stage rewards");
                Reject(()=>a.TrialPortalProgress.EnterTrial(21003));
                store.Change(p=>p.teamLevel=30);
                token=a.TrialPortalProgress.EnterTrial(21003).token; b.TrialPortalProgress.FinishTrial(21003,token,true);
                Require(b.Profile.GetItemCount(285)==1 && b.Profile.IslandJourneyComponent.IslandVisit(rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now)).bestTier==2,"second tier");
                token=a.TrialPortalProgress.EnterTrial(20003).token; b.TrialPortalProgress.FinishTrial(20003,token,true);
                var last=a.TrialPortalProgress.EnterTrial(20003);
                long original=b.Profile.GetItemCount(273);
                store.Change(p=>p.items.Find(i=>i.id==273).count=long.MaxValue);
                try { b.TrialPortalProgress.FinishTrial(20003,last.token,true); throw new Exception("Missing overflow"); } catch(OverflowException) {}
                Require(store.Load().attempt.token==last.token,"overflow lost attempt");
                store.Change(p=>p.items.Find(i=>i.id==273).count=original);
                b.TrialPortalProgress.FinishTrial(20003,last.token,true);
                Reject(()=>a.TrialPortalProgress.EnterTrial(20003));
                Require(b.Profile.energy==30 && b.Profile.coins==1000 && b.Profile.completedStages.Count==0,"Separate campaign wallet");
                using (IslandRules.UseVerificationDay(20787))
                {
                    Reject(()=>a.TrialPortalProgress.EnterTrial(20003));
                    var monday=a.TrialPortalProgress.EnterTrial(20004);
                    a.TrialPortalProgress.FinishTrial(20004,monday.token,false);
                    Require(a.DailyQuestProgress.GetDailyQuests(out _).Where(q=>q.Quest.IslandId!=0).Select(q=>q.Quest.Id).SequenceEqual(new[]{23,27}),
                        "Monday objectives");
                }
                store.Change(p=>{p.islandVisits=null;p.trialIslands=new System.Collections.Generic.List<TrialIslandProgress>{
                    new TrialIslandProgress{islandId=20003,bestTier=8,rewardDay=20786,rewardedTier=8,victories=17}};});
                Require(store.Load().IslandJourneyComponent.IslandVisit(rule,20786).bestTier==IslandRules.Get(27003).stage.Tier &&
                    global::BattleArena.Progression.IslandJourney.IslandAttemptsLeft(store.Load(),rule,20786)==4,"legacy tier and dated win migration");
            }
            finally { if (Directory.Exists(path)) Directory.Delete(path,true); }
        }
        static void Reject(Action work) { try {work();} catch(InvalidOperationException) {return;} throw new Exception("Illegal trial operation succeeded."); }
        static void Require(bool ok,string text) { if (!ok) throw new Exception("Trial portal: "+text); }
    }
}
