using System;
using System.Linq;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class NavigationMapView
    {

        readonly CampaignView core;
        internal NavigationMapView(CampaignView core) => this.core = core;
        public  Action WorldMapRequested;
        public  Action<int> CityBuildingRequested, WorldChapterRequested;
        public  Action<int,int> ChapterFocusChanged;
        internal float cityLocation = -1, atlasLocation = -1;

        internal ScrollRect MapScroll(string name, float contentWidth, float height)
        {
            var root = CampaignView.Area(core.screen,name,0,76,CampaignView.Width,height);
            var scroll = root.gameObject.AddComponent<ScrollRect>();
            var viewport = CampaignView.Area(root,"Viewport",0,0,CampaignView.Width,height);
            viewport.gameObject.AddComponent<Image>().color = Color.clear;
            viewport.gameObject.AddComponent<RectMask2D>();
            scroll.viewport = viewport;
            scroll.content = CampaignView.Area(viewport,"Content",0,0,contentWidth,height);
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
            core.ActionButton(core.screen,prefix+"West","‹",25,737,74,51,()=>Move(-1));
            core.ActionButton(core.screen,prefix+"East","›",CampaignView.Width-99,737,74,51,()=>Move(1));
        }

        public void ShowCityMap(string profile, Func<int,string> access, Action loginCalendar)
        {
            var maps = NavigationMaps.Load();
            core.Open("CityMap");
            const float height = 650;
            float scale = height/maps.Height;
            var scroll = MapScroll("CityPanorama",maps.Width*scale,height);
            CampaignView.Picture(scroll.content,"CityLandscape",0,0,maps.Width*scale,height,core.Art("City/Panorama"));
            foreach (var b in maps.Buildings)
            {
                string requirement=access(b.Id);
                var building=CampaignView.Picture(scroll.content,"BuildingArt"+b.Id,b.X*scale,b.Y*scale,b.Width*scale,b.Height*scale,
                    core.Art("City/Building"+b.Id));
                if (!string.IsNullOrEmpty(requirement)) building.color=new Color(.69f,.70f,.74f,1);
                var region=CampaignView.Box(scroll.content,"BuildingArea"+b.Id,b.X*scale,b.Y*scale,b.Width*scale,b.Height*scale,Color.clear);
                CampaignView.ActionOn(region,()=>CityBuildingRequested?.Invoke(b.Id),true);
            }
            foreach (var b in maps.Buildings)
            {
                string gate = access(b.Id);
                float w = b.Id==7 ? 224 : 176;
                string label = gate == null ? b.Name : b.Name+" · "+gate;
                core.ActionButton(scroll.content,"CityBuilding"+b.Id,label,b.AnchorX*scale-w/2,b.AnchorY*scale-8,w,
                    40,()=>CityBuildingRequested?.Invoke(b.Id),true,b.Id==1);
            }
            var campaign = maps.Buildings.First(b=>b.Id==1);
            CenterMap(scroll,cityLocation>=0 ? cityLocation : campaign.AnchorX*scale);
            scroll.onValueChanged.AddListener(_ => cityLocation = -scroll.content.anchoredPosition.x+CampaignView.Width/2);
            core.TopBar("Город",profile,false);
            core.ActionButton(core.screen,"CitySettings","Настройки",647,18,165,48,()=>core.AudioSettingsView.SettingsRequested?.Invoke());
            CampaignView.Box(core.screen,"CityDock",0,726,CampaignView.Width,84,CampaignView.Navy);
            PanButtons(scroll,"City");
            core.ActionButton(core.screen,"CityHeroes","Герои",151,737,207,51,()=>core.CollectionView.CollectionRequested?.Invoke());
            core.ActionButton(core.screen,"CityBag","Вещи",382,737,180,51,()=>core.BagSaleView.BagRequested?.Invoke());
            core.ActionButton(core.screen,"CityQuests","Задания",586,737,191,51,()=>core.CollectionView.QuestsRequested?.Invoke());
            core.ActionButton(core.screen,"CityActivities","Походы",801,737,190,51,()=>core.CampaignActivities.ActivitiesRequested?.Invoke());
            core.ActionButton(core.screen,"LoginCalendar","Награда за вход",1015,737,273,51,loginCalendar);
        }

    }
}
