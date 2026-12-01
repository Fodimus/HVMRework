using System;
using System.Linq;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action WorldMapRequested;
        public event Action<int> CityBuildingRequested, WorldChapterRequested;
        public event Action<int,int> ChapterFocusChanged;
        float cityLocation = -1, atlasLocation = -1;

        ScrollRect MapScroll(string name, float contentWidth, float height)
        {
            var root = Area(screen,name,0,76,Width,height);
            var scroll = root.gameObject.AddComponent<ScrollRect>();
            var viewport = Area(root,"Viewport",0,0,Width,height);
            viewport.gameObject.AddComponent<Image>().color = Color.clear;
            viewport.gameObject.AddComponent<RectMask2D>();
            scroll.viewport = viewport;
            scroll.content = Area(viewport,"Content",0,0,contentWidth,height);
            scroll.vertical = false;
            scroll.horizontal = true;
            scroll.movementType = ScrollRect.MovementType.Clamped;
            scroll.scrollSensitivity = 55;
            return scroll;
        }

        static void CenterMap(ScrollRect scroll, float point)
        {
            scroll.StopMovement();
            float max = Mathf.Max(0,scroll.content.rect.width-scroll.viewport.rect.width);
            scroll.content.anchoredPosition = new Vector2(-Mathf.Clamp(point-scroll.viewport.rect.width/2,0,max),0);
        }

        void PanButtons(ScrollRect scroll, string prefix)
        {
            void Move(float sign)
            {
                float width = scroll.viewport.rect.width;
                CenterMap(scroll,-scroll.content.anchoredPosition.x + width * (.5f+.8f*sign));
            }
            ActionButton(screen,prefix+"West","‹",25,737,74,51,()=>Move(-1));
            ActionButton(screen,prefix+"East","›",Width-99,737,74,51,()=>Move(1));
        }

        public void ShowCityMap(string profile, Func<int,string> access, Action loginCalendar)
        {
            var maps = NavigationMaps.Load();
            Open("CityMap");
            const float height = 650;
            float scale = height/maps.Height;
            var scroll = MapScroll("CityPanorama",maps.Width*scale,height);
            Picture(scroll.content,"CityLandscape",0,0,maps.Width*scale,height,Art("City/Panorama"));
            foreach (var b in maps.Buildings)
            {
                string requirement=access(b.Id);
                var building=Picture(scroll.content,"BuildingArt"+b.Id,b.X*scale,b.Y*scale,b.Width*scale,b.Height*scale,
                    Art("City/Building"+b.Id));
                if (!string.IsNullOrEmpty(requirement)) building.color=new Color(.69f,.70f,.74f,1);
                var region=Box(scroll.content,"BuildingArea"+b.Id,b.X*scale,b.Y*scale,b.Width*scale,b.Height*scale,Color.clear);
                ActionOn(region,()=>CityBuildingRequested?.Invoke(b.Id),true);
            }
            foreach (var b in maps.Buildings)
            {
                string gate = access(b.Id);
                float w = b.Id==7 ? 224 : 176;
                string label = gate == null ? b.Name : b.Name+" · "+gate;
                ActionButton(scroll.content,"CityBuilding"+b.Id,label,b.AnchorX*scale-w/2,b.AnchorY*scale-8,w,
                    40,()=>CityBuildingRequested?.Invoke(b.Id),true,b.Id==1);
            }
            var campaign = maps.Buildings.First(b=>b.Id==1);
            CenterMap(scroll,cityLocation>=0 ? cityLocation : campaign.AnchorX*scale);
            scroll.onValueChanged.AddListener(_ => cityLocation = -scroll.content.anchoredPosition.x+Width/2);
            TopBar("Город",profile,false);
            ActionButton(screen,"CitySettings","Настройки",647,18,165,48,()=>SettingsRequested?.Invoke());
            Box(screen,"CityDock",0,726,Width,84,Navy);
            PanButtons(scroll,"City");
            ActionButton(screen,"CityHeroes","Герои",151,737,207,51,()=>CollectionRequested?.Invoke());
            ActionButton(screen,"CityBag","Вещи",382,737,180,51,()=>BagRequested?.Invoke());
            ActionButton(screen,"CityQuests","Задания",586,737,191,51,()=>QuestsRequested?.Invoke());
            ActionButton(screen,"CityActivities","Походы",801,737,190,51,()=>ActivitiesRequested?.Invoke());
            ActionButton(screen,"LoginCalendar","Награда за вход",1015,737,273,51,loginCalendar);
        }

    }
}
