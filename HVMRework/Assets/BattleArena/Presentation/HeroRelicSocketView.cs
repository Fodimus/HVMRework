using System;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        void DrawRelicSocket(RectTransform parent, float x, float y, float size, int quality, HeroRelicStack relic)
        {
            int frame=quality is 5 or 6 or 7 ? quality : 0;
            WindowArt(parent,"RelicSocket"+frame,x,y,size,size);
            if(relic!=null) HeroRelicIcon(parent,relic,x+size*.11f,y+size*.11f,size*.78f);
            else if(quality>0) WindowArt(parent,"HeroAddGear",x+size*.28f,y+size*.28f,size*.44f,size*.44f);
        }

        void DrawHeroRelicPanel(RectTransform p,CollectionDetail detail)
        {
            const float x=196,y=240;
            WindowArt(p,"RelicHeroPanels",x,y,84,56);
            if(detail.HeroRelics[0]!=null) HeroRelicIcon(p,detail.HeroRelics[0],x+3,y+11,34);
            else WindowArt(p,"HeroAddGear",x+13,y+21,18,18);
            EpisodeClick(p,"HeroPrimaryRelic",x,y,42,56,()=>detail.OpenRelic(0));
            for(int i=1;i<=2;i++)
            {
                int slot=i;
                float top=y+(i-1)*28;
                DrawRelicSocket(p,x+51,top+1,26,detail.SocketQualities[i-1],detail.HeroRelics[i]);
                EpisodeClick(p,"HeroRelicSocket"+i,x+44,top,40,28,()=>detail.OpenRelic(slot));
            }
        }

        public void ShowSocketSetup(int slot,int quality,HeroRelicStack relic,long coins,(string name,long count)[] cores,
            Action choose,Action remove,Action close,string notice)
        {
            var p=OpenGameWindow("RelicSocketSetup","RelicSocketSetup",300,274,close);
            WindowArt(p,"RelicSocketScene",7,30,286,90);
            WindowArt(p,"RelicSocketCoin",46,8,16,16);
            EpisodeModalText(p,"SocketWallet",coins.ToString(),10,6,34,21,11,TextAnchor.MiddleRight);
            EpisodeModalText(p,"SocketTitle","Гнездо "+slot,70,2,160,26,14);
            DrawRelicSocket(p,124,50,52,quality,relic);
            if(relic!=null)
            {
                EpisodeModalText(p,"SocketRelicName",relic.Name,12,104,276,17,12);
                var skill=Items.HeroRelicCatalog.Find(relic.skillId);
                EpisodeModalText(p,"SocketDetail",skill?.Description(relic.argument)??"",16,129,268,89,11,TextAnchor.UpperCenter);
                WindowButton(p,"SocketRemove","Снять","GuildLeaveConfirmFace",100,234,100,28,remove);
            }
            else if(quality>0)
            {
                EpisodeModalText(p,"SocketState","Свободное гнездо",12,104,276,17,12);
                EpisodeModalText(p,"SocketDetail","Можно установить реликвию не выше качества гнезда.",15,135,270,65,12);
                WindowButton(p,"SocketChoose","Выбрать реликвию","RelicConfirmButton",50,234,200,28,choose);
            }
            else
            {
                EpisodeModalText(p,"SocketState","Закрытое гнездо",12,104,276,17,12);
                EpisodeModalText(p,"CorePrompt","Для открытия требуется ядро",14,124,272,18,11);
                var preview=EpisodeModalText(p,"CorePreview","",13,208,274,24,10,color:Gold);
                for(int i=0;i<3;i++)
                {
                    int index=i;
                    int q=5+i;
                    var panel=WindowArt(p,"GuildRatingPanel",51+i*68,147,62,62).rectTransform;
                    EpisodeModalText(panel,"CoreName"+q,cores[i].name.Split(' ')[0],2,1,58,18,10);
                    WindowArt(panel,"RelicCore"+q,16,19,30,30);
                    EpisodeModalText(panel,"CoreCount"+q,"×"+cores[i].count,4,48,54,12,10,TextAnchor.MiddleRight);
                    EpisodeClick(panel,"PreviewRelicCore"+q,0,0,62,62,()=>
                        preview.text=cores[index].name+(cores[index].count>0?" · Стоимость открытия пока недоступна":" · Нет в рюкзаке"));
                }
                WindowButton(p,"SocketUnlock","Открыть гнездо","RelicConfirmButton",50,234,200,28,null,false);
            }
            if(!string.IsNullOrEmpty(notice)) EpisodeModalText(p,"SocketNotice",notice,10,208,280,23,10,color:Gold);
        }

        public void ShowSocketConfirm(HeroRelicStack relic,bool installing,Action accept,Action cancel)
        {
            var p=OpenGameWindow("RelicConfirmation","RelicSocketConfirm",256,172,cancel);
            if(installing) HeroRelicIcon(p,relic,4,2,29);
            EpisodeModalText(p,"Title",installing?"Установить реликвию":"Снять реликвию",30,2,186,26,14);
            EpisodeModalText(p,"ConfirmPrompt",relic.Name,12,44,232,24,12);
            EpisodeModalText(p,"ConfirmCost",installing?
                "При снятии реликвии ядро гнезда будет разрушено.":
                "Реликвия вернётся в рюкзак. Ядро будет разрушено, и гнездо закроется.",12,74,232,50,12);
            WindowButton(p,"ConfirmRelicChange",installing?"Установить":"Снять","RelicConfirmButton",24,140,208,28,accept);
        }

        public void ShowPrimaryRelic(HeroRelicStack relic,Action remove,Action close)
        {
            var p=OpenGameWindow("PrimaryRelicInfo","RelicPrimaryInfo",246,304,close);
            EpisodeModalText(p,"Title","Реликвия",28,4,180,22,14);
            HeroRelicIcon(p,relic,19,47,51);
            EpisodeModalText(p,"RelicName",relic.Name,83,46,139,24,12,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"RelicTag",Collection.HeroSkillDetails.TagName(relic.tag),83,69,139,23,10,TextAnchor.MiddleLeft,EpisodeIce);
            EpisodeModalText(p,"RelicInfo",Items.HeroRelicCatalog.Find(relic.skillId)?.Description(relic.argument)??"",
                19,129,207,111,11,TextAnchor.UpperLeft);
            WindowButton(p,"PrimaryRelicRemove","Снять","Green",13,258,219,28,remove);
        }

        public void ShowSocketCandidates(string hero,HeroRelicStack[] stock,Func<HeroRelicStack,string> issue,
            Action<HeroRelicStack> pick,Action close)
        {
            var p=OpenGameWindow("RelicCandidates","RelicChooseWindow",480,318,close);
            EpisodeModalText(p,"Title","Выбрать реликвию · "+hero,32,2,416,26,14);
            if(stock.Length==0)
            {
                EpisodeModalText(p,"EmptyRelics","Нет свободных реликвий.",13,39,454,260,13);
                return;
            }
            var list=Scroll(p,"RelicCandidatesList",13,39,240,262,Mathf.Max(262,12+((stock.Length+3)/4)*57));
            RectTransform selection=null, detail=null;
            void SelectCandidate(int index)
            {
                if(detail) { detail.gameObject.SetActive(false); Destroy(detail.gameObject); }
                if(selection) { selection.gameObject.SetActive(false); Destroy(selection.gameObject); }
                var row=stock[index];
                float x=7+(index%4)*57, y=6+(index/4)*57;
                selection=WindowArt(list.content,"HeroRelicFrame",x-1,y-1,53,53).rectTransform;
                selection.SetAsFirstSibling();
                detail=Area(p,"CandidateDetail",260,45,199,252);
                DrawRelicDescription(detail,row,147);
                string reason=issue(row);
                if(reason!=null) EpisodeModalText(detail,"CandidateReason",reason,0,196,199,27,10,color:Gold);
                WindowButton(detail,"ApplyCandidate","Надеть","Green",0,226,199,28,()=>pick(row),reason==null);
            }
            for(int i=0;i<stock.Length;i++)
            {
                int index=i;
                float x=7+i%4*57, y=6+i/4*57;
                var row=stock[i];
                HeroRelicIcon(list.content,row,x,y,51);
                if(row.count>1) EpisodeModalText(list.content,"CandidateCount","×"+row.count,x+12,y+30,36,18,10,TextAnchor.LowerRight);
                EpisodeClick(list.content,"ChooseRelic"+i,x,y,51,51,()=>SelectCandidate(index));
            }
            SelectCandidate(0);
        }
    }
}
