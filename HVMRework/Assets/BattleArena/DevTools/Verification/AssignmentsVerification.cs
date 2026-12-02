#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Infrastructure;

namespace BattleArena.Pets
{
    public static class AssignmentsVerification
    {
        public static string Run()
        {
            string folder=Path.Combine(Path.GetTempPath(),"ba-assignments-"+Guid.NewGuid().ToString("N"));
            try
            {
                var catalog=CampaignCatalog.Load();
                var campaign=ProfileStores.OpenProgress(catalog,folder);
                var store=ProfileStores.OpenJourney(folder,()=>throw new InvalidDataException());
                long start=1728000000+20*3600;
                int[] ids={1,2,4,8,45};
                Action<bool,string> check=(ok,message)=>{if (!ok) throw new InvalidOperationException("Assignments: "+message);};
                string expertId;
                using(PetAssignmentClock.UseVerificationTime(start))
                {
                    var locked=campaign.AssignmentsProgress.GetPetAssignmentBoard();
                    check(!locked.Unlocked && locked.Keys==0 && locked.Offers.Length==0 &&
                        campaign.Profile.pets?.initialized!=true && campaign.Profile.petAssignments?.initialized!=true,
                        "locked without grants");
                    store.Change(p=>{
                        p.teamLevel=23;
                        p.heroes=ids.Select(id=>new HeroProgress{unitId=id,level=30,rank=2,stars=2}).ToList();
                        // Regression for a Windows save whose empty journal already contains unstarted offers.
                        p.petAssignments=new PetAssignmentJournal { day=start/86400, observedAt=start, issued=1,
                            tickets=new System.Collections.Generic.List<PetAssignmentTicket> { new PetAssignmentTicket {
                                id="20000/1",day=start/86400,place=13,difficulty=1,expiresAt=start+3600
                            } } };
                    });
                    var board=campaign.AssignmentsProgress.GetPetAssignmentBoard();
                    check(board.Unlocked && board.Keys==12 && board.Offers.Length==6 && board.Offers[0].Place==4 &&
                        board.Offers.Select(o=>o.Place).Distinct().Count()==6,"opening six unique places");
                    check(board.Offers.Count(o=>o.Difficulty==1 && o.DurationSeconds==3600 && o.Scrolls==1)==3 &&
                        board.Offers.Count(o=>o.Difficulty==2 && o.DurationSeconds==10800 && o.Scrolls==4)==2,"ordinary payouts");
                    var expert=board.Offers.Single(o=>o.Difficulty==3);
                    expertId=expert.Id;
                    check(expert.Status=="open" && expert.RequiredHeroes==5 && expert.DurationSeconds==28800 &&
                        expert.Scrolls==12 && expert.Stones==1 && expert.Items.Length==0,"expert terms");
                    check(!campaign.AssignmentsProgress.TryStartPetAssignment(expertId,ids.Take(3).ToArray()) &&
                        !campaign.AssignmentsProgress.TryStartPetAssignment(expertId,new[]{1,1,2,4,8}) &&
                        !campaign.AssignmentsProgress.TryStartPetAssignment(expertId,new[]{1,2,4,8,999999}) &&
                        campaign.AssignmentsProgress.GetPetAssignmentBoard().Keys==12,"invalid teams do not cost keys");
                    check(campaign.AssignmentsProgress.PetAssignmentPower(ids)>=expert.RequiredPower &&
                        campaign.AssignmentsProgress.TryStartPetAssignment(expertId,ids) && !campaign.AssignmentsProgress.TryStartPetAssignment(expertId,ids),"start once");
                    check(!campaign.AssignmentsProgress.TryStartPetAssignment(board.Offers[0].Id,ids) &&
                        ids.All(campaign.AssignmentsProgress.PetAssignmentHeroBusy),"heroes committed until completion");
                    check(!campaign.AssignmentsProgress.TryClaimPetAssignment(expertId,out _) && campaign.AssignmentsProgress.GetPetAssignmentBoard().Keys==11,"early claim");
                }
                using(PetAssignmentClock.UseVerificationTime(start+7199))
                    check(ProfileStores.OpenProgress(catalog,folder).AssignmentsProgress.GetPetAssignmentBoard().Keys==11,"disk restore before key");
                using(PetAssignmentClock.UseVerificationTime(start+7200))
                    check(campaign.AssignmentsProgress.GetPetAssignmentBoard().Keys==12 && campaign.AssignmentsProgress.GetPetAssignmentBoard().NextKeyAt==0,"one key in two hours");
                using(PetAssignmentClock.UseVerificationTime(start+28800))
                {
                    campaign=ProfileStores.OpenProgress(catalog,folder);
                    var board=campaign.AssignmentsProgress.GetPetAssignmentBoard();
                    check(board.Offers.Length==7 && board.Offers.Count(o=>o.Status=="open")==6 &&
                        board.Offers.Select(o=>o.Place).Distinct().Count()==7 && board.Offers.Single(o=>o.Id==expertId).Status=="ready",
                        "new day retains outstanding reward and map position");
                    check(!ids.Any(campaign.AssignmentsProgress.PetAssignmentHeroBusy),"finished party released before claim");
                    long previousStones=campaign.Profile.pets.summonStones,previousScrolls=campaign.Profile.pets.powerScrolls;
                    check(campaign.AssignmentsProgress.TryClaimPetAssignment(expertId,out var receipt) && receipt.Id==expertId &&
                        receipt.Stones==1 && receipt.Scrolls==12 && receipt.Items.Length==0,"published expert reward");
                    check(!ProfileStores.OpenProgress(catalog,folder).AssignmentsProgress.TryClaimPetAssignment(expertId,out _) &&
                        campaign.Profile.pets.summonStones==previousStones+1 && campaign.Profile.pets.powerScrolls==previousScrolls+12,
                        "idempotent reward on disk");
                    var normal=campaign.AssignmentsProgress.GetPetAssignmentBoard().Offers.First(o=>o.Difficulty==1);
                    check(campaign.AssignmentsProgress.TryStartPetAssignment(normal.Id,ids),"free heroes can start another task");
                    using(PetAssignmentClock.UseVerificationTime(start+32400))
                        check(campaign.AssignmentsProgress.TryClaimPetAssignment(normal.Id,out receipt) && receipt.Stones==0 && receipt.Scrolls==1 &&
                            campaign.AssignmentsProgress.GetPetAssignmentBoard().Offers.Single(o=>o.Id==normal.Id).Status=="claimed","ordinary reward and claimed status");
                    using(PetAssignmentClock.UseVerificationTime(start+36000))
                        check(campaign.AssignmentsProgress.GetPetAssignmentBoard().Offers.Any(o=>o.Difficulty==1 && o.Status=="expired"),"unaccepted offers expire");
                }
                return "pet-assignments-ok: requirements, two UTC days, six offers, keys, hero reservations and restored rewards";
            }
            finally
            {
                if (Directory.Exists(folder)) Directory.Delete(folder,true);
            }
        }
    }
}
#endif
