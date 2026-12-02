using System;
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    public enum HeroOverviewTab { Potential, Paragon, Pet }

    public sealed class HeroBondPet
    {
        public int Id,Level,Stars,Owner;
        public string Name,OwnerName;
        public Texture2D Portrait;
    }

    public sealed class HeroOverviewPage
    {
        public const int PotentialTeamLevel=52;
        public const int ParagonTeamLevel=60;
        public static readonly string[] AttributeNames={"Сила","Интеллект","Ловкость"};
        public int HeroId,Level,Stars,Rank,TrainedSkillLevels,Potential,Paragon;
        public long Mana,RareMana,Essence;
        public bool HasParagon,PotentialUnlocked,ParagonUnlocked,StarterLook;
        public string Name,Tags;
        public Texture2D Portrait;
        public HeroBondPet BondedPet;
        public HeroBondPet[] Pets;
        public Action<HeroOverviewTab> Open;
        public string ParagonBonus=>Paragon==0?"0":"—";
    }

    internal sealed class CollectionOverviewView
    {

        readonly CampaignCanvas core;
        internal CollectionOverviewView(CampaignCanvas core) => this.core = core;
        internal         const float HeroOverviewRingSeconds=4;
        internal float heroInfoScrollPosition=1;

        internal void HeroOverviewTip(RectTransform panel,string message,int x,int y,int width)
        {
            var old=panel.Find("OverviewTip");
            if(old){old.gameObject.SetActive(false);global::UnityEngine.Object.Destroy(old.gameObject);}
            var box=UiWidgets.Area(panel,"OverviewTip",x,y,width,42);
            core.GameWindowsPart.WindowArt(box,"Price",0,0,width,42);
            core.FirstEpisodePart.EpisodeModalText(box,"Hint",message,4,2,width-8,36,11);
            void Close(){if(box) {box.gameObject.SetActive(false);global::UnityEngine.Object.Destroy(box.gameObject);}}
            core.FirstEpisodePart.EpisodeClick(box,"DismissOverviewTip",0,0,width,42,Close);
            ExpireTip(cancel: core.destroyCancellationToken).Forget();
            async UniTask ExpireTip(CancellationToken cancel){await Frames.Realtime(4, cancel);Close();}
        }

        public void ShowHeroOverviewWindow(HeroOverviewPage page,HeroOverviewTab tab,Action back,Action<int> choosePet)
        {
            switch(tab)
            {
                case HeroOverviewTab.Potential: ShowPotentialPanel(page,back); break;
                case HeroOverviewTab.Paragon: ShowParagonPanel(page,back); break;
                case HeroOverviewTab.Pet: ShowHeroPetChoice(page,back,choosePet); break;
            }
        }

        internal void ShowPotentialPanel(HeroOverviewPage page,Action back)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("HeroPotential","OverviewPotential",480,238,back);
            core.FirstEpisodePart.EpisodeModalText(panel,"Title","Потенциал героя",80,4,320,24,15);
            core.FirstEpisodePart.EpisodeModalText(panel,"Essence",page.Essence.ToString(),8,5,47,22,12,TextAnchor.MiddleRight);
            core.GameWindowsPart.WindowArt(panel,"HeroEssence",58,7,18,18);
            core.FirstEpisodePart.EpisodeModalText(panel,"Damage","Бонус к урону от потенциала",12,31,455,21,11);
            core.FirstEpisodePart.EpisodeModalText(panel,"Development","Развитие героя",11,57,274,16,11);
            core.FirstEpisodePart.EpisodePortraitCell(panel,new EpisodePortrait{Id=page.HeroId,Level=page.Level,Stars=page.Stars,Image=page.Portrait},11,72,68);
            string[] titles={"Возвышение","Ранг","Звёзды","Уровни навыков"};
            string[] values={page.Paragon.ToString(),HeroRankStyle.At(page.Rank).Name,page.Stars.ToString(),page.TrainedSkillLevels.ToString()};
            for(int i=0;i<titles.Length;i++)
            {
                int y=74+i*38;
                core.FirstEpisodePart.EpisodeModalText(panel,"Requirement"+i,titles[i],91,y,105,34,12,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(panel,"RequirementValue"+i,values[i],196,y,83,34,12,TextAnchor.MiddleRight,CampaignCanvas.Gold);
            }
            core.FirstEpisodePart.EpisodeModalText(panel,"PotentialHeading","Потенциал героя",292,58,175,15,11,color:CampaignCanvas.Gold);
            core.FirstEpisodePart.EpisodeModalText(panel,"CurrentPotential","Уровень "+page.Potential,296,75,165,30,14);
            core.FirstEpisodePart.EpisodeModalText(panel,"PotentialDescription","Для повышения потенциала развивайте ранг, звёзды, навыки и возвышение героя.",
                299,105,157,63,11);
            core.GameWindowsPart.WindowButton(panel,"IncreaseHeroPotential","Увеличить","HeroGrayButton",334,194,90,26,
                ()=>HeroOverviewTip(panel,"Повышение потенциала пока недоступно.",270,139,194));
        }

        internal void ShowParagonPanel(HeroOverviewPage page,Action back)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("HeroParagon","OverviewParagon",414,298,back);
            core.FirstEpisodePart.EpisodeModalText(panel,"Title","Возвышение",200,4,181,24,15);
            core.FirstEpisodePart.EpisodeModalText(panel,"ManaBalance",page.Mana.ToString(),10,6,51,24,12,TextAnchor.MiddleRight);
            core.GameWindowsPart.WindowArt(panel,"HeroMana",65,10,19,18);
            core.FirstEpisodePart.EpisodeModalText(panel,"RareManaBalance",page.RareMana.ToString(),94,6,51,24,12,TextAnchor.MiddleRight);
            core.GameWindowsPart.WindowArt(panel,"HeroRareMana",149,10,19,18);
            core.FirstEpisodePart.EpisodeModalText(panel,"HeroName",page.Name,6,34,200,25,13);
            var ring=core.GameWindowsPart.WindowArt(panel,"HeroParagonRing",14,65,180,180);
            OverviewRing(ring, cancel: core.destroyCancellationToken).Forget();
            var figure=core.BattleFigureAnimation.Figure(panel,page.HeroId,0,false,104,206,92,0,page.StarterLook);
            if(figure!=null) core.BattleFigureAnimation.windowFigures.Add(figure);
            core.FirstEpisodePart.EpisodeModalText(panel,"Level","Уровень "+page.Paragon,6,261,200,22,13,color:CampaignCanvas.Gold);
            core.FirstEpisodePart.EpisodeModalText(panel,"BonusTitle","Бонусы к характеристикам",206,35,190,32,12);
            for(int i=0;i<3;i++)
            {
                float y=72+i*50;
                core.GameWindowsPart.WindowArt(panel,"ParagonStat"+i,214,y+6,39,39);
                core.FirstEpisodePart.EpisodeModalText(panel,"Stat"+i,HeroOverviewPage.AttributeNames[i],260,y+7,78,36,11,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(panel,"Amount"+i,page.Paragon==0?"+0":page.ParagonBonus,340,y+7,46,36,12,color:CampaignCanvas.Gold);
            }
            core.GameWindowsPart.WindowArt(panel,"HeroMana",274,230,20,20);
            core.FirstEpisodePart.EpisodeArt(panel,"Coin",375,230,20,20);
            core.GameWindowsPart.WindowArt(panel,"HeroRareMana",274,260,20,20);
            core.GameWindowsPart.WindowButton(panel,"UpgradeHeroParagon","Возвысить","HeroGrayButton",306,258,90,28,
                ()=>HeroOverviewTip(panel,page.ParagonUnlocked?"Повышение возвышения пока недоступно.":
                    $"Возвышение откроется на уровне команды {HeroOverviewPage.ParagonTeamLevel}.",204,209,188));
        }

        internal async UniTask OverviewRing(RawImage image, CancellationToken cancel)
        {
            float start=Time.unscaledTime;
            while(image)
            {
                int frame=(int)((Time.unscaledTime-start)*16/HeroOverviewRingSeconds)%16;
                image.uvRect=new Rect((frame%4)*.25f,(3-frame/4)*.25f,.25f,.25f);
                await Frames.Next(cancel);
            }
        }

        internal void ShowHeroPetChoice(HeroOverviewPage page,Action back,Action<int> choose)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("HeroBondPets","OverviewPet",441,320,back);
            core.FirstEpisodePart.EpisodeModalText(panel,"Title","Выберите питомца для связи",35,3,371,26,14);
            core.FirstEpisodePart.EpisodeModalText(panel,"PetTags","Вы можете выбрать питомца с особенностью героя: "+page.Tags,16,39,405,25,11);
            if(page.Pets.Length==0)
            {
                core.FirstEpisodePart.EpisodeModalText(panel,"NoBondPets","Нет питомцев",12,104,415,34,13);
                return;
            }
            var available=page.Pets.Where(p=>p.Owner==0 || p.Owner==page.HeroId).ToArray();
            var bound=page.Pets.Where(p=>p.Owner!=0 && p.Owner!=page.HeroId).ToArray();
            int freeCells=available.Length+1;
            int freeHeight=((freeCells+4)/5)*73;
            int total=freeHeight+(bound.Length==0?0:20+((bound.Length+4)/5)*73);
            var list=core.UiWidgets.Scroll(panel,"BondPetList",12,67,417,243,Math.Max(244,total));
            RectTransform confirm=null;
            void Select(HeroBondPet pet)
            {
                if(pet!=null && pet.Owner!=0)
                {
                    HeroOverviewTip(panel,pet.Owner==page.HeroId?"Является питомцем на данный момент":"У питомца уже есть хозяин — "+pet.OwnerName,75,88,288);
                    return;
                }
                if(page.BondedPet==null)
                {
                    if(pet!=null) choose(pet.Id); else back();
                    return;
                }
                if(confirm) return;
                confirm=UiWidgets.Area(panel,"ChangeBondConfirm",0,0,441,320);
                UiWidgets.Box(confirm,"Shade",0,0,441,320,new Color(0,0,0,.68f)).raycastTarget=true;
                var box=UiWidgets.Area(confirm,"Dialog",86,88,269,141);
                core.GameWindowsPart.WindowArt(box,"HeroEvolutionResult",0,0,269,141);
                core.FirstEpisodePart.EpisodeModalText(box,"Title","Смена хозяина",4,2,258,26,13);
                core.FirstEpisodePart.EpisodeModalText(box,"Question","После смены хозяина уровень способности «Связь с хозяином» будет сброшен. Хотите продолжить?",9,30,250,62,12);
                core.GameWindowsPart.WindowButton(box,"ConfirmBond","OK","Green",22,99,100,27,()=>choose(pet?.Id??0));
                core.GameWindowsPart.WindowButton(box,"CancelBond","Отмена","Blue",145,99,100,27,()=>
                    {confirm.gameObject.SetActive(false);global::UnityEngine.Object.Destroy(confirm.gameObject);confirm=null;});
            }
            void Cell(HeroBondPet pet,int i,int offset)
            {
                float x=(i%5)*82,y=offset+(i/5)*73;
                var cell=UiWidgets.Area(list.content,"BondCell"+(pet?.Id??0),x,y,80,72);
                if(pet==null)
                {
                    core.GameWindowsPart.WindowArt(cell,"Price",9,3,57,52);
                    core.FirstEpisodePart.EpisodeModalText(cell,"WithoutPet","Без питомца",1,50,76,19,10);
                }
                else
                {
                    core.FirstEpisodePart.EpisodePortraitCell(cell,new EpisodePortrait{Id=pet.Id,Level=pet.Level,Stars=pet.Stars,Image=pet.Portrait},11,1,54);
                    core.FirstEpisodePart.EpisodeModalText(cell,"PetName",pet.Name,0,53,79,16,10);
                }
                core.FirstEpisodePart.EpisodeClick(cell,"ChooseBondPet"+(pet?.Id??0),0,0,80,72,()=>Select(pet));
            }
            Cell(null,0,0);
            for(int i=0;i<available.Length;i++) Cell(available[i],i+1,0);
            if(bound.Length==0) return;
            core.FirstEpisodePart.EpisodeModalText(list.content,"Assigned","Питомцы с хозяином",0,freeHeight,407,20,12);
            for(int i=0;i<bound.Length;i++) Cell(bound[i],i,freeHeight+20);
        }
    }
}
