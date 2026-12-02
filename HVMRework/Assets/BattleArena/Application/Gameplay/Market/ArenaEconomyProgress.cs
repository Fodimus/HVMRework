using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Online;
namespace BattleArena.Progression
{
    internal sealed class ArenaEconomyProgressComponent
    {

        readonly PlayerJourney core;
        internal ArenaEconomyProgressComponent(PlayerJourney core) => this.core = core;
    }

    internal sealed class ArenaEconomyProgress
    {

        readonly CampaignProgress core;
        internal ArenaEconomyProgress(CampaignProgress core) => this.core = core;
        // Both the finish response and the authenticated history can contain the same receipt.
        public void ApplyArenaEconomy(NetworkArenaReceipt[] receipts,string guestId)
        {
            if (receipts==null || receipts.Length==0 || !Guid.TryParseExact(guestId,"N",out _)) return;
            var ours=receipts.Where(r=>r!=null && r.guestId==guestId).ToArray();
            if (ours.Length==0) return;
            foreach (var r in ours)
            {
                string expected=string.IsNullOrEmpty(r.matchId) ? "league-1/"+guestId : "match/"+r.matchId+"/"+guestId;
                if (r.id!=expected || r.issuedAtUnixSeconds<=0 || r.openingCoins<0 || r.arenaCoins<0 || r.teamExp<0 ||
                    !string.IsNullOrEmpty(r.matchId) && !Guid.TryParseExact(r.matchId,"N",out _))
                    throw new InvalidDataException("Некорректная квитанция награды Арены.");
            }
            var known=new HashSet<string>(core.Profile.arenaEconomyReceipts ?? Enumerable.Empty<string>(),StringComparer.Ordinal);
            if (ours.All(r=>known.Contains(r.id))) return;
            core.Profile=core.store.Change(p=>
            {
                p.arenaEconomyReceipts ??= new List<string>();
                var applied=new HashSet<string>(p.arenaEconomyReceipts,StringComparer.Ordinal);
                foreach (var r in ours)
                {
                    if (!applied.Add(r.id)) continue;
                    p.arenaCoins=checked(p.arenaCoins+r.openingCoins+r.arenaCoins);
                    if (r.teamExp>0) core.GrantTeamExperience(p,r.teamExp);
                    p.arenaEconomyReceipts.Add(r.id);
                }
            });
        }
    }
}
