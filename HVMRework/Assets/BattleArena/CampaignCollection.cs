using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Presentation;
using BattleArena.Items;
using BattleArena.Progression;
using BattleArena.Quests;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int collectionHero, displayedStars;
        string collectionFilter = "";

        void OpenCollection()
        {
            RememberWindowOrigin(Screen.Collection);
            view.CollectionRosterView.ResetRosterPosition();
            collectionFilter = "";
            ShowHeroRoster();
        }

        void ShowHeroRoster()
        {
            current = Screen.Collection;
            var rules = HeroCollectionRules.Load();
            var profile = progress.Profile;
            var owned = profile.heroes.ToDictionary(hero => hero.unitId);
            var cards = new List<CollectionCard>();
            var farmable=new Dictionary<int,bool>();
            bool FindItem(int item)
            {
                if(!farmable.TryGetValue(item,out var found)) farmable[item]=found=CanFarmEquipmentItem(item);
                return found;
            }
            long now=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            foreach (var fighter in fighters.Fighters)
            {
                if (fighter.UnitType != 1 || !rules.TryGetHero(fighter.UnitId, out var entry)) continue;
                int id = fighter.UnitId;
                owned.TryGetValue(id, out var hero);
                if (hero==null && (entry.Status!=0 || now<entry.UnlockedAt)) continue;
                long stones = profile.GetItemCount(entry.SoulStoneId);
                bool priced = CampaignProgress.TryGetHeroPurchase(profile, id, out var quote);
                var card = new CollectionCard
                {
                    Id=id, Name=fighter.DisplayName, Portrait=OwnedHeroPortrait(id), Owned=hero!=null,
                    ClassType=entry.ClassType, DropLocked=entry.NoDrop || now<entry.LockDropTo, GetLevel=entry.GetLevel, Level=hero?.level ?? 0, Stars=hero?.stars ?? 0, Stones=stones,
                    Threshold=priced ? quote.StonesRequired : 0,
                    Ready=priced && stones>=quote.StonesRequired && profile.coins>=quote.GoldRequired,
                    Notify=priced && stones>=quote.StonesRequired
                };
                if(hero!=null)
                {
                    card.Rank=hero.rank;
                    card.Equipment=ReadEquipment(hero);
                    card.Hints=new RosterGearHint[6];
                    foreach(var slot in card.Equipment)
                        card.Hints[slot.Slot]=progress.GetRosterGearHint(hero,slot.ItemId,slot.Worn,FindItem);
                    card.Notify|=card.Hints.Contains(RosterGearHint.Equip) || progress.GetRankPromotion(id).CanPromote;
                    card.SkillUpgrade=!card.Notify && CollectionSkills(fighter).Any(s=>s.CanTrain);
                }
                cards.Add(card);
            }
            bool hasNotifications=cards.Any(card=>card.Notify);
            if(profile.teamLevel<global::BattleArena.Presentation.CollectionRosterView.CollectionFilterLevel || collectionFilter=="ready" && !hasNotifications)
                collectionFilter="";
            var filtered=cards.Where(card=>collectionFilter=="" || (collectionFilter=="ready" ? card.Notify :
                fighters.TryGetFighter(card.Id,out var fighter) && fighter.HasTag(collectionFilter)));
            var ordered=filtered.OrderBy(card=>card.Group).ThenByDescending(card=>card.Level)
                .ThenByDescending(card=>card.Stones).ThenBy(card=>card.Id).ToArray();
            view.CollectionRosterView.ShowCollection(ordered,profile.teamLevel,hasNotifications,collectionFilter,value=>
            {
                if (value==collectionFilter) return;
                collectionFilter=value;
                ShowHeroRoster();
            });
        }

        EquipmentCell[] ReadEquipment(HeroProgress hero)
        {
            var items=ItemCatalog.Load();
            var player=progress.Profile;
            if (hero==null || !items.TryGetEquipment(hero.unitId,hero.rank,out var rank)) return Array.Empty<EquipmentCell>();
            var gear = new List<EquipmentCell>();
            var enchantmentLevels=hero.GetEnchantmentLevels();
            for (int slot = 0; slot < rank.ItemIds.Length; slot++)
            {
                if (!items.TryGetItem(rank.ItemIds[slot], out var item)) continue;
                bool worn = hero.equipment!=null && slot < hero.equipment.Length && hero.equipment[slot] == item.Id;
                long count = player.GetItemCount(item.Id);
                gear.Add(new EquipmentCell { Slot = slot, ItemId = item.Id, Name = item.Name, Icon = ItemIcon(item), Worn = worn,
                    CanInspectEnchant=worn && item.Quality>1 && player.teamLevel>=Items.EquipmentEnchantmentCatalog.Load().OpenLevel,
                    HasSource = !worn && count == 0 && ItemSources.HasItem(item.Id),
                    HasCraftingRecipe = !worn && count == 0 && Items.Crafting.EquipmentCraftingCatalog.Load().TryGetRecipe(item.Id, out _),
                    Details = $"Треб. ур. {item.RequiredHeroLevel}  ·  В рюкзаке {count}"+
                        (worn && slot<enchantmentLevels.Length && enchantmentLevels[slot]>0 ? $"  ·  {enchantmentLevels[slot]}★" : ""),
                    CanEquip = !worn && count > 0 && hero.level >= item.RequiredHeroLevel });
            }
            return gear.ToArray();
        }

        void ShowCollectionHero(int id) => ShowCollectionHero(id,ShowHeroRoster);

        void ShowCollectionHero(int id,Action onReturn)
        {
            if (!fighters.TryGetFighter(id, out var fighter) ||
                !HeroCollectionRules.Load().TryGetHero(id, out var entry)) { ShowHeroRoster(); return; }
            RememberWindowOrigin(Screen.CollectionHero,onReturn);
            current=Screen.CollectionHero;
            collectionHero=id;
            var profile=progress.Profile;
            var hero=profile.Hero(id);
            HeroAppearanceCatalog.Load().TryGetHero(id,out var looks);
            displayedStars=hero?.stars ?? 0;
            bool priced=CampaignProgress.TryGetHeroPurchase(profile,id,out var quote);
            long stones=profile.GetItemCount(entry.SoulStoneId);
            var source=priced ? CampaignQuestCatalog.Load().FindByRewardItem(quote.SoulStoneId)
                .FirstOrDefault(q=>profile.claimedCampaignQuests?.Contains(q.Id)!=true) : null;
            (int power,int? percent) rating=default;
            if(hero!=null)
            {
                int cap=campaign.TryGetTeamLevel(profile.teamLevel,out var team)?team.MaxHeroLevel:0;
                rating=CollectionHeroRating.ForCard(fighters,hero,ProjectCollectionHero(fighter,hero,hero.stars),profile.teamLevel,cap);
            }
            var detail=new CollectionDetail
            {
                ShowWardrobe=profile.CanViewHeroWardrobe,
                HasRuneTree=fighter.UnitFields.TryGetText("rune_tree",out string runeTree) && !string.IsNullOrEmpty(runeTree),
                OpenRuneBag=()=>
                {
                    if(current!=Screen.CollectionHero || collectionHero!=id) return;
                    RememberWindowOrigin(Screen.Bag,()=>ShowCollectionHero(id,onReturn));
                    view.BagSaleView.ResetBagPosition();
                    bagTab=InventoryCategory.Runes;
                    ShowBag(0);
                },
                Id=id, Name=fighter.DisplayName, Portrait=OwnedHeroPortrait(id), Tags=HeroSkillDetails.ReadTags(fighter),
                ActiveLook=hero?.CurrentAppearance(looks),CanWearLook=key=>hero!=null && hero.CanWear(looks,key),
                WearLook=key=>
                {
                    if(current!=Screen.CollectionHero || collectionHero!=id) return;
                    try { progress.WearHeroAppearance(id,key); ShowCollectionHero(id,onReturn); }
                    catch(InvalidOperationException error) { ShowError(error); }
                },
                Status=hero==null ? "Герой не получен" : $"Уровень {hero.level}  ·  Ранг {hero.rank}  ·  {hero.stars} ★",
                Owned=hero!=null, Skills=CollectionSkills(fighter), Equipment=ReadEquipment(hero),
                Stones=stones,RequiredStones=priced?quote.StonesRequired:0,InitialStars=entry.InitialStars,
                Level=hero?.level??0,Stars=hero?.stars??0,Rank=hero?.rank??0,
                Experience=hero?.experience??0,NextExperience=hero==null?0:progress.HeroExperienceRequired(hero.level),
                Power=rating.power,PowerPercent=rating.percent,
                SkillPoints=profile.skillPoints,MaxSkillPoints=progress.SkillRules.MaxSkillPoints,Gold=profile.coins,
                TagKeys=GetCollectionTagKeys(fighter),
                Summary=CollectionSummary(fighter,entry.GetLevel),
                Overview=hero==null?null:ReadHeroOverview(fighter,hero),
                CanPromote=hero!=null && progress.GetRankPromotion(id).CanPromote,
                ReadParameters=hero==null?null:()=>ReadHeroParameterSummary(id),
                Price=priced ? $"Кванты   {stones} / {quote.StonesRequired}" : "Достигнут предел звёзд",
                Source=source==null ? "" : $"«{source.Title}»  ·  {source.StageName}",
                Action=!priced ? null : hero==null ? "Призвать героя" : "Эволюция",
                Cost=priced ? quote.GoldRequired : 0,
                CanPurchase=priced && stones>=quote.StonesRequired && profile.coins>=quote.GoldRequired
            };
            if (hero!=null && profile.HeroRelicsAvailable) ConfigureHeroRelics(detail,hero,()=>ShowCollectionHero(id,onReturn));
            view.CollectionView.ShowCollectionHero(detail, () =>
            {
                if (hero==null) return;
                RememberWindowOrigin(Screen.Equipment, () => ShowCollectionHero(id,onReturn));
                ShowEquipment(id);
            }, slot =>
            {
                if (current!=Screen.CollectionHero || collectionHero!=id) return;
                try { progress.Equip(id,slot); ShowCollectionHero(id,onReturn); }
                catch (InvalidOperationException error) { ShowError(error); }
            },skill=>
            {
                if(current!=Screen.CollectionHero || collectionHero!=id) return;
                try { progress.Train(id,skill.Slot,skill.Level); ShowCollectionHero(id,onReturn); }
                catch(InvalidOperationException error) { ShowError(error); }
            },()=>
            {
                inspectingHero=id;
                RememberWindowOrigin(Screen.Potions,()=>ShowCollectionHero(id,onReturn));
                OpenHeroExperience();
            });
        }

        static string[] GetCollectionTagKeys(FighterDefinition fighter)
        {
            var tags=new List<string>();
            for(int i=1;fighter.UnitFields.TryGetText($"tags[{i}]",out var tag);i++) tags.Add(tag);
            return tags.ToArray();
        }

        static string CollectionSummary(FighterDefinition fighter,int arenaLevel)
        {
            string role=(int)fighter.UnitFields.Number("role") switch {2=>"танк",3=>"боец",4=>"специалист",5=>"лекарь",_=>"—"};
            string line=(int)fighter.UnitFields.Number("position") switch {2=>"задний",3=>"средний",4=>"передний",_=>"—"};
            return $"Арена: {arenaLevel}\nРоль: {role}\nРяд: {line}";
        }

        bool UsesStarterAppearance(int id)
        {
            if(!HeroProgress.HasStarterCostume(id)) return false;
            var hero=progress.Profile.Hero(id);
            return hero!=null && HeroAppearanceCatalog.Load().TryGetHero(id,out var set) &&
                hero.CurrentAppearance(set)!=set.baseKey;
        }

        readonly Dictionary<int,Texture2D> starterPortraits=new();

        Texture2D OwnedHeroPortrait(int id)
        {
            if(!UsesStarterAppearance(id))
            {
                if(string.IsNullOrEmpty(progress.Profile.Hero(id)?.selectedAppearance))
                {
                    var defaultPortrait=HeroAppearanceCatalog.Load().LoadDefaultPortrait(id);
                    if(defaultPortrait) return defaultPortrait;
                }
                return Portrait(id);
            }
            if(starterPortraits.TryGetValue(id,out var texture)) return texture;
            var catalog=HeroAppearanceCatalog.Load();
            catalog.TryGetHero(id,out var set);
            return starterPortraits[id]=catalog.LoadEquippedPortrait(id,set.baseKey+"_rare_1");
        }

        void PurchaseHero()
        {
            if (current != Screen.CollectionHero || collectionHero <= 0) return;
            SettleCollectionPurchase(displayedStars);
        }

        void SelectRosterHero(int id)
        {
            if (current != Screen.Collection) return;
            var player=progress.Profile;
            if (player.Hero(id)==null && HeroCollectionRules.Load().TryGetSummon(id,out var price) &&
                player.GetItemCount(price.SoulStoneId)>=price.StonesRequired)
            {
                collectionHero=id;
                SettleCollectionPurchase(0);
                return;
            }
            ShowCollectionHero(id);
        }

        void SettleCollectionPurchase(int oldStars)
        {
            try
            {
                if (!CampaignProgress.TryGetHeroPurchase(progress.Profile,collectionHero,out var price)) return;
                progress.PurchaseHero(collectionHero,oldStars);
                if(rewardSound) sound.PlayOneShot(rewardSound,.45f);
                ShowHeroSheet(oldStars==0?HeroSheetMode.Summoned:HeroSheetMode.Evolved,oldStars,price);
            }
            catch (Exception failure) { ShowError(failure); }
        }
    }
}
