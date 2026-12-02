using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Collection;
using UnityEngine;
using UnityEngine.UI;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class HeroAppearancesPart
    {

        readonly CampaignView core;
        internal HeroAppearancesPart(CampaignView core) => this.core = core;
        internal RectTransform appearancePage;
        internal Action restoreHeroPage;

        public bool CloseHeroAppearances()
        {
            if (!appearancePage) { restoreHeroPage=null; return false; }
            restoreHeroPage();
            return true;
        }

        internal void OpenHeroAppearances(CollectionDetail detail)
        {
            var catalog=HeroAppearanceCatalog.Load();
            if (!catalog.TryGetHero(detail.Id,out var set)) return;
            var window=core.screen.Find("Window") as RectTransform;
            if (!window || appearancePage) return;
            const float width=480,height=310;
            // Keep the actual card frame, name and power visible. The previous tab remains
            // alive so returning preserves its scroll, selection and running animations.
            var hidden=new List<(Transform child,int order)>();
            for (int i=1;i<window.childCount;i++)
            {
                var child=window.GetChild(i);
                if (child.name is "Name" or "Power" or "PowerPercent" or "HeroPower" || child.name.StartsWith("Tag_",StringComparison.Ordinal))
                    continue;
                hidden.Add((child,i));
            }
            var previous=CampaignView.Area(window,"PreviousHeroTab",0,0,width,height);
            var group=previous.gameObject.AddComponent<CanvasGroup>();
            group.alpha=0;
            group.interactable=group.blocksRaycasts=false;
            foreach (var saved in hidden) saved.child.SetParent(previous,false);
            var panel=appearancePage=CampaignView.Area(window,"HeroAppearances",0,0,width,height);
            CampaignView.Box(panel,"TabInput",0,0,width,height,Color.clear).raycastTarget=true;
            void Close()
            {
                if (!panel || appearancePage!=panel) return;
                foreach (var saved in hidden)
                {
                    if (!saved.child) continue;
                    saved.child.SetParent(window,false);
                    saved.child.SetSiblingIndex(saved.order);
                }
                appearancePage=null;
                restoreHeroPage=null;
                panel.gameObject.SetActive(false);
                global::UnityEngine.Object.Destroy(panel.gameObject);
                global::UnityEngine.Object.Destroy(previous.gameObject);
            }
            restoreHeroPage=Close;
            void ReturnTo(string id)
            {
                var button=previous.GetComponentsInChildren<Button>(true).FirstOrDefault(b=>b.name==id);
                Close();
                if (button && button.IsInteractable()) button.onClick.Invoke();
            }
            void Tab(float x,string id,string icon,Action action,bool active=false)
            {
                var face=core.GameWindowsPart.WindowArt(panel,active?"TabActive":"Tab",x,5,39,27);
                core.GameWindowsPart.WindowArt(panel,icon,x+8,9,22,20);
                if(action!=null) core.FirstEpisodePart.EpisodeClick(panel,id,x,5,39,27,action,face:face);
            }
            if(detail.Owned)
                core.CollectionHeroTabs.DrawOwnedHeroTabBar(panel,detail,OwnedHeroTab.Wardrobe,target=>ReturnTo(CollectionHeroTabs.HeroTabButton(target)));
            else
            {
                Tab(286,"AppearanceSkillsTab","HeroSkillsTab",()=>ReturnTo("UnownedSkillsTab"));
                Tab(366,"","HeroSkinTab",null,true);
                Tab(326,"AppearanceInfoTab","HeroInfoTab",()=>ReturnTo("UnownedInfoTab"));
                if(previous.GetComponentsInChildren<Button>().Any(b=>b.name=="UnownedRunesTab"))
                    Tab(406,"AppearanceRunesTab","HeroRunesTab",()=>ReturnTo("UnownedRunesTab"));
            }
            var closeFace=core.FirstEpisodePart.EpisodeArt(panel,"CloseButton",width-29,4,25,26);
            core.FirstEpisodePart.EpisodeArt(panel,"Cross",width-24,8,15,16);
            core.FirstEpisodePart.EpisodeClick(panel,"CloseHeroAppearances",width-29,4,25,26,Close,face:closeFace);

            core.HeroEquipmentPart.DrawHeroStage(panel,detail.Id,6,30);
            core.FirstEpisodePart.EpisodeModalText(panel,"AppearanceHeading","Облики",291,35,177,22,13,TextAnchor.MiddleLeft);
            var assets=panel.gameObject.AddComponent<HeroAppearancePreviewAssets>();
            assets.Open(set);
            assets.Dismiss=Close;
            // The equipped portrait on the parent may itself be a costume; the base
            // thumbnail and base preview must always identify the default model.
            var basePortrait=catalog.LoadEquippedPortrait(detail.Id,set.baseKey);
            string worn=string.IsNullOrEmpty(detail.ActiveLook)?set.baseKey:detail.ActiveLook;
            var list=core.Scroll(panel,"AppearanceList",290,64,180,229,set.Count*83);
            var selectedFrames=new RawImage[set.Count];
            RectTransform preview=null;
            int selected=-1;
            void Show(int index)
            {
                if (index==selected) return;
                if (selected>=0) selectedFrames[selected].enabled=false;
                selected=index;
                selectedFrames[selected].enabled=true;
                if (preview)
                {
                    preview.gameObject.SetActive(false);
                    global::UnityEngine.Object.Destroy(preview.gameObject);
                }
                assets.ReleaseMotion();
                var look=set.At(index);
                preview=CampaignView.Area(panel,"AppearancePreview",6,30,274,269);
                if (look.IsBase)
                {
                    var figure=core.BattleFigureAnimation.Figure(preview,detail.Id,0,false,137,147,96,0);
                    if (figure!=null) core.BattleFigureAnimation.windowFigures.Add(figure);
                    else CampaignView.Picture(preview,"AppearancePortrait",86,16,102,131,basePortrait);
                }
                else if (catalog.TryGetMotion(look.key,out var clip))
                {
                    float side=96*clip.sideToHeight;
                    var image=CampaignView.Picture(preview,"AppearanceIdleSheet",137-side*clip.footX,147-side*clip.footY,side,side,
                        assets.Motion(clip));
                    AnimateAppearance(image,clip, cancel: core.destroyCancellationToken).Forget();
                }
                else
                    CampaignView.Picture(preview,"AppearancePortrait",81,17,112,143,assets.Portrait(look,basePortrait));
                core.FirstEpisodePart.EpisodeModalText(preview,"AppearanceName",look.DisplayName,2,215,270,24,14);
                bool active=detail.Owned && worn==look.key;
                if (!active && detail.CanWearLook?.Invoke(look.key)==true && detail.WearLook!=null)
                    core.GameWindowsPart.WindowButton(preview,"WearHeroLook","Применить","Green",82,238,110,25,()=>
                    {
                        Close();
                        detail.WearLook(look.key);
                    });
                else core.FirstEpisodePart.EpisodeModalText(preview,"AppearanceState",active?"Текущий облик":"Предпросмотр",2,239,270,21,11,color:CampaignView.Muted);
            }
            for (int i=0;i<set.Count;i++)
            {
                int index=i;
                var look=set.At(i);
                var row=CampaignView.Area(list.content,"Look"+i,0,83*i,178,80);
                core.GameWindowsPart.WindowArt(row,"HeroPlate",0,0,178,80);
                selectedFrames[i]=core.GameWindowsPart.WindowArt(row,"AppearanceSelection",0,0,178,80);
                selectedFrames[i].enabled=false;
                CampaignView.Picture(row,"LookPortrait",3,3,50,50,assets.Portrait(look,basePortrait),true);
                core.FirstEpisodePart.EpisodeArt(row,"HeroFrame",2,2,52,52);
                core.FirstEpisodePart.EpisodeModalText(row,"Name",look.DisplayName,55,3,103,34,10,TextAnchor.MiddleLeft);
                if (worn==look.key && detail.Owned)
                {
                    core.GameWindowsPart.WindowArt(row,"RuneCheck",155,4,18,15);
                    core.FirstEpisodePart.EpisodeModalText(row,"Active","Используется",9,55,152,18,10);
                }
                else core.FirstEpisodePart.EpisodeModalText(row,"Preview","Примерить",9,55,152,18,10);
                core.FirstEpisodePart.EpisodeClick(row,"PreviewHeroLook_"+look.key,0,0,178,80,()=>Show(index));
            }
            int initial=detail.Owned?Array.FindIndex(set.variants,v=>v.key==worn)+1:0;
            Show(initial);
        }

        internal 
        static async UniTask AnimateAppearance(RawImage picture,HeroAppearanceMotion clip, CancellationToken cancel)
        {
            float start=Time.unscaledTime;
            while (picture && picture.isActiveAndEnabled)
            {
                int frame=Mathf.Min(clip.frames-1,(int)(Mathf.Repeat(Time.unscaledTime-start,clip.duration)*clip.frames/clip.duration));
                float w=1f/clip.columns,h=1f/clip.rows;
                float px=1f/picture.texture.width,py=1f/picture.texture.height;
                picture.uvRect=new Rect(frame%clip.columns*w+px*.5f,1-(frame/clip.columns+1)*h+py*.5f,w-px,h-py);
                await Frames.Next(cancel);
            }
        }
    }
}
