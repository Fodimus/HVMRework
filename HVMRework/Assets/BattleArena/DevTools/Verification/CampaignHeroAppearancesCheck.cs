#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using BattleArena.Collection;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator HeroAppearancesScenario()
        {
            yield return AwaitButton("Collection");
            var before=Saved();
            var roster=before.heroes.Select(h=>JsonUtility.ToJson(h)).ToArray();
            var catalog=HeroAppearanceCatalog.Load();
            Require(catalog.TryGetHero(1,out var thunder) && thunder.Count==2 && thunder.At(0).IsBase &&
                thunder.At(1).key=="HeroThunder_rare_1","Thunder's default and rare appearance were not paired.");
            Require(catalog.TryGetHero(39,out var alchemist) && alchemist.Count==1,
                "Alchemist was given an undocumented costume.");

            Click("Collection"); yield return AwaitButton("CollectionHero1");
            Click("CollectionHero1"); yield return AwaitButton("HeroAppearanceTab");
            Click("HeroAppearanceTab"); yield return AwaitButton("PreviewHeroLook_HeroThunder_rare_1");
            Click("PreviewHeroLook_HeroThunder_rare_1"); yield return null;
            var rare=GameObject.Find("AppearanceIdleSheet").GetComponent<RawImage>();
            Require(rare.texture && rare.texture.name=="1_rare_1_idle","Thunder preview displayed the wrong rig.");
            var uv=rare.uvRect;
            float deadline=Time.realtimeSinceStartup+2;
            while (rare.uvRect==uv && Time.realtimeSinceStartup<deadline) yield return null;
            Require(rare.uvRect!=uv && GameObject.Find("AppearanceName").GetComponent<Text>().text=="Редкий облик 1",
                "Thunder's recovered rare appearance did not animate.");
            Capture("appearance-thunder-rare.png");
            var cachedPortrait=GameObject.Find("Look1/LookPortrait").GetComponent<RawImage>().texture;
            Click("PreviewHeroLook_HeroThunder"); yield return null;
            Require(ButtonNamed("WearHeroLook") && !GameObject.Find("AppearanceIdleSheet"),"Base alternative is not applicable.");
            Click("CloseHeroAppearances"); yield return null; yield return null;
            Require(!GameObject.Find("HeroAppearances") && !cachedPortrait && ButtonNamed("HeroEquipment"),
                "Closing preview did not release its portrait or restore the hero card.");

            Click("Back"); yield return AwaitButton("CollectionHero666");
            Click("CollectionHero666"); yield return AwaitButton("HeroAppearanceTab");
            Click("HeroAppearanceTab"); yield return AwaitButton("PreviewHeroLook_HeroRichard_epic_4");
            Click("PreviewHeroLook_HeroRichard_epic_4"); yield return null;
            var epic=GameObject.Find("AppearanceIdleSheet").GetComponent<RawImage>();
            Require(epic.texture && epic.texture.name=="HeroRichard_epic_4","Aldo did not preview the fourth epic rig.");
            Capture("appearance-aldo-epic.png");
            Click("CloseHeroAppearances"); yield return null;
            Click("Back"); yield return AwaitButton("CollectionHero634");
            Click("CollectionHero634"); yield return AwaitButton("HeroAppearanceTab");
            Click("HeroAppearanceTab"); yield return AwaitButton("PreviewHeroLook_HeroBard_rare_1");
            Require(catalog.TryGetHero(634,out var bard) && bard.variants.Length==29,"Bard catalogue incomplete.");
            Texture previous=null;
            foreach (var variant in bard.variants)
            {
                Click("PreviewHeroLook_"+variant.key); yield return null; yield return null;
                var motion=GameObject.Find("AppearanceIdleSheet").GetComponent<RawImage>().texture;
                Require(!previous && motion && motion.name==variant.key && motion.width==640 && motion.height==480,
                    "Costume sheet missing or previous sheet still allocated on "+variant.key);
                previous=motion;
            }
            Capture("appearance-bard-wardrobe.png");
            Click("AppearanceSkillsTab"); yield return null; yield return null;
            Require(!previous && ButtonNamed("UnownedSkillsTab"),"Returning through Skills retained a wardrobe texture.");
            foreach (var pair in new[]{(687,"HeroSteampunk_epic_22"),(712,"HeroDarkKnight_epic_11")})
            {
                Click("Back"); yield return AwaitButton("CollectionHero"+pair.Item1);
                Click("CollectionHero"+pair.Item1); yield return AwaitButton("HeroAppearanceTab");
                Click("HeroAppearanceTab"); yield return AwaitButton("PreviewHeroLook_"+pair.Item2);
                Click("PreviewHeroLook_"+pair.Item2); yield return null;
                var portrait=GameObject.Find("AppearancePortrait").GetComponent<RawImage>().texture;
                Require(portrait && portrait.name==pair.Item2 && !GameObject.Find("AppearanceIdleSheet"),
                    "Portrait-only costume was replaced with another model.");
                Click("CloseHeroAppearances"); yield return null;
            }
            Click("Back"); yield return AwaitButton("CollectionHero1");
            var after=Saved();
            Require(roster.SequenceEqual(after.heroes.Select(h=>JsonUtility.ToJson(h))) &&
                before.coins==after.coins && before.gems==after.gems &&
                before.items.Select(i=>JsonUtility.ToJson(i)).SequenceEqual(after.items.Select(i=>JsonUtility.ToJson(i))),
                "Trying on locked appearances changed the roster or wallet.");
        }
    }
}
#endif
