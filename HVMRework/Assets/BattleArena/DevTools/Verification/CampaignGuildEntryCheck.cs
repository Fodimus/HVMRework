#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignGuildEntryCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignGuildEntryCheck(CampaignPlayerCheck core) => this.core = core;
        internal         static Text EntryText(string name) => global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).FirstOrDefault(t=>t.name==name);

        internal IEnumerator GuildCreateEntryScenario(string description)
        {
            yield return CampaignPlayerCheck.AwaitButton("GuildCreateTab"); CampaignPlayerCheck.Click("GuildCreateTab");
            CampaignPlayerCheck.EnterText("GuildQuery",core.guildName); CampaignPlayerCheck.EnterText("GuildDescription",description);
            CampaignPlayerCheck.Click("GuildChooseRegion"); CampaignPlayerCheck.Click("GuildLanguage2");
            CampaignPlayerCheck.Require(EntryText("GuildRegionValue").text=="Русский","Guild creation lost its selected language");
            CampaignPlayerCheck.Click("GuildTypeNext"); CampaignPlayerCheck.Click("GuildFamePlus");
            CampaignPlayerCheck.Require(EntryText("GuildTypeValue").text=="По заявке" && EntryText("GuildMinFame").text=="100",
                "Guild creation did not apply the source type and rating steps");
            CampaignPlayerCheck.Click("GuildTypePrev"); CampaignPlayerCheck.Click("GuildFameMinus");
            CampaignPlayerCheck.Click("ChangeBadge"); CampaignPlayerCheck.Click("BadgeBackgroundPrev");
            CampaignPlayerCheck.Require(EntryText("BadgeEmblemEmpty").text=="Нет","Selecting a flag did not clear the symbol");
            CampaignPlayerCheck.Click("Back"); CampaignPlayerCheck.Click("ChangeBadge");
            CampaignPlayerCheck.Click("BadgeBackgroundNext"); CampaignPlayerCheck.Click("BadgeEmblemNext");
            Rect UV(string name) => GameObject.Find(name).GetComponent<RawImage>().uvRect;
            CampaignPlayerCheck.Require(UV("BadgeBackgroundValue")==new Rect(1/8f,2/5f,1/8f,1/5f) &&
                UV("BadgeEmblemValue")==new Rect(1/8f,4/5f,1/8f,1/5f),"Badge choice/cancel selected the wrong source atlas cells");
            yield return new WaitForEndOfFrame(); core.Capture("guild-badge.png");
            CampaignPlayerCheck.Click("BadgeConfirm"); yield return CampaignPlayerCheck.AwaitButton("Create");
            CampaignPlayerCheck.Require(GameObject.Find("GuildQuery").GetComponent<InputField>().text==core.guildName &&
                EntryText("GuildRegionValue").text=="Русский","Returning from the badge modal discarded the guild draft");
            yield return new WaitForEndOfFrame(); core.Capture("guild-creation-form.png");
            CampaignPlayerCheck.Click("Create");
        }

        internal IEnumerator GuildFindEntryScenario(string description)
        {
            yield return CampaignPlayerCheck.AwaitButton("GuildSearchTab"); CampaignPlayerCheck.Click("GuildSearchTab");
            CampaignPlayerCheck.Click("Search");
            CampaignPlayerCheck.Require(EntryText("Status").text.Contains("название"),"Empty alliance search lacked feedback");
            CampaignPlayerCheck.EnterText("GuildQuery",core.guildName);
            CampaignPlayerCheck.Click("GuildParameters"); CampaignPlayerCheck.Click("MembersMinPlus");
            CampaignPlayerCheck.Click("GuildChooseRegion"); CampaignPlayerCheck.Click("GuildLanguage2");
            CampaignPlayerCheck.Require(EntryText("FilterRegion").text=="Русский" && EntryText("FilterMinMembers").text=="2","Search options were lost");
            yield return new WaitForEndOfFrame(); core.Capture("guild-search-filters.png");
            CampaignPlayerCheck.Click("ApplyGuildSearch");
            yield return CampaignArenaCheck.ArenaWait(()=>EntryText("Empty"),10);
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("Join0") && EntryText("Empty"),"A one-member guild passed the two-member filter");
            CampaignPlayerCheck.Click("GuildParameters"); CampaignPlayerCheck.Click("MembersMinMinus"); CampaignPlayerCheck.Click("ApplyGuildSearch");
            yield return CampaignPlayerCheck.AwaitButton("GuildInfo0");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Join0") && EntryText("GuildLanguage0").text=="Русский","Guild search did not return the saved alliance");
            yield return new WaitForEndOfFrame(); core.Capture("guild-entry-results.png");
            CampaignPlayerCheck.Click("GuildInfo0"); yield return CampaignPlayerCheck.AwaitButton("PublicGuildJoin");
            CampaignPlayerCheck.Require(EntryText("PublicGuildDescription").text==description &&
                global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.text=="Основатель"),
                "Public alliance preview did not load its description and founder");
            yield return new WaitForEndOfFrame(); core.Capture("guild-public-info.png");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("GuildInfo0");
            CampaignPlayerCheck.Require(GameObject.Find("GuildQuery").GetComponent<InputField>().text==core.guildName,"Back lost the search term");
        }

        internal IEnumerator GuildOwnerEditScenario(string description)
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEdit");
            CampaignPlayerCheck.Require(EntryText("GuildFixedName").text==core.guildName && !GameObject.Find("GuildQuery"),
                "Alliance name must stay fixed while the rename price is unavailable");
            CampaignPlayerCheck.EnterText("GuildDescription",description+"!");
            CampaignPlayerCheck.Click("GuildFamePlus"); CampaignPlayerCheck.Click("GuildTypeNext");
            yield return new WaitForEndOfFrame(); core.Capture("guild-settings-edit.png");
            CampaignPlayerCheck.Click("SaveGuildSettings"); yield return CampaignPlayerCheck.AwaitButton("GuildEdit");
            CampaignPlayerCheck.Require(EntryText("GuildDescription").text==description+"!" && EntryText("MinimumRating").text.Contains("100") &&
                EntryText("AdmissionType").text.Contains("По заявке"),"Saved settings did not reach the real guild roster");
            CampaignPlayerCheck.Click("GuildEdit"); CampaignPlayerCheck.Click("GuildFameMinus"); CampaignPlayerCheck.Click("GuildTypePrev");
            CampaignPlayerCheck.EnterText("GuildDescription",description);
            CampaignPlayerCheck.Click("SaveGuildSettings"); yield return CampaignPlayerCheck.AwaitButton("GuildEdit");
            CampaignPlayerCheck.Require(EntryText("GuildDescription").text==description,"The original alliance description was not restored");
        }
    }
}
#endif
