using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        Screen enchantOrigin;
        int enchantSlot, enchantMaterial, enchantQuantity;
        string enchantMessage;
        void OpenEnchanting(Screen origin,int slot=-1)
        {
            if(progress.Profile.teamLevel<EquipmentEnchantmentCatalog.Load().OpenLevel) return;
            enchantOrigin=origin;
            enchantMessage="";
            SelectEnchantHero(inspectingHero,slot);
        }

        void SelectEnchantHero(int id,int slot=-1)
        {
            var hero=progress.Profile.Hero(id);
            if(hero==null) return;
            inspectingHero=id;
            if(slot<0)
            {
                slot=Array.FindIndex(hero.equipment??Array.Empty<int>(),itemId=>ItemCatalog.Load().TryGetItem(itemId,out var i) && i.Quality>1);
                if(slot<0) slot=0;
            }
            SelectEnchantSlot(slot);
        }

        void SelectEnchantSlot(int slot)
        {
            enchantSlot=slot;
            enchantMaterial=0;
            enchantQuantity=1;
            enchantMessage="";
            ShowEnchanting();
        }

        void ShowEnchanting()
        {
            current=Screen.Enchanting;
            var q=progress.GetEquipmentEnchantment(inspectingHero,enchantSlot,enchantMaterial,enchantQuantity);
            var hero=progress.Profile.Hero(inspectingHero);
            var items=ItemCatalog.Load();
            if(hero==null || !items.TryGetEquipment(inspectingHero,hero.rank,out var rank)) { LeaveEnchanting();return; }
            var worn=rank.ItemIds.Select((id,slot)=>
            {
                items.TryGetItem(id,out var item);
                bool equipped=hero.equipment!=null && slot<hero.equipment.Length && hero.equipment[slot]==id;
                return new EquipmentCell {Slot=slot,ItemId=id,Name=item?.Name??"",Worn=equipped,Icon=item==null?null:ItemIcon(item)};
            }).ToArray();
            view.EquipmentEnchantView.ShowEnchantment(ProfileText(),RosterCards(inspectingHero),worn,q,progress.Profile.coins,enchantMessage,ItemIcon,
                id=>SelectEnchantHero(id),SelectEnchantSlot,(id,qty)=>
                {
                    enchantMaterial=id; enchantQuantity=qty; enchantMessage=""; ShowEnchanting();
                },()=>
                {
                    try
                    {
                        var paid=progress.EnchantEquipment(q);
                        enchantMessage=paid.NewStars>paid.Stars ? $"{paid.Item.Name} · {paid.NewStars}★" : $"Добавлено очков: {paid.Gain}";
                        enchantMaterial=0;enchantQuantity=1;
                    }
                    catch(InvalidOperationException e) { enchantMessage=e.Message; }
                    ShowEnchanting();
                });
        }

        void LeaveEnchanting()
        {
            if(enchantOrigin==Screen.City) ShowCity();
            else if(enchantOrigin==Screen.Quests) ShowDailyQuests("",view.QuestView.LastQuestPosition);
            else ShowEquipment(inspectingHero);
        }
    }
}
