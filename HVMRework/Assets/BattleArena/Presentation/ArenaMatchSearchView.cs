using System;
using System.Collections;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class ArenaMatchSearchView
    {

        readonly CampaignView core;
        internal ArenaMatchSearchView(CampaignView core) => this.core = core;
        internal ArenaSearchEntry searchEntrance;
        internal RectTransform searchStage, searchCancel;
        internal SearchCard searchAlly,searchOpponent;
        internal IllustrationMotionGraphic searchSwords;
        internal Text searchError;
        internal CancellationTokenSource searchEntryMotion;
        internal float searchWidth;

        public void ShowArenaMatchSearch(ArenaPlayerCard player,bool unrated)
        {
            if(core.screenType=="ArenaSearch" && searchStage) return;
            core.Open("ArenaSearch");
            searchWidth=CampaignView.Width/FirstEpisodePart.EpisodeScale;
            searchStage=CampaignView.Area(core.screen,unrated?"ArenaUnratedSearch":"ArenaRatedSearch",0,0,searchWidth,320);
            searchStage.localScale=Vector3.one*FirstEpisodePart.EpisodeScale;
            searchError=null;
            CampaignView.Box(searchStage,"Shade",0,0,searchWidth,320,new Color(0,0,0,.55f)).raycastTarget=true;
            float center=searchWidth/2;
            searchSwords=ArenaSearchMotion(searchStage,"Swords","Idle",center-52.4f,89.6f,102,102,true);
            searchAlly=DrawSearchCard(false,player);
            searchOpponent=DrawSearchCard(true,null);
            searchCancel=CampaignView.Area(searchStage,"CancelControl",center-60,184,120,28);
            var cancel=core.ArenaMapView.ArenaArt(searchCancel,"Search",0,0,120,28);
            core.FirstEpisodePart.EpisodeModalText(searchCancel,"Caption","Отмена",0,0,120,28,13);
            core.FirstEpisodePart.EpisodeClick(searchCancel,"ArenaCancel",0,0,120,28,()=>core.ArenaView.ArenaCancel?.Invoke(),face:cancel);
            searchEntrance??=GameData.Read<ArenaSearchEntry>("BattleArena/Presentation/ArenaSearch/Entry");
            searchEntryMotion?.Cancel();
            searchEntryMotion=CancellationTokenSource.CreateLinkedTokenSource(core.destroyCancellationToken);
            BringInSearchCards(searchStage, cancel: searchEntryMotion.Token).Forget();
        }

        public void SetArenaSearchError(string message)
        {
            if(core.screenType!="ArenaSearch" || !searchStage) return;
            if(!searchError && !string.IsNullOrEmpty(message))
                searchError=core.FirstEpisodePart.EpisodeModalText(searchStage,"Connection","",searchWidth/2-175,220,350,35,11);
            if(searchError) searchError.text=message;
        }

        internal SearchCard DrawSearchCard(bool enemy,ArenaPlayerCard player)
        {
            float avatarX=enemy?98:0, plateX=enemy?0:30, starX=enemy?2:126;
            var root=CampaignView.Area(searchStage,enemy?"SearchOpponent":"SearchPlayer",SearchCardX(enemy),114,150,120);
            core.ArenaMapView.ArenaArt(root,"Panel",plateX,4,120,26);
            core.ArenaMapView.ArenaArt(root,"TeamLevel",starX,6,22,22);
            var level=core.FirstEpisodePart.EpisodeModalText(root,"Level",player?.Level?.ToString()??"?",starX,6,22,22,8);
            var align=enemy?TextAnchor.MiddleRight:TextAnchor.MiddleLeft;
            var name=core.FirstEpisodePart.EpisodeModalText(root,"PlayerName",player?.Name??"Поиск…",plateX+30,player==null?10:6,60,12,10,align);
            name.supportRichText=false;
            var guild=core.FirstEpisodePart.EpisodeModalText(root,"GuildName","",plateX+30,17,60,9,8,align);
            SetArenaGuild(guild,player);
            var flag=CampaignView.Picture(root,"RatingFlag",avatarX+8,36,35,33,core.Art("ArenaSearch/RatingFlag"));
            var rating=core.FirstEpisodePart.EpisodeModalText(flag.rectTransform,"Rating",player?.Rating?.ToString()??"?",8,15,19,11,8);
            var mask=core.ArenaMapView.ArenaArt(root,"AvatarMask",avatarX+4,4,44,44);
            mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
            var avatar=CampaignView.Picture(mask.rectTransform,"Avatar",0,0,44,44,player?.Avatar);
            var reel=enemy?ArenaSearchMotion(mask.rectTransform,"Reel","Loop",0,0,44,44,true):null;
            core.ArenaMapView.ArenaArt(root,"AvatarFrame",avatarX,0,52,52);
            return new SearchCard {Root=root,Name=name,Guild=guild,Level=level,Rating=rating,Avatar=avatar,Reel=reel};
        }

        internal 
        static void SetArenaGuild(Text label,ArenaPlayerCard player)
        {
            label.supportRichText=false;
            label.text=player?.GuildCaption??"";
            label.color=string.IsNullOrEmpty(player?.Guild)?new Color32(187,187,187,255):new Color32(15,231,255,255);
        }

        internal IllustrationMotionGraphic ArenaSearchMotion(RectTransform parent,string rig,string clip,float x,float y,float w,float h,bool loop)
        {
            var graphic=CampaignView.Area(parent,rig,x,y,w,h).gameObject.AddComponent<IllustrationMotionGraphic>();
            PlaySearchMotion(graphic,rig,clip,loop);
            return graphic;
        }

        internal void PlaySearchMotion(IllustrationMotionGraphic graphic,string rig,string clip,bool loop)
        {
            graphic.Play(GameAssets.Load<TextAsset>("BattleArena/Presentation/ArenaSearch/"+rig+clip),
                core.Art("ArenaSearch/"+rig+"Atlas"),0,loop,clip);
        }

        internal float SearchCardX(bool enemy) => searchWidth/2+(enemy?170-124:-170-26);

        internal void SetCardArrival(float offset)
        {
            searchAlly.Root.anchoredPosition=new Vector2(SearchCardX(false)+offset,-114);
            searchOpponent.Root.anchoredPosition=new Vector2(SearchCardX(true)-offset,-114);
        }

        internal async UniTask BringInSearchCards(RectTransform owner, CancellationToken cancel)
        {
            var offsets=searchEntrance.offsets;
            SetCardArrival(offsets[0]);
            await Frames.Realtime(.5f, cancel);
            float begin=Time.unscaledTime;
            while(owner && owner.gameObject.activeInHierarchy)
            {
                float frame=(Time.unscaledTime-begin)*searchEntrance.fps;
                int n=Mathf.FloorToInt(frame);
                if(n>=offsets.Length-1) break;
                SetCardArrival(Mathf.Lerp(offsets[n],offsets[n+1],frame-n));
                await Frames.Next(cancel);
            }
            if(owner && owner.gameObject.activeInHierarchy) SetCardArrival(0);
            searchEntryMotion?.Dispose();
            searchEntryMotion=null;
        }

        public void ShowArenaOpponentFound(ArenaPlayerCard ally,ArenaPlayerCard player)
        {
            if(core.screenType!="ArenaSearch" || !searchStage) return;
            searchEntryMotion?.Cancel();
            searchEntryMotion=null;
            SetCardArrival(0);
            searchCancel.gameObject.SetActive(false);
            searchAlly.Name.text=ally.Name;
            searchAlly.Level.text=ally.Level?.ToString()??"";
            searchAlly.Rating.text=ally.Rating?.ToString()??"";
            SetArenaGuild(searchAlly.Guild,ally);
            searchOpponent.Name.text=player.Name;
            var namePosition=searchOpponent.Name.rectTransform.anchoredPosition;
            searchOpponent.Name.rectTransform.anchoredPosition=new Vector2(namePosition.x,-6);
            SetArenaGuild(searchOpponent.Guild,player);
            searchOpponent.Level.text=player.Level?.ToString()??"";
            searchOpponent.Rating.text=player.Rating?.ToString()??"";
            searchOpponent.Level.transform.parent.Find("TeamLevel").gameObject.SetActive(player.Level.HasValue);
            searchOpponent.Rating.transform.parent.gameObject.SetActive(player.Rating.HasValue);
            PlaySearchMotion(searchSwords,"Swords","Stop",false);
            PlaySearchMotion(searchOpponent.Reel,"Reel","Choice",false);
            var glow=ArenaSearchMotion(searchOpponent.Root,"Glow","Choice",124-122,26-122,244,244,false);
            var found=core.FirstEpisodePart.EpisodeModalText(searchStage,"OpponentFound","Соперник найден!",searchWidth/2-100,183,200,29,15);
            RevealSearchOpponent(searchStage,player.Avatar,glow,found, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask RevealSearchOpponent(RectTransform owner,Texture2D avatar,IllustrationMotionGraphic glow,Text label, CancellationToken cancel)
        {
            float started=Time.unscaledTime;
            var group=label.gameObject.AddComponent<CanvasGroup>();
            while(owner && owner.gameObject.activeInHierarchy)
            {
                float t=Time.unscaledTime-started;
                group.alpha=Mathf.Clamp01(t/.2f);
                if(t>=.2f)
                {
                    searchOpponent.Reel.gameObject.SetActive(false);
                    searchOpponent.Avatar.texture=avatar;
                    searchOpponent.Avatar.enabled=avatar;
                }
                if(t>=.35f) {glow.gameObject.SetActive(false);return;}
                await Frames.Next(cancel);
            }
        }

        public void ExitArenaMatchSearch()
        {
            if(core.screenType=="ArenaSearch" && searchStage) MoveSearchCardsToHud(searchStage, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask MoveSearchCardsToHud(RectTransform owner, CancellationToken cancel)
        {
            float begin=Time.unscaledTime;
            var fade=owner.gameObject.AddComponent<CanvasGroup>();
            while(owner && owner.gameObject.activeInHierarchy)
            {
                float p=Mathf.Clamp01((Time.unscaledTime-begin)/.5f);
                float move=Mathf.SmoothStep(0,1,p);
                searchAlly.Root.anchoredPosition=Vector2.Lerp(new Vector2(SearchCardX(false),-114),new Vector2(0,-1),move);
                searchOpponent.Root.anchoredPosition=Vector2.Lerp(new Vector2(SearchCardX(true),-114),new Vector2(searchWidth-150,-1),move);
                fade.alpha=1-p;
                if(p>=1) return;
                await Frames.Next(cancel);
            }
        }
    }

    [Serializable] internal sealed class ArenaSearchEntry { public float[] offsets; public int fps; }

    internal struct SearchCard
        {
            public RectTransform Root;
            public Text Name,Guild,Level,Rating;
            public RawImage Avatar;
            public IllustrationMotionGraphic Reel;
        }
}
