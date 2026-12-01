using System;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action EpisodePauseRequested, EpisodeResumeRequested, EpisodeDialogRequested,
            EpisodeSpeedRequested, EpisodeAutoRequested, EpisodeSoundRequested;
        public bool EpisodeFrozen { get; set; }
        bool episodeHud;
        RectTransform episodeTop, episodeModal;
        Text episodeGold, episodeLoot, episodeSpeed, episodeAuto;
        RawImage[] episodeWave, episodeCheck;
        RawImage episodeSound;
        RawImage travelArrow;
        Image travelFade;
        float BattleHudScale => screen.rect.height / 320f;
        Texture2D EpisodeArt(string name) => Art("EpisodeBattle/" + name);

        // MyGUI measures the original landscape in logical units, with 320 units of height.
        RectTransform EpisodeArea(RectTransform parent,string name,float x,float y,float w,float h)
        {
            float s=BattleHudScale;
            return Area(parent,name,x*s,y*s,w*s,h*s);
        }

        RawImage EpisodeImage(RectTransform p,string key,float x,float y,float w,float h,Texture2D image=null)
        {
            float s=BattleHudScale;
            return Picture(p,key,x*s,y*s,w*s,h*s,image ? image : EpisodeArt(key));
        }

        Text BattleHudText(RectTransform p,string name,string value,float x,float y,float w,float h,int size,
            TextAnchor alignment=TextAnchor.MiddleCenter)
        {
            float s=BattleHudScale;
            var label=Label(p,name,value,x*s,y*s,w*s,h*s,Mathf.RoundToInt(size*s),Color.white,alignment,true);
            var outline=label.gameObject.AddComponent<Outline>();
            outline.effectColor=new Color(0.055f,0.04f,0.035f,.95f);
            outline.effectDistance=new Vector2(1.15f*s,-1.15f*s);
            return label;
        }

        Button EpisodeButton(RectTransform parent,string id,float x,float y,float w,float h,Action action)
        {
            var rect=EpisodeArea(parent,id,x,y,w,h);
            var target=rect.gameObject.AddComponent<Image>();
            target.color=Color.clear;
            return ActionOn(target,action,true);
        }

        void BuildEpisodeHud(BattlePage page)
        {
            float width=Width/BattleHudScale;
            episodeModal=null;
            waveText=actionText=scoreText=bossHealthText=null;
            episodeTop=EpisodeArea(screen,"BattleHeader",0,0,width,32);
            EpisodeImage(episodeTop,"Wallet",1,3,75,26);
            EpisodeImage(episodeTop,"Gold",51,7,18,18);
            episodeGold=BattleHudText(episodeTop,"EarnedGold","0",6,1,44,26,11,TextAnchor.MiddleRight);
            EpisodeImage(episodeTop,"LootPanel",81,3,60,26);
            EpisodeImage(episodeTop,"Loot",116,8,18,15);
            episodeLoot=BattleHudText(episodeTop,"EarnedLoot","0",86,1,29,26,11,TextAnchor.MiddleRight);
            EpisodeImage(episodeTop,"WaveBack",width/2-75,2,150,26);
            episodeWave=new RawImage[page.WaveCount];
            episodeCheck=new RawImage[page.WaveCount];
            for(int i=0;i<page.WaveCount;i++)
            {
                float x=width/2+(i-(page.WaveCount-1)*.5f)*37-14;
                episodeWave[i]=EpisodeImage(episodeTop,"Wave"+(i+1),x,1,28,28,EpisodeArt("WaveNext"));
                episodeCheck[i]=EpisodeImage(episodeTop,"Check",x+3,4,22,22,Art("FirstEpisode/WaveCheck"));
            }
            float clockX=width-(page.Introductory?120:90);
            EpisodeImage(episodeTop,"Clock",clockX,8,15,12);
            timerText=BattleHudText(episodeTop,"Timer","",clockX+16,1,35,27,11,TextAnchor.MiddleLeft);
            if(page.Introductory)
            {
                var soundButton=EpisodeButton(episodeTop,"EpisodeSound",width-73,2,30,28,()=>EpisodeSoundRequested?.Invoke());
                soundButton.targetGraphic=EpisodeImage((RectTransform)soundButton.transform,"GreenControl",0,0,30,28);
                episodeSound=EpisodeImage((RectTransform)soundButton.transform,"Sound",3,1,25,25);
            }
            else episodeSound=null;
            var pause=EpisodeButton(episodeTop,"EpisodePause",width-40,2,30,28,()=>EpisodePauseRequested?.Invoke());
            pause.targetGraphic=EpisodeImage((RectTransform)pause.transform,"GoldControl",0,0,30,28);
            EpisodeImage((RectTransform)pause.transform,"Pause",0,0,32,26);
            abilities=EpisodeArea(screen,"Ultimates",0,320-82,width,82);
            episodeSpeed=episodeAuto=null;
            if(!page.Introductory)
            {
                episodeSpeed=EpisodeSwitch("EpisodeSpeed","x1",width-56,252,()=>EpisodeSpeedRequested?.Invoke());
                episodeAuto=EpisodeSwitch("EpisodeAuto","Авто",width-56,286,()=>EpisodeAutoRequested?.Invoke());
            }
            backdropImage.rectTransform.sizeDelta=new Vector2(Width,screen.rect.height);
            travelArrow=null;
            travelFade=null;
        }

        public void EpisodeTransition(bool nextWave,float darkness)
        {
            if(!episodeHud || screenType!="Battle") return;
            if(!travelArrow && nextWave)
                travelArrow=EpisodeImage(screen,"NextWave",Width/BattleHudScale-41,143,32,34);
            if(travelArrow) travelArrow.enabled=nextWave;
            if(!travelFade && darkness>0)
                travelFade=Box(screen,"WaveFade",0,0,Width,screen.rect.height,Color.clear);
            if(travelFade)
            {
                travelFade.color=new Color(0,0,0,Mathf.Clamp01(darkness)*.94f);
                travelFade.enabled=darkness>0;
                if(darkness>0) travelFade.transform.SetAsLastSibling();
            }
        }

        Text EpisodeSwitch(string id,string text,float x,float y,Action action)
        {
            var button=EpisodeButton(screen,id,x,y,34,27,action);
            var parent=(RectTransform)button.transform;
            button.targetGraphic=EpisodeImage(parent,"GreenControl",0,0,34,27);
            return BattleHudText(parent,"Label",text,1,1,32,24,10);
        }

        public void EpisodeSettings(int speed,bool automatic,bool muted)
        {
            episodeMotionSpeed=Mathf.Max(1,speed);
            if(episodeSpeed) episodeSpeed.text="x"+speed;
            if(episodeAuto) episodeAuto.transform.parent.GetComponentInChildren<RawImage>().color=automatic?Color.white:Color.gray;
            if(episodeSound) episodeSound.texture=muted?Art("FirstEpisode/SoundMuted"):EpisodeArt("Sound");
        }

        void UpdateEpisodeHud(BattlePage page)
        {
            EpisodeCounters(page.EarnedGold,page.EarnedLoot);
            for(int i=0;i<episodeWave.Length;i++)
            {
                episodeWave[i].texture=EpisodeArt(i+1<page.Wave?"WaveDone":i+1==page.Wave?"WaveActive":"WaveNext");
                episodeCheck[i].enabled=i+1<page.Wave;
            }
            EpisodeCamera(page.Wave-1);
        }

        public void EpisodeClock(float? remaining)
        {
            if(!episodeHud || screenType!="Battle" || !timerText) return;
            int seconds=Mathf.CeilToInt(Mathf.Max(0,remaining.GetValueOrDefault()));
            timerText.text=remaining.HasValue && remaining.Value>=0
                ? string.Format("{0:00}:{1:00}",seconds/60,seconds%60)
                : string.Empty;
        }

        public void EpisodeCounters(int gold,int loot)
        {
            if(episodeHud && screenType=="Battle" && episodeGold && episodeLoot)
            {
                episodeGold.text=gold.ToString();
                episodeLoot.text=loot.ToString();
            }
        }

        public void EpisodeCamera(float waveIndex)
        {
            if(!episodeHud || !backdropImage || !loadedField) return;
            float width=Mathf.Min(1,Width/screen.rect.height*loadedField.height/loadedField.width);
            backdropImage.uvRect=new Rect((1-width)*Mathf.Clamp01(waveIndex/2),0,width,1);
        }

        void BuildEpisodePlate(BattleToken token,CombatCard unit,bool ally)
        {
            var plate=token.Plate;
            for(int i=0;i<plate.childCount;i++)
            {
                var part=plate.GetChild(i);
                if(part.name=="NamePlate" || part.name=="Health" || part.name=="Energy") part.gameObject.SetActive(false);
            }
            float cx=plate.rect.width/(BattleHudScale*2);
            token.Name=BattleHudText(plate,"Level","[Ур."+unit.Level+"]",cx-26,-1,52,12,8);
            EpisodeImage(plate,"BarBack",cx-22,12,44,6);
            float s=BattleHudScale;
            token.BarWidth=41*s;
            token.HpFill=Box(plate,"HealthFill",(cx-20.5f)*s,13.2f*s,41*s,3.4f*s,
                ally?new Color32(80,212,62,255):new Color32(235,65,48,255)).rectTransform;
            token.EnergyFill=null;
            for(int i=0;i<Mathf.Min(6,unit.Stars);i++)
                EpisodeImage(plate,"Star",cx+(i-(Mathf.Min(6,unit.Stars)-1)*.5f)*6-3,19,6,6);
        }

        void BuildEpisodeCard(BattleToken token,CombatCard card,CombatCard[] team,int count)
        {
            // The bottom row follows back-to-front combat position; slots in the simulation keep their IDs.
            int order=Array.FindIndex(team.Where(c=>c.SummonInstance==0)
                .OrderBy(c=>c.FormationOrder).ToArray(),c=>c.Id==card.Id);
            float x=(Width/BattleHudScale-count*76)/2+order*76-5;
            var control=EpisodeButton(abilities,"Ultimate"+card.Id,x,0,74,82,()=>UltimateRequested?.Invoke(card.Id));
            token.Ability=control;
            var host=(RectTransform)control.transform;
            var portrait=EpisodeArt("Portrait"+card.Id);
            token.CardPortrait=EpisodeImage(host,"Face",10,14,62,62,portrait?portrait:card.Portrait);
            EpisodePressGraphic(control,token.CardPortrait);
            EpisodeImage(host,"Frame",10,14,62,62);
            token.CardGlow=EpisodeImage(host,"ReadyGlow",10,14,62,62);
            var charge=EpisodeArea(host,"Skill"+card.Id,1,3,26,23).gameObject.AddComponent<EpisodeChargeIcon>();
            var printed=EpisodeArt("Skill"+card.Id);
            charge.SetIcon(printed ? printed : card.SkillIcon);
            charge.BindReadyPortrait(token.CardGlow,Art("FirstEpisode/PortraitReadyMask"));
            token.SkillFace=charge;
            EpisodeImage(host,"SkillRing",0,1,29,26);
            EpisodeImage(host,"Level",2,61,20,20);
            BattleHudText(host,"HeroLevel",card.Level.ToString(),3,62,17,16,8);
            if(card.Hired) EpisodeImage(host,"HireCoin",55,13,18,18,Art("FirstEpisode/Coin"));
            BattleCardStars(host,card.Stars,41,65,13,14);
        }

        void BattleCardStars(RectTransform parent,int total,float center,float top,float width,float height)
        {
            int count=VisibleEpisodeStars(total);
            string key=EpisodeStarArt(total,"CardStar");
            var upgraded=total>5 ? Art("FirstEpisode/"+key) : null;
            for(int i=0;i<count;i++)
                EpisodeImage(parent,key,center+(i-(count-1)*.5f)*8-width/2,top,width,height,upgraded);
        }

        static void UpdateEpisodeCard(BattleToken t, CombatCard c)
        {
            bool ready=t.Ability.interactable;
            t.Ready.enabled=false;
            t.CardGlow.enabled=ready;
            t.CardPortrait.color=c.Health>0?Color.white:Color.gray;
            if(t.SkillFace is EpisodeChargeIcon charge)
            {
                charge.SetCharge(c.Health>0 && c.MaxEnergy>0 ? c.Energy/c.MaxEnergy : 0);
                charge.SetReady(ready);
            }
        }
    }
}
