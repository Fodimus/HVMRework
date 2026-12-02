using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class EpisodeModalPart
    {

        readonly CampaignView core;
        internal EpisodeModalPart(CampaignView core) => this.core = core;
        internal Material episodeFocus;
        internal BattleToken focusedSpeaker;
        internal bool focusApplied;
        internal bool episodeDialogPose;
        internal RawImage speakerBubble;
        internal RawImage dialogLeft, dialogRight;
        internal Image dialogPanel;
        internal Sprite dialogPanelSprite;
        internal Text dialogTitle, dialogText, dialogHint;
        internal System.Action dialogueAdvance;
        internal Vector2 dialogSize;
        internal int lastStoryPressFrame = -1;
        internal bool mapStory;
        internal int dialogAllyId, dialogEnemyId;
        internal double questPageEnds;
        internal Transform hiddenBattleControls;
        internal RectTransform pauseSoundControl;
        internal int soundSibling;
        internal         readonly Dictionary<RawImage,Material> tintedParts=new Dictionary<RawImage,Material>();
        internal bool EpisodeModalOpen => core.EpisodeBattlePart.episodeModal && core.EpisodeBattlePart.episodeModal.gameObject.activeSelf;

        internal void SetEpisodeFocus(BattleToken speaker,bool active,float strength=1f)
        {
            if(!active || speaker!=focusedSpeaker)
            {
                foreach(var entry in tintedParts) if(entry.Key) entry.Key.material=entry.Value;
                tintedParts.Clear();
                focusedSpeaker=null;
                focusApplied=false;
            }
            if(!active) return;
            if(!episodeFocus)
                episodeFocus=new Material(GameAssets.Load<Shader>("BattleArena/Presentation/EpisodeBattle/Focus"));
            episodeFocus.SetFloat("_Strength",Mathf.Clamp01(strength));
            if(focusApplied) return;
            focusedSpeaker=speaker;
            focusApplied=true;
            void Tint(RawImage part)
            {
                if(!part || tintedParts.ContainsKey(part)) return;
                tintedParts[part]=part.material;
                part.material=episodeFocus;
            }
            Tint(core.CampaignBattleView.backdropImage);
            foreach(var token in core.CampaignBattleView.allied.Concat(core.CampaignBattleView.hostile))
                if(token!=speaker)
                    foreach(var part in token.Actor.GetComponentsInChildren<RawImage>(true)) Tint(part);
        }

        public void OpenEpisodeDialog(bool boss)
        {
            ShowStoryLine(boss, boss ? "Вы зашли на нашу территорию. Прощайтесь с жизнью!" :
                "Используйте все способности! В атаку!", false, () => core.EpisodeBattlePart.EpisodeDialogRequested?.Invoke());
        }

        public void ShowMapStoryLine(bool enemySpeaks, string text, System.Action advance)
        {
            ShowStoryLine(enemySpeaks, text, true, advance);
        }

        public void ShowQuestStoryLine(bool enemySpeaks, string text, int allyId, string allyName,
            Texture2D allyPortrait,int enemyId,string enemyName,Texture2D enemyPortrait,System.Action advance)
        {
            ShowStoryLine(enemySpeaks,text,false,advance,allyId,enemyId,allyName,enemyName,allyPortrait,enemyPortrait);
            questPageEnds=Time.unscaledTimeAsDouble+5;
        }

        public void UpdateQuestStoryClock()
        {
            if (dialogTitle && questPageEnds>0 && Time.unscaledTimeAsDouble>=questPageEnds)
                AdvanceStoryLine();
        }

        internal void ShowStoryLine(bool boss, string text, bool onMap, System.Action advance,
            int allyId=1,int enemyId=19,string allyName="Гром",string enemyName="Черный лорд",Texture2D allyPortrait=null,Texture2D enemyPortrait=null)
        {
            bool create = !dialogTitle || !core.EpisodeBattlePart.episodeModal || mapStory != onMap || dialogAllyId!=allyId || dialogEnemyId!=enemyId;
            if (create) CloseEpisodeModal();
            mapStory = onMap;
            dialogAllyId=allyId;
            dialogEnemyId=enemyId;
            episodeDialogPose = !onMap;
            dialogueAdvance = advance;
            if (!episodeFocus)
                episodeFocus = new Material(GameAssets.Load<Shader>("BattleArena/Presentation/EpisodeBattle/Focus"));
            episodeFocus.SetFloat("_Strength", 1);
            if (!onMap)
            {
                var speaker = (boss ? core.CampaignBattleView.hostile : core.CampaignBattleView.allied).FirstOrDefault(f => f.Id == (boss ? enemyId : allyId));
                SetEpisodeFocus(speaker,true);
                if (speakerBubble) CampaignBattleView.Drop(speakerBubble.rectTransform);
                if (speaker != null)
                    speakerBubble = core.EpisodeBattlePart.EpisodeImage(speaker.Plate,"SpeechBubble",
                        speaker.Plate.rect.width/core.EpisodeBattlePart.BattleHudScale/2-8,5,22,18);
                if (core.CampaignBattleView.effects) core.CampaignBattleView.effects.gameObject.SetActive(false);
                core.CampaignBattleView.abilities.gameObject.SetActive(false);
                if (!core.EpisodeBattlePart.episodeHud && !hiddenBattleControls)
                {
                    hiddenBattleControls=core.screen.Find("BattleControls");
                    if (hiddenBattleControls) hiddenBattleControls.gameObject.SetActive(false);
                }
            }

            if (create)
            {
                var parent = onMap ? core.canvasRect : core.screen;
                core.EpisodeBattlePart.episodeModal = CampaignView.Area(parent,"EpisodeDialogue",0,0,0,0);
                CampaignView.Stretch(core.EpisodeBattlePart.episodeModal);
                var host = CampaignView.Area(core.EpisodeBattlePart.episodeModal,"EpisodeDialogNext",0,0,0,0);
                CampaignView.Stretch(host);
                var hit = host.gameObject.AddComponent<Image>();
                hit.color = Color.clear;
                var button = host.gameObject.AddComponent<EpisodeDialogueButton>();
                button.targetGraphic = hit;
                button.onClick.AddListener(AdvanceStoryLine);
                dialogPanel = CampaignView.Area(host,"DialogPanel",0,0,0,0).gameObject.AddComponent<Image>();
                if (!dialogPanelSprite)
                {
                    var atlas = core.EpisodeBattlePart.EpisodeArt("DialogPanel");
                    dialogPanelSprite = Sprite.Create(atlas,new Rect(0,0,atlas.width,atlas.height),
                        Vector2.one*.5f,100,0,SpriteMeshType.FullRect,new Vector4(10,10,10,10));
                }
                dialogPanel.sprite = dialogPanelSprite;
                dialogPanel.type = Image.Type.Sliced;
                dialogPanel.raycastTarget = false;
                dialogLeft = CampaignView.Picture(host,"Speaker"+allyId,0,0,1,1,allyId==1 ? core.EpisodeBattlePart.EpisodeArt("Speaker1") : allyPortrait);
                dialogRight = CampaignView.Picture(host,"Speaker"+enemyId,0,0,1,1,enemyId==19 ? core.EpisodeBattlePart.EpisodeArt("Speaker19") : enemyPortrait);
                core.DialogPortraitsPart.BindDialogPortraits(dialogLeft,dialogRight,boss,allyId,enemyId);
                dialogTitle = StoryLabel(host,"Speaker");
                dialogText = StoryLabel(host,"Line");
                dialogHint = StoryLabel(host,"ContinueHint");
                dialogHint.text = "Нажмите для продолжения...";
                dialogHint.color = new Color32(166,178,202,255);
                dialogSize = Vector2.zero;
            }
            dialogLeft.material = boss ? episodeFocus : null;
            dialogRight.material = boss ? null : episodeFocus;
            dialogTitle.text = boss ? enemyName : allyName;
            dialogTitle.color = boss ? new Color32(255,36,25,255) : new Color32(255,197,72,255);
            dialogText.text = text;
            LayoutStoryLine();
        }

        internal void AdvanceStoryLine()
        {
            if(dialogueAdvance == null || lastStoryPressFrame == Time.frameCount) return;
            lastStoryPressFrame = Time.frameCount;
            dialogueAdvance.Invoke();
        }

        internal Text StoryLabel(RectTransform parent,string name)
        {
            var line = core.Label(parent,name,"",0,0,1,1,16,Color.white,TextAnchor.UpperLeft,true);
            if(name=="Speaker")
            {
                var outline = line.gameObject.AddComponent<Outline>();
                outline.effectColor = new Color(0,0,0,.8f);
                outline.effectDistance = new Vector2(1,-1);
            }
            return line;
        }

        internal void LayoutStoryLine()
        {
            if (!dialogTitle || !core.EpisodeBattlePart.episodeModal) return;
            var size = core.EpisodeBattlePart.episodeModal.rect.size;
            if (size.y <= 0 || size.x <= 0 || size == dialogSize) return;
            dialogSize = size;
            float s = size.y/320f, width = size.x/s;
            // Preserve room for two wrapped lines even in a narrow landscape viewport.
            float leftMargin = Mathf.Min(170,width*.29f), rightMargin = Mathf.Min(160,width*.27f);
            float textWidth = width-leftMargin-rightMargin;
            void Place(RectTransform r,float x,float y,float w,float h)
            {
                r.anchoredPosition = new Vector2(x*s,-y*s);
                r.sizeDelta = new Vector2(w*s,h*s);
            }
            void Portrait(RawImage face,float x,float y,float w,float h)
            {
                if (face.texture && face.texture.name.EndsWith("Loop",System.StringComparison.Ordinal))
                {
                    x-=w*.08f; y-=h*.04f; w*=1.16f; h*=1.04f;
                }
                Place(face.rectTransform,x,y,w,h);
            }
            void TextBox(Text label,float y,float h,int fontSize)
            {
                const float glyphWidth = .86f;
                Place(label.rectTransform,leftMargin,y,textWidth/glyphWidth,h);
                label.rectTransform.localScale = new Vector3(glyphWidth,1,1);
                int pixels=Mathf.Max(1,Mathf.RoundToInt(fontSize*s));
                label.fontSize=label.resizeTextMaxSize=pixels;
                label.resizeTextMinSize=Mathf.Max(1,Mathf.RoundToInt(pixels*.75f));
            }
            Place(dialogPanel.rectTransform,0,234,width,86);
            dialogPanel.pixelsPerUnitMultiplier=2/s;
            float leftScale=leftMargin/170, rightScale=rightMargin/160;
            Portrait(dialogLeft,-16*leftScale,320-128*leftScale,181*leftScale,128*leftScale);
            var enemy=core.DialogPortraitsPart.DialogPose(dialogEnemyId);
            float faceHeight=(enemy?.Height??139)*rightScale;
            Portrait(dialogRight,width-(enemy?.RightInset??150)*rightScale,320-faceHeight,
                (enemy?.Width??150)*rightScale,faceHeight);
            TextBox(dialogTitle,244,20,16);
            TextBox(dialogText,264,31,13);
            TextBox(dialogHint,294,13,9);
        }

        public void CloseEpisodeModal()
        {
            if (pauseSoundControl && core.EpisodeBattlePart.episodeTop)
            {
                pauseSoundControl.SetParent(core.EpisodeBattlePart.episodeTop,false);
                pauseSoundControl.SetSiblingIndex(soundSibling);
            }
            pauseSoundControl=null;
            dialogueAdvance=null;
            questPageEnds=0;
            mapStory=false;
            dialogTitle=dialogText=dialogHint=null;
            dialogPanel=null;
            dialogLeft=dialogRight=null;
            episodeDialogPose=false;
            if(core.EpisodeBattlePart.episodeModal) CampaignBattleView.Drop(core.EpisodeBattlePart.episodeModal);
            if(speakerBubble) CampaignBattleView.Drop(speakerBubble.rectTransform);
            speakerBubble=null;
            core.EpisodeBattlePart.episodeModal=null;
            SetEpisodeFocus(null,false);
            if(hiddenBattleControls) hiddenBattleControls.gameObject.SetActive(true);
            hiddenBattleControls=null;
            if(core.CampaignBattleView.effects) core.CampaignBattleView.effects.gameObject.SetActive(true);
            if(core.CampaignBattleView.abilities) core.CampaignBattleView.abilities.gameObject.SetActive(true);
        }

        public void OpenEpisodePause(CombatCard[] team,System.Action retire=null)
        {
            CloseEpisodeModal();
            float width=CampaignView.Width/core.EpisodeBattlePart.BattleHudScale, s=core.EpisodeBattlePart.BattleHudScale;
            core.EpisodeBattlePart.episodeModal=core.EpisodeBattlePart.EpisodeArea(core.screen,"EpisodePauseWindow",0,0,width,320);
            var shade=CampaignView.Box(core.EpisodeBattlePart.episodeModal,"Backdrop",0,0,CampaignView.Width,core.screen.rect.height,new Color(0,0,0,.86f));
            shade.raycastTarget=true;
            pauseSoundControl=core.EpisodeBattlePart.episodeTop.Find("EpisodeSound") as RectTransform;
            if (pauseSoundControl)
            {
                soundSibling=pauseSoundControl.GetSiblingIndex();
                pauseSoundControl.SetParent(core.EpisodeBattlePart.episodeModal,false);
            }
            var window=core.EpisodeBattlePart.EpisodeArea(core.EpisodeBattlePart.episodeModal,"Window",(width-440)/2,45,440,230);
            core.EpisodeBattlePart.EpisodeImage(window,"PauseWindow",0,0,440,230,core.Art("FirstEpisode/PauseWindow"));
            core.EpisodeBattlePart.BattleHudText(window,"Title","Пауза",25,1,360,29,15);
            var close=core.EpisodeBattlePart.EpisodeButton(window,"EpisodePauseClose",410,3,24,24,()=>core.EpisodeBattlePart.EpisodeResumeRequested?.Invoke());
            close.targetGraphic=core.EpisodeBattlePart.EpisodeImage((RectTransform)close.transform,"CloseButton",0,0,24,24,core.Art("FirstEpisode/CloseButton"));
            core.EpisodeBattlePart.EpisodeImage((RectTransform)close.transform,"Cross",5,4,15,16,core.Art("FirstEpisode/Cross"));
            var cards=team.Where(c=>c.SummonInstance==0).OrderBy(c=>c.FormationOrder).ToArray();
            for(int i=0;i<cards.Length;i++)
            {
                var c=cards[i];
                float x=(440-cards.Length*64)/2+i*64;
                var portrait=core.EpisodeBattlePart.EpisodeArt("Portrait"+c.Id);
                core.EpisodeBattlePart.EpisodeImage(window,"Face",x+9,83,52,52,portrait?portrait:c.Portrait);
                core.EpisodeBattlePart.EpisodeImage(window,"Frame",x+9,83,52,52);
                core.EpisodeBattlePart.EpisodeImage(window,"BarBack",x+10,72,51,7);
                CampaignView.Box(window,"Energy",(x+11)*s,74*s,48*s*(c.MaxEnergy>0?Mathf.Clamp01(c.Energy/c.MaxEnergy):0),3*s,new Color32(88,205,70,255));
                var printed=core.EpisodeBattlePart.EpisodeArt("Skill"+c.Id);
                core.EpisodeBattlePart.EpisodeImage(window,"Skill"+c.Id,x+4,70,13,12,printed ? printed : c.SkillIcon);
                core.EpisodeBattlePart.EpisodeImage(window,"SkillRing",x+3,69,15,14);
                core.EpisodeBattlePart.EpisodeImage(window,"Level",x+2,123,19,19);
                core.EpisodeBattlePart.BattleHudText(window,"LevelValue",c.Level.ToString(),x+4,123,15,17,8);
                if(c.Hired) core.EpisodeBattlePart.EpisodeImage(window,"HireCoin",x+47,82,16,16,core.Art("FirstEpisode/Coin"));
                core.EpisodeBattlePart.BattleCardStars(window,c.Stars,x+37,126,14,15);
            }
            if(retire!=null)
            {
                var button=core.EpisodeBattlePart.EpisodeButton(window,"EpisodeRetire",100,175,118,28,retire);
                button.targetGraphic=core.EpisodeBattlePart.EpisodeImage((RectTransform)button.transform,"Retire",0,0,118,28);
            }
            else core.EpisodeBattlePart.EpisodeImage(window,"Retire",100,175,118,28);
            core.EpisodeBattlePart.BattleHudText(window,"RetireLabel","Отступить",100,176,118,25,9);
            var resume=core.EpisodeBattlePart.EpisodeButton(window,"EpisodeResume",220,175,118,28,()=>core.EpisodeBattlePart.EpisodeResumeRequested?.Invoke());
            resume.targetGraphic=core.EpisodeBattlePart.EpisodeImage((RectTransform)resume.transform,"Resume",0,0,118,28);
            core.EpisodeBattlePart.BattleHudText((RectTransform)resume.transform,"ResumeLabel","Продолжить бой",1,0,116,27,9);
        }
    }
}
