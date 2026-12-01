using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        enum GuildEntryPage { Main, Badge, Filters, CreateRegion, FilterRegion, Detail }
        struct GuildSearchOptions
        {
            public string Region;
            public int MinMembers,MaxMembers,Type,MinFame;
            public bool Matches(GuildInfo g) => (Region=="any" || Region==g.region) &&
                (Type<0 || Type==g.entryType) && g.memberCount>=MinMembers && g.memberCount<=MaxMembers && g.minFame>=MinFame;
        }
        static GuildSearchOptions InitialSearch() => new GuildSearchOptions { Region="any",MinMembers=1,MaxMembers=GuildEntryRules.Capacity,Type=-1 };
        GuildSearchOptions guildFilters=InitialSearch(),filterDraft;
        string guildRegion="any",entryHint="",previewId;
        GuildInfo previewGuild;
        GuildEntryPage entryPage;
        int guildEntryType,guildMinFame,entryPlayerFame;
        bool guildSearched;
        bool editingGuildSettings;
        float guildListPosition=1;
        public event Action<string> GuildPreviewRequested;
        public event Action<string,bool> GuildApplicationReviewed;
        public event Action<string,string,int,int,string,int,int> GuildEdited;
        public string PendingGuildPreview => entryPage==GuildEntryPage.Detail?previewId:advertisementDetails?.guild?.id;

        void BeginGuildEditor(GuildInfo guild,Action redraw)
        {
            editingGuildSettings=true; entryPage=GuildEntryPage.Main; entryHint="";
            guildNameDraft=guild.name; guildDescription=guild.description??"";
            guildRegion=guild.region??"any"; guildEntryType=guild.entryType; guildMinFame=guild.minFame;
            guildBackground=guild.badgeBackground;guildEmblem=guild.badgeEmblem;
            redraw();
        }

        public void EndGuildEditor(){editingGuildSettings=false;entryPage=GuildEntryPage.Main;entryHint="";}

        public void ResetGuildEntry()
        {
            entryPage=GuildEntryPage.Main;
            editingGuildSettings=false;
            if(selectedGuild==null) guildTab=GuildTab.Join;
            previewId=null; previewGuild=null;
            guildQuery=entryHint=""; guildSearched=false; guildListPosition=1;
            guildFilters=InitialSearch();
            guildNameDraft=guildDescription="";
            guildRegion="any"; guildEntryType=guildMinFame=0; guildBackground=17; guildEmblem=1;
        }

        public void CompleteGuildPreview(GuildInfo guild)
        {
            if(entryPage==GuildEntryPage.Detail && guild?.id==previewId) previewGuild=guild;
            if(advertisementDetails?.guild?.id==guild?.id && guild!=null) advertisementDetails.guild=guild;
        }

        bool BackGuildEntry()
        {
            if(entryPage==GuildEntryPage.Main) return false;
            entryPage=entryPage==GuildEntryPage.FilterRegion?GuildEntryPage.Filters:GuildEntryPage.Main;
            previewId=null; previewGuild=null; entryHint="";
            return true;
        }

        void DrawGuildEntry(GuestIdentity player,GuildInfo[] results,GuildRecruitmentFeed feed,string message,bool busy,Action back,Action redraw)
        {
            entryPlayerFame=player.fame;
            if(entryPage==GuildEntryPage.Detail)
            {
                DrawGuildPreview(message,busy,back);
                return;
            }
            var p=OpenGameWindow("Guilds",editingGuildSettings?"GuildSettingsWindow":guildTab==GuildTab.Create?"GuildCreateWindow":"GuildEntryWindow",
                480,editingGuildSettings?301:320,back);
            void Tab(GuildTab tab,string id,string label,int x)
            {
                WindowButton(p,id,label,guildTab==tab?"TabActive":"Tab",x,5,110,27,()=>
                {
                    if(guildTab==tab) return;
                    guildTab=tab; entryHint=""; guildListPosition=1;
                    if(tab==GuildTab.Join){guildSearched=false; GuildSearchRequested?.Invoke("");}
                    else if(tab==GuildTab.Recruitment) GuildRecruitmentRequested?.Invoke();
                    else { if(tab==GuildTab.Search) guildSearched=false; redraw(); }
                },!busy);
            }
            if(editingGuildSettings) EpisodeModalText(p,"Heading","Изменить альянс",36,2,408,27,15);
            else
            {
                Tab(GuildTab.Create,"GuildCreateTab","Создать альянс",8);
                Tab(GuildTab.Join,"GuildJoinTab","Вступить в альянс",118);
                Tab(GuildTab.Recruitment,"GuildRecruitTab","Вербовка",228);
                Tab(GuildTab.Search,"GuildSearchTab","Поиск альянсов",338);
            }
            if(!busy)
            {
                if(editingGuildSettings || guildTab==GuildTab.Create) DrawGuildCreation(p,redraw);
                else if(guildTab==GuildTab.Recruitment) DrawRecruitmentBoard(p,feed,false,redraw);
                else DrawGuildResults(p,results,redraw);
            }
            if(!string.IsNullOrEmpty(message) || !string.IsNullOrEmpty(entryHint))
            {
                var strip=WindowArt(p,"GuildEntryLine",13,249,454,24);
                EpisodeModalText(strip.rectTransform,"Status",string.IsNullOrEmpty(message)?entryHint:message,4,0,446,24,10);
                if(!busy && !string.IsNullOrEmpty(message))
                    WindowButton(p,"Refresh","Обновить","Blue",13,279,90,28,()=>GuildRefresh?.Invoke());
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
            if(!busy && entryPage==GuildEntryPage.Main && (guildTab==GuildTab.Join || guildTab==GuildTab.Search) &&
                string.IsNullOrEmpty(message) && (results?.Any(g=>g.applied)??false))
                WindowButton(p,"Refresh","Обновить","Blue",13,279,90,28,()=>GuildRefresh?.Invoke());
        }

        RectTransform EntryOverlay(RectTransform parent,string skin,float w,float h,Action back)
        {
            var group=parent.GetComponent<CanvasGroup>()??parent.gameObject.AddComponent<CanvasGroup>();
            group.interactable=group.blocksRaycasts=false;
            var shade=Box(screen,"EntryShade",0,0,Width,Height,new Color(0,0,0,.67f));
            ActionOn(shade,back,true).transition=Selectable.Transition.None;
            var overlay=Area(screen,"GuildEntryOverlay",(Width-w*EpisodeScale)/2,(Height-h*EpisodeScale)/2,w,h);
            overlay.localScale=new Vector3(EpisodeScale,EpisodeScale,1);
            WindowArt(overlay,skin,0,0,w,h).raycastTarget=true;
            if(skin!="GuildRegionWindow")
            {
                var face=EpisodeArt(overlay,"CloseButton",w-29,4,25,26);
                EpisodeArt(overlay,"Cross",w-24,8,15,16);
                EpisodeClick(overlay,"Back",w-29,4,25,26,back,face:face);
            }
            return overlay;
        }

        static int Cycle(int value,int step,int maximum,int minimum=0) =>
            minimum+(value-minimum+step+maximum-minimum+1)%(maximum-minimum+1);

        void GuildValue(RectTransform p,string id,string value,float x,float y,float w)
        {
            WindowArt(p,"GuildEntryLine",x,y,w,26);
            EpisodeModalText(p,id,value,x+2,y,w-4,26,11,TextAnchor.MiddleCenter,EpisodeIce).supportRichText=false;
        }

        void EntryStep(RectTransform p,string id,string skin,float x,float y,Action action,bool enabled=true)
        {
            var face=WindowArt(p,"GuildEntry"+skin,x,y,28,28);
            if(!enabled) face.color=new Color(.55f,.55f,.55f);
            EpisodeClick(p,id,x,y,28,28,action,enabled,face);
        }

        void DrawGuildCreation(RectTransform p,Action redraw)
        {
            bool edit=editingGuildSettings;
            int dy=edit?-8:0, lower=edit?28:0;
            void Label(string id,string text,int y) =>
                EpisodeModalText(p,id,text,13,y,134,28,12,TextAnchor.MiddleRight);
            Label("NameCaption","Название:",48+dy);
            if(edit) GuildValue(p,"GuildFixedName",guildNameDraft,153,49+dy,300);
            else GuildInput(p,"GuildQuery",153,49,300,guildNameDraft,"",20,s=>guildNameDraft=s);
            Label("BadgeCaption","Герб:",84+dy);
            GuildBadge(p,guildBackground,guildEmblem,153,81+dy,28);
            WindowButton(p,"ChangeBadge","Изменить","Green",203,84+dy,98,28,()=>
            {
                previewBackground=guildBackground; previewEmblem=guildEmblem; entryPage=GuildEntryPage.Badge;redraw();
            });
            Label("DescriptionCaption","Описание:",120+dy);
            GuildInput(p,"GuildDescription",153,120+dy,300,guildDescription,"",150,s=>guildDescription=s,edit?68:32);
            Label("RegionCaption","Язык:",160+lower);
            GuildValue(p,"GuildRegionValue",GuildEntryRules.Language(guildRegion),183,161+lower,140);
            void Region(int delta)
            {
                guildRegion=GuildEntryRules.Regions[Cycle(Array.IndexOf(GuildEntryRules.Regions,guildRegion),delta,GuildEntryRules.Regions.Length-1)];
                redraw();
            }
            EntryStep(p,"GuildRegionPrev","Prev",153,160+lower,()=>Region(-1));
            EntryStep(p,"GuildRegionNext","Next",324,160+lower,()=>Region(1));
            WindowButton(p,"GuildChooseRegion","Изменить",edit?"Blue":"Green",355,160+lower,98,28,()=>{entryPage=GuildEntryPage.CreateRegion;redraw();});
            Label("TypeCaption","Тип:",196+lower);
            GuildValue(p,"GuildTypeValue",GuildEntryRules.TypeName(guildEntryType),183,197+lower,140);
            EntryStep(p,"GuildTypePrev","Left",153,196+lower,()=>{guildEntryType=Cycle(guildEntryType,-1,2);redraw();});
            EntryStep(p,"GuildTypeNext","Right",324,196+lower,()=>{guildEntryType=Cycle(guildEntryType,1,2);redraw();});
            Label("FameCaption","Минимальный рейтинг:",232+lower);
            GuildValue(p,"GuildMinFame",guildMinFame.ToString(),183,233+lower,140);
            EntryStep(p,"GuildFameMinus","Minus",153,232+lower,()=>{guildMinFame=100*Cycle(guildMinFame/100,-1,GuildEntryRules.MaxMinFame/100);redraw();});
            EntryStep(p,"GuildFamePlus","Plus",324,232+lower,()=>{guildMinFame=100*Cycle(guildMinFame/100,1,GuildEntryRules.MaxMinFame/100);redraw();});
            WindowButton(p,edit?"SaveGuildSettings":"Create",edit?"Сохранить":"Создать альянс","Green",edit?354:304,edit?260:279,edit?113:150,28,()=>
            {
                if(!edit && guildNameDraft.Trim().Length<3){entryHint="Введите название длиной от 3 до 20 символов.";redraw();return;}
                entryHint="";
                (edit?GuildEdited:GuildCreateRequested)?.Invoke(guildNameDraft,guildDescription,guildBackground,guildEmblem,guildRegion,guildEntryType,guildMinFame);
            });
        }

        static Rect BadgeUV(int number) => new Rect((number-1)%8/8f,(4-(number-1)/8)/5f,1/8f,1/5f);
        void DrawGuildBadgeLayers(RectTransform p,int bg,int fg,float x,float y,float w)
        {
            bool mini=w==28;
            float scale=w/62,layerSize=mini?28:64*scale;
            void Layer(string name,int value,int max)
            {
                if(value<=0 || value>max) return;
                WindowArt(p,name,mini?x:x-scale,y+(mini?3:6*scale),layerSize,layerSize).uvRect=BadgeUV(value);
            }
            Layer("GuildBadgesBG",bg,37); Layer("GuildBadgesFG",fg,36);
            WindowArt(p,mini?"GuildEntryMiniFrame":"GuildBadgeFrame",x,y,w,mini?34:75*scale);
        }

        void DrawGuildBadgePicker(RectTransform p,Action back,Action redraw)
        {
            EpisodeModalText(p,"Heading","Выбор герба",22,2,246,26,15);
            void Layer(bool bg,string id,string label,int value,int other,int count,int y)
            {
                EpisodeModalText(p,id+"Caption",label,19,y,100,28,12,TextAnchor.MiddleRight);
                WindowArt(p,"GuildEntryLine",159,y,58,28);
                if(value==0) EpisodeModalText(p,id+"Empty","Нет",159,y,58,28,11,TextAnchor.MiddleCenter,EpisodeIce);
                else
                {
                    float size=bg?22:24;
                    var image=WindowArt(p,bg?"GuildSwatchesBG":"GuildSwatchesFG",bg?177:175,y+2,size,size);
                    image.name=id+"Value";image.uvRect=BadgeUV(value);
                }
                void Step(int direction)
                {
                    int next=Cycle(value,direction,count,other==0?1:0);
                    if(bg) {previewBackground=next;if(next>=1 && next<=16) previewEmblem=0;}
                    else previewEmblem=next;
                    redraw();
                }
                EntryStep(p,id+"Prev","Prev",129,y,()=>Step(-1));
                EntryStep(p,id+"Next","Next",219,y,()=>Step(1));
            }
            Layer(true,"BadgeBackground","Фон:",previewBackground,previewEmblem,37,47);
            Layer(false,"BadgeEmblem","Эмблема:",previewEmblem,previewBackground,36,83);
            EpisodeModalText(p,"PreviewCaption","Предпросмотр:",13,155,100,28,12,TextAnchor.MiddleRight);
            GuildBadge(p,previewBackground,previewEmblem,156,131,62);
            WindowButton(p,"BadgeConfirm","Применить","Green",159,220,120,28,()=>
            {guildBackground=previewBackground;guildEmblem=previewEmblem;back();});
        }

        bool CanSeekAdmission(GuildInfo g) => !g.applied && g.entryType!=GuildEntryRules.Closed &&
            g.memberCount<GuildEntryRules.Capacity && entryPlayerFame>=g.minFame;

        static string AdmissionLabel(GuildInfo g) => g.applied?"Заявка подана":
            g.entryType==GuildEntryRules.ByRequest?"Заявка":g.entryType==GuildEntryRules.Closed?"Закрыт":"Вступить";

        void DrawGuildResults(RectTransform p,GuildInfo[] results,Action redraw)
        {
            bool search=guildTab==GuildTab.Search;
            if(search)
            {
                WindowButton(p,"GuildParameters","Параметры","Blue",13,36,98,28,()=>
                {filterDraft=guildFilters;entryPage=GuildEntryPage.Filters;redraw();});
                var input=GuildInput(p,"GuildQuery",113,37,254,guildQuery,"Название альянса",48,s=>guildQuery=s);
                void Search()
                {
                    if(string.IsNullOrWhiteSpace(guildQuery)){entryHint="Введите название альянса.";redraw();return;}
                    entryHint="";guildListPosition=1;guildSearched=true;GuildSearchRequested?.Invoke(guildQuery.Trim());
                }
                input.onSubmit.AddListener(s=>Search());
                WindowButton(p,"Search","Искать","Green",369,36,98,28,Search);
                if(!guildSearched) return;
            }
            var rows=results??Array.Empty<GuildInfo>();
            if(search) rows=rows.Where(guildFilters.Matches).ToArray();
            float y=search?72:36;
            var list=Scroll(p,"SearchResults",13,y,467,307-y,rows.Length*34);
            if(rows.Length==0) EpisodeModalText(list.content,"Empty","Альянсы не найдены",5,44,444,32,13);
            for(int i=0;i<rows.Length;i++)
            {
                var g=rows[i]; float top=i*34;
                var bg=WindowArt(list.content,"RecruitmentCell",0,top+1,454,32);
                GuildBadge(list.content,g.badgeBackground,g.badgeEmblem,9,top-1,28);
                EpisodeModalText(list.content,"GuildName"+i,g.name,45,top,132,34,12,TextAnchor.MiddleLeft).supportRichText=false;
                void Pair(string id,string caption,string value,int x,int dx,int w,int dy)
                {
                    EpisodeModalText(list.content,id+"Label"+i,caption,x,top+dy,dx-1,12,8,TextAnchor.MiddleLeft);
                    EpisodeModalText(list.content,id+i,value,x+dx,top+dy,w,12,9,TextAnchor.MiddleLeft,EpisodeIce);
                }
                Pair("GuildLanguage","Язык:",GuildEntryRules.Language(g.region),182,35,69,5);
                Pair("GuildEntryType","Тип:",GuildEntryRules.TypeName(g.entryType),182,35,69,17);
                Pair("GuildMinRating","Мин. рейтинг:",g.minFame.ToString(),291,53,33,5);
                Pair("GuildMemberCount","Участники:",g.memberCount+"/"+GuildEntryRules.Capacity,291,53,33,17);
                EpisodeClick(list.content,"GuildInfo"+i,0,top,378,34,()=>
                {
                    guildListPosition=list.verticalNormalizedPosition;previewId=g.id;previewGuild=g;entryPage=GuildEntryPage.Detail;
                    GuildPreviewRequested?.Invoke(g.id);
                },face:bg);
                WindowButton(list.content,"Join"+i,AdmissionLabel(g),"Green",380,top+4,70,28,
                    ()=>GuildJoinRequested?.Invoke(g.id),CanSeekAdmission(g));
            }
            Canvas.ForceUpdateCanvases();
            list.verticalNormalizedPosition=guildListPosition;
        }

        void DrawGuildFilters(RectTransform p,Action redraw)
        {
            EpisodeModalText(p,"Heading","Параметры поиска",23,2,327,27,15);
            void Caption(string id,string value,int y) => EpisodeModalText(p,id,value,7,y,127,28,11,TextAnchor.MiddleRight);
            Caption("RegionCaption","Язык:",41);
            GuildValue(p,"FilterRegion",GuildEntryRules.Language(filterDraft.Region),140,42,120);
            WindowButton(p,"GuildChooseRegion","Изменить","Green",262,41,98,28,()=>{entryPage=GuildEntryPage.FilterRegion;redraw();});
            Caption("MinMembersCaption","Участники, от",75);
            EpisodeModalText(p,"To","до",230,75,20,28,11);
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
            WindowButton(p,"ApplyGuildSearch","Искать","Green",136,211,100,28,()=>
            {
                guildFilters=filterDraft;entryPage=GuildEntryPage.Main;guildListPosition=1;entryHint="";
                if(string.IsNullOrWhiteSpace(guildQuery)){guildSearched=false;redraw();}
                else { guildSearched=true;GuildSearchRequested?.Invoke(guildQuery.Trim()); }
            });
        }

        void DrawGuildRegions(RectTransform parent,bool search,Action back,Action redraw)
        {
            var popup=EntryOverlay(parent,"GuildRegionWindow",130,130,back);
            var list=Scroll(popup,"GuildRegions",5,5,120,120,28*GuildEntryRules.Regions.Length);
            for(int i=0;i<GuildEntryRules.Regions.Length;i++)
            {
                string value=GuildEntryRules.Regions[i];
                var face=WindowArt(list.content,"RecruitmentCell",0,28*i,120,28);
                bool active=(search?filterDraft.Region:guildRegion)==value;
                EpisodeModalText(list.content,"Language"+i,GuildEntryRules.Language(value),0,28*i,120,28,11,
                    TextAnchor.MiddleCenter,active?Gold:Color.white);
                EpisodeClick(list.content,"GuildLanguage"+i,0,28*i,120,28,()=>
                {
                    if(search) filterDraft.Region=value; else guildRegion=value;
                    entryPage=search?GuildEntryPage.Filters:GuildEntryPage.Main;redraw();
                },face:face);
            }
        }

        void DrawGuildPreview(string message,bool busy,Action back)
        {
            var p=OpenGameWindow("Guilds","GuildEntryDetail",480,320,back);
            var g=previewGuild;
            if(g==null)return;
            WindowArt(p,"TabActive",8,5,120,27);
            EpisodeModalText(p,"GuildInfoTab","Об альянсе",8,5,120,27,12);
            WindowButton(p,"GuildEventsPreview","События","Tab",128,5,120,27,null,false);
            GuildBadge(p,g.badgeBackground,g.badgeEmblem,25,41,47);
            EpisodeModalText(p,"PublicGuildName",g.name,83,43,151,18,15,TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(p,"PublicGuildDescription",g.description,83,61,170,44,11,TextAnchor.UpperLeft).supportRichText=false;
            EpisodeModalText(p,"PublicGuildLanguage","Язык: "+GuildEntryRules.Language(g.region),253,44,130,12,10,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"PublicGuildMinFame","Мин. рейтинг: "+g.minFame,253,58,130,12,10,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"PublicGuildType","Тип: "+GuildEntryRules.TypeName(g.entryType),253,72,125,12,10,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"PublicGuildCount","Участники: "+g.memberCount+"/"+GuildEntryRules.Capacity,253,86,120,12,10,TextAnchor.MiddleLeft);
            WindowButton(p,"PublicGuildJoin",AdmissionLabel(g),"Green",373,74,86,28,()=>GuildJoinRequested?.Invoke(g.id),
                !busy && CanSeekAdmission(g));
            if(!busy && g.applied && string.IsNullOrEmpty(message))
                WindowButton(p,"Refresh","Обновить","Blue",14,279,90,28,()=>GuildRefresh?.Invoke());
            var members=(g.members??Array.Empty<GuildMember>()).OrderByDescending(m=>m.fame).ToArray();
            WindowArt(p,"TabActive",18,115,100,27);
            EpisodeModalText(p,"GuildPublicRatingTab","По рейтингу",18,115,100,27,11);
            var list=Scroll(p,"PublicGuildMembers",13,148,454,155,36*members.Length);
            for(int i=0;i<members.Length;i++)
                DrawGuildMemberRow(list.content,members[i],i,i*36,false);
            if(!string.IsNullOrEmpty(message))
            {
                EpisodeModalText(p,"Status",message,14,242,452,28,10);
                if(!busy)WindowButton(p,"Refresh","Обновить","Blue",14,279,90,28,()=>GuildPreviewRequested?.Invoke(g.id));
            }
        }

        void DrawGuildAdmissionMessage(RectTransform content,GuildChatEntry entry,float top,bool canReview)
        {
            WindowArt(content,"RecruitmentCell",0,top+1,455,42);
            GuildPublicAvatar(content,4,top+5,0);
            EpisodeModalText(content,"ApplicantName",entry.displayName,45,top+4,144,12,11,TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(content,"ApplicationText",entry.text,45,top+17,150,14,10,TextAnchor.MiddleLeft);
            EpisodeModalText(content,"ApplicationTime",DateTimeOffset.FromUnixTimeSeconds(entry.sentAt).ToLocalTime().ToString("HH:mm"),
                45,top+31,100,10,8,TextAnchor.MiddleLeft,EpisodeIce);
            if(canReview)
            {
                WindowButton(content,"DeclineApplication"+entry.id,"Отклонить","MercenaryRecall",198,top+9,100,28,
                    ()=>GuildApplicationReviewed?.Invoke(entry.id,false));
                WindowButton(content,"AcceptApplication"+entry.id,"Принять","Green",299,top+9,100,28,
                    ()=>GuildApplicationReviewed?.Invoke(entry.id,true));
            }
        }
    }
}
