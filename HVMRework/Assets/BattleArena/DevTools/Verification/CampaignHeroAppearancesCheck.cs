#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using BattleArena.Collection;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignHeroAppearancesCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHeroAppearancesCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator HeroAppearancesScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Collection");
            var before=core.Saved();
            var roster=before.heroes.Select(h=>JsonUtility.ToJson(h)).ToArray();
            var catalog=HeroAppearanceCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetHero(1,out var thunder) && thunder.Count==2 && thunder.At(0).IsBase &&
                thunder.At(1).key=="HeroThunder_rare_1","Thunder's default and rare appearance were not paired.");
            CampaignPlayerCheck.Require(catalog.TryGetHero(39,out var alchemist) && alchemist.Count==1,
                "Alchemist was given an undocumented costume.");

            CampaignPlayerCheck.Click("Collection"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero1");
            CampaignPlayerCheck.Click("CollectionHero1"); yield return CampaignPlayerCheck.AwaitButton("HeroAppearanceTab");
            CampaignPlayerCheck.Click("HeroAppearanceTab"); yield return CampaignPlayerCheck.AwaitButton("PreviewHeroLook_HeroThunder_rare_1");
            CampaignPlayerCheck.Click("PreviewHeroLook_HeroThunder_rare_1"); yield return null;
            var rare=GameObject.Find("AppearanceIdleSheet").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(rare.texture && rare.texture.name=="1_rare_1_idle","Thunder preview displayed the wrong rig.");
            var uv=rare.uvRect;
            float deadline=Time.realtimeSinceStartup+2;
            while (rare.uvRect==uv && Time.realtimeSinceStartup<deadline) yield return null;
            CampaignPlayerCheck.Require(rare.uvRect!=uv && GameObject.Find("AppearanceName").GetComponent<Text>().text=="Редкий облик 1",
                "Thunder's recovered rare appearance did not animate.");
            core.Capture("appearance-thunder-rare.png");
            var cachedPortrait=GameObject.Find("Look1/LookPortrait").GetComponent<RawImage>().texture;
            CampaignPlayerCheck.Click("PreviewHeroLook_HeroThunder"); yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("WearHeroLook") && !GameObject.Find("AppearanceIdleSheet"),"Base alternative is not applicable.");
            CampaignPlayerCheck.Click("CloseHeroAppearances"); yield return null; yield return null;
            CampaignPlayerCheck.Require(!GameObject.Find("HeroAppearances") && !cachedPortrait && CampaignPlayerCheck.ButtonNamed("HeroEquipment"),
                "Closing preview did not release its portrait or restore the hero card.");

            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero666");
            CampaignPlayerCheck.Click("CollectionHero666"); yield return CampaignPlayerCheck.AwaitButton("HeroAppearanceTab");
            CampaignPlayerCheck.Click("HeroAppearanceTab"); yield return CampaignPlayerCheck.AwaitButton("PreviewHeroLook_HeroRichard_epic_4");
            CampaignPlayerCheck.Click("PreviewHeroLook_HeroRichard_epic_4"); yield return null;
            var epic=GameObject.Find("AppearanceIdleSheet").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(epic.texture && epic.texture.name=="HeroRichard_epic_4","Aldo did not preview the fourth epic rig.");
            core.Capture("appearance-aldo-epic.png");
            CampaignPlayerCheck.Click("CloseHeroAppearances"); yield return null;
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero634");
            CampaignPlayerCheck.Click("CollectionHero634"); yield return CampaignPlayerCheck.AwaitButton("HeroAppearanceTab");
            CampaignPlayerCheck.Click("HeroAppearanceTab"); yield return CampaignPlayerCheck.AwaitButton("PreviewHeroLook_HeroBard_rare_1");
            CampaignPlayerCheck.Require(catalog.TryGetHero(634,out var bard) && bard.variants.Length==29,"Bard catalogue incomplete.");
            Texture previous=null;
            foreach (var variant in bard.variants)
            {
                CampaignPlayerCheck.Click("PreviewHeroLook_"+variant.key); yield return null; yield return null;
                var motion=GameObject.Find("AppearanceIdleSheet").GetComponent<RawImage>().texture;
                CampaignPlayerCheck.Require(!previous && motion && motion.name==variant.key && motion.width==640 && motion.height==480,
                    "Costume sheet missing or previous sheet still allocated on "+variant.key);
                previous=motion;
            }
            core.Capture("appearance-bard-wardrobe.png");
            CampaignPlayerCheck.Click("AppearanceSkillsTab"); yield return null; yield return null;
            CampaignPlayerCheck.Require(!previous && CampaignPlayerCheck.ButtonNamed("UnownedSkillsTab"),"Returning through Skills retained a wardrobe texture.");
            foreach (var pair in new[]{(687,"HeroSteampunk_epic_22"),(712,"HeroDarkKnight_epic_11")})
            {
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero"+pair.Item1);
                CampaignPlayerCheck.Click("CollectionHero"+pair.Item1); yield return CampaignPlayerCheck.AwaitButton("HeroAppearanceTab");
                CampaignPlayerCheck.Click("HeroAppearanceTab"); yield return CampaignPlayerCheck.AwaitButton("PreviewHeroLook_"+pair.Item2);
                CampaignPlayerCheck.Click("PreviewHeroLook_"+pair.Item2); yield return null;
                var portrait=GameObject.Find("AppearancePortrait").GetComponent<RawImage>().texture;
                CampaignPlayerCheck.Require(portrait && portrait.name==pair.Item2 && !GameObject.Find("AppearanceIdleSheet"),
                    "Portrait-only costume was replaced with another model.");
                CampaignPlayerCheck.Click("CloseHeroAppearances"); yield return null;
            }
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero1");
            var after=core.Saved();
            CampaignPlayerCheck.Require(roster.SequenceEqual(after.heroes.Select(h=>JsonUtility.ToJson(h))) &&
                before.coins==after.coins && before.gems==after.gems &&
                before.items.Select(i=>JsonUtility.ToJson(i)).SequenceEqual(after.items.Select(i=>JsonUtility.ToJson(i))),
                "Trying on locked appearances changed the roster or wallet.");
        }
    }
}
#endif
