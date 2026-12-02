#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        static void RequireGuildPromptHasNoCross(string route)
        {
            var dialog=GameObject.Find(route).transform.Find("Window");
            Require(!dialog.Find("Back") && !dialog.Find("Cross") && !dialog.Find("CloseButton") && !ButtonNamed("Back"),
                route+" exposed a close control absent from the original two-button confirmation");
        }

        IEnumerator GuildLockedScenario()
        {
            yield return AwaitButton("GuildGateOK");
            Require(Saved().teamLevel==9 && !ButtonNamed("GuestLogin") && !ButtonNamed("GuildChatTab") &&
                GameObject.Find("RequiredGuildLevel").GetComponent<Text>().text=="Доступно на 10 уровне.",
                "A level-nine player entered the alliance");
            var window=GameObject.Find("RequiredGuildLevel").GetComponentInParent<CanvasGroup>();
            if(window) yield return ArenaWait(()=>window.alpha>=.999f,2);
            yield return new WaitForEndOfFrame(); Capture("guild-level-9.png");
            Click("GuildGateOK"); yield return AwaitButton("CityBuilding1"); Click("CityBuilding1");
            yield return AwaitButton("WorldChapter1"); Click("WorldChapter1");
            yield return AwaitButton("Guilds"); Click("Guilds"); yield return AwaitButton("GuildGateOK");
            Require(ButtonNamed("GuildGateOK") && !ButtonNamed("GuildChatTab"),"The chapter map bypassed the level gate");
            Click("Back"); yield return AwaitButton("Guilds");
            Require(ButtonNamed("Guilds") && !ButtonNamed("GuildGateOK"),"Guild gate did not return to its chapter");
        }
        IEnumerator GuildMercenaryScenario()
        {
            Click("GuildCampTab"); yield return AwaitButton("AllMercenaries");
            if(guildMode!="guild-restore")
            {
                Click("MercenaryRules"); yield return AwaitButton("CampRulesBack"); Click("CampRulesBack");
                Click("SendMercenary1");
                int hero=guildMode=="guild-create"?1:45;
                yield return AwaitButton("CampHero"+hero); Click("CampHero"+hero);
                yield return AwaitButton("CancelMercenary");
                RequireGuildPromptHasNoCross("GuildCampSendPrompt");
                var prompt=GameObject.Find("GuildCampSendPrompt");
                Require(prompt && prompt.transform.Find("WindowOrigin") && !ButtonNamed("CampHero"+hero) &&
                    prompt.transform.Find("Window/Heading").GetComponent<Text>().text=="Внимание!" &&
                    prompt.transform.Find("Window/Prompt").GetComponent<Text>().text=="Отправить героя в наемники?\nГероя нельзя будет отозвать в течение 30 минут.",
                    "The camp send confirmation lost its title, warning or modal parent");
                yield return new WaitForSecondsRealtime(.36f);
                yield return new WaitForEndOfFrame();Capture("mercenary-send-prompt-"+guildMode+".png");
                Click("CancelMercenary");yield return AwaitButton("CampHero"+hero);
                Require(UnityEngine.EventSystems.EventSystem.current.currentSelectedGameObject==ButtonNamed("CampHero"+hero).gameObject &&
                    !ButtonNamed("ConfirmMercenary"),"Cancel did not preserve the fighter selection in the picker");
                Click("Back");yield return AwaitButton("SendMercenary1");
                Require(!ButtonNamed("RecallMercenary1"),"Cancelling the warning published a fighter");
                Click("SendMercenary1");yield return AwaitButton("CampHero"+hero);Click("CampHero"+hero);
                yield return AwaitButton("ConfirmMercenary");
                Click("ConfirmMercenary"); yield return AwaitButton("AllMercenaries");
                Require(!ButtonNamed("RecallMercenary1") && ButtonNamed("SendMercenary2"),
                    "Camp did not occupy the selected slot or allowed an early recall");
            }
            Click("AllMercenaries"); yield return AwaitButton("CampDetails0");
            var rows=FindObjectsByType<Text>(FindObjectsSortMode.None).Where(t=>t.name.StartsWith("CampOwner")).ToArray();
            Require(rows.Any(t=>t.text=="Основатель") && (guildMode=="guild-create" || rows.Any(t=>t.text=="Соратник")),
                "Authenticated alliance camp did not show the players' published fighters");
            Click("CampFilter2"); yield return AwaitButton("CampFilter0"); Click("CampFilter0");
            yield return new WaitForEndOfFrame(); Capture("mercenaries-"+guildMode+".png");
            string Read(string name)=>GameObject.Find(name).GetComponent<Text>().text;
            string first=Read("CampName0"),owner=Read("CampOwner0"),power=Read("CampPower0");
            int price=int.Parse(Read("CampPrice0"));
            Require(price>0 && int.Parse(power)>0,"The camp row omitted the service's offer");
            Click("CampInfo0"); yield return AwaitButton("CampStatsTab");
            Require(Read("MercenaryName")==first && Read("MercenaryDetail")=="Владелец: "+owner && Read("MercenaryPower")==power,
                "Fighter inspection lost the camp snapshot");
            var figure=GameObject.Find("AnimatedFigure").GetComponent<RawImage>();
            var pose=figure.uvRect;
            yield return ArenaWait(()=>figure.uvRect!=pose,3);
            yield return new WaitForEndOfFrame();Capture("mercenary-inspection-"+guildMode+".png");
            var skill=FindObjectsByType<Button>(FindObjectsSortMode.None).First(b=>b.name.StartsWith("CampSkill") && b.name.Substring(9).All(char.IsDigit) && b.name.Length>9);
            Click(skill.name);yield return AwaitButton("DismissCampTip");
            Require(Read("CampTipText").Length>5,"Missing skill tooltip");
            Click("DismissCampTip");yield return AwaitButton("CampGear0");Click("CampGear0");
            yield return AwaitButton("DismissCampTip");Click("DismissCampTip");yield return AwaitButton("CampStatsTab");
            Click("CampStatsTab");yield return AwaitButton("CampSkillsTab");
            Require(int.Parse(Read("CampStat0"))>0 && !GameObject.Find("CampSkillList"),"The fighter stat panel did not use the displayed ally");
            if(rows.Length>1)
            {
                Click("CampNext");yield return AwaitButton("CampPrevious");
                Require(Read("MercenaryDetail")!="Владелец: "+owner,"Next did not open the other published fighter");
                Click("CampPrevious");yield return AwaitButton("CampSkillsTab");
                Require(Read("MercenaryName")==first && Read("MercenaryDetail")=="Владелец: "+owner,"Previous lost the original fighter");
            }
            Click("Back");yield return AwaitButton("CampDetails0");Click("CampDetails0");yield return AwaitButton("CampStatsTab");
            Click("Back");yield return AwaitButton("CampDetails0");Click("Back");yield return AwaitButton("AllMercenaries");
            if(guildMode=="guild-restore")
            {
                yield return AwaitButton("RecallMercenary1");
                Click("RecallMercenary1"); Click("ConfirmRecall");
                yield return AwaitButton("SendMercenary1");
                Require(ButtonNamed("SendMercenary1"),"After recall the fighter still occupies a slot");
            }
            yield return new WaitForEndOfFrame(); Capture("mercenary-slots-"+guildMode+".png");
        }
    }
}
#endif
