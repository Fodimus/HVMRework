using System;
using System.Linq;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class SquadPetSlot
    {
        public int ActiveId, UnlockLevel;
        public bool Unlocked;
        public EpisodePortrait[] Pets;
        public Action<int> Select;
    }

    internal sealed class CampaignSquadPetsView
    {

        readonly CampaignCanvas core;
        internal CampaignSquadPetsView(CampaignCanvas core) => this.core = core;
        internal RectTransform squadPetOverlay;
        public bool CloseSquadPets() => CampaignRaidView.DismissEpisodeOverlay(ref squadPetOverlay);

        internal void DrawSquadPetSlot(RectTransform panel, SquadPetSlot slot, bool interactive)
        {
            core.FirstEpisodePart.EpisodeArt(panel, "Slot", 25, 266, 45, 45);
            var active = slot?.Pets?.FirstOrDefault(pet => pet.Id == slot.ActiveId);
            if (active != null) core.FirstEpisodePart.EpisodePortraitCell(panel,active,26,267,42);
            else if (slot == null || !slot.Unlocked) core.FirstEpisodePart.EpisodeArt(panel, "Lock", 35, 275, 23, 22);
            if (slot == null || !interactive) return;
            core.FirstEpisodePart.EpisodeClick(panel,"SquadPetSlot",24,265,47,47,() =>
            {
                if (slot.Unlocked) OpenSquadPets(slot);
                else
                {
                    if (core.FirstEpisodePart.episodeTooltip) global::UnityEngine.Object.Destroy(core.FirstEpisodePart.episodeTooltip.gameObject);
                    core.FirstEpisodePart.episodeTooltip=UiWidgets.Area(panel,"PetGate",7,204,163,61);
                    core.FirstEpisodePart.EpisodeArt(core.FirstEpisodePart.episodeTooltip,"Hint",0,0,163,61);
                    core.FirstEpisodePart.EpisodeModalText(core.FirstEpisodePart.episodeTooltip,"PetGateText",$"Будет доступно на {slot.UnlockLevel} уровне команды.",5,5,153,45,11);
                    core.FirstEpisodePart.EpisodeClick(core.FirstEpisodePart.episodeTooltip,"ClosePetGate",0,0,163,61,()=>global::UnityEngine.Object.Destroy(core.FirstEpisodePart.episodeTooltip.gameObject));
                }
            });
        }

        internal void OpenSquadPets(SquadPetSlot slot)
        {
            var panel = core.CampaignRaidView.OpenEpisodeOverlay(ref squadPetOverlay,"SquadPets","SquadPetWindow",448,301,()=>CloseSquadPets());
            core.FirstEpisodePart.EpisodeModalText(panel,"PetsHeading","Питомцы",64,2,320,24,15);
            var face = core.FirstEpisodePart.EpisodeArt(panel,"CloseButton",417,4,25,26);
            core.FirstEpisodePart.EpisodeArt(panel,"Cross",422,8,15,16);
            core.FirstEpisodePart.EpisodeClick(panel,"CancelSquadPet",417,4,25,26,()=>CloseSquadPets(),face:face);
            int selected = slot.ActiveId;
            string tag = "";
            RectTransform contents = null;
            void Draw()
            {
                if (contents)
                {
                    contents.gameObject.SetActive(false);
                    global::UnityEngine.Object.Destroy(contents.gameObject);
                }
                contents = UiWidgets.Area(panel,"PetChoices",0,0,448,301);
                int index=0;
                foreach (var filter in CollectionView.CollectionTags.Where(t=>t!="ready"))
                {
                    var key=filter;
                    float x=index==0?13:69+(index-1)*35;
                    float w=index==0?50:34;
                    var tab=core.GameWindowsPart.WindowArt(contents,tag==key?"TabActive":"Tab",x,33,w,24);
                    if(key.Length==0) core.FirstEpisodePart.EpisodeModalText(contents,"AllPets","Все",x,33,w,24,11);
                    else core.GameWindowsPart.WindowArt(contents,"Tag_"+key,x+6,35,21,20);
                    core.FirstEpisodePart.EpisodeClick(contents,"PetFilter"+(key.Length==0?"All":key),x,33,w,24,()=>{tag=key;Draw();},face:tab);
                    index++;
                }
                var pets=slot.Pets.Where(p=>tag.Length==0 || p.Tag==tag).ToArray();
                var list=core.UiWidgets.Scroll(contents,"BattlePets",12,61,427,188,62*((pets.Length+5)/6));
                for(int i=0;i<pets.Length;i++)
                {
                    var pet=pets[i];
                    float x=5+i%6*70,y=4+i/6*62;
                    var portrait=core.FirstEpisodePart.EpisodePortraitCell(list.content,pet,x,y,48);
                    if(selected==pet.Id) core.FirstEpisodePart.EpisodeArt(list.content,"Chosen",x+27,y+23,33,25);
                    core.FirstEpisodePart.EpisodeClick(list.content,"PickPet"+pet.Id,x-1,y-1,61,56,()=>
                    {
                        selected=selected==pet.Id?0:pet.Id;
                        Draw();
                    },face:portrait);
                }
                if(pets.Length==0) core.FirstEpisodePart.EpisodeModalText(contents,"NoPets","Нет питомцев",18,87,408,34,12);
                if(selected==0 && slot.ActiveId==0)
                    core.FirstEpisodePart.EpisodeModalText(contents,"ChoosePet","Выберите питомца",18,261,412,27,12);
                else
                    core.GameWindowsPart.WindowButton(contents,"ApplySquadPet",selected==0?"Снять":"Добавить","Green",184,261,80,28,()=>
                    {
                        CloseSquadPets();
                        slot.Select(selected);
                    });
            }
            Draw();
        }
    }
}
