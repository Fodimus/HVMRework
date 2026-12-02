using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        HeroEquipmentBatch pendingEquipment;

        void ShowEquipAll()
        {
            if(current is not (Screen.Equipment or Screen.CollectionHero)) return;
            if(current==Screen.CollectionHero) inspectingHero=collectionHero;
            var preview=progress.GetAvailableEquipment(inspectingHero);
            if(preview.Slots.Length==0 || !fighters.TryGetFighter(inspectingHero,out var fighter)) return;
            var items=ItemCatalog.Load();
            var cards=preview.Slots.Select((slot,index)=>
            {
                if(!items.TryGetItem(preview.ItemIds[index],out var item))
                    throw new InvalidOperationException("Не найден предмет для ячейки "+(slot+1));
                return new EquipmentCell{Slot=slot,Name=item.Name,Icon=ItemIcon(item)};
            }).ToArray();
            pendingEquipment=preview;
            int id=inspectingHero;
            RememberWindowOrigin(Screen.EquipAll,current==Screen.CollectionHero ? ()=>ShowCollectionHero(id) : ()=>ShowEquipment(id));
            current=Screen.EquipAll;
            view.EquipmentView.ShowEquipAll(ProfileText(),fighter.DisplayName,cards);
        }

        void ConfirmEquipAll()
        {
            if(current!=Screen.EquipAll) return;
            try { progress.EquipAll(inspectingHero,pendingEquipment); Back(); }
            catch(Exception failure) { ShowError(failure); }
        }
    }
}
