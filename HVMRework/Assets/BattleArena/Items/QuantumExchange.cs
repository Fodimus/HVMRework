using System;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public long quantumExchangeRevision;
    }

    public sealed class QuantumRecipient
    {
        public HeroCollectionEntry Hero { get; }
        public HeroProgress Progress { get; }
        public long Owned { get; }
        public int Required { get; }

        internal QuantumRecipient(HeroCollectionEntry hero, HeroProgress progress, PlayerJourney player)
        {
            Hero = hero;
            Progress = progress;
            Owned = player.GetItemCount(hero.SoulStoneId);
            if (HeroCollectionRules.Load().TryGetEvolution(hero.UnitId, progress.stars, out var next))
                Required = next.StonesRequired;
        }
    }

    public sealed partial class CampaignProgress
    {
        static bool AcceptsQuantum(ItemDefinition source, HeroCollectionEntry hero, long now)
        {
            if (source?.IsUniversalQuantum != true || hero.Status != 0 || hero.UnlockedAt >= now) return false;
            bool allowedClass = source.Category == 23 ? hero.ClassType == 2 : hero.ClassType is 0 or 1;
            return allowedClass && FighterCatalog.Load().TryGetFighter(hero.UnitId, out var fighter) && fighter.HasTag(source.QuantumTag);
        }

        public QuantumRecipient[] GetQuantumRecipients(int sourceId)
        {
            Profile = store.Load();
            if (!ItemCatalog.Load().TryGetItem(sourceId, out var source) || !source.IsUniversalQuantum ||
                Profile.GetItemCount(sourceId) == 0) return Array.Empty<QuantumRecipient>();
            var rules = HeroCollectionRules.Load();
            long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            return Profile.heroes.OrderByDescending(h => h.level).ThenBy(h => h.unitId)
                .Select(h => rules.TryGetHero(h.unitId, out var hero) && AcceptsQuantum(source, hero, now)
                    ? new QuantumRecipient(hero, h, Profile) : null)
                .Where(h => h != null).ToArray();
        }

        public void ExchangeQuantum(int sourceId, int heroId, long quantity, long shownStock, long revision)
        {
            Profile = store.Change(p =>
            {
                if (Pending(p)) throw new InvalidOperationException("Сначала завершите начатый бой.");
                if (p.quantumExchangeRevision != revision || p.GetItemCount(sourceId) != shownStock)
                    throw new InvalidOperationException("Запас квантов изменился. Выберите количество ещё раз.");
                if (quantity <= 0 || quantity > shownStock || p.Hero(heroId) == null ||
                    !ItemCatalog.Load().TryGetItem(sourceId, out var source) ||
                    !HeroCollectionRules.Load().TryGetHero(heroId, out var hero) ||
                    !AcceptsQuantum(source, hero, DateTimeOffset.UtcNow.ToUnixTimeSeconds()))
                    throw new InvalidOperationException("Обмен для выбранного героя недоступен.");
                if (!p.TrySpendItem(sourceId, quantity)) throw new InvalidOperationException("Недостаточно квантов.");
                p.AddItem(hero.SoulStoneId, quantity);
                p.quantumExchangeRevision = checked(revision + 1);
            });
        }
    }
}
