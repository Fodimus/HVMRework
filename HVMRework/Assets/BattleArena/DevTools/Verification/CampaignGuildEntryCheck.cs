#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        static Text EntryText(string name) => FindObjectsByType<Text>(FindObjectsSortMode.None).FirstOrDefault(t=>t.name==name);

        IEnumerator GuildCreateEntryScenario(string description)
        {
            yield return AwaitButton("GuildCreateTab"); Click("GuildCreateTab");
            EnterText("GuildQuery",guildName); EnterText("GuildDescription",description);
            Click("GuildChooseRegion"); Click("GuildLanguage2");
            Require(EntryText("GuildRegionValue").text=="Русский","Guild creation lost its selected language");
            Click("GuildTypeNext"); Click("GuildFamePlus");
            Require(EntryText("GuildTypeValue").text=="По заявке" && EntryText("GuildMinFame").text=="100",
                "Guild creation did not apply the source type and rating steps");
            Click("GuildTypePrev"); Click("GuildFameMinus");
            Click("ChangeBadge"); Click("BadgeBackgroundPrev");
            Require(EntryText("BadgeEmblemEmpty").text=="Нет","Selecting a flag did not clear the symbol");
            Click("Back"); Click("ChangeBadge");
            Click("BadgeBackgroundNext"); Click("BadgeEmblemNext");
            Rect UV(string name) => GameObject.Find(name).GetComponent<RawImage>().uvRect;
            Require(UV("BadgeBackgroundValue")==new Rect(1/8f,2/5f,1/8f,1/5f) &&
                UV("BadgeEmblemValue")==new Rect(1/8f,4/5f,1/8f,1/5f),"Badge choice/cancel selected the wrong source atlas cells");
            yield return new WaitForEndOfFrame(); Capture("guild-badge.png");
            Click("BadgeConfirm"); yield return AwaitButton("Create");
            Require(GameObject.Find("GuildQuery").GetComponent<InputField>().text==guildName &&
                EntryText("GuildRegionValue").text=="Русский","Returning from the badge modal discarded the guild draft");
            yield return new WaitForEndOfFrame(); Capture("guild-creation-form.png");
            Click("Create");
        }

        IEnumerator GuildFindEntryScenario(string description)
        {
            yield return AwaitButton("GuildSearchTab"); Click("GuildSearchTab");
            Click("Search");
            Require(EntryText("Status").text.Contains("название"),"Empty alliance search lacked feedback");
            EnterText("GuildQuery",guildName);
            Click("GuildParameters"); Click("MembersMinPlus");
            Click("GuildChooseRegion"); Click("GuildLanguage2");
            Require(EntryText("FilterRegion").text=="Русский" && EntryText("FilterMinMembers").text=="2","Search options were lost");
            yield return new WaitForEndOfFrame(); Capture("guild-search-filters.png");
            Click("ApplyGuildSearch");
            yield return ArenaWait(()=>EntryText("Empty"),10);
            Require(!ButtonNamed("Join0") && EntryText("Empty"),"A one-member guild passed the two-member filter");
            Click("GuildParameters"); Click("MembersMinMinus"); Click("ApplyGuildSearch");
            yield return AwaitButton("GuildInfo0");
            Require(ButtonNamed("Join0") && EntryText("GuildLanguage0").text=="Русский","Guild search did not return the saved alliance");
            yield return new WaitForEndOfFrame(); Capture("guild-entry-results.png");
            Click("GuildInfo0"); yield return AwaitButton("PublicGuildJoin");
            Require(EntryText("PublicGuildDescription").text==description &&
                FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.text=="Основатель"),
                "Public alliance preview did not load its description and founder");
            yield return new WaitForEndOfFrame(); Capture("guild-public-info.png");
            Click("Back"); yield return AwaitButton("GuildInfo0");
            Require(GameObject.Find("GuildQuery").GetComponent<InputField>().text==guildName,"Back lost the search term");
        }

        IEnumerator GuildOwnerEditScenario(string description)
        {
            yield return PressVisibleWindowButton("GuildEdit");
            Require(EntryText("GuildFixedName").text==guildName && !GameObject.Find("GuildQuery"),
                "Alliance name must stay fixed while the rename price is unavailable");
            EnterText("GuildDescription",description+"!");
            Click("GuildFamePlus"); Click("GuildTypeNext");
            yield return new WaitForEndOfFrame(); Capture("guild-settings-edit.png");
            Click("SaveGuildSettings"); yield return AwaitButton("GuildEdit");
            Require(EntryText("GuildDescription").text==description+"!" && EntryText("MinimumRating").text.Contains("100") &&
                EntryText("AdmissionType").text.Contains("По заявке"),"Saved settings did not reach the real guild roster");
            Click("GuildEdit"); Click("GuildFameMinus"); Click("GuildTypePrev");
            EnterText("GuildDescription",description);
            Click("SaveGuildSettings"); yield return AwaitButton("GuildEdit");
            Require(EntryText("GuildDescription").text==description,"The original alliance description was not restored");
        }
    }
}
#endif
