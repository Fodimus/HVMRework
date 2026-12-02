using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class GuildEntryView
    {

        readonly CampaignCanvas core;
        internal GuildEntryView(CampaignCanvas core) => this.core = core;
        internal         static GuildSearchOptions InitialSearch() => new GuildSearchOptions { Region="any",MinMembers=1,MaxMembers=GuildEntryRules.Capacity,Type=-1 };
        internal GuildSearchOptions guildFilters=InitialSearch(),filterDraft;
        internal string guildRegion="any",entryHint="",previewId;
        internal GuildInfo previewGuild;
        internal GuildEntryPage entryPage;
        internal int guildEntryType,guildMinFame,entryPlayerFame;
        internal bool guildSearched;
        internal bool editingGuildSettings;
        internal float guildListPosition=1;
        public event Action<string> GuildPreviewRequested;
        public event Action<string,bool> GuildApplicationReviewed;
        public event Action<string,string,int,int,string,int,int> GuildEdited;
        public string PendingGuildPreview => entryPage==GuildEntryPage.Detail?previewId:core.GuildRecruitmentView.advertisementDetails?.guild?.id;

        internal void BeginGuildEditor(GuildInfo guild,Action redraw)
        {
            editingGuildSettings=true; entryPage=GuildEntryPage.Main; entryHint="";
            core.GuildView.guildNameDraft=guild.name; core.GuildView.guildDescription=guild.description??"";
            guildRegion=guild.region??"any"; guildEntryType=guild.entryType; guildMinFame=guild.minFame;
            core.GuildView.guildBackground=guild.badgeBackground;core.GuildView.guildEmblem=guild.badgeEmblem;
            redraw();
        }

        public void EndGuildEditor(){editingGuildSettings=false;entryPage=GuildEntryPage.Main;entryHint="";}

        public void ResetGuildEntry()
        {
            entryPage=GuildEntryPage.Main;
            editingGuildSettings=false;
            if(core.GuildView.selectedGuild==null) core.GuildView.guildTab=GuildTab.Join;
            previewId=null; previewGuild=null;
            core.GuildView.guildQuery=entryHint=""; guildSearched=false; guildListPosition=1;
            guildFilters=InitialSearch();
            core.GuildView.guildNameDraft=core.GuildView.guildDescription="";
            guildRegion="any"; guildEntryType=guildMinFame=0; core.GuildView.guildBackground=17; core.GuildView.guildEmblem=1;
        }

        public void CompleteGuildPreview(GuildInfo guild)
        {
            if(entryPage==GuildEntryPage.Detail && guild?.id==previewId) previewGuild=guild;
            if(core.GuildRecruitmentView.advertisementDetails?.guild?.id==guild?.id && guild!=null) core.GuildRecruitmentView.advertisementDetails.guild=guild;
        }

        internal bool BackGuildEntry()
        {
            if(entryPage==GuildEntryPage.Main) return false;
            entryPage=entryPage==GuildEntryPage.FilterRegion?GuildEntryPage.Filters:GuildEntryPage.Main;
            previewId=null; previewGuild=null; entryHint="";
            return true;
        }

        internal void DrawGuildEntry(GuestIdentity player,GuildInfo[] results,GuildRecruitmentFeed feed,string message,bool busy,Action back,Action redraw)
        {
            entryPlayerFame=player.fame;
            if(entryPage==GuildEntryPage.Detail)
            {
                DrawGuildPreview(message,busy,back);
                return;
            }
            var p=core.GameWindowsPart.OpenGameWindow("Guilds",editingGuildSettings?"GuildSettingsWindow":core.GuildView.guildTab==GuildTab.Create?"GuildCreateWindow":"GuildEntryWindow",
                480,editingGuildSettings?301:320,back);
            void Tab(GuildTab tab,string id,string label,int x)
            {
                core.GameWindowsPart.WindowButton(p,id,label,core.GuildView.guildTab==tab?"TabActive":"Tab",x,5,110,27,()=>
                {
                    if(core.GuildView.guildTab==tab) return;
                    core.GuildView.guildTab=tab; entryHint=""; guildListPosition=1;
                    if(tab==GuildTab.Join){guildSearched=false; core.GuildView.GuildSearchRequested?.Invoke("");}
                    else if(tab==GuildTab.Recruitment) core.GuildRecruitmentView.GuildRecruitmentRequested?.Invoke();
                    else { if(tab==GuildTab.Search) guildSearched=false; redraw(); }
                },!busy);
            }
            if(editingGuildSettings) core.FirstEpisodePart.EpisodeModalText(p,"Heading","Изменить альянс",36,2,408,27,15);
            else
            {
                Tab(GuildTab.Create,"GuildCreateTab","Создать альянс",8);
                Tab(GuildTab.Join,"GuildJoinTab","Вступить в альянс",118);
                Tab(GuildTab.Recruitment,"GuildRecruitTab","Вербовка",228);
                Tab(GuildTab.Search,"GuildSearchTab","Поиск альянсов",338);
            }
            if(!busy)
            {
                if(editingGuildSettings || core.GuildView.guildTab==GuildTab.Create) DrawGuildCreation(p,redraw);
                else if(core.GuildView.guildTab==GuildTab.Recruitment) core.GuildRecruitmentView.DrawRecruitmentBoard(p,feed,false,redraw);
                else DrawGuildResults(p,results,redraw);
            }
            if(!string.IsNullOrEmpty(message) || !string.IsNullOrEmpty(entryHint))
            {
                var strip=core.GameWindowsPart.WindowArt(p,"GuildEntryLine",13,249,454,24);
                core.FirstEpisodePart.EpisodeModalText(strip.rectTransform,"Status",string.IsNullOrEmpty(message)?entryHint:message,4,0,446,24,10);
                if(!busy && !string.IsNullOrEmpty(message))
                    core.GameWindowsPart.WindowButton(p,"Refresh","Обновить","Blue",13,279,90,28,()=>core.GuildView.GuildRefresh?.Invoke());
            }
            if(entryPage==GuildEntryPage.Badge)
                DrawGuildBadgePicker(EntryOverlay(p,"GuildEntryBadgeWindow",292,261,back),back,redraw);
            if(entryPage==GuildEntryPage.Filters || entryPage==GuildEntryPage.FilterRegion)
            {
                var filters=EntryOverlay(p,"GuildSearchSettings",373,252,back);
                DrawGuildFilters(filters,redraw);
                if(entryPage==GuildEntryPage.FilterRegion) DrawGuildRegions(filters,true,back,redraw);
            }
            else if(entryPage==GuildEntryPage.CreateRegion) DrawGuildRegions(p,false,back,redraw);
            if(!busy && entryPage==GuildEntryPage.Main && (core.GuildView.guildTab==GuildTab.Join || core.GuildView.guildTab==GuildTab.Search) &&
                string.IsNullOrEmpty(message) && (results?.Any(g=>g.applied)??false))
                core.GameWindowsPart.WindowButton(p,"Refresh","Обновить","Blue",13,279,90,28,()=>core.GuildView.GuildRefresh?.Invoke());
        }

        internal RectTransform EntryOverlay(RectTransform parent,string skin,float w,float h,Action back)
        {
            var group=parent.GetComponent<CanvasGroup>()??parent.gameObject.AddComponent<CanvasGroup>();
            group.interactable=group.blocksRaycasts=false;
            var shade=UiWidgets.Box(core.screen,"EntryShade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color(0,0,0,.67f));
            UiWidgets.ActionOn(shade,back,true).transition=Selectable.Transition.None;
            var overlay=UiWidgets.Area(core.screen,"GuildEntryOverlay",(CampaignCanvas.Width-w*FirstEpisodePart.EpisodeScale)/2,(CampaignCanvas.Height-h*FirstEpisodePart.EpisodeScale)/2,w,h);
            overlay.localScale=new Vector3(FirstEpisodePart.EpisodeScale,FirstEpisodePart.EpisodeScale,1);
            core.GameWindowsPart.WindowArt(overlay,skin,0,0,w,h).raycastTarget=true;
            if(skin!="GuildRegionWindow")
            {
                var face=core.FirstEpisodePart.EpisodeArt(overlay,"CloseButton",w-29,4,25,26);
                core.FirstEpisodePart.EpisodeArt(overlay,"Cross",w-24,8,15,16);
                core.FirstEpisodePart.EpisodeClick(overlay,"Back",w-29,4,25,26,back,face:face);
            }
            return overlay;
        }

        internal 
        static int Cycle(int value,int step,int maximum,int minimum=0) =>
            minimum+(value-minimum+step+maximum-minimum+1)%(maximum-minimum+1);

        internal void GuildValue(RectTransform p,string id,string value,float x,float y,float w)
        {
            core.GameWindowsPart.WindowArt(p,"GuildEntryLine",x,y,w,26);
            core.FirstEpisodePart.EpisodeModalText(p,id,value,x+2,y,w-4,26,11,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce).supportRichText=false;
        }

        internal void EntryStep(RectTransform p,string id,string skin,float x,float y,Action action,bool enabled=true)
        {
            var face=core.GameWindowsPart.WindowArt(p,"GuildEntry"+skin,x,y,28,28);
            if(!enabled) face.color=new Color(.55f,.55f,.55f);
            core.FirstEpisodePart.EpisodeClick(p,id,x,y,28,28,action,enabled,face);
        }

        internal void DrawGuildCreation(RectTransform p,Action redraw)
        {
            bool edit=editingGuildSettings;
            int dy=edit?-8:0, lower=edit?28:0;
            void Label(string id,string text,int y) =>
                core.FirstEpisodePart.EpisodeModalText(p,id,text,13,y,134,28,12,TextAnchor.MiddleRight);
            Label("NameCaption","Название:",48+dy);
            if(edit) GuildValue(p,"GuildFixedName",core.GuildView.guildNameDraft,153,49+dy,300);
            else core.GuildView.GuildInput(p,"GuildQuery",153,49,300,core.GuildView.guildNameDraft,"",20,s=>core.GuildView.guildNameDraft=s);
            Label("BadgeCaption","Герб:",84+dy);
            core.GuildView.GuildBadge(p,core.GuildView.guildBackground,core.GuildView.guildEmblem,153,81+dy,28);
            core.GameWindowsPart.WindowButton(p,"ChangeBadge","Изменить","Green",203,84+dy,98,28,()=>
            {
                core.GuildView.previewBackground=core.GuildView.guildBackground; core.GuildView.previewEmblem=core.GuildView.guildEmblem; entryPage=GuildEntryPage.Badge;redraw();
            });
            Label("DescriptionCaption","Описание:",120+dy);
            core.GuildView.GuildInput(p,"GuildDescription",153,120+dy,300,core.GuildView.guildDescription,"",150,s=>core.GuildView.guildDescription=s,edit?68:32);
            Label("RegionCaption","Язык:",160+lower);
            GuildValue(p,"GuildRegionValue",GuildEntryRules.Language(guildRegion),183,161+lower,140);
            void Region(int delta)
            {
                guildRegion=GuildEntryRules.Regions[Cycle(Array.IndexOf(GuildEntryRules.Regions,guildRegion),delta,GuildEntryRules.Regions.Length-1)];
                redraw();
            }
            EntryStep(p,"GuildRegionPrev","Prev",153,160+lower,()=>Region(-1));
            EntryStep(p,"GuildRegionNext","Next",324,160+lower,()=>Region(1));
            core.GameWindowsPart.WindowButton(p,"GuildChooseRegion","Изменить",edit?"Blue":"Green",355,160+lower,98,28,()=>{entryPage=GuildEntryPage.CreateRegion;redraw();});
            Label("TypeCaption","Тип:",196+lower);
            GuildValue(p,"GuildTypeValue",GuildEntryRules.TypeName(guildEntryType),183,197+lower,140);
            EntryStep(p,"GuildTypePrev","Left",153,196+lower,()=>{guildEntryType=Cycle(guildEntryType,-1,2);redraw();});
            EntryStep(p,"GuildTypeNext","Right",324,196+lower,()=>{guildEntryType=Cycle(guildEntryType,1,2);redraw();});
            Label("FameCaption","Минимальный рейтинг:",232+lower);
            GuildValue(p,"GuildMinFame",guildMinFame.ToString(),183,233+lower,140);
            EntryStep(p,"GuildFameMinus","Minus",153,232+lower,()=>{guildMinFame=100*Cycle(guildMinFame/100,-1,GuildEntryRules.MaxMinFame/100);redraw();});
            EntryStep(p,"GuildFamePlus","Plus",324,232+lower,()=>{guildMinFame=100*Cycle(guildMinFame/100,1,GuildEntryRules.MaxMinFame/100);redraw();});
            core.GameWindowsPart.WindowButton(p,edit?"SaveGuildSettings":"Create",edit?"Сохранить":"Создать альянс","Green",edit?354:304,edit?260:279,edit?113:150,28,()=>
            {
                if(!edit && core.GuildView.guildNameDraft.Trim().Length<3){entryHint="Введите название длиной от 3 до 20 символов.";redraw();return;}
                entryHint="";
                (edit?GuildEdited:core.GuildView.GuildCreateRequested)?.Invoke(core.GuildView.guildNameDraft,core.GuildView.guildDescription,core.GuildView.guildBackground,core.GuildView.guildEmblem,guildRegion,guildEntryType,guildMinFame);
            });
        }

        internal 
        static Rect BadgeUV(int number) => new Rect((number-1)%8/8f,(4-(number-1)/8)/5f,1/8f,1/5f);
        internal void DrawGuildBadgeLayers(RectTransform p,int bg,int fg,float x,float y,float w)
        {
            bool mini=w==28;
            float scale=w/62,layerSize=mini?28:64*scale;
            void Layer(string name,int value,int max)
            {
                if(value<=0 || value>max) return;
                core.GameWindowsPart.WindowArt(p,name,mini?x:x-scale,y+(mini?3:6*scale),layerSize,layerSize).uvRect=BadgeUV(value);
            }
            Layer("GuildBadgesBG",bg,37); Layer("GuildBadgesFG",fg,36);
            core.GameWindowsPart.WindowArt(p,mini?"GuildEntryMiniFrame":"GuildBadgeFrame",x,y,w,mini?34:75*scale);
        }

        internal void DrawGuildBadgePicker(RectTransform p,Action back,Action redraw)
        {
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Выбор герба",22,2,246,26,15);
            void Layer(bool bg,string id,string label,int value,int other,int count,int y)
            {
                core.FirstEpisodePart.EpisodeModalText(p,id+"Caption",label,19,y,100,28,12,TextAnchor.MiddleRight);
                core.GameWindowsPart.WindowArt(p,"GuildEntryLine",159,y,58,28);
                if(value==0) core.FirstEpisodePart.EpisodeModalText(p,id+"Empty","Нет",159,y,58,28,11,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
                else
                {
                    float size=bg?22:24;
                    var image=core.GameWindowsPart.WindowArt(p,bg?"GuildSwatchesBG":"GuildSwatchesFG",bg?177:175,y+2,size,size);
                    image.name=id+"Value";image.uvRect=BadgeUV(value);
                }
                void Step(int direction)
                {
                    int next=Cycle(value,direction,count,other==0?1:0);
                    if(bg) {core.GuildView.previewBackground=next;if(next>=1 && next<=16) core.GuildView.previewEmblem=0;}
                    else core.GuildView.previewEmblem=next;
                    redraw();
                }
                EntryStep(p,id+"Prev","Prev",129,y,()=>Step(-1));
                EntryStep(p,id+"Next","Next",219,y,()=>Step(1));
            }
            Layer(true,"BadgeBackground","Фон:",core.GuildView.previewBackground,core.GuildView.previewEmblem,37,47);
            Layer(false,"BadgeEmblem","Эмблема:",core.GuildView.previewEmblem,core.GuildView.previewBackground,36,83);
            core.FirstEpisodePart.EpisodeModalText(p,"PreviewCaption","Предпросмотр:",13,155,100,28,12,TextAnchor.MiddleRight);
            core.GuildView.GuildBadge(p,core.GuildView.previewBackground,core.GuildView.previewEmblem,156,131,62);
            core.GameWindowsPart.WindowButton(p,"BadgeConfirm","Применить","Green",159,220,120,28,()=>
            {core.GuildView.guildBackground=core.GuildView.previewBackground;core.GuildView.guildEmblem=core.GuildView.previewEmblem;back();});
        }

        internal bool CanSeekAdmission(GuildInfo g) => !g.applied && g.entryType!=GuildEntryRules.Closed &&
            g.memberCount<GuildEntryRules.Capacity && entryPlayerFame>=g.minFame;

        internal 
        static string AdmissionLabel(GuildInfo g) => g.applied?"Заявка подана":
            g.entryType==GuildEntryRules.ByRequest?"Заявка":g.entryType==GuildEntryRules.Closed?"Закрыт":"Вступить";

        internal void DrawGuildResults(RectTransform p,GuildInfo[] results,Action redraw)
        {
            bool search=core.GuildView.guildTab==GuildTab.Search;
            if(search)
            {
                core.GameWindowsPart.WindowButton(p,"GuildParameters","Параметры","Blue",13,36,98,28,()=>
                {filterDraft=guildFilters;entryPage=GuildEntryPage.Filters;redraw();});
                var input=core.GuildView.GuildInput(p,"GuildQuery",113,37,254,core.GuildView.guildQuery,"Название альянса",48,s=>core.GuildView.guildQuery=s);
                void Search()
                {
                    if(string.IsNullOrWhiteSpace(core.GuildView.guildQuery)){entryHint="Введите название альянса.";redraw();return;}
                    entryHint="";guildListPosition=1;guildSearched=true;core.GuildView.GuildSearchRequested?.Invoke(core.GuildView.guildQuery.Trim());
                }
                input.onSubmit.AddListener(s=>Search());
                core.GameWindowsPart.WindowButton(p,"Search","Искать","Green",369,36,98,28,Search);
                if(!guildSearched) return;
            }
            var rows=results??Array.Empty<GuildInfo>();
            if(search) rows=rows.Where(guildFilters.Matches).ToArray();
            float y=search?72:36;
            var list=core.UiWidgets.Scroll(p,"SearchResults",13,y,467,307-y,rows.Length*34);
            if(rows.Length==0) core.FirstEpisodePart.EpisodeModalText(list.content,"Empty","Альянсы не найдены",5,44,444,32,13);
            for(int i=0;i<rows.Length;i++)
            {
                var g=rows[i]; float top=i*34;
                var bg=core.GameWindowsPart.WindowArt(list.content,"RecruitmentCell",0,top+1,454,32);
                core.GuildView.GuildBadge(list.content,g.badgeBackground,g.badgeEmblem,9,top-1,28);
                core.FirstEpisodePart.EpisodeModalText(list.content,"GuildName"+i,g.name,45,top,132,34,12,TextAnchor.MiddleLeft).supportRichText=false;
                void Pair(string id,string caption,string value,int x,int dx,int w,int dy)
                {
                    core.FirstEpisodePart.EpisodeModalText(list.content,id+"Label"+i,caption,x,top+dy,dx-1,12,8,TextAnchor.MiddleLeft);
                    core.FirstEpisodePart.EpisodeModalText(list.content,id+i,value,x+dx,top+dy,w,12,9,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                }
                Pair("GuildLanguage","Язык:",GuildEntryRules.Language(g.region),182,35,69,5);
                Pair("GuildEntryType","Тип:",GuildEntryRules.TypeName(g.entryType),182,35,69,17);
                Pair("GuildMinRating","Мин. рейтинг:",g.minFame.ToString(),291,53,33,5);
                Pair("GuildMemberCount","Участники:",g.memberCount+"/"+GuildEntryRules.Capacity,291,53,33,17);
                core.FirstEpisodePart.EpisodeClick(list.content,"GuildInfo"+i,0,top,378,34,()=>
                {
                    guildListPosition=list.verticalNormalizedPosition;previewId=g.id;previewGuild=g;entryPage=GuildEntryPage.Detail;
                    GuildPreviewRequested?.Invoke(g.id);
                },face:bg);
                core.GameWindowsPart.WindowButton(list.content,"Join"+i,AdmissionLabel(g),"Green",380,top+4,70,28,
                    ()=>core.GuildView.GuildJoinRequested?.Invoke(g.id),CanSeekAdmission(g));
            }
            Canvas.ForceUpdateCanvases();
            list.verticalNormalizedPosition=guildListPosition;
        }

        internal void DrawGuildFilters(RectTransform p,Action redraw)
        {
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Параметры поиска",23,2,327,27,15);
            void Caption(string id,string value,int y) => core.FirstEpisodePart.EpisodeModalText(p,id,value,7,y,127,28,11,TextAnchor.MiddleRight);
            Caption("RegionCaption","Язык:",41);
            GuildValue(p,"FilterRegion",GuildEntryRules.Language(filterDraft.Region),140,42,120);
            core.GameWindowsPart.WindowButton(p,"GuildChooseRegion","Изменить","Green",262,41,98,28,()=>{entryPage=GuildEntryPage.FilterRegion;redraw();});
            Caption("MinMembersCaption","Участники, от",75);
            core.FirstEpisodePart.EpisodeModalText(p,"To","до",230,75,20,28,11);
            GuildValue(p,"FilterMinMembers",filterDraft.MinMembers.ToString(),170,76,30);
            GuildValue(p,"FilterMaxMembers",filterDraft.MaxMembers.ToString(),280,76,30);
            EntryStep(p,"MembersMinMinus","Minus",140,75,()=>{filterDraft.MinMembers--;redraw();},filterDraft.MinMembers>1);
            EntryStep(p,"MembersMinPlus","Plus",202,75,()=>{filterDraft.MinMembers++;redraw();},filterDraft.MinMembers<filterDraft.MaxMembers);
            EntryStep(p,"MembersMaxMinus","Minus",250,75,()=>{filterDraft.MaxMembers--;redraw();},filterDraft.MaxMembers>filterDraft.MinMembers);
            EntryStep(p,"MembersMaxPlus","Plus",312,75,()=>{filterDraft.MaxMembers++;redraw();},filterDraft.MaxMembers<GuildEntryRules.Capacity);
            Caption("TypeCaption","Тип:",109);
            GuildValue(p,"FilterType",GuildEntryRules.TypeName(filterDraft.Type),170,110,140);
            EntryStep(p,"FilterTypePrev","Left",140,109,()=>{filterDraft.Type=Cycle(filterDraft.Type,-1,2,-1);redraw();});
            EntryStep(p,"FilterTypeNext","Right",310,109,()=>{filterDraft.Type=Cycle(filterDraft.Type,1,2,-1);redraw();});
            Caption("MinFameCaption","Минимальный рейтинг:",143);
            GuildValue(p,"FilterMinFame",filterDraft.MinFame.ToString(),170,144,140);
            EntryStep(p,"FilterFameMinus","Minus",140,143,()=>{filterDraft.MinFame=100*Cycle(filterDraft.MinFame/100,-1,135);redraw();});
            EntryStep(p,"FilterFamePlus","Plus",310,143,()=>{filterDraft.MinFame=100*Cycle(filterDraft.MinFame/100,1,135);redraw();});
            Caption("GuildFameCaption","Рейтинг альянса:",177);
            GuildValue(p,"GuildFameUnavailable","—",170,176,140);
            EntryStep(p,"TotalFameMinus","Minus",140,177,null,false);
            EntryStep(p,"TotalFamePlus","Plus",310,177,null,false);
            core.GameWindowsPart.WindowButton(p,"ApplyGuildSearch","Искать","Green",136,211,100,28,()=>
            {
                guildFilters=filterDraft;entryPage=GuildEntryPage.Main;guildListPosition=1;entryHint="";
                if(string.IsNullOrWhiteSpace(core.GuildView.guildQuery)){guildSearched=false;redraw();}
                else { guildSearched=true;core.GuildView.GuildSearchRequested?.Invoke(core.GuildView.guildQuery.Trim()); }
            });
        }

        internal void DrawGuildRegions(RectTransform parent,bool search,Action back,Action redraw)
        {
            var popup=EntryOverlay(parent,"GuildRegionWindow",130,130,back);
            var list=core.UiWidgets.Scroll(popup,"GuildRegions",5,5,120,120,28*GuildEntryRules.Regions.Length);
            for(int i=0;i<GuildEntryRules.Regions.Length;i++)
            {
                string value=GuildEntryRules.Regions[i];
                var face=core.GameWindowsPart.WindowArt(list.content,"RecruitmentCell",0,28*i,120,28);
                bool active=(search?filterDraft.Region:guildRegion)==value;
                core.FirstEpisodePart.EpisodeModalText(list.content,"Language"+i,GuildEntryRules.Language(value),0,28*i,120,28,11,
                    TextAnchor.MiddleCenter,active?CampaignCanvas.Gold:Color.white);
                core.FirstEpisodePart.EpisodeClick(list.content,"GuildLanguage"+i,0,28*i,120,28,()=>
                {
                    if(search) filterDraft.Region=value; else guildRegion=value;
                    entryPage=search?GuildEntryPage.Filters:GuildEntryPage.Main;redraw();
                },face:face);
            }
        }

        internal void DrawGuildPreview(string message,bool busy,Action back)
        {
            var p=core.GameWindowsPart.OpenGameWindow("Guilds","GuildEntryDetail",480,320,back);
            var g=previewGuild;
            if(g==null)return;
            core.GameWindowsPart.WindowArt(p,"TabActive",8,5,120,27);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildInfoTab","Об альянсе",8,5,120,27,12);
            core.GameWindowsPart.WindowButton(p,"GuildEventsPreview","События","Tab",128,5,120,27,null,false);
            core.GuildView.GuildBadge(p,g.badgeBackground,g.badgeEmblem,25,41,47);
            core.FirstEpisodePart.EpisodeModalText(p,"PublicGuildName",g.name,83,43,151,18,15,TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p,"PublicGuildDescription",g.description,83,61,170,44,11,TextAnchor.UpperLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p,"PublicGuildLanguage","Язык: "+GuildEntryRules.Language(g.region),253,44,130,12,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"PublicGuildMinFame","Мин. рейтинг: "+g.minFame,253,58,130,12,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"PublicGuildType","Тип: "+GuildEntryRules.TypeName(g.entryType),253,72,125,12,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"PublicGuildCount","Участники: "+g.memberCount+"/"+GuildEntryRules.Capacity,253,86,120,12,10,TextAnchor.MiddleLeft);
            core.GameWindowsPart.WindowButton(p,"PublicGuildJoin",AdmissionLabel(g),"Green",373,74,86,28,()=>core.GuildView.GuildJoinRequested?.Invoke(g.id),
                !busy && CanSeekAdmission(g));
            if(!busy && g.applied && string.IsNullOrEmpty(message))
                core.GameWindowsPart.WindowButton(p,"Refresh","Обновить","Blue",14,279,90,28,()=>core.GuildView.GuildRefresh?.Invoke());
            var members=(g.members??Array.Empty<GuildMember>()).OrderByDescending(m=>m.fame).ToArray();
            core.GameWindowsPart.WindowArt(p,"TabActive",18,115,100,27);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildPublicRatingTab","По рейтингу",18,115,100,27,11);
            var list=core.UiWidgets.Scroll(p,"PublicGuildMembers",13,148,454,155,36*members.Length);
            for(int i=0;i<members.Length;i++)
                core.GuildMemberView.DrawGuildMemberRow(list.content,members[i],i,i*36,false);
            if(!string.IsNullOrEmpty(message))
            {
                core.FirstEpisodePart.EpisodeModalText(p,"Status",message,14,242,452,28,10);
                if(!busy)core.GameWindowsPart.WindowButton(p,"Refresh","Обновить","Blue",14,279,90,28,()=>GuildPreviewRequested?.Invoke(g.id));
            }
        }

        internal void DrawGuildAdmissionMessage(RectTransform content,GuildChatEntry entry,float top,bool canReview)
        {
            core.GameWindowsPart.WindowArt(content,"RecruitmentCell",0,top+1,455,42);
            core.GuildMemberView.GuildPublicAvatar(content,4,top+5,0);
            core.FirstEpisodePart.EpisodeModalText(content,"ApplicantName",entry.displayName,45,top+4,144,12,11,TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(content,"ApplicationText",entry.text,45,top+17,150,14,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(content,"ApplicationTime",DateTimeOffset.FromUnixTimeSeconds(entry.sentAt).ToLocalTime().ToString("HH:mm"),
                45,top+31,100,10,8,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            if(canReview)
            {
                core.GameWindowsPart.WindowButton(content,"DeclineApplication"+entry.id,"Отклонить","MercenaryRecall",198,top+9,100,28,
                    ()=>GuildApplicationReviewed?.Invoke(entry.id,false));
                core.GameWindowsPart.WindowButton(content,"AcceptApplication"+entry.id,"Принять","Green",299,top+9,100,28,
                    ()=>GuildApplicationReviewed?.Invoke(entry.id,true));
            }
        }
    }

    internal enum GuildEntryPage { Main, Badge, Filters, CreateRegion, FilterRegion, Detail }

    internal struct GuildSearchOptions
        {
            public string Region;
            public int MinMembers,MaxMembers,Type,MinFame;
            public bool Matches(GuildInfo g) => (Region=="any" || Region==g.region) &&
                (Type<0 || Type==g.entryType) && g.memberCount>=MinMembers && g.memberCount<=MaxMembers && g.minFame>=MinFame;
        }
}
