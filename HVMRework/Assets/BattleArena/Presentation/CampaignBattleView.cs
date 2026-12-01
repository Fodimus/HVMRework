using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        private sealed class BattleToken
        {
            public int Id, SummonInstance, FormationIndex, FigureForm;
            public RectTransform Root, Actor, Plate, HpFill, EnergyFill;
            public RawImage Photo;
            public RawImage CardPortrait, CardGlow, SkillFace;
            public Text Name, HpText, MovementStatus, StunStatus;
            public Text Ready;
            public FigureAnimation Figure;
            public float StartX, StartY, BarWidth, LastHealth, BodyHeight;
            public float DesiredX, Foot, DisplayX, LiftPixels;
            public Vector2 TravelStart;
            public RawImage LichRune;
            public RawImage StunRings;
            public bool EpisodeStunned;
            public float LichRuneExpires;
            public Button Ability;
            public Text AbilityText;
            public RectTransform AbilityEnergy;
            public float AbilityWidth;
        }

        private readonly List<BattleToken> allied = new List<BattleToken>();
        private readonly List<BattleToken> hostile = new List<BattleToken>();
        private RectTransform companionLayer, fieldLayer, plateLayer, abilities, effects;
        private readonly List<BattleToken> visibleTokens = new List<BattleToken>();
        private bool formationDirty;
        private RawImage backdropImage;
        private Texture2D loadedField;
        private string loadedFieldKey;
        private Text waveText, timerText, actionText, scoreText, bossHealthText;
        private string battleFieldKey;
        private int drawnWave;
        sealed class CompanionDisplay
        {
            public Text Clock;
            public RectTransform Marker;
            public RawImage Figure;
            public Texture2D IdleSheet,AttackSheet;
            public PetClip Clip;
        }
        CompanionDisplay alliedPet,hostilePet;

        CompanionDisplay PetDisplay(CombatPetCard card,bool isAlly)
        {
            if (card==null) return null;
            string prefix=isAlly ? "Pet" : "EnemyPet";
            var panel=Box(screen,prefix+"CombatPanel",isAlly ? 18 : Width-302,89,284,73,Navy).rectTransform;
            Picture(panel,"Portrait",5,5,63,63,card.Portrait,true);
            Label(panel,prefix+"CombatName",card.Name,77,3,199,31,20,isAlly ? Gold : Paper,bold:true);
            bool twoLines=card.Clock?.Contains("\n")==true;
            var display=new CompanionDisplay {Clock=Label(panel,prefix+"CombatClock","",77,twoLines ? 29 : 34,199,
                twoLines ? 42 : 32,twoLines ? 15 : 18,Paper)};
            AddPetFigure(display,card.Id,isAlly,prefix+"Figure");
            return display;
        }

        void UpdatePetDisplay(CompanionDisplay display,CombatPetCard card,bool isAlly)
        {
            if (display==null || card==null) return;
            AnimatePet(display,card,isAlly);
            display.Clock.text=card.Clock;
            var tokens=card.TargetAllied ? allied : hostile;
            var plate=card.TargetIndex>=0 && card.TargetIndex<tokens.Count ? tokens[card.TargetIndex].Plate : null;
            if (display.Marker && display.Marker.parent!=plate) { Drop(display.Marker); display.Marker=null; }
            if (display.Marker || !plate) return;
            display.Marker=Box(plate,isAlly ? "PetMineMarker" : "EnemyPetMineMarker",0,-44,44,44,isAlly ? Gold : HealthRed).rectTransform;
            var icon=Art("Pets/Mine");
            if (icon) Picture(display.Marker,"Icon",2,2,40,40,icon,true);
            else Label(display.Marker,"Mine","!",2,2,40,40,26,Navy,TextAnchor.MiddleCenter,true);
        }

        public void ShowPetMineBlast(bool targetAllied,int index)
        {
            var team=targetAllied ? allied : hostile;
            if (screenType!="Battle" || !effects || index<0 || index>=team.Count) return;
            var texture=Art("Pets/MineBlast");
            if (texture) StartCoroutine(PlayPetBlast(team[index],texture,"PetMineBlast"));
        }

        IEnumerator PlayPetBlast(BattleToken carrier,Texture2D texture,string effectName)
        {
            var layer=effects;
            int wave=drawnWave;
            var effect=Picture(layer,effectName,0,0,210,148,texture);
            effect.rectTransform.pivot=new Vector2(.5f,.5f);
            effect.rectTransform.anchoredPosition=new Vector2(carrier.StartX,-carrier.StartY);
            const float duration=.6f;
            for (float time=0; time<duration && effect && layer && wave==drawnWave; time+=Time.deltaTime)
            {
                int frame=Mathf.Min(8,(int)(9*time/duration));
                effect.uvRect=new Rect(frame%3/3f,(2-frame/3)/3f,1/3f,1/3f);
                yield return null;
            }
            if (effect) Destroy(effect.gameObject);
        }

        public void ShowBattle(BattlePage page)
        {
            if (page == null) throw new ArgumentNullException(nameof(page));
            bool newBattle=screenType!="Battle";
            if (newBattle || drawnWave!=page.Wave) waveTravelling=false;
            if(newBattle)
            {
                episodeHud = page.CampaignHud || page.ArenaOpponent!=null;
                Open("Battle");
                battleFieldKey=null;
                backdropImage=Picture(screen,"Battlefield",0,0,Width,Height,null);
                companionLayer=Area(screen,"Companions",0,0,Width,Height);
                fieldLayer=Area(screen,"Combatants",0,0,Width,Height);
                plateLayer=Area(screen,"CombatantStatus",0,0,Width,Height);
                alliedPet=PetDisplay(page.AllyPet,true);
                hostilePet=PetDisplay(page.EnemyPet,false);
                if (page.ArenaOpponent!=null)
                {
                    BuildArenaBattleHud(page);
                }
                else if (episodeHud)
                {
                    BuildEpisodeHud(page);
                }
                else
                {
                var header=Box(screen,"BattleHeader",0,0,Width,75,Navy).rectTransform;
                Box(header,"Border",0,73,Width,2,Brass);
                Label(header,"Stage",page.StageName,31,7,589,59,32,Paper,TextAnchor.MiddleLeft,true);
                waveText=Label(header,"Wave","",582,10,276,54,25,Gold,TextAnchor.MiddleCenter,true);
                scoreText=page.Score == null ? null : Label(header,"HydraSouls","",864,10,220,54,22,Gold,TextAnchor.MiddleCenter,true);
                bossHealthText=null;
                if (page.BossHealth != null)
                {
                    var status=Box(screen,"HydraHealth",Width-285,89,256,44,Navy).rectTransform;
                    bossHealthText=Label(status,"Value","",6,0,244,44,19,Paper,TextAnchor.MiddleCenter,true);
                }
                timerText=Label(header,"Timer","",1021,9,382,55,27,Paper,TextAnchor.MiddleRight,true);
                if (page.Replay)
                    ActionButton(header,"TournamentReplayExit","К таблице",1008,15,177,42,()=>ArenaReturn?.Invoke());
                else if (page.ArenaOpponent != null)
                    ActionButton(header,"ArenaForfeit","Сдаться",1008,15,177,42,()=>ArenaForfeit?.Invoke());
                var hud=Box(screen,"BattleControls",0,635,Width,175,Navy).rectTransform;
                Box(hud,"Border",0,0,Width,3,Brass);
                actionText=Label(hud,"Action","",20,4,1400,40,20,Muted,TextAnchor.MiddleCenter);
                abilities=Area(hud,"Ultimates",24,45,1392,130);
                }
                effects=Area(screen,"Feedback",0,0,Width,Height);
                allied.Clear();hostile.Clear();
            }
            else if (drawnWave != page.Wave)
            {
                Drop(effects);
                effects=Area(screen,"Feedback",0,0,Width,Height);
            }
            string field=string.IsNullOrEmpty(page.BackgroundKey)?"bg_ch_forest":page.BackgroundKey;
            if(battleFieldKey!=field)
            {
                battleFieldKey=field;
                var tex=LoadField(field);
                backdropImage.texture=tex;
                backdropImage.enabled=tex!=null;
                if(tex)
                {
                    float crop=Mathf.Clamp01(Width/Height*tex.height/tex.width);
                    backdropImage.uvRect=new Rect((1-crop)/2,0,crop,1);
                }
            }
            if (page.ArenaOpponent!=null) UpdateArenaBattleHud(page);
            else if (episodeHud) UpdateEpisodeHud(page);
            else waveText.text=page.ArenaOpponent ?? page.WaveCaption ?? (page.WaveCount>0?"Волна "+page.Wave+" / "+page.WaveCount:"Волна "+page.Wave);
            if (scoreText) scoreText.text = page.Score;
            if (bossHealthText) bossHealthText.text = page.BossHealth;
            int seconds=Mathf.CeilToInt(Mathf.Max(0,page.TimeRemaining));
            timerText.text=page.TimeRemaining>=0?string.Format("{0:00}:{1:00}",seconds/60,seconds%60):string.Empty;
            if (actionText) actionText.text=page.Message??string.Empty;
            var allies=page.Allies??Array.Empty<CombatCard>();
            var enemies=page.Enemies??Array.Empty<CombatCard>();
            bool newAllies = newBattle || !Matches(allied,allies);
            bool newEnemies = newBattle || drawnWave!=page.Wave || !Matches(hostile,enemies);
            if(newAllies) BuildTeam(allied,allies,true,page.FirstEpisode);
            else if (drawnWave != page.Wave)
                foreach (var token in allied) token.Figure?.ResetTravel();
            if(newEnemies) BuildTeam(hostile,enemies,false);
            if(newAllies || newEnemies) ReleaseUnusedFigureSheets(false);
            drawnWave=page.Wave;
            UpdateTeam(allied,allies); UpdateTeam(hostile,enemies);
            UpdatePetDisplay(alliedPet,page.AllyPet,true);
            UpdatePetDisplay(hostilePet,page.EnemyPet,false);
        }

        private Texture2D LoadField(string key)
        {
            if (loadedField && loadedFieldKey == key) return loadedField;
            string path = "BattleArena/Presentation/Fields/";
            var next = GameAssets.Load<Texture2D>(path + key) ?? GameAssets.Load<Texture2D>(path + "bg_ch_forest");
            if (loadedField && loadedField != next) GameAssets.Release(loadedField);
            loadedField = next;
            loadedFieldKey = key;
            return next;
        }

        private void ReleaseField()
        {
            if (loadedField) GameAssets.Release(loadedField);
            loadedField = null;
            loadedFieldKey = null;
        }

        private static bool Matches(List<BattleToken> tokens, CombatCard[] cards)
        {
            if(tokens.Count!=cards.Length) return false;
            for(int i=0;i<tokens.Count;i++)
                if(tokens[i].Id!=cards[i].Id || tokens[i].SummonInstance!=cards[i].SummonInstance ||
                    tokens[i].FigureForm!=cards[i].FigureForm) return false;
            return true;
        }

        private static void Drop(RectTransform rect)
        {
            rect.gameObject.SetActive(false);
            Destroy(rect.gameObject);
        }

        private void BuildTeam(List<BattleToken> tokens,CombatCard[] cards,bool isAllied,bool firstEpisodeLook=false)
        {
            for(int i=0;i<tokens.Count;i++)
            {
                Drop(tokens[i].Root);
                Drop(tokens[i].Plate);
            }
            tokens.Clear();
            if(isAllied)
                for(int i=abilities.childCount-1;i>=0;i--) Drop((RectTransform)abilities.GetChild(i));
            int rows=cards.Length<3?1:cards.Length>8?3:2;
            int columns=Mathf.Max(1,Mathf.CeilToInt(cards.Length/(float)rows));
            float slot=Mathf.Min(170,575f/columns), size=Mathf.Min(128,slot-8,242f/rows);
            float tileWidth=size+14;
            int commandCount = Array.FindAll(cards, c => c.SummonInstance == 0).Length;
            for(int i=0;i<cards.Length;i++)
            {
                var unit=cards[i];
                int row=i%rows,col=i/rows;
                float offset=(col+.5f-columns*.5f)*slot+(row%2==1?slot*.13f:0);
                float centerX=(isAllied?355:1085)+(isAllied?offset:-offset);
                float top=rows==1?249:rows==2?167+row*198:129+row*146;
                float baseHeight=rows==3?size*1.23f:size*1.37f;
                float bodyHeight=baseHeight*unit.VisualScale;
                if (episodeHud)
                {
                    // The first boss stands roughly one fifth taller than the same-height
                    // foreground Thunder rig, including his raised helmet and shoulder plates.
                    float stature=!isAllied && unit.Id==19 ? 1.2f : 1;
                    bodyHeight=screen.rect.height*.245f*unit.VisualScale*stature;
                }
                var root=Area(fieldLayer,(isAllied?"Ally":"Enemy")+i,centerX-tileWidth/2,top,tileWidth,bodyHeight+49);
                var visual=Area(root,"Actor",0,0,tileWidth,bodyHeight+49);
                var figure=Figure(visual,unit.Id,unit.FigureForm,!isAllied,tileWidth/2,bodyHeight+45,bodyHeight,i*.23f,
                    firstEpisodeLook || unit.StarterCostume);
                // Wave opponents are already standing when the camera reaches them.
                // A separate birth clip belongs to an actual in-battle summon.
                if (unit.SummonInstance!=0 && unit.Health>0) figure?.PlayReaction("birth");
                RawImage photo=null;
                if(figure==null)
                {
                    float portraitSize = size * unit.VisualScale;
                    photo=Portrait(visual,(tileWidth-portraitSize)/2,40+bodyHeight-baseHeight+size-portraitSize,portraitSize,unit.Portrait);
                }
                var plate=Area(plateLayer,(isAllied?"AllyStatus":"EnemyStatus")+i,centerX-tileWidth/2,top,tileWidth,40);
                var banner=Box(plate,"NamePlate",0,0,tileWidth,26,Panel).rectTransform;
                var title=Label(banner,"Name",unit.Name,3,0,tileWidth-6,25,17,Paper,TextAnchor.MiddleCenter,true);
                float barWidth=tileWidth-8;
                float barTop=26;
                var hBack=Box(plate,"Health",4,barTop,barWidth,9,Navy).rectTransform;
                var hp=Box(hBack,"Fill",0,0,barWidth,9,isAllied?HealthGreen:HealthRed).rectTransform;
                var eBack=Box(plate,"Energy",4,barTop+10,barWidth,4,Navy).rectTransform;
                var en=Box(eBack,"Fill",0,0,barWidth,4,EnergyBlue).rectTransform;
                var token=new BattleToken{Id=unit.Id,SummonInstance=unit.SummonInstance,FigureForm=unit.FigureForm,
                    FormationIndex=unit.SummonInstance!=0 ? unit.SummonerIndex : i,
                    Root=root,Actor=visual,Plate=plate,Photo=photo,Figure=figure,Name=title,HpFill=hp,EnergyFill=en,
                    BarWidth=barWidth,StartX=centerX,StartY=top+45+bodyHeight*.48f,LastHealth=unit.Health,BodyHeight=bodyHeight,
                    DesiredX=centerX,Foot=top+45+bodyHeight};
                token.MovementStatus=Label(plate,"PetMovementStatus","",0,41,tileWidth,22,15,Paper,TextAnchor.MiddleCenter,true);
                token.MovementStatus.gameObject.AddComponent<Shadow>().effectDistance=new Vector2(1.5f,-1.5f);
                token.MovementStatus.gameObject.SetActive(false);
                token.StunStatus=Label(plate,"StunStatus","Оглушение",0,-28,tileWidth,26,17,Gold,TextAnchor.MiddleCenter,true);
                token.StunStatus.gameObject.AddComponent<Shadow>().effectDistance=new Vector2(1.5f,-1.5f);
                token.StunStatus.gameObject.SetActive(unit.Stunned);
                if (episodeHud) BuildEpisodePlate(token, unit, isAllied);
                if(isAllied && unit.SummonInstance==0)
                {
                    token.Ready=Label(plate,"UltimateReady","УЛЬТА ГОТОВА",0,-28,tileWidth,26,15,Gold,TextAnchor.MiddleCenter,true);
                    token.Ready.gameObject.AddComponent<Shadow>().effectDistance=new Vector2(1.5f,-1.5f);
                    if (episodeHud) BuildEpisodeCard(token,unit,cards,commandCount);
                    else BuildAbility(token,unit,i,commandCount);
                }
                tokens.Add(token);
            }
            formationDirty = true;
        }

        private void BuildAbility(BattleToken token,CombatCard card,int index,int count)
        {
            float w=Mathf.Min(260,1392f/Mathf.Max(count,1))-7;
            float x=(1392-count*(w+7))/2+index*(w+7);
            var item=Box(abilities,"Ultimate"+card.Id,x,2,w,104,PanelLight);
            var host=item.rectTransform;
            float portrait=Mathf.Min(74,w*.31f);
            Portrait(host,3,9,portrait,card.Portrait);
            float left=portrait+8, texts=Mathf.Max(20,w-left-7);
            Label(host,"Name",card.Name,left,4,texts,30,21,Paper,TextAnchor.MiddleLeft,true);
            token.AbilityText=Label(host,"Skill",card.UltimateName,left,34,texts,29,17,Gold,TextAnchor.MiddleLeft,true);
            token.HpText=Label(host,"Health","",left,64,texts,25,15,Muted);
            token.AbilityWidth=w-12;
            var meter=Box(host,"Energy",6,94,token.AbilityWidth,5,Navy).rectTransform;
            token.AbilityEnergy=Box(meter,"Fill",0,0,token.AbilityWidth,5,EnergyBlue).rectTransform;
            token.Ability=ActionOn(item,()=>UltimateRequested?.Invoke(card.Id),card.CanUltimate);
        }

        private static void Fill(RectTransform rect,float value,float max,float width)
        {
            float fraction=max>0?Mathf.Clamp01(value/max):0;
            rect.SetSizeWithCurrentAnchors(RectTransform.Axis.Horizontal,width*fraction);
        }

        private void UpdateTeam(List<BattleToken> tokens,CombatCard[] cards)
        {
            for(int i=0;i<cards.Length;i++)
            {
                var c=cards[i];var t=tokens[i];
                t.MovementStatus.text=c.MovementStatus??string.Empty;
                t.MovementStatus.gameObject.SetActive(!string.IsNullOrEmpty(c.MovementStatus));
                t.StunStatus.gameObject.SetActive(c.Stunned && !episodeHud);
                if(episodeHud) UpdateEpisodeStun(t,c.Stunned && c.Health>0);
                Fill(t.HpFill,c.Health,c.MaxHealth,t.BarWidth);
                if (t.EnergyFill) Fill(t.EnergyFill,c.Energy,c.MaxEnergy,t.BarWidth);
                t.Figure?.SetAlive(c.Health>0);
                if(t.Photo) t.Photo.color=c.Health>0?Color.white:new Color32(106,108,115,195);
                t.Name.color=c.Health>0?Paper:Muted;
                if(t.Ability)
                {
                    t.Ability.interactable=c.CanUltimate && c.Health>0;
                    if (episodeHud) UpdateEpisodeCard(t, c);
                    else
                    {
                    t.Ready.enabled=t.Ability.interactable;
                    t.Ability.targetGraphic.color=c.CanUltimate?Teal:PanelLight;
                    t.AbilityText.text=string.IsNullOrEmpty(c.UltimateName)?"Способность":c.UltimateName;
                    t.AbilityText.color=c.CanUltimate?Gold:Muted;
                    t.HpText.text=string.Format("HP  {0} / {1}",Mathf.CeilToInt(c.Health),Mathf.CeilToInt(c.MaxHealth));
                    Fill(t.AbilityEnergy,c.Energy,c.MaxEnergy,t.AbilityWidth);
                    }
                }
                if(c.Health<t.LastHealth)
                {
                    t.Figure?.Hurt();
                    if(t.Photo && isActiveAndEnabled) StartCoroutine(FlashPortrait(t.Photo));
                }
                t.LastHealth=c.Health;
            }
        }

        private static IEnumerator FlashPortrait(RawImage pic)
        {
            if(!pic) yield break;
            pic.color=new Color32(255,156,135,255);
            yield return new WaitForSecondsRealtime(.10f);
            // State (including a death during the flash) comes from the next battle snapshot.
        }

        public void SetCombatPosition(bool isAlly, int index, float worldX, float worldY, float lift = 0)
        {
            var team = isAlly ? allied : hostile;
            if (screenType != "Battle" || index < 0 || index >= team.Count) return;
            var token = team[index];
            // Units in one simulation lane can share an exact coordinate; stagger their footprints.
            token.Figure?.ObservePosition(worldX,worldY,lift);
            // Summons enter beside their owner; the appended roster index is not another formation row.
            float depth = token.FormationIndex / 2;
            token.DesiredX = Mathf.Clamp(720 + worldX * 1.38f + (isAlly ? -1 : 1) * (29 + 43*depth), 103, 1337);
            token.Foot = Mathf.Clamp(455 - worldY * 1.8f + 19*depth, 260, 608);
            if (episodeHud)
            {
                float h=screen.rect.height;
                var point=EpisodeWorldGround(worldX,worldY);
                token.DesiredX=Mathf.Clamp(point.x+(isAlly?-1:1)*depth*21,-h*.15f,Width+h*.15f);
                token.Foot=Mathf.Clamp(-point.y+depth*4,h*.36f,h*.77f);
            }
            token.LiftPixels = token.BodyHeight * .27f * Mathf.Clamp01(lift);
            formationDirty = true;
        }

        private void ArrangeFormation()
        {
            if (!formationDirty) return;
            formationDirty = false;
            visibleTokens.Clear();
            visibleTokens.AddRange(allied);
            visibleTokens.AddRange(hostile);
            foreach (var token in visibleTokens) token.DisplayX=token.DesiredX;
            visibleTokens.Sort((a,b)=>a.DesiredX.CompareTo(b.DesiredX));
            // Separate overlapping silhouettes in the projection only. Their simulation positions stay exact.
            for (int pass=0; !episodeHud && pass<4; pass++)
                for(int i=0;i<visibleTokens.Count;i++)
                    for(int j=i+1;j<visibleTokens.Count;j++)
                    {
                        var a=visibleTokens[i]; var b=visibleTokens[j];
                        float vertical=Mathf.Abs(a.Foot-b.Foot);
                        float minimum=(a.Root.sizeDelta.x+b.Root.sizeDelta.x)*.52f
                            * Mathf.Clamp01(1-Mathf.Max(0,vertical-36)/200);
                        float adjustment=(minimum-b.DisplayX+a.DisplayX)*.5f;
                        if(adjustment<=0) continue;
                        a.DisplayX=Mathf.Max(78,a.DisplayX-adjustment);
                        b.DisplayX=Mathf.Min(Width-78,b.DisplayX+adjustment);
                    }
            visibleTokens.Sort((a,b)=>a.Foot.CompareTo(b.Foot));
            for(int i=0;i<visibleTokens.Count;i++)
            {
                var t=visibleTokens[i];
                float top=t.Foot-t.BodyHeight-45-t.LiftPixels;
                var position=new Vector2(t.DisplayX-t.Root.sizeDelta.x/2,-top);
                t.Root.anchoredPosition=position;
                t.Root.SetSiblingIndex(i);
                t.Plate.anchoredPosition=position;
                if(episodeHud && t.LastHealth<=0) t.Plate.gameObject.SetActive(false);
                t.StartX=t.DisplayX;
                t.StartY=top+45+t.BodyHeight*.48f;
            }
        }

        public void ShowAttackStarted(bool isAlly, int index, int skillId = 0, float castSeconds = 0, string action = null)
        {
            var team = isAlly ? allied : hostile;
            if (screenType=="Battle" && index>=0 && index<team.Count) team[index].Figure?.StartAction(skillId, castSeconds, action);
        }

        public void ShowCastInterrupted(bool isAlly, int index)
        {
            var team = isAlly ? allied : hostile;
            if (screenType=="Battle" && index>=0 && index<team.Count) team[index].Figure?.CancelAction();
        }

        public void ShowCombatAction(bool actorAllied,int actorIndex,bool targetAllied,int targetIndex,
            float amount,bool healing,bool ultimate,bool critical=false)
        {
            if(screenType!="Battle" || !effects || !isActiveAndEnabled) return;
            var actors=actorAllied?allied:hostile;
            var targets=targetAllied?allied:hostile;
            if(actorIndex<0||actorIndex>=actors.Count||targetIndex<0||targetIndex>=targets.Count) return;
            var a=actors[actorIndex];var b=targets[targetIndex];
            if(episodeHud)
            {
                if(amount>0)
                {
                    var end=new Vector2(b.StartX,b.Foot-b.BodyHeight);
                    if(healing) StartCoroutine(FloatAmount(effects,end,"+"+Mathf.CeilToInt(amount),HealthGreen,25));
                    else StartCoroutine(FloatDamage(effects,end,amount,critical));
                }
                return;
            }
            StartCoroutine(PlayAction(a,b,amount,healing,ultimate,critical));
        }

        private IEnumerator PlayAction(BattleToken a,BattleToken b,float amount,bool healing,bool ultimate,bool critical)
        {
            var layer=effects;
            var start=new Vector2(a.StartX,a.StartY);
            var end=new Vector2(b.StartX,b.StartY);
            Color color=healing?HealthGreen:ultimate?Gold:Paper;
            var shot=Box(layer,"Attack",start.x,start.y,ultimate?31:16,ultimate?10:5,color);
            var tr=shot.rectTransform;
            tr.localRotation=Quaternion.Euler(0,0,-Mathf.Atan2(end.y-start.y,end.x-start.x)*Mathf.Rad2Deg);
            float t=0;
            while(t<.19f && tr && layer && layer.gameObject.activeInHierarchy)
            {
                Vector2 pos=Vector2.Lerp(start,end,t/.19f);
                tr.anchoredPosition=new Vector2(pos.x,-pos.y);
                t+=Time.unscaledDeltaTime;
                yield return null;
            }
            if(tr) Destroy(tr.gameObject);
            if(!layer || !layer.gameObject.activeInHierarchy || amount<=0) yield break;
            if (healing) yield return FloatAmount(layer,end,"+"+Mathf.CeilToInt(amount),color,ultimate?37:29);
            else yield return FloatDamage(layer,end,amount,critical);
        }

        private IEnumerator FloatDamage(RectTransform layer,Vector2 target,float amount,bool critical)
        {
            string value = (critical ? "Крит! −" : "−") + Mathf.CeilToInt(amount);
            return FloatAmount(layer,target,value,critical ? Gold : episodeHud ? new Color32(249,87,56,255) : Paper,
                episodeHud ? (critical ? 27 : 23) : (critical ? 34 : 29),critical ? "CriticalDamage" : "Amount");
        }

        public void ShowEnergyChange(bool isAlly,int index,float delta)
        {
            var group=isAlly ? allied : hostile;
            if(screenType!="Battle" || !effects || index<0 || index>=group.Count) return;
            var fighter=group[index];
            string label=(delta>0 ? "+" : "−")+Mathf.RoundToInt(Mathf.Abs(delta))+" эн.";
            StartCoroutine(FloatAmount(effects,new Vector2(fighter.StartX,fighter.StartY-22),label,EnergyBlue,25));
        }

        public void ShowResourceGain(bool isAlly,int index,float amount,bool energy,bool lifeSteal)
        {
            var team=isAlly ? allied : hostile;
            if (screenType!="Battle" || !effects || !isActiveAndEnabled || index<0 || index>=team.Count || amount<=0) return;
            var fighter=team[index];
            string value=amount<.005f ? "<0,01" : amount.ToString("0.##",System.Globalization.CultureInfo.GetCultureInfo("ru-RU"));
            string label=energy ? "RecoveryEnergy" : lifeSteal ? "LifeStealAmount" : "RecoveryHealth";
            StartCoroutine(FloatAmount(effects,new Vector2(fighter.StartX,fighter.StartY-14),
                "+"+value+(energy ? " эн." : " HP"),energy ? EnergyBlue : HealthGreen,25,label));
        }

        public void ShowPeriodicDamage(bool targetAllied, int index, float amount)
        {
            var targets = targetAllied ? allied : hostile;
            if (screenType != "Battle" || !effects || index < 0 || index >= targets.Count || amount <= 0) return;
            var target = targets[index];
            StartCoroutine(FloatAmount(effects, new Vector2(target.StartX + 18, target.StartY + 32),
                "−" + Mathf.CeilToInt(amount), new Color32(237, 176, 255, 255), 28, "PeriodicAmount"));
        }

        public void ShowPhysicalMiss(bool targetAllied,int index)
        {
            var team=targetAllied ? allied : hostile;
            if (screenType!="Battle" || !effects || index<0 || index>=team.Count) return;
            var target=team[index];
            StartCoroutine(FloatAmount(effects,new Vector2(target.StartX,target.StartY-10),
                "Промах",new Color32(159,224,255,255),26,"PhysicalMiss"));
        }

        private IEnumerator FloatAmount(RectTransform layer,Vector2 end,string text,Color color,int fontSize,string labelName="Amount")
        {
            float width=labelName=="CriticalDamage" ? 280 : 146;
            var number=Label(layer,labelName,text,end.x-width/2,end.y-53,width,48,fontSize,color,TextAnchor.MiddleCenter,true);
            float top=FindNumberTop(layer,number,end.x,end.y-53);
            var shadow=number.gameObject.AddComponent<Shadow>();
            shadow.effectDistance=new Vector2(2,-2);
            float t=0;
            while(t<.67f && number && layer && layer.gameObject.activeInHierarchy)
            {
                number.rectTransform.anchoredPosition=new Vector2(end.x-width/2,-top+t*65);
                color.a=1-Mathf.Clamp01((t-.39f)/.28f);
                number.color=color;
                t+=Time.unscaledDeltaTime;
                yield return null;
            }
            if(number) Destroy(number.gameObject);
        }

        private static float FindNumberTop(RectTransform layer,Text number,float centerX,float preferred)
        {
            float halfWidth=number.preferredWidth/2;
            float best=preferred;
            int fewest=int.MaxValue;
            for(int slot=0;slot<9;slot++)
            {
                int row=(slot+1)/2*(slot%2==0 ? -1 : 1);
                float top=preferred+row*44;
                if(top<72 || top>layer.rect.height-200) continue;
                int overlaps=0;
                for(int i=0;i<layer.childCount;i++)
                {
                    if(!layer.GetChild(i).TryGetComponent<Text>(out var other) || other==number || other.color.a<.15f) continue;
                    var rect=other.rectTransform;
                    if(Mathf.Abs(top+rect.anchoredPosition.y)>=40) continue;
                    float x=rect.anchoredPosition.x+rect.rect.width/2;
                    if(Mathf.Abs(centerX-x)<halfWidth+other.preferredWidth/2+6) overlaps++;
                }
                if(overlaps==0) return top;
                if(overlaps<fewest) { fewest=overlaps; best=top; }
            }
            return best;
        }
    }
}
