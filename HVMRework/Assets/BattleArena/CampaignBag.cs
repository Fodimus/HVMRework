using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Items.Crafting;
using BattleArena.Pets;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignBag
    {

        readonly CampaignScene core;
        internal CampaignBag(CampaignScene core) => this.core = core;
        internal int selectedBagItem;
        internal InventoryCategory bagTab;

        internal void BindBag()
        {
            core.view.BagSaleView.BagRequested += () =>
            {
                core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Bag);
                core.view.BagSaleView.ResetBagPosition();
                bagTab = InventoryCategory.Equipment;
                ShowBag(0);
            };
            core.view.BagSaleView.BagTabRequested += tab =>
            {
                if (core.current != CampaignScreen.Bag || tab == bagTab) return;
                bagTab = tab;
                ShowBag(0);
            };
            core.view.BagSaleView.BagSelected += id => selectedBagItem = id;
            core.view.BagSaleView.BagPotionRequested += id => ShowBagPotion(id,false);
            core.view.BagSaleView.BagFragmentsRequested += ShowBagFragments;
            core.view.BagQuantumView.QuantumHeroesRequested += core.CampaignBagQuantum.ShowQuantumHeroes;
            core.view.BagSaleView.BagSaleRequested += id =>
            {
                var quote = core.progress.BagSales.GetBagSale(id);
                if (quote.Unavailable != null) { ShowBag(id, quote.Unavailable); return; }
                core.current = CampaignScreen.ItemSale;
                core.view.BagSaleView.ShowBagSale(core.CampaignFlow.ProfileText(), quote, core.HeroCards.ItemIcon(quote.Item));
            };
            core.view.BagSaleView.BagSaleConfirmed += (quote, quantity) =>
            {
                if (core.current != CampaignScreen.ItemSale) return;
                string note;
                try
                {
                    long gold = core.progress.BagSales.SellBagItem(quote.ItemId, quantity, quote.Owned, quote.Revision);
                    note = $"Продано ×{quantity}. Получено {gold} золота.";
                }
                catch (InvalidOperationException error) { note = error.Message; }
                catch (OverflowException) { note = "Сумма превышает допустимый предел."; }
                ShowBag(quote.ItemId, note);
            };
        }

        internal void ShowBagPotion(int itemId,bool pets)
        {
            var stack=core.progress.BagSales.GetBagSale(itemId);
            if (global::BattleArena.Progression.HeroPotions.PotionExperience(itemId)==0 || stack.Item==null) { ShowBag(itemId); return; }
            core.current=CampaignScreen.BagPotion;
            var profile=core.progress.Profile;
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
                    var quote=core.progress.PetProgressComponent.GetPetOptions(id);
                    level=quote.Record.level; experience=quote.Record.experience; needed=quote.ExperienceRequired;
                    reason=quote.TrainReason;
                    atCap=level>=petCatalog.MaxLevel(core.progress.Profile.teamLevel) || quote.RankLevelNeeded>0 && level>=quote.RankLevelNeeded;
                }
                else
                {
                    var hero=core.progress.Profile.Hero(id);
                    level=hero.level; experience=hero.experience; needed=core.progress.HeroExperienceRequired(level);
                    reason=core.progress.HeroPotions.HeroPotionUnavailable(id,itemId);
                    atCap=needed<=0 || core.campaign.TryGetTeamLevel(core.progress.Profile.teamLevel,out var teamLevel) &&
                        (level>teamLevel.MaxHeroLevel || level==teamLevel.MaxHeroLevel && experience>=needed);
                }
                string name=pets ? petCatalog.Get(id).Name : core.fighters.TryGetFighter(id,out var heroDef) ? heroDef.DisplayName : id.ToString();
                return new PotionRecipient { Id=id,Name=name,Level=level,Experience=experience,Needed=needed,
                    Reason=reason,Portrait=core.HeroCards.Portrait(id),ShowMaximum=atCap };
            }

            string Use(int id,long shown)
            {
                if (core.current!=CampaignScreen.BagPotion) return "Откройте рюкзак.";
                try
                {
                    if (pets) core.progress.PetDevelopmentComponent.UsePetPotion(id,itemId,shown,core.progress.Profile.pets.revision);
                    else core.progress.HeroPotions.UseHeroPotion(id,itemId,shown);
                    return null;
                }
                catch (InvalidOperationException error) { core.progress.BagSales.GetBagSale(itemId); return error.Message; }
            }
            core.view.BagPotionView.ShowBagPotion(core.CampaignFlow.ProfileText(),stack.Item.Name,core.HeroCards.ItemIcon(stack.Item),pets,recipients,
                ()=>core.progress.Profile.GetItemCount(itemId),Read,Use,tab=>ShowBagPotion(itemId,tab));
        }

        internal void ShowBag(int id, string notice = null)
        {
            core.view.BagSaleView.BagRelicsUnlocked = core.progress.Profile.HeroRelicProgressComponent.HeroRelicsAvailable;
            if (bagTab == InventoryCategory.Relics)
            {
                if (core.view.BagSaleView.BagRelicsUnlocked) { core.CampaignBagRelics.ShowBagRelics(null, notice); return; }
                bagTab = InventoryCategory.Equipment;
            }
            if (bagTab == InventoryCategory.Runes) { core.CampaignBagRunes.ShowBagRunes(notice); return; }
            var items = core.progress.BagSales.GetBagItems().Where(row => InventoryCategories.Of(row.Item) == bagTab).ToArray();
            var selected = items.FirstOrDefault(i => i.ItemId == id) ?? items.FirstOrDefault();
            selectedBagItem = selected?.ItemId ?? 0;
            core.current = CampaignScreen.Bag;
            core.view.BagSaleView.ShowBag(bagTab, items, selected, core.HeroCards.ItemIcon, notice,
                itemId => EquipmentCraftingCatalog.Load().TryGetFragmentRecipe(itemId, out _));
        }

        internal void ShowBagFragments(int fragmentId)
        {
            if (core.current != CampaignScreen.Bag || fragmentId != selectedBagItem ||
                !EquipmentCraftingCatalog.Load().TryGetFragmentRecipe(fragmentId, out var recipe)) return;
            var catalog = ItemCatalog.Load();
            if (!catalog.TryGetItem(fragmentId, out var fragment) || !catalog.TryGetItem(recipe.ItemId, out var product)) return;
            var quote = core.progress.EquipmentCraftingProgress.GetCraftingQuote(recipe.ItemId);
            core.current = CampaignScreen.BagFragments;
            core.view.BagFragmentsView.ShowBagFragments(fragment, product, core.HeroCards.ItemIcon, quote, quantity =>
            {
                if (core.current != CampaignScreen.BagFragments) return;
                try
                {
                    core.progress.EquipmentCraftingProgress.CraftEquipmentItem(product.Id, quote.Revision, quantity);
                    ShowBag(fragmentId, $"Собрано ×{quantity}. {product.Name}");
                }
                catch (InvalidOperationException error) { ShowBag(fragmentId, error.Message); }
                catch (OverflowException) { ShowBag(fragmentId, "Переполнен запас предмета."); }
            });
        }
    }
}
