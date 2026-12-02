using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignEquipmentBatch
    {

        readonly CampaignScene core;
        internal CampaignEquipmentBatch(CampaignScene core) => this.core = core;
        internal HeroEquipmentBatch pendingEquipment;

        internal void ShowEquipAll()
        {
            if(core.current is not (CampaignScreen.Equipment or CampaignScreen.CollectionHero)) return;
            if(core.current==CampaignScreen.CollectionHero) core.inspectingHero=core.CampaignCollection.collectionHero;
            var preview=core.progress.HeroEquipmentBatchComponent.GetAvailableEquipment(core.inspectingHero);
            if(preview.Slots.Length==0 || !core.fighters.TryGetFighter(core.inspectingHero,out var fighter)) return;
            var items=ItemCatalog.Load();
            var cards=preview.Slots.Select((slot,index)=>
            {
                if(!items.TryGetItem(preview.ItemIds[index],out var item))
                    throw new InvalidOperationException("Не найден предмет для ячейки "+(slot+1));
                return new EquipmentCell{Slot=slot,Name=item.Name,Icon=core.HeroCards.ItemIcon(item)};
            }).ToArray();
            pendingEquipment=preview;
            int id=core.inspectingHero;
            core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.EquipAll,core.current==CampaignScreen.CollectionHero ? ()=>core.CampaignCollection.ShowCollectionHero(id) : ()=>core.HeroEquipmentScreen.ShowEquipment(id));
            core.current=CampaignScreen.EquipAll;
            core.view.EquipmentView.ShowEquipAll(core.CampaignFlow.ProfileText(),fighter.DisplayName,cards);
        }

        internal void ConfirmEquipAll()
        {
            if(core.current!=CampaignScreen.EquipAll) return;
            try { core.progress.HeroEquipmentBatchComponent.EquipAll(core.inspectingHero,pendingEquipment); core.CampaignFlow.Back(); }
            catch(Exception failure) { core.CampaignFlow.ShowError(failure); }
        }
    }
}
