using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        enum OwnedHeroTab { Skills, Wardrobe, Info, Runes }
        RectTransform runeSummary;

        void ResetOwnedHeroTabs()
        {
            tabHero=0;
            ownedHeroTab=OwnedHeroTab.Skills;
            heroInfoScrollPosition=1;
        }

        public bool CloseHeroRuneSummary()
        {
            if(!runeSummary) return false;
            runeSummary.gameObject.SetActive(false);
            Destroy(runeSummary.gameObject);
            runeSummary=null;
            return true;
        }

        static string HeroTabButton(OwnedHeroTab tab) => tab switch
        {
            OwnedHeroTab.Skills=>"HeroSkillsTabButton",
            OwnedHeroTab.Wardrobe=>"HeroAppearanceTab",
            OwnedHeroTab.Info=>"HeroInfoTabButton",
            _=>"HeroRunesTabButton"
        };

        void DrawOwnedHeroTabBar(RectTransform parent,CollectionDetail detail,OwnedHeroTab selected,
            Action<OwnedHeroTab> switchTab)
        {
            float x=289;
            void Tab(OwnedHeroTab tab,string icon)
            {
                bool current=selected==tab;
                var face=WindowArt(parent,current?"HeroTabSelected":"HeroTabNormal",x,5,40,27);
                face.name=HeroTabButton(tab)+"Face";
                WindowArt(parent,icon,x+9,tab==OwnedHeroTab.Runes?8:10,22,20);
                if(!current)
                {
                    string name=selected==OwnedHeroTab.Wardrobe ? tab switch
                    {
                        OwnedHeroTab.Skills=>"AppearanceSkillsTab",
                        OwnedHeroTab.Info=>"AppearanceInfoTab",
                        _=>"AppearanceRunesTab"
                    } : HeroTabButton(tab);
                    EpisodeClick(parent,name,x,5,40,27,()=>switchTab(tab),face:face);
                }
                x+=38;
            }
            Tab(OwnedHeroTab.Skills,"HeroSkillsTab");
            if(detail.ShowWardrobe) Tab(OwnedHeroTab.Wardrobe,"HeroSkinTab");
            Tab(OwnedHeroTab.Info,"HeroInfoTab");
            if(detail.HasRuneTree) Tab(OwnedHeroTab.Runes,"HeroRunesTab");
        }

        void DrawOwnedHeroRunes(RectTransform parent,CollectionDetail detail)
        {
            var tree=Area(parent,"HeroRuneTree",289,35,180,265);
            // Group geometry is shared with the unrecruited preview. The exported
            // trees identify each hero's family, but omit its per-socket rank/type rows.
            WindowArt(tree,"HeroUnownedRuneTree",0,0,180,265);
            var info=WindowArt(tree,"HeroRuneInfo",151,5,27,20);
            EpisodeModalText(tree,"RuneInfoMark","i",157,5,13,16,13);
            void Open()
            {
                if(CloseHeroRuneSummary()) return;
                runeSummary=Area(parent,"HeroRuneSummary",0,0,480,310);
                EpisodeClick(runeSummary,"CloseHeroRuneSummary",0,0,480,310,()=>CloseHeroRuneSummary());
                var box=Area(runeSummary,"Panel",197,57,260,68);
                WindowArt(box,"HeroPlate",0,0,260,68);
                EpisodeModalText(box,"RuneBonuses", "На герое нет рун",8,4,244,22,12);
                WindowButton(box,"HeroRuneInventory","Руны в рюкзаке","Blue",57,30,146,27,detail.OpenRuneBag);
            }
            EpisodeClick(tree,"HeroRuneInformation",151,5,27,20,Open,face:info);
        }
    }
}
