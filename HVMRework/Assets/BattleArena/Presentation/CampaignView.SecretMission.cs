using System;
using System.Collections;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        RectTransform missionLayer,missionInfo;
        ScrollRect missionTrack;
        float? returnMissionPosition;
        Action missionClose;

        public void ShowBookChestLoot(string profile,int chestId,long gems,RaidLootRow[] rewards,Action close)
        {
            ShowChestLoot(profile,chestId,gems,rewards,close,"BookChestLoot","Секретная миссия","BookChestDone","К книге");
            missionClose=close;
        }

        public void CloseSecretMission()
        {
            if(missionLayer) Drop(missionLayer);
            missionLayer=null;
            missionInfo=null;
            missionTrack=null;
            missionClose=null;
        }

        public void BackFromSecretMission()
        {
            if(missionInfo)
            {
                Drop(missionInfo);
                missionInfo=null;
                return;
            }
            missionClose?.Invoke();
        }

        RawImage MissionArt(RectTransform parent,string resource,float x,float y,float w,float h)
            => Picture(parent,resource,x,y,w,h,Art("SecretMission/"+resource));

        public void ShowSecretMission(int stars,Func<int,bool> isClaimed,Action close,Action<int> read,Action<int> claimReward)
        {
            EnsureCanvas();
            CloseSecretMission();
            missionLayer=Area(canvasRect,"SecretMission",0,0,1,1);
            Stretch(missionLayer);
            var shade=Box(missionLayer,"MissionBackdrop",0,0,1,1,new Color(0,0,0,.73f));
            Stretch(shade.rectTransform); shade.raycastTarget=true;
            var root=Area(missionLayer,"MissionLayout",0,0,1,1);
            var center=Area(root,"MissionCenter",0,0,440,320);
            var dismiss=Area(root,"MissionDismiss",0,0,25,26);
            StartCoroutine(FitMissionWindow(root,center,dismiss));
            EpisodeModalText(center,"MissionTitle","Секретная миссия",55,17,330,23,15,
                TextAnchor.MiddleCenter,new Color32(255,205,50,255));
            MissionArt(center,"StarsPanel",0,18,50,26);
            EpisodeModalText(center,"MissionStars",stars.ToString(),4,18,16,23,12,TextAnchor.MiddleRight);
            EpisodeArt(center,"BigStar",22,22,15,15);
            var cross=EpisodeArt(dismiss,"CloseButton",0,0,25,26);
            EpisodeArt(dismiss,"Cross",5,5,15,15);
            void Leave(Action next,bool remember)
            {
                returnMissionPosition=remember && missionTrack ? missionTrack.horizontalNormalizedPosition : (float?)null;
                CloseSecretMission();
                next?.Invoke();
            }
            missionClose=()=>Leave(close,false);
            EpisodeClick(dismiss,"MissionClose",0,0,25,26,BackFromSecretMission,face:cross);

            var panel=Area(center,"MissionPanel",0,48,440,224);
            MissionArt(panel,"MissionFrame",0,0,440,224);
            var track=Area(panel,"MissionTrack",6,0,428,224);
            missionTrack=track.gameObject.AddComponent<ScrollRect>();
            var viewport=Box(track,"Viewport",0,0,428,224,Color.clear);
            viewport.raycastTarget=true;
            viewport.gameObject.AddComponent<RectMask2D>();
            MissionArt(viewport.rectTransform,"PurpleGlow",-150,0,728,224);
            var book=StoryBookCatalog.Load();
            var rewards=book.rewards;
            var rewardX=new float[rewards.Length];
            var coverX=new float[book.chapters.Length];
            coverX[0]=180;
            int nextCover=1;
            float contentWidth=coverX[0]+116;
            for (int i=0;i<rewards.Length;i++)
            {
                rewardX[i]=contentWidth;
                contentWidth+=80;
                if (nextCover<coverX.Length && book.chapters[nextCover].stars==rewards[i].stars)
                {
                    coverX[nextCover++]=contentWidth;
                    contentWidth+=116;
                }
            }
            var content=Area(viewport.rectTransform,"Content",0,5,contentWidth,216);
            missionTrack.viewport=viewport.rectTransform;
            missionTrack.content=content;
            missionTrack.horizontal=true; missionTrack.vertical=false;
            missionTrack.movementType=ScrollRect.MovementType.Clamped;
            missionTrack.scrollSensitivity=32;
            missionTrack.decelerationRate=.13f;

            float fillEnd=rewardX[0];
            int previousStars=0;
            for(int i=0;i<rewards.Length;i++)
            {
                int next=rewards[i].stars;
                bool followedByCover=i==rewards.Length-1 || rewardX[i+1]>rewardX[i]+80;
                float end=rewardX[i]+(followedByCover ? 196 : 40);
                if(stars<next)
                {
                    fillEnd=Mathf.Lerp(fillEnd,rewardX[i]+40,Mathf.InverseLerp(previousStars,next,stars));
                    break;
                }
                previousStars=next; fillEnd=end;
            }
            Box(content,"StarTrack",23,105,contentWidth-23,16,new Color32(29,111,142,255));
            Box(content,"StarTrackInside",23,106,contentWidth-23,14,new Color32(5,43,58,255));
            if(fillEnd>23)
            {
                Box(content,"StarFillEdge",23,107,fillEnd-23,12,new Color32(250,218,131,255));
                Box(content,"StarFill",23,109,fillEnd-23,8,new Color32(255,188,47,255));
            }
            DrawMissionPass(content,()=>MissionPassInfo(root));
            foreach(var chapterEntry in book.chapters)
            {
                int chapter=chapterEntry.number;
                bool unlocked=book.CanOpen(chapter,stars);
                DrawMissionCover(content,chapterEntry,coverX[chapter-1],unlocked,()=>Leave(()=>read(chapter),true));
            }
            float? firstAvailable=null;
            for(int i=0;i<rewards.Length;i++)
            {
                var reward=rewards[i];
                bool claimed=isClaimed(reward.stars);
                if (!firstAvailable.HasValue && reward.CanGrant && !claimed && reward.stars<=stars)
                    firstAvailable=rewardX[i]+40;
                DrawMissionReward(content,rewardX[i],reward,i%2==1,stars,claimed,
                    ()=>Leave(()=>claimReward(reward.stars),true),()=>MissionPassInfo(root));
            }
            Canvas.ForceUpdateCanvases();
            float target=firstAvailable.HasValue ? firstAvailable.Value-214 : fillEnd-428;
            missionTrack.horizontalNormalizedPosition=returnMissionPosition??Mathf.Clamp01(target/(contentWidth-428));
            returnMissionPosition=null;
            missionTrack.StopMovement();
        }

        IEnumerator FitMissionWindow(RectTransform root,RectTransform center,RectTransform dismiss)
        {
            var previous=Vector2.zero;
            while(root && root.gameObject.activeInHierarchy)
            {
                var size=canvasRect.rect.size;
                if(size!=previous && size.x>0 && size.y>0)
                {
                    previous=size;
                    float scale=Mathf.Min(size.y/320f,size.x/448f);
                    var logical=size/scale;
                    root.localScale=new Vector3(scale,scale,1);
                    root.sizeDelta=logical;
                    center.anchoredPosition=new Vector2((logical.x-440)/2,-(logical.y-320)/2);
                    dismiss.anchoredPosition=new Vector2(logical.x-30,-5);
                }
                yield return null;
            }
        }

        void DrawMissionCover(RectTransform content,StoryBookChapter chapterEntry,float x,bool unlocked,Action read)
        {
            int chapter=chapterEntry.number;
            var cell=Area(content,"ChapterCover"+chapter,x+4,6,108,202);
            var face=MissionArt(cell,unlocked?chapterEntry.cover:"LockedCover",0,0,108,202);
            if(unlocked && chapter<=2)
            {
                var loop=Art(chapter==1?"SecretMission/CoverLoop":"SecretMission/Cover2Loop");
                if(loop)
                {
                    face.texture=loop;
                    StartCoroutine(PlayMissionCover(face,chapter==1?12:6));
                }
            }
            else if (unlocked)
            {
                var viewport=Area(cell,"CoverViewport",0,0,108,202);
                viewport.gameObject.AddComponent<RectMask2D>();
                var animation=Area(viewport,"CoverAnimation",0,0,108,202).gameObject.AddComponent<IllustrationMotionGraphic>();
                var motion=GameAssets.Load<TextAsset>("BattleArena/Presentation/SecretMission/Cover"+chapter+"Motion");
                animation.Play(motion,Art("SecretMission/Cover"+chapter+"Atlas"),0,true,"Cover"+chapter);
            }
            MissionArt(cell,"CoverFrame",0,0,108,202);
            if(!unlocked) return;
            EpisodeModalText(cell,"ReadLabel","Читать...",4,179,100,20,10);
            EpisodeClick(cell,"MissionRead"+chapter,0,0,108,202,read,face:face);
        }

        static IEnumerator PlayMissionCover(RawImage face,int rows)
        {
            double start=Time.unscaledTimeAsDouble;
            int previous=-1;
            while(face && face.isActiveAndEnabled)
            {
                int frame=(int)((Time.unscaledTimeAsDouble-start)*12)%(16*rows);
                if(frame!=previous)
                {
                    face.uvRect=new Rect(frame%16/16f,(rows-1-frame/16)/(float)rows,1/16f,1f/rows);
                    previous=frame;
                }
                yield return null;
            }
        }

        void DrawMissionReward(RectTransform content,float x,StoryBookReward entry,bool advanced,int stars,bool claimed,Action claim,Action inspectPass)
        {
            int star=entry.stars;
            var node=Area(content,"Milestone"+star,x,0,80,216);
            MissionArt(node,"PremiumCard",6,6,68,94);
            MissionArt(node,"FreeCard",6,125,68,83);
            MissionArt(node,"Glow",6,15,68,68);
            MissionArt(node,"Premium"+star,16,26,48.5f,41.5f);
            MissionArt(node,advanced?"AdvancedStamp":"PassStamp",57,1,23,29);
            string icon=claimed && star==3 ? "ClaimedEnergy" : claimed && star==12 ? "ClaimedGold" : "Free"+star;
            var reward=MissionArt(node,icon,16,139,48.5f,41.5f);
            EpisodeClick(node,"MissionRewardInfo"+star,16,139,48.5f,41.5f,
                ()=>ShowBookRewardInfo(node,entry,stars,claimed),face:reward);
            MissionArt(node,"Counter",21,96,36,34);
            if(claimed)
            {
                reward.color=new Color(.55f,.55f,.55f);
                MissionArt(node,"Claimed",26,103,27,20);
                EpisodeModalText(node,"MissionClaimed","Собрано",9,182,62,20,10,TextAnchor.MiddleCenter,new Color32(110,213,222,255));
            }
            else
            {
                EpisodeModalText(node,"StarThreshold",star.ToString(),21,99,17,25,11,TextAnchor.MiddleRight);
                EpisodeArt(node,"BigStar",37,105,14,14);
            }
            if(stars>=star)
            {
                var premium=MissionArt(node,"Unlock",10,76,60,21);
                EpisodeModalText(node,"PassLabel","Разблокировать",10,76,60,20,8);
                EpisodeClick(node,"MissionPremium"+star,10,76,60,21,inspectPass,face:premium);
            }
            if(!entry.CanGrant || claimed || stars<star) return;
            var button=MissionArt(node,"Claim",10,184,60,21);
            EpisodeModalText(node,"ClaimLabel","Собрать",10,184,60,21,10);
            EpisodeClick(node,"MissionClaim"+star,10,184,60,21,claim,face:button);
        }

        void ShowBookRewardInfo(RectTransform node,StoryBookReward entry,int stars,bool claimed)
        {
            if(missionInfo) { Drop(missionInfo); missionInfo=null; }
            missionInfo=Area(missionLayer,"BookRewardInfo",0,0,1,1);
            Stretch(missionInfo);
            var shield=Box(missionInfo,"RewardDismiss",0,0,1,1,Color.clear);
            Stretch(shield.rectTransform);
            shield.raycastTarget=true;
            shield.gameObject.AddComponent<Button>().onClick.AddListener(BackFromSecretMission);
            float scale=node.lossyScale.x/missionInfo.lossyScale.x;
            var anchor=missionInfo.InverseTransformPoint(node.TransformPoint(new Vector3(40,-139)));
            var card=Area(missionInfo,"RewardHint",0,0,196,54);
            card.localScale=new Vector3(scale,scale,1);
            card.anchoredPosition=new Vector2(Mathf.Clamp(anchor.x-missionInfo.rect.xMin-98*scale,0,
                Mathf.Max(0,missionInfo.rect.width-196*scale)),anchor.y-missionInfo.rect.yMax+56*scale);
            EpisodeArt(card,"RegionWindow",0,0,196,54);
            string title=entry.kind switch { "energy"=>"Энергия", "gold"=>"Золото",
                "skillPoints"=>"Бонусные очки способностей", "item"=>BattleArena.Items.ItemCatalog.Load()
                    .TryGetItem(entry.itemId,out var item) ? item.Name : "", _=>entry.name };
            EpisodeModalText(card,"RewardName",title,5,3,186,22,11);
            string status=claimed ? "Собрано" : stars<entry.stars ? $"Необходимо ещё {entry.stars-stars} ★"
                : entry.CanGrant ? "Можно получить" : "Состав добычи не подтверждён";
            EpisodeModalText(card,"RewardStatus",status,5,26,186,22,10,TextAnchor.MiddleCenter,new Color32(45,214,238,255));
        }

        void DrawMissionPass(RectTransform content,Action inspect)
        {
            var card=Area(content,"PassOffer",2,6,168,202);
            var tile=MissionArt(card,"PassTile",0,0,168,202);
            tile.texture.wrapMode=TextureWrapMode.Repeat;
            tile.uvRect=new Rect(0,0,6,7);
            MissionArt(card,"PassLight",0,0,168,202);
            MissionArt(card,"PassBorder",0,0,168,202);
            MissionArt(card,"PassStamp",147,-8,25,31);
            EpisodeModalText(card,"PassHeading","Разблокируйте доступ к\nнаградам пропуска:",4,4,159,29,11,TextAnchor.MiddleCenter,Gold);
            MissionArt(card,"PassCharacter",47,34,71,93);
            MissionArt(card,"PassGems20",4,87,30,29);
            MissionArt(card,"PassGems90",132,87,30,29);
            MissionArt(card,"PassBonusItems",20,120,128,30);
            EpisodeModalText(card,"BonusCaption","Моментальная награда:",5,149,158,15,9);
            EpisodeModalText(card,"BonusValue","◆ ×360  +180 очков VIP",4,162,160,15,9,TextAnchor.MiddleCenter,Gold);
            var button=MissionArt(card,"Unlock",39,176,90,22);
            EpisodeModalText(card,"PassDetails","О пропуске",39,176,90,22,10);
            EpisodeClick(card,"MissionPassDetails",39,176,90,22,inspect,face:button);
        }

        void MissionPassInfo(RectTransform root)
        {
            if(missionInfo) return;
            missionInfo=Area(root,"PassInformation",0,0,1,1);
            Stretch(missionInfo);
            var shield=Box(missionInfo,"InputShield",0,0,1,1,new Color(0,0,0,.72f));
            Stretch(shield.rectTransform); shield.raycastTarget=true;
            var card=Area(missionInfo,"PassDescription",0,0,230,120);
            card.anchorMin=card.anchorMax=card.pivot=new Vector2(.5f,.5f);
            card.anchoredPosition=Vector2.zero;
            EpisodeArt(card,"RegionWindow",0,0,230,120);
            EpisodeModalText(card,"Heading","Награды пропуска",8,4,214,24,15,TextAnchor.MiddleCenter,Gold);
            EpisodeModalText(card,"Details","Пропуск открывает верхний ряд наград.\nМоментальная награда — 360 кристаллов и 180 очков VIP.",11,34,208,45,10);
            var button=MissionArt(card,"Unlock",78,86,74,22);
            EpisodeModalText(card,"OK","Закрыть",78,86,74,22,10);
            EpisodeClick(card,"MissionPassClose",78,86,74,22,BackFromSecretMission,face:button);
        }
    }
}
