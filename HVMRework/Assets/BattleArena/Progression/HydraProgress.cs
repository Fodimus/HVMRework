using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HydraPending
    {
        public string guildId, eventId, attemptId;
        public bool finished;
        public int damage;
    }

    public sealed partial class PlayerJourney
    {
        public HydraPending hydraPending;
        public bool hydraAutoUltimates;
        public List<HydraPrize> hydraChests = new List<HydraPrize>();
        public HydraPending PendingHydra => string.IsNullOrEmpty(hydraPending?.attemptId) ? null : hydraPending;
    }

    public sealed partial class CampaignProgress
    {
        public void SetHydraAutoUltimates(bool enabled)
        {
            Profile = store.Change(p => p.hydraAutoUltimates = enabled);
        }

        public void RememberHydraAttempt(string guildId, HydraAttempt attempt)
        {
            if (Profile.PendingHydra?.attemptId == attempt.id) return;
            Profile = store.Change(p =>
            {
                if (p.PendingHydra != null && p.PendingHydra.attemptId != attempt.id)
                    throw new InvalidOperationException("Сначала восстановите предыдущую атаку Гидры.");
                if (p.PendingHydra == null)
                    p.hydraPending = new HydraPending { guildId = guildId, eventId = attempt.eventId, attemptId = attempt.id };
            });
        }

        public void RecordHydraDamage(string attemptId, int damage)
        {
            Profile = store.Change(p =>
            {
                if (p.PendingHydra?.attemptId != attemptId || damage < 0)
                    throw new InvalidOperationException("Не найдена начатая атака Гидры.");
                p.hydraPending.finished = true;
                p.hydraPending.damage = damage;
            });
        }

        public void CloseHydraAttempt(string attemptId)
        {
            if (Profile.PendingHydra?.attemptId != attemptId) return;
            Profile = store.Change(p => { if (p.PendingHydra?.attemptId == attemptId) p.hydraPending = null; });
        }

        public void AcceptHydraPrizes(HydraPrize[] prizes)
        {
            if (prizes == null || !prizes.Any(x => !string.IsNullOrEmpty(x?.eventId) &&
                Profile.hydraChests?.Any(c => c.eventId == x.eventId) != true)) return;
            Profile = store.Change(p =>
            {
                p.hydraChests ??= new List<HydraPrize>();
                foreach (var prize in prizes)
                {
                    if (string.IsNullOrEmpty(prize?.eventId) || p.hydraChests.Any(c => c.eventId == prize.eventId)) continue;
                    p.hydraChests.Add(prize);
                    p.coins = checked(p.coins + prize.coins);
                }
            });
        }
    }
}
