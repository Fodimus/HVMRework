#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignShortSquadCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignShortSquadCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareShortCampaignSquad()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true; p.sideIntroductionLinesRead=2;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=3;
                p.claimedCampaignQuests.Add(40001);
                p.chapterAnnouncementsThrough=1;
                for(int stage=1;stage<5;stage++) { p.completedStages.Add(stage); p.CampaignStageStars.RecordStageStars(stage,3); }
                p.Hero(1).equipment=new[]{102};
                p.heroes.Add(new HeroProgress{unitId=4,rank=1,stars=1});
                foreach(var hero in p.heroes) hero.level=3;
                p.SetTeam(new[]{2,45,1});
                p.landingMap=LandingMap.Chapter; p.mapChapter=p.mapDifficulty=1;
            });
        }

        internal IEnumerator RunShortCampaignSquad()
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Stage5");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeSelectSquad");
            var initial=core.Saved();
            CheckCampaignSquadRatings(initial);
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Role5");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Hero45") && !CampaignPlayerCheck.ButtonNamed("Hero2") && CampaignPlayerCheck.ButtonNamed("RemoveHero2"),
                "The healer filter altered the chosen party");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Role0");
            var squad=CampaignPlayerCheck.ButtonNamed("StartBattle").transform.parent;
            CampaignPlayerCheck.Require(squad.Find("Slot") && CampaignPlayerCheck.ButtonNamed("Hero4") && !CampaignPlayerCheck.ButtonNamed("RemoveHero4"),
                "The fourth available hero must have a free slot");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("StartBattle");
            yield return CampaignPlayerCheck.AwaitButton("AcceptShortSquad");
            var dialog=GameObject.Find("ShortSquadConfirmation");
            CampaignPlayerCheck.Require(dialog && !CampaignPlayerCheck.ButtonNamed("StartBattle") && CampaignPlayerCheck.ButtonNamed("CancelShortSquad") &&
                dialog.GetComponentInChildren<Text>().text=="Вы можете добавить в отряд больше героев.\nХотите продолжить без изменений?",
                "The underfilled squad must open the web confirmation and lock the underlying controls");
            yield return new WaitForSecondsRealtime(.36f);
            yield return new WaitForEndOfFrame();
            core.Capture("campaign-short-squad.png",UnityEngine.Screen.width,UnityEngine.Screen.height);
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CancelShortSquad");
            var cancelled=core.Saved();
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle").transform.parent==squad && !CampaignPlayerCheck.ButtonNamed("AcceptShortSquad") &&
                cancelled.team.SequenceEqual(initial.team) && cancelled.energy==initial.energy && !CampaignProgress.Pending(cancelled),
                "Cancel must restore the same squad and preserve selection, energy and attempt");

            bool full=core.checkMode.EndsWith("-full");
            if(full)
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Hero4");
                CampaignPlayerCheck.Require(SquadPowerText()=="511 (29%)",
                    "Adding Raven did not include his current and maximum GS in the party");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("StartBattle");
            if(!full)
            {
                yield return CampaignPlayerCheck.AwaitButton("AcceptShortSquad");
                var confirm=CampaignPlayerCheck.ButtonNamed("AcceptShortSquad").onClick;
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("AcceptShortSquad");
                confirm.Invoke();
            }
            var entered=core.Saved();
            var team=full ? initial.team.Append(4) : initial.team.AsEnumerable();
            CampaignPlayerCheck.Require(GameObject.Find("Battlefield") && !CampaignPlayerCheck.ButtonNamed("AcceptShortSquad") && CampaignProgress.Pending(entered) &&
                entered.attempt.stageId==5 && entered.attempt.team.OrderBy(id=>id).SequenceEqual(team.OrderBy(id=>id)) &&
                entered.attempt.energyPaid==3 && entered.energy==initial.energy-3,
                "Battle must open once for the selected team and charge exactly one entry");
            Debug.Log("CAMPAIGN_SHORT_SQUAD selected="+entered.attempt.team.Length+" available=4 energy="+entered.attempt.energyPaid);
        }

        internal void CheckCampaignSquadRatings(PlayerJourney profile)
        {
            var ids=new[]{4,2,1,45};
            var available=ids.OrderBy(id=>CampaignPlayerCheck.ButtonNamed("Hero"+id).transform.position.x);
            var chosen=profile.team.OrderBy(id=>CampaignPlayerCheck.ButtonNamed("RemoveHero"+id).transform.position.x);
            var portrait=CampaignPlayerCheck.ButtonNamed("Hero4").transform.parent.Find("Portrait4").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(portrait.texture && portrait.texture.name=="HeroRaven_rare_1","The episode 5 roster lost Raven’s observed portrait");
            var value=SquadPowerText();
            Debug.Log("CAMPAIGN_SQUAD_RATINGS order="+string.Join(",",available)+" chosen="+string.Join(",",chosen)+" gs="+value);
            CampaignPlayerCheck.Require(available.SequenceEqual(ids) && chosen.SequenceEqual(new[]{2,45,1}) && value=="371 (29%)",
                "Incorrect roster order, chosen party or calculated score for the prepared profile: "+value);
            var game=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            CampaignCatalog.Load().TryGetTeamLevel(profile.teamLevel,out var level);
            var raven=new HeroProgress{unitId=4,rank=1,level=1,stars=1};
            var rated=game.CampaignFirstEpisode.CampaignHeroRating(raven,profile.teamLevel,level.MaxHeroLevel);
            Debug.Log("CAMPAIGN_RAVEN_GS power="+rated.Power+" maximum="+rated.Maximum);
            CampaignPlayerCheck.Require(CampaignSquadMemberRating.Caption(new[]{rated})=="124 (24%)","The new Raven must have the observed 124 (24%) rating");
            var other=game.CampaignFirstEpisode.CampaignHeroRating(new HeroProgress{unitId=39,level=3,rank=1,stars=1},profile.teamLevel,level.MaxHeroLevel);
            CampaignPlayerCheck.Require(!other.Maximum.HasValue && !CampaignSquadMemberRating.Caption(new[]{other,rated}).Contains("%"),
                "A partly known squad advertised an unverified power percentage");
            var tie=new[]{
                new CampaignSquadMemberRating(9,3,185.75,200),new CampaignSquadMemberRating(7,3,185.75,200),
                new CampaignSquadMemberRating(8,3,185.8,200),new CampaignSquadMemberRating(11,4,18,100),
                new CampaignSquadMemberRating(-41,1,10,null)};
            CampaignPlayerCheck.Require(CampaignSquadMemberRating.Sort(tie).Select(r=>r.Id).SequenceEqual(new[]{-41,11,8,9,7}) &&
                CampaignSquadMemberRating.Caption(tie.Take(2))=="371 (92%)",
                "Mercenary priority, descending level, fractional GS, stable ties or aggregate rounding regressed");
            var pet=Pets.PetSquadRating.Measure(new Pets.PetProgress{id=5101,level=2,rank=1,stars=1,equippedMask=1},23);
            CampaignPlayerCheck.Require(pet.Power==176 && pet.Maximum>pet.Power,"Pet score must include the first star, one level, equipped slot and active skill");
        }

        internal 
        static string SquadPowerText() => System.Text.RegularExpressions.Regex.Replace(
            GameObject.Find("PowerValue").GetComponent<Text>().text,"<[^>]+>","");
    }
}
#endif
