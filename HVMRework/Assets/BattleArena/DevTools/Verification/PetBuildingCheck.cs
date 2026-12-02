#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Arena.Training;
using BattleArena.Campaign;
using BattleArena.Online;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class PetBuildingCheck
    {

        readonly CampaignPlayerCheck core;
        internal PetBuildingCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PreparePetBuildingCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>{
                p.teamLevel = p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = 23;
                p.heroes = CampaignPlayerCheck.PetCheckHeroes.Select(id=>new HeroProgress { unitId=id, level=23, rank=2, stars=2 }).ToList();
                p.SetTeam(CampaignPlayerCheck.PetCheckHeroes);
                p.introductoryBattleWon = true;
                p.completedStages.Add(1);
                p.arenaTrainingWins = ArenaTrainingCatalog.Load().Opponents.Select(o=>new ArenaTrainingReceipt {
                    token="fixture-pet-training-"+o.Id, opponentId=o.Id, victory=true
                }).ToList();
            });
        }

        internal 
        static async Task<int> PetCheckLeague(string directory, PlayerJourney profile, bool enroll)
        {
            using (var client = new LocalGuildClient(directory, BattleArena.Infrastructure.ServiceConnections.Local()))
            {
                if (enroll)
                {
                    if (!client.HasIdentity) await client.Register("Искатель сфер");
                    await client.ArenaServiceClient.PublishSquad(profile.team.Select(id=>NetworkArenaHero.FromProfile(profile.Hero(id))).ToArray());
                    var queue = await client.ArenaServiceClient.JoinArenaQueue();
                    CampaignPlayerCheck.Require(string.IsNullOrEmpty(queue.matchId),"The isolated pet guest unexpectedly found a PvP opponent.");
                    await client.ArenaServiceClient.CancelArenaQueue();
                }
                var history = await client.ArenaServiceClient.ArenaHistory();
                CampaignPlayerCheck.Require(history?.self?.league==1 && history.receipts.Any(r=>r.id.StartsWith("league-1/",StringComparison.Ordinal)),
                    "Missing authenticated first-league receipt.");
                return history.self.league;
            }
        }

        internal IEnumerator PetBuildingScenario()
        {
            bool opening=core.checkMode=="pet-building-open", restoring=core.checkMode=="pet-building-restore";
            var receipt=Path.Combine(core.folder,"pet-building-proof.json");
            var proof=opening ? new PetBuildingProof() : JsonUtility.FromJson<PetBuildingProof>(File.ReadAllText(receipt));
            long begin=opening ? CampaignPlayerCheck.PetFirstDeparture : restoring ? proof.now : CampaignPlayerCheck.PetFirstDeparture+28800;
            using (PetAssignmentClock.UseVerificationTime(begin))
            {
                yield return CampaignPlayerCheck.AwaitButton("CityBuilding22");
                CampaignPlayerCheck.Click("CityBuilding22");
                yield return CampaignPlayerCheck.AwaitButton("PetMapTab");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("PetMapTab"),"The level-23 building did not show the assignments map.");
                if (restoring)
                {
                    CampaignPlayerCheck.Click("PetCollectionTab"); yield return null;
                    CampaignPlayerCheck.Click("PetRoster"+proof.petId); yield return null;
                    var restored=core.Saved();
                    CampaignPlayerCheck.Require(restored.pets.activePetId==proof.petId && restored.PlayerJourneyPetProgress.GetPet(proof.petId)?.level==1 &&
                        restored.pets.roster.Count==1 && restored.pets.revision==proof.revision &&
                        restored.pets.summonStones==0 && restored.pets.powerScrolls==proof.scrolls &&
                        restored.GetItemCount(proof.itemId)==proof.fragmentsAfter && CampaignPlayerCheck.ButtonNamed("PetActive") &&
                        !CampaignPlayerCheck.ButtonNamed("PetRecruit"+proof.petId),"A restart changed the recruited pet, inventory, or wallet.");
                    core.Capture("pet-building-07-restored.png");
                    Debug.Log("PET_RESTORED "+JsonUtility.ToJson(proof));
                    yield break;
                }
                var campaign=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                if (opening)
                {
                    var board=campaign.AssignmentsProgress.GetPetAssignmentBoard();
                    var expert=board.Offers.Single(o=>o.Difficulty==3);
                    CampaignPlayerCheck.Require(board.Offers.Length==6 && board.Keys==12 && core.Saved().pets.powerScrolls==20 &&
                        core.Saved().pets.summonStones==4 && core.Saved().pets.roster.Count==0,"Wrong initial map or wallet.");
                    core.Capture("pet-building-01-map.png");
                    CampaignPlayerCheck.Click("PetOffer"+expert.Place); yield return null;
                    foreach (int id in CampaignPlayerCheck.PetCheckHeroes)
                    {
                        CampaignPlayerCheck.Click("PetJobHero"+id);
                        yield return null;
                    }
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("PetStartJob") && GameObject.Find("PetSelectedCount").GetComponent<Text>().text.Contains("5/5"),
                        "The five heroes do not satisfy the displayed expert requirements.");
                    core.Capture("pet-building-02-dispatch.png");
                    CampaignPlayerCheck.Click("PetStartJob"); yield return null;
                    var running=campaign.AssignmentsProgress.GetPetAssignmentBoard();
                    var job=running.Offers.Single(o=>o.Id==expert.Id);
                    CampaignPlayerCheck.Require(job.Status=="running" && job.EndsAt==begin+28800 && running.Keys==11 &&
                        job.HeroIds.SequenceEqual(CampaignPlayerCheck.PetCheckHeroes) && !CampaignPlayerCheck.ButtonNamed("PetClaimJob"),"Incorrect running state.");
                    core.Capture("pet-building-03-running.png");
                    var leagueTask=PetCheckLeague(core.folder,core.Saved(),true);
                    yield return CampaignArenaCheck.ArenaWait(()=>leagueTask.IsCompleted,45);
                    CampaignPlayerCheck.Require(leagueTask.IsCompleted,"First-league registration timed out.");
                    proof.firstJob=expert.Id; proof.firstPlace=expert.Place; proof.league=leagueTask.GetAwaiter().GetResult();
                    File.WriteAllText(receipt,JsonUtility.ToJson(proof,true));
                    yield break;
                }
                var fresh=campaign.AssignmentsProgress.GetPetAssignmentBoard();
                CampaignPlayerCheck.Require(fresh.Offers.Single(o=>o.Id==proof.firstJob).Status=="ready" && fresh.Keys==12 &&
                    fresh.Offers.Count(o=>o.Status=="open")==6,"A new process lost the completed job or today's six offers.");
                CampaignPlayerCheck.Click("PetOffer"+proof.firstPlace); yield return CampaignPlayerCheck.AwaitButton("PetClaimJob");
                CampaignPlayerCheck.Click("PetClaimJob"); yield return null;
                var firstReward=core.Saved();
                CampaignPlayerCheck.Require(firstReward.pets.summonStones==5 && firstReward.pets.powerScrolls==32 &&
                    !campaign.AssignmentsProgress.TryClaimPetAssignment(proof.firstJob,out _),"Expert job failed to pay exactly once.");
                core.Capture("pet-building-04-reward.png");
                CampaignPlayerCheck.Click("PetSpheresTab"); yield return CampaignPlayerCheck.AwaitButton("PetSphere1");
                var leagueTaskNow=PetCheckLeague(core.folder,firstReward,false);
                yield return CampaignArenaCheck.ArenaWait(()=>leagueTaskNow.IsCompleted,15);
                CampaignPlayerCheck.Require(leagueTaskNow.IsCompleted && leagueTaskNow.GetAwaiter().GetResult()==proof.league &&
                    CampaignPlayerCheck.ButtonNamed("PetSphere1") && !CampaignPlayerCheck.ButtonNamed("PetSphere2") &&
                    GameObject.Find("PetLeague").GetComponent<Text>().text=="Лига Арены 1","Sphere UI lost the verified arena league.");
                CampaignPlayerCheck.Click("PetSphere1"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().pets.summonStones==4 && core.Saved().pets.lastSphereDrops.Sum(r=>r.count)==5,
                    "The first standard sphere did not yield five personal fragments for one stone.");
                core.Capture("pet-building-05-sphere.png");
                proof.spheres=1; proof.jobs=1; proof.now=begin;
                var pets=PetCatalog.Load();
                var sphere=pets.Spheres.Single(s=>s.Id==1);
                var pool=pets.All.Where(p=>p.Arena>=1 && p.Arena<=sphere.PoolArena).ToArray();
                long maximumFragmentsBeforeRecruit=pool.Sum(p=>(long)pets.Star(p.InitialStars).RecruitStones-1);
                campaign.PetProgressComponent.OpenPets();
                PetDefinition earned=null;
                for (int day=0; earned==null; day++)
                {
                    while (campaign.Profile.pets.summonStones>=sphere.StoneCost)
                    {
                        var drops=campaign.PetProgressComponent.OpenPetSphere(1,proof.league,campaign.Profile.pets.revision);
                        CampaignPlayerCheck.Require(drops.Sum(r=>r.count)==pets.SphereDrops && drops.All(r=>pool.Any(p=>p.StoneItemId==r.id)),
                            "Unexpected sphere contents during repeated expert assignments.");
                        proof.spheres++;
                    }
                    earned=pool.FirstOrDefault(p=>campaign.Profile.GetItemCount(p.StoneItemId)>=pets.Star(p.InitialStars).RecruitStones);
                    if (earned!=null) break;
                    CampaignPlayerCheck.Require((long)proof.spheres*pets.SphereDrops<=maximumFragmentsBeforeRecruit,"Pool totals exceed every recruit cost.");
                    long departure=begin+(long)day*86400;
                    string id;
                    using (PetAssignmentClock.UseVerificationTime(departure))
                    {
                        var today=campaign.AssignmentsProgress.GetPetAssignmentBoard();
                        var job=today.Offers.Single(o=>o.Difficulty==3 && o.Status=="open");
                        id=job.Id;
                        CampaignPlayerCheck.Require(campaign.AssignmentsProgress.TryStartPetAssignment(id,CampaignPlayerCheck.PetCheckHeroes),"Cannot dispatch the new day's expert job.");
                    }
                    proof.now=departure+28800;
                    using (PetAssignmentClock.UseVerificationTime(proof.now))
                    {
                        CampaignPlayerCheck.Require(campaign.AssignmentsProgress.TryClaimPetAssignment(id,out var reward) && reward.Stones==1 && reward.Scrolls==12,
                            "The expert job did not produce the published fixed rewards.");
                    }
                    proof.jobs++;
                    if (day%8==0) yield return null;
                }
                proof.petId=earned.Id; proof.petName=earned.Name; proof.itemId=earned.StoneItemId;
                proof.recruitPrice=pets.Star(earned.InitialStars).RecruitStones;
                proof.fragmentsBefore=campaign.Profile.GetItemCount(earned.StoneItemId);
                CampaignPlayerCheck.Require(proof.recruitPrice==180 && proof.spheres==4+proof.jobs &&
                    pool.Sum(p=>campaign.Profile.GetItemCount(p.StoneItemId))==(long)proof.spheres*pets.SphereDrops &&
                    campaign.Profile.pets.powerScrolls==20L+proof.jobs*12L,
                    "Earned fragments, initial stones and expert rewards do not balance.");
                CampaignPlayerCheck.Click("PetMapTab"); yield return null; // Reread the production store after the repeated transactions.
                CampaignPlayerCheck.Click("PetCollectionTab"); yield return null;
                CampaignPlayerCheck.Click("PetRoster"+earned.Id); yield return CampaignPlayerCheck.AwaitButton("PetRecruit"+earned.Id);
                core.Capture("pet-building-06-fragments.png");
                CampaignPlayerCheck.Click("PetRecruit"+earned.Id); yield return CampaignPlayerCheck.AwaitButton("PetActive");
                CampaignPlayerCheck.Click("PetActive"); yield return null;
                var saved=core.Saved();
                proof.fragmentsAfter=saved.GetItemCount(proof.itemId); proof.scrolls=saved.pets.powerScrolls;
                proof.revision=saved.pets.revision;
                CampaignPlayerCheck.Require(saved.pets.roster.Count==1 && saved.pets.activePetId==proof.petId &&
                    saved.PlayerJourneyPetProgress.GetPet(proof.petId)?.stars==earned.InitialStars && proof.fragmentsBefore-proof.fragmentsAfter==proof.recruitPrice &&
                    saved.pets.summonStones==0 && !CampaignPlayerCheck.ButtonNamed("PetRecruit"+earned.Id),"Recruitment or selection failed.");
                File.WriteAllText(receipt,JsonUtility.ToJson(proof,true));
                Debug.Log("PET_EARNED "+JsonUtility.ToJson(proof));
            }
        }
    }

    [Serializable] internal sealed class PetBuildingProof
        {
            public string firstJob, petName;
            public int firstPlace, petId, itemId, jobs, spheres, league, recruitPrice;
            public long now, fragmentsBefore, fragmentsAfter, scrolls, revision;
        }
}
#endif
