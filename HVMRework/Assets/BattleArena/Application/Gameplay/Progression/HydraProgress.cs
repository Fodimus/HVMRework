using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
namespace BattleArena.Progression
{

    internal sealed class HydraProgressComponent
    {

        readonly PlayerJourney core;
        internal HydraProgressComponent(PlayerJourney core) => this.core = core;
        public HydraPending PendingHydra => string.IsNullOrEmpty(core.hydraPending?.attemptId) ? null : core.hydraPending;
    }

    internal sealed class HydraProgress
    {

        readonly CampaignProgress core;
        internal HydraProgress(CampaignProgress core) => this.core = core;
        public void SetHydraAutoUltimates(bool enabled)
        {
            core.Profile = core.store.Change(p => p.hydraAutoUltimates = enabled);
        }

        public void RememberHydraAttempt(string guildId, HydraAttempt attempt)
        {
            if (core.Profile.HydraProgressComponent.PendingHydra?.attemptId == attempt.id) return;
            core.Profile = core.store.Change(p =>
            {
                if (p.HydraProgressComponent.PendingHydra != null && p.HydraProgressComponent.PendingHydra.attemptId != attempt.id)
                    throw new InvalidOperationException("Сначала восстановите предыдущую атаку Гидры.");
                if (p.HydraProgressComponent.PendingHydra == null)
                    p.hydraPending = new HydraPending { guildId = guildId, eventId = attempt.eventId, attemptId = attempt.id };
            });
        }

        public void RecordHydraDamage(string attemptId, int damage)
        {
            core.Profile = core.store.Change(p =>
            {
                if (p.HydraProgressComponent.PendingHydra?.attemptId != attemptId || damage < 0)
                    throw new InvalidOperationException("Не найдена начатая атака Гидры.");
                p.hydraPending.finished = true;
                p.hydraPending.damage = damage;
            });
        }

        public void CloseHydraAttempt(string attemptId)
        {
            if (core.Profile.HydraProgressComponent.PendingHydra?.attemptId != attemptId) return;
            core.Profile = core.store.Change(p => { if (p.HydraProgressComponent.PendingHydra?.attemptId == attemptId) p.hydraPending = null; });
        }

        public void AcceptHydraPrizes(HydraPrize[] prizes)
        {
            if (prizes == null || !prizes.Any(x => !string.IsNullOrEmpty(x?.eventId) &&
                core.Profile.hydraChests?.Any(c => c.eventId == x.eventId) != true)) return;
            core.Profile = core.store.Change(p =>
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
