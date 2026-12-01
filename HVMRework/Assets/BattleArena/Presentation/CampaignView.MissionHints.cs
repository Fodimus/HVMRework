using System.Collections;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        RectTransform missionHint;

        public bool CloseMissionHint() => DismissEpisodeOverlay(ref missionHint);

        void MissionLootButton(RectTransform parent,RectTransform surface,EpisodeTrophy loot,int index,
            string buttonName,float x,float y,float size,bool interactive)
        {
            RectTransform anchor;
            if(size==38)
            {
                anchor=Area(parent,"MapTrophy",x,y,38,33);
                var mask=EpisodeArt(anchor,"StageSmallItemMask",1,1,36,30);
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                Picture(mask.rectTransform,"RewardIcon",0,0,36,30,loot.Image,true);
                EpisodeArt(anchor,"StageSmallItemFrame",1,1,36,31);
                if(loot.Scroll) EpisodeArt(anchor,"ScrollType",2,1,12,12);
            }
            else anchor=EpisodeLootArt(parent,loot,index,x,y,size);
            EpisodeClick(parent,buttonName,x,y,size,anchor.rect.height,
                ()=>ShowMissionHint(surface,anchor,loot.Name,loot),interactive);
        }

        void DrawStageBoss(RectTransform parent,RectTransform surface,StageCard stage,float y,bool guided)
        {
            var boss=stage.StoryBoss;
            var marker=Area(parent,"StageBoss"+stage.Id,139,y+10,60,50);
            EpisodeArt(marker,"StageBossFrame",12,0,35,35);
            var mask=EpisodeArt(marker,"StageBossMask",14,2,31,31);
            mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
            Picture(mask.rectTransform,"BossPortrait",0,0,31,31,boss.Image,true);
            EpisodeArt(marker,"StageBossLabel",5,30,49,14);
            EpisodeModalText(marker,"BossLabel","Босс",7,31,45,12,10);
            if(stage.Stars>0) EpisodeArt(marker,"Chosen",7,18,18,15);
            EpisodeClick(marker,"InspectStageBoss"+stage.Id,5,0,49,44,
                ()=>ShowMissionHint(surface,marker,boss.Name,null),!guided);
        }

        void ShowMissionHint(RectTransform surface,RectTransform anchor,string title,EpisodeTrophy loot)
        {
            CloseMissionHint();
            if(episodeTooltip) DismissEpisodeOverlay(ref episodeTooltip);
            missionHint=Area(surface,"MissionHint",0,0,surface.rect.width,surface.rect.height);
            const float width=173,height=74;
            Vector2 center=surface.InverseTransformPoint(anchor.TransformPoint(anchor.rect.center));
            float anchorHeight=anchor.rect.height*anchor.lossyScale.y/surface.lossyScale.y;
            bool below=-center.y<surface.rect.height/2;
            string side=center.x<width/2+8 ? "left" : center.x>surface.rect.width-width/2-8 ? "right" : "center";
            float tipX=side=="left" ? 20 : side=="right" ? width-20 : width/2;
            float x=Mathf.Clamp(center.x-tipX,0,surface.rect.width-width);
            float y=Mathf.Clamp(-center.y+(below ? anchorHeight/2 : -anchorHeight/2-height),0,surface.rect.height-height);
            var panel=Area(missionHint,loot==null?"EnemyDetails":"LootDetails",x,y,width,height);
            EpisodeArt(panel,"StageHint_"+(below?"up_":"down_")+side,0,0,width,height);
            float top=below?11:3;
            if(loot==null)
                EpisodeModalText(panel,"EnemyName",title,12,top,149,59,14);
            else
            {
                var data=loot.Preview;
                bool hasDescription=!string.IsNullOrEmpty(data?.Description);
                int level=data?.RequiredLevel??0;
                bool stock=data?.ShowStock??true;
                float lines=1+(level>0?1:0)+(stock?1:0)+(hasDescription?2:0);
                float line=Mathf.Min(16,55/lines), row=top+(59-lines*line)/2;
                EpisodeModalText(panel,"ItemName",title,7,row,159,line,12);
                row+=line;
                if(level>0)
                {
                    EpisodeModalText(panel,"ItemLevel","Требуемый уровень: "+level,6,row,161,line,11);
                    row+=line;
                }
                if(stock)
                {
                    string target=data!=null && data.TargetCount>0 ? "/"+data.TargetCount : "";
                    EpisodeModalText(panel,"Owned","В наличии: "+loot.Owned+target,6,row,161,line,11);
                    row+=line;
                }
                if(hasDescription) EpisodeModalText(panel,"ItemDescription",data.Description,6,row,161,2*line,11);
            }
            EpisodeClick(panel,"DismissTooltip",0,0,width,height,()=>CloseMissionHint());
            // Keep the screen position of the arrow tip fixed while the balloon opens.
            panel.pivot=new Vector2((center.x-x)/width,below?1:0);
            panel.anchoredPosition=new Vector2(center.x,below ? -y : -y-height);
            StartCoroutine(AnimateMissionHint(panel));
        }

        IEnumerator AnimateMissionHint(RectTransform panel)
        {
            float elapsed=0;
            while(panel && panel.gameObject.activeInHierarchy && elapsed<.3f)
            {
                float t=elapsed/.3f;
                panel.localScale=Vector3.one*(1-Mathf.Pow(1-t,3)*Mathf.Cos(Mathf.PI*2*t));
                yield return null;
                elapsed+=Time.unscaledDeltaTime;
            }
            if(panel) panel.localScale=Vector3.one;
            while(panel && panel.gameObject.activeInHierarchy)
            {
                var pointer=Pointer.current;
                if(pointer!=null && pointer.press.wasPressedThisFrame &&
                    !RectTransformUtility.RectangleContainsScreenPoint(panel,pointer.position.ReadValue()))
                {
                    CloseMissionHint();
                    yield break;
                }
                yield return null;
            }
        }
    }
}
