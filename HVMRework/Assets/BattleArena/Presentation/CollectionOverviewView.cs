using System;
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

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

    public sealed partial class CampaignView
    {
        const float HeroOverviewRingSeconds=4;
        float heroInfoScrollPosition=1;

        void HeroOverviewTip(RectTransform panel,string message,int x,int y,int width)
        {
            var old=panel.Find("OverviewTip");
            if(old){old.gameObject.SetActive(false);Destroy(old.gameObject);}
            var box=Area(panel,"OverviewTip",x,y,width,42);
            WindowArt(box,"Price",0,0,width,42);
            EpisodeModalText(box,"Hint",message,4,2,width-8,36,11);
            void Close(){if(box) {box.gameObject.SetActive(false);Destroy(box.gameObject);}}
            EpisodeClick(box,"DismissOverviewTip",0,0,width,42,Close);
            StartCoroutine(ExpireTip());
            IEnumerator ExpireTip(){yield return new WaitForSecondsRealtime(4);Close();}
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

        void ShowPotentialPanel(HeroOverviewPage page,Action back)
        {
            var panel=OpenGameWindow("HeroPotential","OverviewPotential",480,238,back);
            EpisodeModalText(panel,"Title","Потенциал героя",80,4,320,24,15);
            EpisodeModalText(panel,"Essence",page.Essence.ToString(),8,5,47,22,12,TextAnchor.MiddleRight);
            WindowArt(panel,"HeroEssence",58,7,18,18);
            EpisodeModalText(panel,"Damage","Бонус к урону от потенциала",12,31,455,21,11);
            EpisodeModalText(panel,"Development","Развитие героя",11,57,274,16,11);
            EpisodePortraitCell(panel,new EpisodePortrait{Id=page.HeroId,Level=page.Level,Stars=page.Stars,Image=page.Portrait},11,72,68);
            string[] titles={"Возвышение","Ранг","Звёзды","Уровни навыков"};
            string[] values={page.Paragon.ToString(),HeroRankStyle.At(page.Rank).Name,page.Stars.ToString(),page.TrainedSkillLevels.ToString()};
            for(int i=0;i<titles.Length;i++)
            {
                int y=74+i*38;
                EpisodeModalText(panel,"Requirement"+i,titles[i],91,y,105,34,12,TextAnchor.MiddleLeft);
                EpisodeModalText(panel,"RequirementValue"+i,values[i],196,y,83,34,12,TextAnchor.MiddleRight,Gold);
            }
            EpisodeModalText(panel,"PotentialHeading","Потенциал героя",292,58,175,15,11,color:Gold);
            EpisodeModalText(panel,"CurrentPotential","Уровень "+page.Potential,296,75,165,30,14);
            EpisodeModalText(panel,"PotentialDescription","Для повышения потенциала развивайте ранг, звёзды, навыки и возвышение героя.",
                299,105,157,63,11);
            WindowButton(panel,"IncreaseHeroPotential","Увеличить","HeroGrayButton",334,194,90,26,
                ()=>HeroOverviewTip(panel,"Повышение потенциала пока недоступно.",270,139,194));
        }

        void ShowParagonPanel(HeroOverviewPage page,Action back)
        {
            var panel=OpenGameWindow("HeroParagon","OverviewParagon",414,298,back);
            EpisodeModalText(panel,"Title","Возвышение",200,4,181,24,15);
            EpisodeModalText(panel,"ManaBalance",page.Mana.ToString(),10,6,51,24,12,TextAnchor.MiddleRight);
            WindowArt(panel,"HeroMana",65,10,19,18);
            EpisodeModalText(panel,"RareManaBalance",page.RareMana.ToString(),94,6,51,24,12,TextAnchor.MiddleRight);
            WindowArt(panel,"HeroRareMana",149,10,19,18);
            EpisodeModalText(panel,"HeroName",page.Name,6,34,200,25,13);
            var ring=WindowArt(panel,"HeroParagonRing",14,65,180,180);
            StartCoroutine(OverviewRing(ring));
            var figure=Figure(panel,page.HeroId,0,false,104,206,92,0,page.StarterLook);
            if(figure!=null) windowFigures.Add(figure);
            EpisodeModalText(panel,"Level","Уровень "+page.Paragon,6,261,200,22,13,color:Gold);
            EpisodeModalText(panel,"BonusTitle","Бонусы к характеристикам",206,35,190,32,12);
            for(int i=0;i<3;i++)
            {
                float y=72+i*50;
                WindowArt(panel,"ParagonStat"+i,214,y+6,39,39);
                EpisodeModalText(panel,"Stat"+i,HeroOverviewPage.AttributeNames[i],260,y+7,78,36,11,TextAnchor.MiddleLeft);
                EpisodeModalText(panel,"Amount"+i,page.Paragon==0?"+0":page.ParagonBonus,340,y+7,46,36,12,color:Gold);
            }
            WindowArt(panel,"HeroMana",274,230,20,20);
            EpisodeArt(panel,"Coin",375,230,20,20);
            WindowArt(panel,"HeroRareMana",274,260,20,20);
            WindowButton(panel,"UpgradeHeroParagon","Возвысить","HeroGrayButton",306,258,90,28,
                ()=>HeroOverviewTip(panel,page.ParagonUnlocked?"Повышение возвышения пока недоступно.":
                    $"Возвышение откроется на уровне команды {HeroOverviewPage.ParagonTeamLevel}.",204,209,188));
        }

        IEnumerator OverviewRing(RawImage image)
        {
            float start=Time.unscaledTime;
            while(image)
            {
                int frame=(int)((Time.unscaledTime-start)*16/HeroOverviewRingSeconds)%16;
                image.uvRect=new Rect((frame%4)*.25f,(3-frame/4)*.25f,.25f,.25f);
                yield return null;
            }
        }

        void ShowHeroPetChoice(HeroOverviewPage page,Action back,Action<int> choose)
        {
            var panel=OpenGameWindow("HeroBondPets","OverviewPet",441,320,back);
            EpisodeModalText(panel,"Title","Выберите питомца для связи",35,3,371,26,14);
            EpisodeModalText(panel,"PetTags","Вы можете выбрать питомца с особенностью героя: "+page.Tags,16,39,405,25,11);
            if(page.Pets.Length==0)
            {
                EpisodeModalText(panel,"NoBondPets","Нет питомцев",12,104,415,34,13);
                return;
            }
            var available=page.Pets.Where(p=>p.Owner==0 || p.Owner==page.HeroId).ToArray();
            var bound=page.Pets.Where(p=>p.Owner!=0 && p.Owner!=page.HeroId).ToArray();
            int freeCells=available.Length+1;
            int freeHeight=((freeCells+4)/5)*73;
            int total=freeHeight+(bound.Length==0?0:20+((bound.Length+4)/5)*73);
            var list=Scroll(panel,"BondPetList",12,67,417,243,Math.Max(244,total));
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
                confirm=Area(panel,"ChangeBondConfirm",0,0,441,320);
                Box(confirm,"Shade",0,0,441,320,new Color(0,0,0,.68f)).raycastTarget=true;
                var box=Area(confirm,"Dialog",86,88,269,141);
                WindowArt(box,"HeroEvolutionResult",0,0,269,141);
                EpisodeModalText(box,"Title","Смена хозяина",4,2,258,26,13);
                EpisodeModalText(box,"Question","После смены хозяина уровень способности «Связь с хозяином» будет сброшен. Хотите продолжить?",9,30,250,62,12);
                WindowButton(box,"ConfirmBond","OK","Green",22,99,100,27,()=>choose(pet?.Id??0));
                WindowButton(box,"CancelBond","Отмена","Blue",145,99,100,27,()=>
                    {confirm.gameObject.SetActive(false);Destroy(confirm.gameObject);confirm=null;});
            }
            void Cell(HeroBondPet pet,int i,int offset)
            {
                float x=(i%5)*82,y=offset+(i/5)*73;
                var cell=Area(list.content,"BondCell"+(pet?.Id??0),x,y,80,72);
                if(pet==null)
                {
                    WindowArt(cell,"Price",9,3,57,52);
                    EpisodeModalText(cell,"WithoutPet","Без питомца",1,50,76,19,10);
                }
                else
                {
                    EpisodePortraitCell(cell,new EpisodePortrait{Id=pet.Id,Level=pet.Level,Stars=pet.Stars,Image=pet.Portrait},11,1,54);
                    EpisodeModalText(cell,"PetName",pet.Name,0,53,79,16,10);
                }
                EpisodeClick(cell,"ChooseBondPet"+(pet?.Id??0),0,0,80,72,()=>Select(pet));
            }
            Cell(null,0,0);
            for(int i=0;i<available.Length;i++) Cell(available[i],i+1,0);
            if(bound.Length==0) return;
            EpisodeModalText(list.content,"Assigned","Питомцы с хозяином",0,freeHeight,407,20,12);
            for(int i=0;i<bound.Length;i++) Cell(bound[i],i,freeHeight+20);
        }
    }
}
