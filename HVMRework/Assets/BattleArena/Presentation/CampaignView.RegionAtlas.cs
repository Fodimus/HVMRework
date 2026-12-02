using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class RegionAtlasPart
    {

        readonly CampaignView core;
        internal RegionAtlasPart(CampaignView core) => this.core = core;
        internal         const float AtlasWidth=10396, AtlasHeight=720, AtlasScale=320/AtlasHeight;
        internal RectTransform regionLock;

        internal void DrawCampaignAtlas(RectTransform world,float width,StageCard[] stages,int chapterId,bool list,Action<int> select)
        {
            var groups=stages.ToLookup(s=>s.Chapter);
            var nodes=NavigationMaps.Load().Chapters.OrderBy(c=>c.Order).ThenBy(c=>c.Id).ToArray();
            var revealed=new HashSet<int>(groups.Where(ch=>ch.Any(s=>s.Unlocked)).Select(ch=>ch.Key));
            var root=CampaignView.Area(world,"CampaignAtlas",0,0,width,320);
            var scroll=root.gameObject.AddComponent<ScrollRect>();
            var viewport=CampaignView.Area(root,"Viewport",0,0,width,320);
            viewport.gameObject.AddComponent<Image>().color=Color.clear;
            viewport.gameObject.AddComponent<RectMask2D>();
            var content=CampaignView.Area(viewport,"Content",0,0,AtlasWidth*AtlasScale,320);
            scroll.viewport=viewport; scroll.content=content;
            scroll.vertical=false; scroll.horizontal=true; scroll.movementType=ScrollRect.MovementType.Clamped;
            scroll.scrollSensitivity=40;

            var images=new List<(RawImage Image,string Key)>();
            for(int i=0;i*1024<AtlasWidth;i++)
            {
                float x=i*1024, tileWidth=Mathf.Min(1024,AtlasWidth-x);
                images.Add((CampaignView.Picture(content,"Ocean"+i,x*AtlasScale,0,tileWidth*AtlasScale,320,null),"Atlas"+i));
            }
            foreach(var c in nodes)
            {
                var island=CampaignView.Picture(content,"Island"+c.Id,c.X*AtlasScale,c.Y*AtlasScale,c.Width*AtlasScale,c.Height*AtlasScale,null);
                // Locked islands are already painted into the panorama. Only revealed islands get the full-colour overlay.
                if(revealed.Contains(c.Id)) images.Add((island,"Chapter"+c.Id));
                if(!list || c.Id!=chapterId)
                {
                    var hit=core.FirstEpisodePart.EpisodeClick(content,"WorldIslandHit"+c.Id,c.X*AtlasScale,c.Y*AtlasScale,c.Width*AtlasScale,c.Height*AtlasScale,()=>Activate(c.Id));
                    hit.gameObject.AddComponent<CampaignIslandHit>().Island=c;
                }
            }
            var fog=CampaignView.Picture(content,"CampaignFog",0,0,AtlasWidth*AtlasScale,320,core.Art("Maps/AtlasClouds"));
            fog.gameObject.AddComponent<CampaignAtlasFog>().Initialize(fog,revealed);
            foreach(var c in nodes)
            {
                var entries=groups[c.Id];
                var first=entries.FirstOrDefault();
                if(first==null) continue;
                bool unlocked=revealed.Contains(c.Id);
                string title=c.Id+". "+first.ChapterName;
                float x=(c.X+c.AnchorX)*AtlasScale,y=(c.Y+c.AnchorY)*AtlasScale;
                float plate=Mathf.Clamp(15+title.Length*4.7f,80,142);
                core.FirstEpisodePart.EpisodeArt(content,"IslandNameplate",x-plate/2,y-8,plate,16);
                core.FirstEpisodePart.EpisodeModalText(content,"ChapterName"+c.Id,title,x-plate/2+3,y-8,plate-6,16,9);
                if(!unlocked)
                    CampaignView.Picture(content,"ChapterLock"+c.Id,x-9,y-28,18,20,core.Art("City/ChapterLock"));
                else
                {
                    int stars=entries.GroupBy(s=>s.Difficulty).Count(mode=>mode.All(s=>s.Stars>=3));
                    for(int n=0;n<3;n++)
                        CampaignView.Picture(content,"Region"+c.Id+"Star"+n,x-19+n*13,y+6,13,13,core.Art(n<stars?"Maps/RegionStar":"Maps/RegionEmptyStar"));
                }
                if(!list || c.Id!=chapterId)
                    core.FirstEpisodePart.EpisodeClick(content,(unlocked?"WorldChapter":"LockedWorldChapter")+c.Id,x-plate/2,y-25,plate,43,()=>Activate(c.Id));
            }
            void Activate(int id)
            {
                if(revealed.Contains(id)) select(id);
                else ShowRegionLock(world,width,groups[id].First());
            }
            var center=nodes.First(c=>c.Id==chapterId);
            float focus=(center.X+center.AnchorX)*AtlasScale;
            // Make room for the chapter's stage drawer on the right.
            if(list) NavigationMapView.CenterMap(scroll,focus+132);
            else NavigationMapView.CenterMap(scroll,core.NavigationMapView.atlasLocation>=0 ? core.NavigationMapView.atlasLocation : focus);
            if(list) core.NavigationMapView.atlasLocation=focus;
            void UpdateTiles()
            {
                float left=-content.anchoredPosition.x;
                foreach(var pair in images)
                {
                    var image=pair.Image;
                    var rect=image.rectTransform;
                    bool visible=rect.anchoredPosition.x+rect.rect.width>left-48 && rect.anchoredPosition.x<left+width+48;
                    if(visible && !image.texture) image.texture=GameAssets.Load<Texture2D>("BattleArena/Presentation/Maps/"+pair.Key);
                    image.enabled=visible && image.texture;
                    if(!visible) image.texture=null;
                }
            }
            UpdateTiles();
            scroll.onValueChanged.AddListener(_=>
            {
                if(!list) core.NavigationMapView.atlasLocation=-content.anchoredPosition.x+width/2;
                UpdateTiles();
            });
            if(!list)
            {
                void Pan(float direction) => NavigationMapView.CenterMap(scroll,-content.anchoredPosition.x+width*(.5f+.8f*direction));
                core.GameWindowsPart.WindowButton(world,"WorldWest","‹","Blue",width-52,292,22,22,()=>Pan(-1));
                core.GameWindowsPart.WindowButton(world,"WorldEast","›","Blue",width-28,292,22,22,()=>Pan(1));
            }
        }

        public bool CloseRegionLock()
        {
            if(!regionLock) return false;
            regionLock.gameObject.SetActive(false);
            global::UnityEngine.Object.Destroy(regionLock.gameObject);
            regionLock=null;
            return true;
        }

        internal void ShowRegionLock(RectTransform world,float width,StageCard chapter)
        {
            string cause=chapter.RegionLevelNeeded>0 ? "уровень "+chapter.RegionLevelNeeded : "завершить предыдущую главу";
            ShowMapLock(world,width,"Глава "+chapter.Chapter,"Эта глава еще недоступна.\nТребуется "+cause+".");
        }

        internal void ShowStageLock(RectTransform world,float width,StageCard stage)
        {
            string reason=stage.RegionLevelNeeded>0 ? $"Будет доступно на {stage.RegionLevelNeeded} уровне команды."
                : stage.PrerequisiteDifficulty>0 && stage.PrerequisiteDifficulty!=stage.Difficulty
                    ? "Пройдите предыдущий уровень сложности." : "Пройдите предыдущий эпизод.";
            ShowMapLock(world,width,"Эпизод недоступен",reason);
        }

        internal void ShowMapLock(RectTransform world,float width,string heading,string reason)
        {
            CloseRegionLock();
            regionLock=CampaignView.Area(world,"LockedRegion",0,0,width,320);
            var shade=CampaignView.Box(regionLock,"RegionShade",0,0,width,320,new Color(0,0,0,.67f));
            CampaignView.ActionOn(shade,()=>CloseRegionLock(),true).transition=Selectable.Transition.None;
            var panel=CampaignView.Area(regionLock,"RegionMessage",(width-226)/2,102,226,116);
            CampaignView.Picture(panel,"Frame",0,0,226,116,core.Art("Maps/RegionMessage")).raycastTarget=true;
            core.FirstEpisodePart.EpisodeModalText(panel,"RegionLockTitle",heading,8,2,210,26,15);
            core.FirstEpisodePart.EpisodeModalText(panel,"RegionLockReason",reason,13,33,200,33,11);
            core.GameWindowsPart.WindowButton(panel,"RegionLockOK","OK","Green",69,76,89,28,()=>CloseRegionLock());
        }
    }
}
