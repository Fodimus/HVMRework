using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HeroRelicStack
    {
        // Published variant and skill identifiers belong to different tables.
        public int variantId, skillId, heroId, slot, quality;
        public string tag, argument;
        public long count;
        public bool SameItem(HeroRelicStack other) => other != null && variantId == other.variantId &&
            skillId == other.skillId && tag == other.tag && argument == other.argument &&
            (variantId > 0 || quality == other.quality);
        public bool SameStack(HeroRelicStack other) => SameItem(other) && heroId == other.heroId && slot == other.slot;
        public HeroRelicStack At(int hero, int socket) => new HeroRelicStack { variantId = variantId, skillId = skillId,
            tag = tag, argument = argument, quality = quality, heroId = hero, slot = socket, count = 1 };
        public string Name => HeroRelicCatalog.Find(skillId)?.name ??
            (variantId > 0 ? $"Реликвия №{variantId}" : "Реликвия");
    }

    public sealed partial class HeroProgress
    {
        // The source has two sockets. An absent or zero quality means the socket has no core.
        public int[] relicSocketQualities;
        public int RelicSocketQuality(int slot) => slot is 1 or 2 && relicSocketQualities?.Length >= slot
            ? relicSocketQualities[slot-1] : 0;
    }

    public sealed partial class PlayerJourney
    {
        public List<HeroRelicStack> heroRelics;
        public long heroRelicRevision, relicSocketCoins;
        public bool HeroRelicsAvailable => teamLevel >= 45 || heroRelics?.Any(r => r != null && r.count > 0) == true ||
            heroes?.Any(h => h != null && (h.RelicSocketQuality(1) > 0 || h.RelicSocketQuality(2) > 0)) == true;

        internal void CreditHeroRelic(HeroRelicStack relic, long amount)
        {
            if (relic == null || relic.variantId <= 0 && HeroRelicCatalog.Find(relic.skillId) == null || amount <= 0)
                throw new InvalidOperationException("Нет данных о выданной реликвии.");
            AddRelicAt(relic, 0, 0, amount);
            heroRelicRevision = checked(heroRelicRevision + 1);
        }

        internal void AddRelicAt(HeroRelicStack source, int owner, int slot, long amount)
        {
            heroRelics ??= new List<HeroRelicStack>();
            var target = heroRelics.Find(r => source.SameItem(r) && r.heroId == owner && r.slot == slot);
            if (target == null)
            {
                target = source.At(owner, slot);
                target.count = 0;
                heroRelics.Add(target);
            }
            if (target.quality == 0) target.quality = source.quality;
            target.count = checked(target.count + amount);
        }

        public HeroRelicStack EquippedRelic(int heroId, int slot) =>
            heroRelics?.Find(r => r != null && r.count > 0 && r.heroId == heroId && r.slot == slot);

        public string RelicEquipIssue(HeroRelicStack item, int heroId, int slot)
        {
            var hero = Hero(heroId);
            if (hero == null || item == null || item.heroId != 0 || item.count <= 0 || slot < 0 || slot > 2)
                return "Реликвию нельзя надеть.";
            if (!FighterCatalog.Load().TryGetFighter(heroId, out var def) || string.IsNullOrEmpty(item.tag) ||
                item.tag != "any" && !def.HasTag(item.tag))
                return "Нужен герой с особенностью «" + Collection.HeroSkillDetails.TagName(item.tag) + "».";
            var previous = EquippedRelic(heroId, slot);
            if (slot > 0)
            {
                if (previous != null) return "Гнездо уже занято.";
                int socketQuality = hero.RelicSocketQuality(slot);
                if (socketQuality <= 0) return "Гнездо закрыто.";
                if (item.quality <= 0) return "Качество этой реликвии неизвестно.";
                if (item.quality > socketQuality) return "Качество гнезда ниже качества реликвии.";
            }
            else if (previous != null && previous.SameItem(item)) return "Эта реликвия уже надета.";
            if (heroRelics?.Any(r => r != null && r.count > 0 && r.heroId == heroId && r.slot != slot &&
                (item.variantId > 0 && item.variantId == r.variantId || item.skillId <= 0 || r.skillId <= 0 || item.skillId == r.skillId)) == true)
                return "На герое уже используется такая способность.";
            return null;
        }

    }

    public sealed partial class CampaignProgress
    {
        public void MoveHeroRelic(HeroRelicStack selected, int targetHero, long revision) =>
            ChangeRelic(selected, targetHero, 0, revision, false);

        public void InstallSocketRelic(HeroRelicStack selected, int heroId, int slot, long revision)
        {
            if (heroId <= 0 || slot is not (1 or 2)) throw new InvalidOperationException("Укажите гнездо героя.");
            ChangeRelic(selected, heroId, slot, revision, false);
        }

        public void RemoveSocketRelic(HeroRelicStack selected, long revision)
        {
            if (selected == null || selected.heroId <= 0 || selected.slot is not (1 or 2))
                throw new InvalidOperationException("Укажите реликвию в гнезде.");
            ChangeRelic(selected, 0, 0, revision, true);
        }

        void ChangeRelic(HeroRelicStack selected, int targetHero, int slot, long revision, bool releaseSocket)
        {
            Profile = store.Change(player =>
            {
                var owned = player.heroRelics?.Find(r => selected != null && selected.SameStack(r) && r.count > 0);
                if (owned == null || player.heroRelicRevision != revision || Pending(player))
                    throw new InvalidOperationException("Состав рюкзака изменился или идёт бой.");
                if (targetHero > 0)
                {
                    string issue = player.RelicEquipIssue(owned, targetHero, slot);
                    if (issue != null) throw new InvalidOperationException(issue);
                    var old = player.EquippedRelic(targetHero, slot);
                    if (old != null)
                    {
                        player.heroRelics.Remove(old);
                        player.AddRelicAt(old, 0, 0, old.count);
                    }
                }
                else
                {
                    if (targetHero != 0 || owned.heroId == 0) throw new InvalidOperationException("Укажите надетую реликвию.");
                    if (owned.slot != 0)
                    {
                        if (!releaseSocket) throw new InvalidOperationException("Подтвердите снятие в окне гнезда.");
                        var hero = player.Hero(owned.heroId);
                        if (hero == null) throw new InvalidOperationException("Герой недоступен.");
                        if (hero.relicSocketQualities?.Length >= owned.slot) hero.relicSocketQualities[owned.slot-1] = 0;
                    }
                }
                if (--owned.count == 0) player.heroRelics.Remove(owned);
                player.AddRelicAt(owned, targetHero, slot, 1);
                player.heroRelicRevision = checked(player.heroRelicRevision + 1);
            });
        }
    }
}
