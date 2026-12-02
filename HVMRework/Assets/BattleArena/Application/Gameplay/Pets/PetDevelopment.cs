using System;
using System.Linq;
using BattleArena.Progression;
using BattleArena.Pets;
namespace BattleArena.Pets
{
    internal static class PetDevelopment
    {
        internal static bool HasGearMaterials(PlayerJourney player,PetDefinition definition,PetProgress pet)
        {
            var catalog=PetCatalog.Load();
            var empty=Enumerable.Range(0,6).Where(slot=>(pet.equippedMask & (1<<slot))==0);
            long needed=empty.Select(slot=>catalog.Equipment(definition,pet.rank,slot).MaterialValue).DefaultIfEmpty(0).Min();
            if(needed==0) return false;
            needed-=player.pets.powerScrolls;
            foreach(var other in catalog.All)
            {
                if(needed<=0) break;
                if(other.StoneItemId!=definition.StoneItemId) needed-=player.GetItemCount(other.StoneItemId);
            }
            return needed<=0;
        }

        internal static PetOptions Preview(PlayerJourney player, PetDefinition definition)
        {
            var catalog = PetCatalog.Load();
            var pet = player.PlayerJourneyPetProgress.GetPet(definition.Id);
            var ledger = player.pets;
            string gate = player.teamLevel < catalog.OpenLevel ? $"Требуется уровень команды {catalog.OpenLevel}."
                : CampaignProgress.Pending(player) ? "Завершите текущий бой."
                : ledger?.initialized != true ? "Откройте здание питомцев." : "";
            string ownership = gate.Length != 0 ? gate : pet == null ? "Сначала призовите питомца." : "";
            int rank = pet?.rank ?? definition.InitialRank;
            var evolution = catalog.Star((pet?.stars ?? definition.InitialStars) + 1);
            var options = new PetOptions
            {
                Definition = definition, Record = pet, Revision = ledger?.revision ?? 0,
                StonesOwned = player.GetItemCount(definition.StoneItemId),
                RecruitStones = catalog.Star(definition.InitialStars).RecruitStones,
                EvolutionStones = evolution?.Stones ?? 0, EvolutionGold = evolution?.Gold ?? 0,
                ExperienceRequired = pet == null ? 0 : catalog.ExperienceRequired(pet.level),
                RankLevelNeeded = catalog.MinimumLevelForRank(rank + 1),
                ConnectionScrolls = pet == null ? 0 : catalog.SkillPrice(pet.connectionLevel),
                Slots = new PetGearOption[6]
            };
            options.RecruitReason = gate.Length != 0 ? gate : pet != null ? "Питомец уже в коллекции."
                : options.StonesOwned < options.RecruitStones ? "Недостаточно личных квантов." : "";
            options.EvolveReason = ownership.Length != 0 ? ownership : evolution == null ? "Достигнуто максимальное число звёзд."
                : options.StonesOwned < options.EvolutionStones ? "Недостаточно личных квантов."
                : player.coins < options.EvolutionGold ? "Недостаточно золота." : "";
            // Higher original levels specify a team cap; the rank table stops providing
            // new level breakpoints after rank 13. The final six gear cells still exist.
            int teamCap = catalog.MaxLevel(player.teamLevel);
            int trainingCap = options.RankLevelNeeded > 0 ? Math.Min(teamCap, options.RankLevelNeeded) : teamCap;
            options.TrainReason = ownership;
            if (ownership.Length == 0)
            {
                if (pet.level >= trainingCap)
                    options.TrainReason = pet.level >= teamCap ? "Достигнут предел уровня для команды." : "Для продолжения проведите слияние снаряжения.";
                else
                    ChooseTrainingPotion(player, catalog, pet, trainingCap, options);
            }
            FillEquipment(player, catalog, definition, rank, ownership, options);
            options.PromoteReason = ownership.Length != 0 ? ownership : rank >= catalog.MaxRank ? "Достигнут максимальный ранг."
                : pet.level < options.RankLevelNeeded ? $"Для слияния требуется уровень питомца {options.RankLevelNeeded}."
                : pet.equippedMask != 63 ? "Создайте снаряжение во всех шести ячейках." : "";
            options.ConnectionReason = ownership.Length != 0 ? ownership
                : rank < definition.SkillUnlockRanks[4] ? $"Связь открывается на ранге {definition.SkillUnlockRanks[4]}."
                : pet.ownerHeroId <= 0 ? "Сначала выберите хозяина."
                : pet.connectionLevel >= pet.level || options.ConnectionScrolls <= 0 ? "Достигнут предел уровня связи."
                : ledger.powerScrolls < options.ConnectionScrolls ? "Недостаточно свитков силы." : "";
            return options;
        }

