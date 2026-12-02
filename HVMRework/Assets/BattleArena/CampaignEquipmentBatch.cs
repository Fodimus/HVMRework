using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignEquipmentBatch
    {

        readonly CampaignGame core;
        internal CampaignEquipmentBatch(CampaignGame core) => this.core = core;
        internal HeroEquipmentBatch pendingEquipment;

        internal void ShowEquipAll()
        {
            if(core.current is not (CampaignGameScreen.Equipment or CampaignGameScreen.CollectionHero)) return;
            if(core.current==CampaignGameScreen.CollectionHero) core.inspectingHero=core.CampaignCollection.collectionHero;
            var preview=core.progress.HeroEquipmentBatchComponent.GetAvailableEquipment(core.inspectingHero);
            if(preview.Slots.Length==0 || !core.fighters.TryGetFighter(core.inspectingHero,out var fighter)) return;
            var items=ItemCatalog.Load();
            var cards=preview.Slots.Select((slot,index)=>
            {
                if(!items.TryGetItem(preview.ItemIds[index],out var item))
                    throw new InvalidOperationException("Не найден предмет для ячейки "+(slot+1));
                return new EquipmentCell{Slot=slot,Name=item.Name,Icon=core.ItemIcon(item)};
            }).ToArray();
            pendingEquipment=preview;
            int id=core.inspectingHero;
            core.CampaignWindowNavigation.RememberWindowOrigin(CampaignGameScreen.EquipAll,core.current==CampaignGameScreen.CollectionHero ? ()=>core.CampaignCollection.ShowCollectionHero(id) : ()=>core.ShowEquipment(id));
            core.current=CampaignGameScreen.EquipAll;
            core.view.EquipmentView.ShowEquipAll(core.ProfileText(),fighter.DisplayName,cards);
        }

        internal void ConfirmEquipAll()
        {
            if(core.current!=CampaignGameScreen.EquipAll) return;
            try { core.progress.HeroEquipmentBatchComponent.EquipAll(core.inspectingHero,pendingEquipment); core.Back(); }
            catch(Exception failure) { core.ShowError(failure); }
        }
    }
}
