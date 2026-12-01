using System;
using System.Linq;
using BattleArena.Titans;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        const float TitanMapTop=86, TitanViewportWidth=1090, TitanViewportHeight=Height-TitanMapTop;
        // The central arena and the four approach islands register the 1600-high point map within the JPEG.
        const float TitanPointMapHeight=1600;
        static Texture2D TitanArt(string name) => GameAssets.Load<Texture2D>("BattleArena/TitanMaps/"+name);
        static string TitanHomeIcon(int id) => id switch {1=>"Book",2=>"Chest",3=>"main_boss",4=>"Items",5=>"Market",7=>"Arena",_=>null};

        void TitanHomeHall(string heading,string profile)
        {
            Open(heading);
            Picture(screen,"Hall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,TitanMapTop,Width,TitanViewportHeight,new Color32(9,17,25,76));
            TopBar(heading,profile,true);
        }

        void TitanIcon(RectTransform parent,string name,Texture2D texture,float cx,float cy,float maxW,float maxH)
        {
            if (!texture) return;
            float scale=Mathf.Min(maxW/texture.width,maxH/texture.height);
            float w=texture.width*scale,h=texture.height*scale;
            Picture(parent,name,cx-w/2,cy-h/2,w,h,texture);
        }

        public void ShowTitanHome(string profile,TitanMapPoint[] entries,int selected,Action<int> open)
        {
            TitanHomeHall("Титаны",profile);
            foreach (var entry in entries)
            {
                bool available=entry.Id==1 || entry.Id==3 || entry.Id==4;
                float x=Width/2+(entry.X+entry.OriginX-900)*1.18f;
                float y=TitanMapTop+95+(entry.Y+entry.OriginY-304)*1.42f;
                var pad=Box(screen,"TitanHome"+entry.Id,x-124,y-71,248,142,
                    entry.Id==selected?Brass:available?Teal:PanelLight);
                var face=Box(pad.rectTransform,"Face",2,2,244,138,Panel).rectTransform;
                TitanIcon(face,"Icon",TitanArt(TitanHomeIcon(entry.Id)),122,40,90,65);
                Label(face,"Name",TitanMapCatalog.HomeName(entry.Id),6,73,232,38,24,Paper,TextAnchor.MiddleCenter,true);
                if (!available) Label(face,"Availability","Недоступно",8,109,228,22,17,Muted,TextAnchor.MiddleCenter);
                ActionOn(pad,()=>open(entry.Id),true);
            }
        }

        public void ShowTitanUnavailable(string profile,int id)
        {
            TitanHomeHall(TitanMapCatalog.HomeName(id),profile);
            var box=Box(screen,"Notice",380,240,680,294,Panel).rectTransform;
            TitanIcon(box,"Icon",TitanArt(TitanHomeIcon(id)),340,65,94,88);
            string name=TitanMapCatalog.HomeName(id);
            Label(box,"TitanClosedTitle",name,24,124,632,56,34,Gold,TextAnchor.MiddleCenter,true);
            Label(box,"Availability","Этот раздел пока недоступен в этой версии игры.",32,190,616,70,23,Paper,TextAnchor.MiddleCenter);
        }

        public void ShowTitanStock(string profile,TitanStockItem[] rows,bool potions,bool all,Action<bool,bool> show)
        {
            TitanHomeHall("Инвентарь титанов",profile);
            ActionButton(screen,"TitanStockQuanta","Кванты",46,107,228,52,()=>show(false,all),true,!potions);
            ActionButton(screen,"TitanStockPotions","Зелья опыта",287,107,228,52,()=>show(true,all),true,potions);
            ActionButton(screen,"TitanStockHeld","В наличии",930,107,230,52,()=>show(potions,false),true,!all);
            ActionButton(screen,"TitanStockAll","Все",1170,107,222,52,()=>show(potions,true),true,all);
            if (rows.Length==0)
            {
                var empty=Box(screen,"EmptyPanel",330,335,780,112,Panel).rectTransform;
                Label(empty,"TitanStockEmpty",potions?"В запасе нет зелий опыта титанов":"В запасе нет квантов титанов",
                    14,12,752,88,30,Paper,TextAnchor.MiddleCenter);
                return;
            }
            var scroller=Scroll(screen,"TitanStockList",46,184,1348,596,4+((rows.Length+2)/3)*105);
            for (int i=0;i<rows.Length;i++)
            {
                var row=rows[i];
                var tile=Box(scroller.content,"TitanItem"+row.Id,i%3*451,i/3*105,442,96,Panel).rectTransform;
                TitanIcon(tile,"Icon",row.Icon,49,48,74,74);
                Label(tile,"TitanItemName"+row.Id,row.Name,98,7,332,43,23,Paper,TextAnchor.MiddleLeft,true);
                Label(tile,"TitanItemCount"+row.Id,"В наличии: "+row.Count,98,51,155,37,20,Gold);
                if (row.Experience>0) Label(tile,"TitanItemXp"+row.Id,row.Experience+" опыта",250,51,175,37,19,Muted,TextAnchor.MiddleRight);
            }
        }

        public void ShowTitanMap(string profile,TitanMapCatalog catalog,int selected,int zoom,Vector2 center,
            Action<int> select,Action<int> setZoom,Action<Vector2> remember)
        {
            Open("TitanPve");
            float fit=Mathf.Min(TitanViewportWidth/catalog.Width,TitanViewportHeight/catalog.Height);
            float scale=fit*(zoom==0?1f:zoom==1?1.7f:2.7f);
            float w=catalog.Width*scale,h=catalog.Height*scale, offY=(catalog.Height-TitanPointMapHeight)/2;
            var viewport=Box(screen,"TitanViewport",0,TitanMapTop,TitanViewportWidth,TitanViewportHeight,Navy);
            viewport.raycastTarget=true;
            viewport.gameObject.AddComponent<RectMask2D>();
            var scroll=viewport.gameObject.AddComponent<ScrollRect>();
            float worldW=Mathf.Max(w,TitanViewportWidth),worldH=Mathf.Max(h,TitanViewportHeight);
            var world=Area(viewport.rectTransform,"TitanMap",0,0,worldW,worldH);
            scroll.viewport=viewport.rectTransform; scroll.content=world;
            scroll.horizontal=worldW>TitanViewportWidth; scroll.vertical=worldH>TitanViewportHeight;
            scroll.movementType=ScrollRect.MovementType.Clamped; scroll.inertia=false; scroll.scrollSensitivity=45;
            float ax=(worldW-w)/2, ay=(worldH-h)/2;
            Picture(world,"TitanLandscape",ax,ay,w,h,TitanArt("Landscape"));
            // Map center is stored in image coordinates (top-left origin), independently of the zoom mode.
            float left=Mathf.Clamp(ax+center.x*w-TitanViewportWidth/2,0,worldW-TitanViewportWidth);
            float top=Mathf.Clamp(ay+center.y*h-TitanViewportHeight/2,0,worldH-TitanViewportHeight);
            world.anchoredPosition=new Vector2(-left,top);
            Vector2 MapCenter() => new Vector2(
                Mathf.Clamp01((-world.anchoredPosition.x+TitanViewportWidth/2-ax)/w),
                Mathf.Clamp01((world.anchoredPosition.y+TitanViewportHeight/2-ay)/h));
            scroll.onValueChanged.AddListener(_=>remember(MapCenter()));
            foreach (var point in catalog.Points)
            {
                var flag=catalog.Flag(point.Kind);
                float x=ax+point.X*scale,y=ay+(point.Y+offY)*scale;
                float px=x+point.OriginX*scale,py=y+point.OriginY*scale;
                Picture(world,"TitanFlag"+point.Id,x+flag.X*scale,y+flag.Y*scale,
                    flag.Width*scale,flag.Height*scale,TitanArt(point.Kind));
                float hitW=Mathf.Max(28,flag.Width*scale),hitH=Mathf.Max(30,flag.Height*scale*.86f);
                var hit=Box(world,"TitanPoint"+point.Id,px-hitW/2,py-hitH/2,hitW,hitH,Color.clear);
                float badgeW=Mathf.Clamp(65*scale,23,43),badgeH=Mathf.Clamp(44*scale,17,31);
                var plate=Box(hit.rectTransform,"NumberPlate",(hitW-badgeW)/2,(hitH-badgeH)/2,badgeW,badgeH,
                    selected==point.Id?Gold:new Color32(15,29,38,218)).rectTransform;
                Label(plate,"Number",point.Id.ToString(),0,-1,badgeW,badgeH+1,
                    Mathf.RoundToInt(badgeH*.88f),selected==point.Id?Navy:Paper,TextAnchor.MiddleCenter,true);
                ActionOn(hit,()=>{remember(MapCenter());select(point.Id);},true);
            }
            var side=Box(screen,"TitanMapKey",TitanViewportWidth,TitanMapTop,Width-TitanViewportWidth,TitanViewportHeight,Panel).rectTransform;
            Box(side,"Edge",0,0,3,TitanViewportHeight,Brass);
            var active=catalog.Points.FirstOrDefault(p=>p.Id==selected);
            if (active==null)
            {
                Label(side,"TitanMapTitle","Точки карты",23,24,303,65,32,Gold,TextAnchor.MiddleLeft,true);
                Label(side,"Count","96 точек",23,87,300,46,24,Paper);
                string[] kinds={"common","titans","security","guard","double_boss","main_boss"};
                for(int i=0;i<kinds.Length;i++)
                {
                    int y=163+58*i;
                    TitanIcon(side,"LegendIcon",TitanArt(kinds[i]),46,y+23,48,48);
                    Label(side,"Legend",TitanMapCatalog.TypeName(kinds[i]),83,y,253,46,22,Paper);
                }
            }
            else
            {
                Label(side,"TitanMapTitle","Точка "+active.Id+" / "+catalog.Points.Length,23,24,305,65,32,Gold,TextAnchor.MiddleLeft,true);
                TitanIcon(side,"TypeIcon",TitanArt(active.Kind),175,197,174,190);
                Label(side,"TitanPointType",TitanMapCatalog.TypeName(active.Kind),12,301,326,55,29,Paper,TextAnchor.MiddleCenter,true);
                Label(side,"TitanOpponent","Противник №"+active.Opponent,12,364,326,44,24,Gold,TextAnchor.MiddleCenter);
                Label(side,"Available","Бой на этой карте пока недоступен.",28,432,294,75,21,Muted,TextAnchor.MiddleCenter);
            }
            Label(side,"ZoomTitle","Масштаб карты",23,550,304,44,22,Paper);
            ActionButton(side,"TitanMapZoomOut","−",21,608,83,56,()=>{remember(MapCenter());setZoom(zoom-1);},zoom>0);
            Label(side,"Scale",(zoom==0?"100":zoom==1?"170":"270")+" %",107,610,137,52,24,Gold,TextAnchor.MiddleCenter);
            ActionButton(side,"TitanMapZoomIn","+",246,608,83,56,()=>{remember(MapCenter());setZoom(zoom+1);},zoom<2);
            TopBar("Карта PvE титанов",profile,true);
        }
    }
}