        static void ChooseTrainingPotion(PlayerJourney player, PetCatalog catalog, PetProgress pet, int cap, PetOptions quote)
        {
            long capacity = -pet.experience;
            for (int level = pet.level; level < cap; level++) capacity += catalog.ExperienceRequired(level);
            long next = quote.ExperienceRequired - pet.experience;
            if (next <= 0)
            {
                quote.TrainReason = "";
                return;
            }
            // Prefer the strongest owned potion that fits. Spend from only one displayed stack.
            for (int index = catalog.Potions.Count - 1; index >= 0; index--)
            {
                var potion = catalog.Potions[index];
                long use = Math.Min(player.GetItemCount(potion.ItemId), capacity / potion.Experience);
                use = Math.Min(use, (next + potion.Experience - 1) / potion.Experience);
                if (use <= 0) continue;
                quote.TrainItemId = potion.ItemId;
                quote.TrainItemCount = checked((int)use);
                quote.TrainExperience = checked((int)(use * potion.Experience));
                quote.TrainReason = "";
                return;
            }
            // Pet thresholds need not be divisible by a 24-XP potion. Bank all excess
            // at the cap and release it when the team's limit or the pet's rank increases.
            foreach (var potion in catalog.Potions)
                if (player.GetItemCount(potion.ItemId) > 0)
                {
                    quote.TrainItemId = potion.ItemId;
                    quote.TrainItemCount = 1;
                    quote.TrainExperience = potion.Experience;
                    quote.TrainReason = "";
                    return;
                }
            quote.TrainReason = "В рюкзаке нет зелий опыта.";
        }

        static void FillEquipment(PlayerJourney player, PetCatalog catalog, PetDefinition pet, int rank, string ownership, PetOptions quote)
        {
            for (int index = 0; index < quote.Slots.Length; index++)
            {
                var gear = catalog.Equipment(pet, rank, index);
                bool equipped = quote.Record != null && (quote.Record.equippedMask & (1 << index)) != 0;
                var option = new PetGearOption
                {
                    Index = index, EquipmentId = gear.Id, Name = gear.Name, RequiredLevel = gear.RequiredLevel,
                    GoldCost = gear.GoldCost, ScrollCost = (gear.MaterialValue + catalog.ScrollGearValue - 1) / catalog.ScrollGearValue,
                    Equipped = equipped
                };
                option.Reason = ownership.Length != 0 ? ownership : equipped ? "Снаряжение уже создано."
                    : quote.Record.level < gear.RequiredLevel ? $"Требуется уровень питомца {gear.RequiredLevel}."
                    : player.coins < option.GoldCost ? "Недостаточно золота."
                    : player.pets.powerScrolls < option.ScrollCost ? "Недостаточно свитков силы." : "";
                quote.Slots[index] = option;
            }
        }
    }
}

namespace BattleArena.Progression
{
    internal sealed class PetDevelopmentComponent
    {

        readonly CampaignProgress core;
        internal PetDevelopmentComponent(CampaignProgress core) => this.core = core;
        public void TrainPet(int id, long revision)
        {
            var catalog = PetCatalog.Load();
            var definition = catalog.Get(id);
            var shown = PetDevelopment.Preview(core.Profile, definition);
            core.PetProgressComponent.CommitPetCommand("train/" + id, revision, (p, ledger) =>
            {
                var quote = PetDevelopment.Preview(p, definition);
                PetProgressComponent.RequirePetAction(quote.TrainReason);
                if (shown.TrainItemId != quote.TrainItemId || shown.TrainItemCount != quote.TrainItemCount)
                    throw new InvalidOperationException("Запас зелий изменился. Обновите карточку.");
                if (quote.TrainItemCount > 0 && !p.TrySpendItem(quote.TrainItemId, quote.TrainItemCount))
                    throw new InvalidOperationException("В рюкзаке недостаточно зелий опыта.");
                AddPetExperience(catalog,p,quote,quote.TrainExperience);
            });
        }

        public void UsePetPotion(int petId,int itemId,long expectedStock,long revision)
        {
            var catalog=PetCatalog.Load();
            var definition=catalog.Get(petId);
            var potion=catalog.Potions.FirstOrDefault(entry=>entry.ItemId==itemId);
            if (potion==null) throw new InvalidOperationException("Этот предмет не даёт опыта питомцу.");
            core.PetProgressComponent.CommitPetCommand("potion/"+petId+"/"+itemId,revision,(p,ledger)=>
            {
                var quote=PetDevelopment.Preview(p,definition);
                PetProgressComponent.RequirePetAction(quote.TrainReason);
                if (p.GetItemCount(itemId)!=expectedStock || !p.TrySpendItem(itemId,1))
                    throw new InvalidOperationException("Количество зелий изменилось. Выберите получателя ещё раз.");
                AddPetExperience(catalog,p,quote,potion.Experience);
            });
        }

