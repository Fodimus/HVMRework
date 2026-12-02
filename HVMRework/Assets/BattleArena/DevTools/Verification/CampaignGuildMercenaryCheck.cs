#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignGuildMercenaryCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignGuildMercenaryCheck(CampaignPlayerCheck core) => this.core = core;
        internal         static void RequireGuildPromptHasNoCross(string route)
        {
            var dialog=GameObject.Find(route).transform.Find("Window");
            CampaignPlayerCheck.Require(!dialog.Find("Back") && !dialog.Find("Cross") && !dialog.Find("CloseButton") && !CampaignPlayerCheck.ButtonNamed("Back"),
                route+" exposed a close control absent from the original two-button confirmation");
        }

        internal IEnumerator GuildLockedScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("GuildGateOK");
            CampaignPlayerCheck.Require(core.Saved().teamLevel==9 && !CampaignPlayerCheck.ButtonNamed("GuestLogin") && !CampaignPlayerCheck.ButtonNamed("GuildChatTab") &&
                GameObject.Find("RequiredGuildLevel").GetComponent<Text>().text=="Доступно на 10 уровне.",
                "A level-nine player entered the alliance");
            var window=GameObject.Find("RequiredGuildLevel").GetComponentInParent<CanvasGroup>();
            if(window) yield return CampaignArenaCheck.ArenaWait(()=>window.alpha>=.999f,2);
            yield return new WaitForEndOfFrame(); core.Capture("guild-level-9.png");
            CampaignPlayerCheck.Click("GuildGateOK"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter1"); CampaignPlayerCheck.Click("WorldChapter1");
            yield return CampaignPlayerCheck.AwaitButton("Guilds"); CampaignPlayerCheck.Click("Guilds"); yield return CampaignPlayerCheck.AwaitButton("GuildGateOK");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("GuildGateOK") && !CampaignPlayerCheck.ButtonNamed("GuildChatTab"),"The chapter map bypassed the level gate");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("Guilds");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Guilds") && !CampaignPlayerCheck.ButtonNamed("GuildGateOK"),"Guild gate did not return to its chapter");
        }
        internal IEnumerator GuildMercenaryScenario()
        {
            CampaignPlayerCheck.Click("GuildCampTab"); yield return CampaignPlayerCheck.AwaitButton("AllMercenaries");
            if(core.guildMode!="guild-restore")
            {
                CampaignPlayerCheck.Click("MercenaryRules"); yield return CampaignPlayerCheck.AwaitButton("CampRulesBack"); CampaignPlayerCheck.Click("CampRulesBack");
                CampaignPlayerCheck.Click("SendMercenary1");
                int hero=core.guildMode=="guild-create"?1:45;
                yield return CampaignPlayerCheck.AwaitButton("CampHero"+hero); CampaignPlayerCheck.Click("CampHero"+hero);
                yield return CampaignPlayerCheck.AwaitButton("CancelMercenary");
                RequireGuildPromptHasNoCross("GuildCampSendPrompt");
                var prompt=GameObject.Find("GuildCampSendPrompt");
                CampaignPlayerCheck.Require(prompt && prompt.transform.Find("WindowOrigin") && !CampaignPlayerCheck.ButtonNamed("CampHero"+hero) &&
                    prompt.transform.Find("Window/Heading").GetComponent<Text>().text=="Внимание!" &&
                    prompt.transform.Find("Window/Prompt").GetComponent<Text>().text=="Отправить героя в наемники?\nГероя нельзя будет отозвать в течение 30 минут.",
                    "The camp send confirmation lost its title, warning or modal parent");
                yield return new WaitForSecondsRealtime(.36f);
                yield return new WaitForEndOfFrame();core.Capture("mercenary-send-prompt-"+core.guildMode+".png");
                CampaignPlayerCheck.Click("CancelMercenary");yield return CampaignPlayerCheck.AwaitButton("CampHero"+hero);
                CampaignPlayerCheck.Require(UnityEngine.EventSystems.EventSystem.current.currentSelectedGameObject==CampaignPlayerCheck.ButtonNamed("CampHero"+hero).gameObject &&
                    !CampaignPlayerCheck.ButtonNamed("ConfirmMercenary"),"Cancel did not preserve the fighter selection in the picker");
                CampaignPlayerCheck.Click("Back");yield return CampaignPlayerCheck.AwaitButton("SendMercenary1");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RecallMercenary1"),"Cancelling the warning published a fighter");
                CampaignPlayerCheck.Click("SendMercenary1");yield return CampaignPlayerCheck.AwaitButton("CampHero"+hero);CampaignPlayerCheck.Click("CampHero"+hero);
                yield return CampaignPlayerCheck.AwaitButton("ConfirmMercenary");
                CampaignPlayerCheck.Click("ConfirmMercenary"); yield return CampaignPlayerCheck.AwaitButton("AllMercenaries");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RecallMercenary1") && CampaignPlayerCheck.ButtonNamed("SendMercenary2"),
                    "Camp did not occupy the selected slot or allowed an early recall");
            }
            CampaignPlayerCheck.Click("AllMercenaries"); yield return CampaignPlayerCheck.AwaitButton("CampDetails0");
            var rows=global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Where(t=>t.name.StartsWith("CampOwner")).ToArray();
            CampaignPlayerCheck.Require(rows.Any(t=>t.text=="Основатель") && (core.guildMode=="guild-create" || rows.Any(t=>t.text=="Соратник")),
                "Authenticated alliance camp did not show the players' published fighters");
            CampaignPlayerCheck.Click("CampFilter2"); yield return CampaignPlayerCheck.AwaitButton("CampFilter0"); CampaignPlayerCheck.Click("CampFilter0");
            yield return new WaitForEndOfFrame(); core.Capture("mercenaries-"+core.guildMode+".png");
            string Read(string name)=>GameObject.Find(name).GetComponent<Text>().text;
            string first=Read("CampName0"),owner=Read("CampOwner0"),power=Read("CampPower0");
            int price=int.Parse(Read("CampPrice0"));
            CampaignPlayerCheck.Require(price>0 && int.Parse(power)>0,"The camp row omitted the service's offer");
            CampaignPlayerCheck.Click("CampInfo0"); yield return CampaignPlayerCheck.AwaitButton("CampStatsTab");
            CampaignPlayerCheck.Require(Read("MercenaryName")==first && Read("MercenaryDetail")=="Владелец: "+owner && Read("MercenaryPower")==power,
                "Fighter inspection lost the camp snapshot");
            var figure=GameObject.Find("AnimatedFigure").GetComponent<RawImage>();
            var pose=figure.uvRect;
            yield return CampaignArenaCheck.ArenaWait(()=>figure.uvRect!=pose,3);
            yield return new WaitForEndOfFrame();core.Capture("mercenary-inspection-"+core.guildMode+".png");
            var skill=global::UnityEngine.Object.FindObjectsByType<Button>(FindObjectsSortMode.None).First(b=>b.name.StartsWith("CampSkill") && b.name.Substring(9).All(char.IsDigit) && b.name.Length>9);
            CampaignPlayerCheck.Click(skill.name);yield return CampaignPlayerCheck.AwaitButton("DismissCampTip");
            CampaignPlayerCheck.Require(Read("CampTipText").Length>5,"Missing skill tooltip");
            CampaignPlayerCheck.Click("DismissCampTip");yield return CampaignPlayerCheck.AwaitButton("CampGear0");CampaignPlayerCheck.Click("CampGear0");
            yield return CampaignPlayerCheck.AwaitButton("DismissCampTip");CampaignPlayerCheck.Click("DismissCampTip");yield return CampaignPlayerCheck.AwaitButton("CampStatsTab");
            CampaignPlayerCheck.Click("CampStatsTab");yield return CampaignPlayerCheck.AwaitButton("CampSkillsTab");
            CampaignPlayerCheck.Require(int.Parse(Read("CampStat0"))>0 && !GameObject.Find("CampSkillList"),"The fighter stat panel did not use the displayed ally");
            if(rows.Length>1)
            {
                CampaignPlayerCheck.Click("CampNext");yield return CampaignPlayerCheck.AwaitButton("CampPrevious");
                CampaignPlayerCheck.Require(Read("MercenaryDetail")!="Владелец: "+owner,"Next did not open the other published fighter");
                CampaignPlayerCheck.Click("CampPrevious");yield return CampaignPlayerCheck.AwaitButton("CampSkillsTab");
                CampaignPlayerCheck.Require(Read("MercenaryName")==first && Read("MercenaryDetail")=="Владелец: "+owner,"Previous lost the original fighter");
            }
            CampaignPlayerCheck.Click("Back");yield return CampaignPlayerCheck.AwaitButton("CampDetails0");CampaignPlayerCheck.Click("CampDetails0");yield return CampaignPlayerCheck.AwaitButton("CampStatsTab");
            CampaignPlayerCheck.Click("Back");yield return CampaignPlayerCheck.AwaitButton("CampDetails0");CampaignPlayerCheck.Click("Back");yield return CampaignPlayerCheck.AwaitButton("AllMercenaries");
            if(core.guildMode=="guild-restore")
            {
                yield return CampaignPlayerCheck.AwaitButton("RecallMercenary1");
                CampaignPlayerCheck.Click("RecallMercenary1"); CampaignPlayerCheck.Click("ConfirmRecall");
                yield return CampaignPlayerCheck.AwaitButton("SendMercenary1");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("SendMercenary1"),"After recall the fighter still occupies a slot");
            }
            yield return new WaitForEndOfFrame(); core.Capture("mercenary-slots-"+core.guildMode+".png");
        }
    }
}
#endif
