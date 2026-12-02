using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Items.Crafting;
using BattleArena.Pets;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int selectedBagItem;
        InventoryCategory bagTab;

        void BindBag()
        {
            view.BagSaleView.BagRequested += () =>
            {
                RememberWindowOrigin(Screen.Bag);
                view.BagSaleView.ResetBagPosition();
                bagTab = InventoryCategory.Equipment;
                ShowBag(0);
            };
            view.BagSaleView.BagTabRequested += tab =>
            {
                if (current != Screen.Bag || tab == bagTab) return;
                bagTab = tab;
                ShowBag(0);
            };
            view.BagSaleView.BagSelected += id => selectedBagItem = id;
            view.BagSaleView.BagPotionRequested += id => ShowBagPotion(id,false);
            view.BagSaleView.BagFragmentsRequested += ShowBagFragments;
            view.BagQuantumView.QuantumHeroesRequested += ShowQuantumHeroes;
            view.BagSaleView.BagSaleRequested += id =>
            {
                var quote = progress.GetBagSale(id);
                if (quote.Unavailable != null) { ShowBag(id, quote.Unavailable); return; }
                current = Screen.ItemSale;
                view.BagSaleView.ShowBagSale(ProfileText(), quote, ItemIcon(quote.Item));
            };
            view.BagSaleView.BagSaleConfirmed += (quote, quantity) =>
            {
                if (current != Screen.ItemSale) return;
                string note;
                try
                {
                    long gold = progress.SellBagItem(quote.ItemId, quantity, quote.Owned, quote.Revision);
                    note = $"Продано ×{quantity}. Получено {gold} золота.";
                }
                catch (InvalidOperationException error) { note = error.Message; }
                catch (OverflowException) { note = "Сумма превышает допустимый предел."; }
                ShowBag(quote.ItemId, note);
            };
        }

        void ShowBagPotion(int itemId,bool pets)
        {
            var stack=progress.GetBagSale(itemId);
            if (CampaignProgress.PotionExperience(itemId)==0 || stack.Item==null) { ShowBag(itemId); return; }
            current=Screen.BagPotion;
            var profile=progress.Profile;
            var petCatalog=PetCatalog.Load();
            int[] recipients=pets
                ? profile.pets?.roster?.OrderByDescending(p=>p.level).ThenBy(p=>p.id).Select(p=>p.id).ToArray() ?? Array.Empty<int>()
                : profile.heroes.OrderByDescending(h=>h.level).ThenBy(h=>h.unitId).Select(h=>h.unitId).ToArray();

            PotionRecipient Read(int id)
            {
                int level,needed;
                long experience;
                string reason;
                bool atCap;
                if (pets)
                {
                    var quote=progress.GetPetOptions(id);
                    level=quote.Record.level; experience=quote.Record.experience; needed=quote.ExperienceRequired;
                    reason=quote.TrainReason;
                    atCap=level>=petCatalog.MaxLevel(progress.Profile.teamLevel) || quote.RankLevelNeeded>0 && level>=quote.RankLevelNeeded;
                }
                else
                {
                    var hero=progress.Profile.Hero(id);
                    level=hero.level; experience=hero.experience; needed=progress.HeroExperienceRequired(level);
                    reason=progress.HeroPotionUnavailable(id,itemId);
                    atCap=needed<=0 || campaign.TryGetTeamLevel(progress.Profile.teamLevel,out var teamLevel) &&
                        (level>teamLevel.MaxHeroLevel || level==teamLevel.MaxHeroLevel && experience>=needed);
                }
                string name=pets ? petCatalog.Get(id).Name : fighters.TryGetFighter(id,out var heroDef) ? heroDef.DisplayName : id.ToString();
                return new PotionRecipient { Id=id,Name=name,Level=level,Experience=experience,Needed=needed,
                    Reason=reason,Portrait=Portrait(id),ShowMaximum=atCap };
            }

            string Use(int id,long shown)
            {
                if (current!=Screen.BagPotion) return "Откройте рюкзак.";
                try
                {
                    if (pets) progress.UsePetPotion(id,itemId,shown,progress.Profile.pets.revision);
                    else progress.UseHeroPotion(id,itemId,shown);
                    return null;
                }
                catch (InvalidOperationException error) { progress.GetBagSale(itemId); return error.Message; }
            }
            view.BagPotionView.ShowBagPotion(ProfileText(),stack.Item.Name,ItemIcon(stack.Item),pets,recipients,
                ()=>progress.Profile.GetItemCount(itemId),Read,Use,tab=>ShowBagPotion(itemId,tab));
        }

        void ShowBag(int id, string notice = null)
        {
            view.BagSaleView.BagRelicsUnlocked = progress.Profile.HeroRelicsAvailable;
            if (bagTab == InventoryCategory.Relics)
            {
                if (view.BagSaleView.BagRelicsUnlocked) { ShowBagRelics(null, notice); return; }
                bagTab = InventoryCategory.Equipment;
            }
            if (bagTab == InventoryCategory.Runes) { ShowBagRunes(notice); return; }
            var items = progress.GetBagItems().Where(row => InventoryCategories.Of(row.Item) == bagTab).ToArray();
            var selected = items.FirstOrDefault(i => i.ItemId == id) ?? items.FirstOrDefault();
            selectedBagItem = selected?.ItemId ?? 0;
            current = Screen.Bag;
            view.BagSaleView.ShowBag(bagTab, items, selected, ItemIcon, notice,
                itemId => EquipmentCraftingCatalog.Load().TryGetFragmentRecipe(itemId, out _));
        }

        void ShowBagFragments(int fragmentId)
        {
            if (current != Screen.Bag || fragmentId != selectedBagItem ||
                !EquipmentCraftingCatalog.Load().TryGetFragmentRecipe(fragmentId, out var recipe)) return;
            var catalog = ItemCatalog.Load();
            if (!catalog.TryGetItem(fragmentId, out var fragment) || !catalog.TryGetItem(recipe.ItemId, out var product)) return;
            var quote = progress.GetCraftingQuote(recipe.ItemId);
            current = Screen.BagFragments;
            view.BagFragmentsView.ShowBagFragments(fragment, product, ItemIcon, quote, quantity =>
            {
                if (current != Screen.BagFragments) return;
                try
                {
                    progress.CraftEquipmentItem(product.Id, quote.Revision, quantity);
                    ShowBag(fragmentId, $"Собрано ×{quantity}. {product.Name}");
                }
                catch (InvalidOperationException error) { ShowBag(fragmentId, error.Message); }
                catch (OverflowException) { ShowBag(fragmentId, "Переполнен запас предмета."); }
            });
        }
    }
}