        internal 
        static void AddPetExperience(PetCatalog catalog,PlayerJourney p,PetOptions quote,int added)
        {
            var pet=quote.Record;
            pet.experience=checked(pet.experience+added);
            int cap=catalog.MaxLevel(p.teamLevel);
            if (quote.RankLevelNeeded>0) cap=Math.Min(cap,quote.RankLevelNeeded);
            int needed=catalog.ExperienceRequired(pet.level);
            while (pet.level<cap && needed>0 && pet.experience>=needed)
            {
                pet.experience-=needed;
                pet.level++;
                needed=catalog.ExperienceRequired(pet.level);
            }
        }

        public void EvolvePet(int id, long revision)
        {
            var definition = PetCatalog.Load().Get(id);
            core.PetProgressComponent.CommitPetCommand("evolve/" + id, revision, (p, ledger) =>
            {
                var quote = PetDevelopment.Preview(p, definition);
                PetProgressComponent.RequirePetAction(quote.EvolveReason);
                if (!p.TrySpendItem(definition.StoneItemId, quote.EvolutionStones))
                    throw new InvalidOperationException("Недостаточно личных квантов.");
                p.coins -= quote.EvolutionGold;
                p.IntroQuestProgressComponent.RecordIntroSpend(14, checked((int)quote.EvolutionGold));
                quote.Record.stars++;
            });
        }

        public void EquipPet(int id, int slotIndex, long revision)
        {
            var definition = PetCatalog.Load().Get(id);
            if (slotIndex < 0 || slotIndex >= 6) throw new ArgumentOutOfRangeException(nameof(slotIndex));
            core.PetProgressComponent.CommitPetCommand($"equip/{id}/{slotIndex}", revision, (p, ledger) =>
            {
                var quote = PetDevelopment.Preview(p, definition);
                var slot = quote.Slots[slotIndex];
                PetProgressComponent.RequirePetAction(slot.Reason);
                p.coins -= slot.GoldCost;
                p.IntroQuestProgressComponent.RecordIntroSpend(14, slot.GoldCost);
                ledger.powerScrolls -= slot.ScrollCost;
                quote.Record.equippedMask |= 1 << slotIndex;
            });
        }

        public void PromotePet(int id, long revision)
        {
            var definition = PetCatalog.Load().Get(id);
            core.PetProgressComponent.CommitPetCommand("promote/" + id, revision, (p, ledger) =>
            {
                var quote = PetDevelopment.Preview(p, definition);
                PetProgressComponent.RequirePetAction(quote.PromoteReason);
                quote.Record.rank++;
                quote.Record.equippedMask = 0;
            });
        }

        public void TrainPetConnection(int id, long revision)
        {
            var definition = PetCatalog.Load().Get(id);
            core.PetProgressComponent.CommitPetCommand("bond/" + id, revision, (p, ledger) =>
            {
                var quote = PetDevelopment.Preview(p, definition);
                PetProgressComponent.RequirePetAction(quote.ConnectionReason);
                ledger.powerScrolls -= quote.ConnectionScrolls;
                quote.Record.connectionLevel++;
            });
        }

        public void TrainPetSkill(int id,int slot,long revision)
        {
            if (slot<0 || slot>=4) throw new ArgumentOutOfRangeException(nameof(slot));
            core.PetProgressComponent.CommitPetCommand($"skill/{id}/{slot}",revision,(player,ledger)=>
            {
                var definition=PetCatalog.Load().Get(id);
                var pet=player.PlayerJourneyPetProgress.GetPet(id);
                if (pet==null) throw new InvalidOperationException("Сначала призовите питомца.");
                if (pet.rank<definition.SkillUnlockRanks[slot])
                    throw new InvalidOperationException($"Навык открывается на ранге {definition.SkillUnlockRanks[slot]}.");
                int level=pet.SkillLevel(definition,slot);
                int price=PetCatalog.Load().SkillPrice(level);
                if (level>=pet.level || price<=0) throw new InvalidOperationException("Достигнут предел уровня навыка.");
                if (ledger.powerScrolls<price) throw new InvalidOperationException("Недостаточно свитков силы.");
                if (pet.skillLevels==null || pet.skillLevels.Length<4) Array.Resize(ref pet.skillLevels,4);
                ledger.powerScrolls-=price;
                pet.skillLevels[slot]=level+1;
            });
        }
    }
}
