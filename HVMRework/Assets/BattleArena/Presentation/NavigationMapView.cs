using System;
using System.Linq;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class NavigationMapView
    {

        readonly CampaignCanvas core;
        internal NavigationMapView(CampaignCanvas core) => this.core = core;
        public  Action WorldMapRequested;
        public  Action<int> CityBuildingRequested, WorldChapterRequested;
        public  Action<int,int> ChapterFocusChanged;
        internal float cityLocation = -1, atlasLocation = -1;

        internal ScrollRect MapScroll(string name, float contentWidth, float height)
        {
            var root = UiWidgets.Area(core.screen,name,0,76,CampaignCanvas.Width,height);
            var scroll = root.gameObject.AddComponent<ScrollRect>();
            var viewport = UiWidgets.Area(root,"Viewport",0,0,CampaignCanvas.Width,height);
            viewport.gameObject.AddComponent<Image>().color = Color.clear;
            viewport.gameObject.AddComponent<RectMask2D>();
            scroll.viewport = viewport;
            scroll.content = UiWidgets.Area(viewport,"Content",0,0,contentWidth,height);
            scroll.vertical = false;
            scroll.horizontal = true;
            scroll.movementType = ScrollRect.MovementType.Clamped;
            scroll.scrollSensitivity = 55;
            return scroll;
        }

        internal 
        static void CenterMap(ScrollRect scroll, float point)
        {
            scroll.StopMovement();
            float max = Mathf.Max(0,scroll.content.rect.width-scroll.viewport.rect.width);
            scroll.content.anchoredPosition = new Vector2(-Mathf.Clamp(point-scroll.viewport.rect.width/2,0,max),0);
        }

        internal void PanButtons(ScrollRect scroll, string prefix)
        {
            void Move(float sign)
            {
                float width = scroll.viewport.rect.width;
                CenterMap(scroll,-scroll.content.anchoredPosition.x + width * (.5f+.8f*sign));
            }
            core.UiWidgets.ActionButton(core.screen,prefix+"West","‹",25,737,74,51,()=>Move(-1));
            core.UiWidgets.ActionButton(core.screen,prefix+"East","›",CampaignCanvas.Width-99,737,74,51,()=>Move(1));
        }

        public void ShowCityMap(string profile, Func<int,string> access, Action loginCalendar)
        {
            var maps = NavigationMaps.Load();
            core.Open("CityMap");
            const float height = 650;
            float scale = height/maps.Height;
            var scroll = MapScroll("CityPanorama",maps.Width*scale,height);
            UiWidgets.Picture(scroll.content,"CityLandscape",0,0,maps.Width*scale,height,core.Art("City/Panorama"));
            foreach (var b in maps.Buildings)
            {
                string requirement=access(b.Id);
                var building=UiWidgets.Picture(scroll.content,"BuildingArt"+b.Id,b.X*scale,b.Y*scale,b.Width*scale,b.Height*scale,
                    core.Art("City/Building"+b.Id));
                if (!string.IsNullOrEmpty(requirement)) building.color=new Color(.69f,.70f,.74f,1);
                var region=UiWidgets.Box(scroll.content,"BuildingArea"+b.Id,b.X*scale,b.Y*scale,b.Width*scale,b.Height*scale,Color.clear);
                UiWidgets.ActionOn(region,()=>CityBuildingRequested?.Invoke(b.Id),true);
            }
            foreach (var b in maps.Buildings)
            {
                string gate = access(b.Id);
                float w = b.Id==7 ? 224 : 176;
                string label = gate == null ? b.Name : b.Name+" · "+gate;
                core.UiWidgets.ActionButton(scroll.content,"CityBuilding"+b.Id,label,b.AnchorX*scale-w/2,b.AnchorY*scale-8,w,
                    40,()=>CityBuildingRequested?.Invoke(b.Id),true,b.Id==1);
            }
            var campaign = maps.Buildings.First(b=>b.Id==1);
            CenterMap(scroll,cityLocation>=0 ? cityLocation : campaign.AnchorX*scale);
            scroll.onValueChanged.AddListener(_ => cityLocation = -scroll.content.anchoredPosition.x+CampaignCanvas.Width/2);
            core.UiWidgets.TopBar("Город",profile,false);
            core.UiWidgets.ActionButton(core.screen,"CitySettings","Настройки",647,18,165,48,()=>core.AudioSettingsView.SettingsRequested?.Invoke());
            UiWidgets.Box(core.screen,"CityDock",0,726,CampaignCanvas.Width,84,CampaignCanvas.Navy);
            PanButtons(scroll,"City");
            core.UiWidgets.ActionButton(core.screen,"CityHeroes","Герои",151,737,207,51,()=>core.CollectionView.CollectionRequested?.Invoke());
            core.UiWidgets.ActionButton(core.screen,"CityBag","Вещи",382,737,180,51,()=>core.BagSaleView.BagRequested?.Invoke());
            core.UiWidgets.ActionButton(core.screen,"CityQuests","Задания",586,737,191,51,()=>core.CollectionView.QuestsRequested?.Invoke());
            core.UiWidgets.ActionButton(core.screen,"CityActivities","Походы",801,737,190,51,()=>core.CampaignActivities.ActivitiesRequested?.Invoke());
            core.UiWidgets.ActionButton(core.screen,"LoginCalendar","Награда за вход",1015,737,273,51,loginCalendar);
        }

    }
}
