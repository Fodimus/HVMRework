#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class NetworkPortPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal NetworkPortPlayerCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator AwaitPortTask(Task task)
        {
            float until=Time.realtimeSinceStartup+25;
            while(!task.IsCompleted && Time.realtimeSinceStartup<until)yield return null;
            CampaignPlayerCheck.Require(task.IsCompleted,"Port service timed out.");
            task.GetAwaiter().GetResult();
        }
        internal IEnumerator NetworkPortScenario(Func<string,IEnumerator> hit,Action<string> frame)
        {
            var catalog=CampaignCatalog.Load();
            if(core.checkMode.EndsWith("-clone",StringComparison.Ordinal))
            {
                yield return hit("CityBuilding3");yield return hit("NetworkSpaceport");
                yield return hit("PortNetworkContinue");yield return hit("PortOpponent12");
                yield return CampaignPlayerCheck.AwaitButton("PortPracticeSquad");
                var source=GameObject.Find("OpponentSource").GetComponent<Text>().text;
                CampaignPlayerCheck.Require(source.Contains("Копия состава") && source.Contains("100%") &&
                    GameObject.Find("OpponentStatus").GetComponent<Text>().text.StartsWith("Клон отряда"),
                    "Clone preview must distinguish the copied squad and its modifiers.");
                yield return new WaitForSecondsRealtime(.55f);
                frame("city-port-clone-opponent");yield return null;
                yield return hit("PortPracticeSquad");yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud,15);
                var fighting=core.Saved();var pending=fighting.portNetwork.ticket;
                CampaignPlayerCheck.Require(pending.flight==15 && pending.sector==12 && !string.IsNullOrEmpty(pending.defender.cloneSource?.sourceGuestId) &&
                    pending.defender.cloneSource.sourceGuestId!=pending.defender.player.guestId &&
                    pending.defender.power>0 && pending.defender.cloneSource.hpMod==100 && pending.defender.cloneSource.pdMod==100,
                    "Clone identity or sector modifiers disappeared when the battle started.");
                Time.timeScale=6;
                float limit=Time.realtimeSinceStartup+95;
                while(!CampaignPlayerCheck.ButtonNamed("PortResultClose") && Time.realtimeSinceStartup<limit)
                {core.CampaignArenaCheck.TryArenaUltimate(fighting.team);yield return null;}
                Time.timeScale=1;
                yield return CampaignPlayerCheck.AwaitButton("PortResultClose");
                var receipt=core.Saved().portNetwork.receipts.Single(r=>r.id==pending.id);
                CampaignPlayerCheck.Require(receipt.victory && receipt.experience==40 && receipt.gold>0 && !string.IsNullOrEmpty(receipt.finalChestType),
                    "The server did not settle the final expert clone sector.");
                string prizes=GameObject.Find("PortResultReward").GetComponent<Text>().text;
                CampaignPlayerCheck.Require(prizes.Contains("Золотой сундук экспедиции") && prizes.Contains("Королевский сундук экспедиции"),
                    "The result must show both published chest names.");
                yield return new WaitForSecondsRealtime(.55f);
                frame("city-port-clone-result");yield return null;yield return hit("PortResultClose");
                yield return hit("PortOpponent12");CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PortPracticeSquad"),"Cleared clone can fight again.");
                yield break;
            }
            if(core.checkMode.EndsWith("-start",StringComparison.Ordinal))
            {
                string peerDir=Path.Combine(core.folder,"port-defender");Directory.CreateDirectory(peerDir);
                var own=ProfileStores.OpenProgress(catalog,core.folder);
                int power=own.SpaceportNetworkProgress.PortSquadPower(own.Profile.team);
                var peerStore=ProfileStores.OpenJourney(peerDir,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
                var peer=peerStore.Change(p=>
                {
                    p.teamLevel=30;
                    var possible=(from h in p.heroes from stars in Enumerable.Range(1,5) from level in Enumerable.Range(1,30)
                        let test=new HeroProgress{unitId=h.unitId,rank=1,level=level,stars=stars,equipment=Array.Empty<int>()}
                        let score=(int)Math.Floor(global::BattleArena.Progression.SpaceportNetworkProgress.PortHeroPower(p,test))
                        where (long)score*100>=power*18L && (long)score*100<=power*20L
                        select test).FirstOrDefault()??throw new InvalidOperationException("No matching fixture for power "+power);
                    var hero=p.Hero(possible.unitId);hero.level=possible.level;hero.stars=possible.stars;hero.rank=1;hero.equipment=Array.Empty<int>();
                    p.SetTeam(new[]{hero.unitId});
                });
                var state=ProfileStores.OpenProgress(catalog,peerDir);
                using(var api=new LocalGuildClient(peerDir, BattleArena.Infrastructure.ServiceConnections.Local()))
                {
                    if(!api.HasIdentity)yield return AwaitPortTask(api.Register("Вега"+Path.GetFileName(core.folder).Substring(0,5)));
                    yield return AwaitPortTask(api.ArenaServiceClient.PublishSquad(peer.team.Select(id=>NetworkArenaHero.FromProfile(peer.Hero(id))).ToArray(),
                        portPower:state.SpaceportNetworkProgress.PortSquadPower(peer.team),teamLevel:peer.teamLevel));
                }
                yield return hit("CityBuilding3");yield return hit("NetworkSpaceport");
                var input=GameObject.Find("PortGuestName")?.GetComponent<InputField>();
                CampaignPlayerCheck.Require(input,"No network guest input.");input.text="Полярис"+Path.GetFileName(core.folder).Substring(0,5);
                yield return hit("RegisterPortGuest");yield return hit("PortNetworkContinue");
                yield return hit("PortOpponent1");yield return hit("PortPracticeSquad");yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud,15);
                var saved=core.Saved();var pending=saved.portNetwork?.ticket;
                CampaignPlayerCheck.Require(CampaignArenaCheck.HasArenaHud() && saved.attempt?.Kind==StageAttemptKind.SpaceportNetwork && pending?.defender?.player?.displayName.StartsWith("Вега")==true &&
                    pending.defender.player.heroes[0].unitId==peer.team[0],"Port did not start against the published peer.");
                frame("city-port-network-duel");yield return null;yield break;
            }
            if(core.checkMode.EndsWith("-finish",StringComparison.Ordinal))
            {
                yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud,15);
                var before=core.Saved();var ticket=before.portNetwork.ticket;
                CampaignPlayerCheck.Require(CampaignArenaCheck.HasArenaHud() && before.attempt.token==ticket.id,"The server battle did not resume.");
                Time.timeScale=6;
                float until=Time.realtimeSinceStartup+95;
                while(!CampaignPlayerCheck.ButtonNamed("PortResultClose") && Time.realtimeSinceStartup<until)
                {
                    core.CampaignArenaCheck.TryArenaUltimate(before.team);yield return null;
                }
                Time.timeScale=1;
                yield return CampaignPlayerCheck.AwaitButton("PortResultClose");
                var done=core.Saved();var receipt=done.portNetwork.receipts.Single(r=>r.id==ticket.id);
                CampaignPlayerCheck.Require(receipt.victory && receipt.chestType=="money_bronze" && receipt.experience==10 &&
                    done.teamExperience==before.teamExperience+10 && !CampaignProgress.Pending(done),"Server receipt was not settled.");
                yield return new WaitForSecondsRealtime(.55f);
                frame("city-port-network-result");yield return null;
                yield return hit("PortResultClose");yield return CampaignPlayerCheck.AwaitButton("PortOpponent1");
                yield break;
            }
            var previous=core.Saved();var proof=previous.portNetwork.receipts.Single();
            yield return hit("CityBuilding3");yield return hit("NetworkSpaceport");yield return hit("PortNetworkRefresh");
            yield return hit("PortNetworkContinue");yield return hit("PortOpponent1");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PortPracticeSquad") && previous.teamExperience==core.Saved().teamExperience &&
                core.Saved().portNetwork.receipts.Single().id==proof.id,"Cold login duplicated a receipt or reopened opponent.");
        }
    }
}
#endif
