using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class CollectionHeroTabs
    {

        readonly CampaignView core;
        internal CollectionHeroTabs(CampaignView core) => this.core = core;
        internal RectTransform runeSummary;

        internal void ResetOwnedHeroTabs()
        {
            core.CollectionView.tabHero=0;
            core.CollectionView.ownedHeroTab=OwnedHeroTab.Skills;
            core.CollectionOverviewView.heroInfoScrollPosition=1;
        }

        public bool CloseHeroRuneSummary()
        {
            if(!runeSummary) return false;
            runeSummary.gameObject.SetActive(false);
            global::UnityEngine.Object.Destroy(runeSummary.gameObject);
            runeSummary=null;
            return true;
        }

        internal 
        static string HeroTabButton(OwnedHeroTab tab) => tab switch
        {
            OwnedHeroTab.Skills=>"HeroSkillsTabButton",
            OwnedHeroTab.Wardrobe=>"HeroAppearanceTab",
            OwnedHeroTab.Info=>"HeroInfoTabButton",
            _=>"HeroRunesTabButton"
        };

        internal void DrawOwnedHeroTabBar(RectTransform parent,CollectionDetail detail,OwnedHeroTab selected,
            Action<OwnedHeroTab> switchTab)
        {
            float x=289;
            void Tab(OwnedHeroTab tab,string icon)
            {
                bool current=selected==tab;
                var face=core.GameWindowsPart.WindowArt(parent,current?"HeroTabSelected":"HeroTabNormal",x,5,40,27);
                face.name=HeroTabButton(tab)+"Face";
                core.GameWindowsPart.WindowArt(parent,icon,x+9,tab==OwnedHeroTab.Runes?8:10,22,20);
                if(!current)
                {
                    string name=selected==OwnedHeroTab.Wardrobe ? tab switch
                    {
                        OwnedHeroTab.Skills=>"AppearanceSkillsTab",
                        OwnedHeroTab.Info=>"AppearanceInfoTab",
                        _=>"AppearanceRunesTab"
                    } : HeroTabButton(tab);
                    core.FirstEpisodePart.EpisodeClick(parent,name,x,5,40,27,()=>switchTab(tab),face:face);
                }
                x+=38;
            }
            Tab(OwnedHeroTab.Skills,"HeroSkillsTab");
            if(detail.ShowWardrobe) Tab(OwnedHeroTab.Wardrobe,"HeroSkinTab");
            Tab(OwnedHeroTab.Info,"HeroInfoTab");
            if(detail.HasRuneTree) Tab(OwnedHeroTab.Runes,"HeroRunesTab");
        }

        internal void DrawOwnedHeroRunes(RectTransform parent,CollectionDetail detail)
        {
            var tree=CampaignView.Area(parent,"HeroRuneTree",289,35,180,265);
            // Group geometry is shared with the unrecruited preview. The exported
            // trees identify each hero's family, but omit its per-socket rank/type rows.
            core.GameWindowsPart.WindowArt(tree,"HeroUnownedRuneTree",0,0,180,265);
            var info=core.GameWindowsPart.WindowArt(tree,"HeroRuneInfo",151,5,27,20);
            core.FirstEpisodePart.EpisodeModalText(tree,"RuneInfoMark","i",157,5,13,16,13);
            void Open()
            {
                if(CloseHeroRuneSummary()) return;
                runeSummary=CampaignView.Area(parent,"HeroRuneSummary",0,0,480,310);
                core.FirstEpisodePart.EpisodeClick(runeSummary,"CloseHeroRuneSummary",0,0,480,310,()=>CloseHeroRuneSummary());
                var box=CampaignView.Area(runeSummary,"Panel",197,57,260,68);
                core.GameWindowsPart.WindowArt(box,"HeroPlate",0,0,260,68);
                core.FirstEpisodePart.EpisodeModalText(box,"RuneBonuses", "На герое нет рун",8,4,244,22,12);
                core.GameWindowsPart.WindowButton(box,"HeroRuneInventory","Руны в рюкзаке","Blue",57,30,146,27,detail.OpenRuneBag);
            }
            core.FirstEpisodePart.EpisodeClick(tree,"HeroRuneInformation",151,5,27,20,Open,face:info);
        }
    }

    internal enum OwnedHeroTab { Skills, Wardrobe, Info, Runes }
}
