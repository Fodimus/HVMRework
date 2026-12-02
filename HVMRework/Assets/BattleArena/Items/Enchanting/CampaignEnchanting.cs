using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignEnchanting
    {

        readonly CampaignGame core;
        internal CampaignEnchanting(CampaignGame core) => this.core = core;
        internal CampaignGameScreen enchantOrigin;
        internal int enchantSlot, enchantMaterial, enchantQuantity;
        internal string enchantMessage;
        internal void OpenEnchanting(CampaignGameScreen origin,int slot=-1)
        {
            if(core.progress.Profile.teamLevel<EquipmentEnchantmentCatalog.Load().OpenLevel) return;
            enchantOrigin=origin;
            enchantMessage="";
            SelectEnchantHero(core.inspectingHero,slot);
        }

        internal void SelectEnchantHero(int id,int slot=-1)
        {
            var hero=core.progress.Profile.Hero(id);
            if(hero==null) return;
            core.inspectingHero=id;
            if(slot<0)
            {
                slot=Array.FindIndex(hero.equipment??Array.Empty<int>(),itemId=>ItemCatalog.Load().TryGetItem(itemId,out var i) && i.Quality>1);
                if(slot<0) slot=0;
            }
            SelectEnchantSlot(slot);
        }

        internal void SelectEnchantSlot(int slot)
        {
            enchantSlot=slot;
            enchantMaterial=0;
            enchantQuantity=1;
            enchantMessage="";
            ShowEnchanting();
        }

        internal void ShowEnchanting()
        {
            core.current=CampaignGameScreen.Enchanting;
            var q=core.progress.EquipmentEnchanting.GetEquipmentEnchantment(core.inspectingHero,enchantSlot,enchantMaterial,enchantQuantity);
            var hero=core.progress.Profile.Hero(core.inspectingHero);
            var items=ItemCatalog.Load();
            if(hero==null || !items.TryGetEquipment(core.inspectingHero,hero.rank,out var rank)) { LeaveEnchanting();return; }
            var worn=rank.ItemIds.Select((id,slot)=>
            {
                items.TryGetItem(id,out var item);
                bool equipped=hero.equipment!=null && slot<hero.equipment.Length && hero.equipment[slot]==id;
                return new EquipmentCell {Slot=slot,ItemId=id,Name=item?.Name??"",Worn=equipped,Icon=item==null?null:core.ItemIcon(item)};
            }).ToArray();
            core.view.EquipmentEnchantView.ShowEnchantment(core.ProfileText(),core.RosterCards(core.inspectingHero),worn,q,core.progress.Profile.coins,enchantMessage,core.ItemIcon,
                id=>SelectEnchantHero(id),SelectEnchantSlot,(id,qty)=>
                {
                    enchantMaterial=id; enchantQuantity=qty; enchantMessage=""; ShowEnchanting();
                },()=>
                {
                    try
                    {
                        var paid=core.progress.EquipmentEnchanting.EnchantEquipment(q);
                        enchantMessage=paid.NewStars>paid.Stars ? $"{paid.Item.Name} · {paid.NewStars}★" : $"Добавлено очков: {paid.Gain}";
                        enchantMaterial=0;enchantQuantity=1;
                    }
                    catch(InvalidOperationException e) { enchantMessage=e.Message; }
                    ShowEnchanting();
                });
        }

        internal void LeaveEnchanting()
        {
            if(enchantOrigin==CampaignGameScreen.City) core.CampaignNavigation.ShowCity();
            else if(enchantOrigin==CampaignGameScreen.Quests) core.CampaignQuestsScreen.ShowDailyQuests("",core.view.QuestView.LastQuestPosition);
            else core.ShowEquipment(core.inspectingHero);
        }
    }
}
