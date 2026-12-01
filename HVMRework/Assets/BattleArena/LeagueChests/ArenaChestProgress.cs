using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Items;
using BattleArena.Online;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class ArenaChestPayment
    {
        public string guest, chest, order;
        public int reserved;
    }

    public sealed partial class PlayerJourney
    {
        public List<string> arenaChestReceipts;
        public ArenaChestPayment arenaChestPayment;
    }

    public sealed partial class CampaignProgress
    {
        public ArenaChestPayment ReserveArenaChest(string guest,string chest,int quotedCost)
        {
            Profile=store.Change(p=>
            {
                if (!string.IsNullOrEmpty(p.arenaChestPayment?.order)) throw new InvalidOperationException("Ожидается подтверждение предыдущего открытия.");
                if (quotedCost<=0 || p.gems<quotedCost) throw new InvalidOperationException("Недостаточно кристаллов.");
                p.gems-=quotedCost;
                p.arenaChestPayment=new ArenaChestPayment { guest=guest,chest=chest,reserved=quotedCost,order=Guid.NewGuid().ToString("N") };
            });
            return Profile.arenaChestPayment;
        }

        public void ReleaseArenaChestReservation(string order)
        {
            Profile=store.Change(p=>
            {
                var held=p.arenaChestPayment;
                if (held==null || held.order!=order) return;
                p.gems=checked(p.gems+held.reserved);
                p.arenaChestPayment=null;
            });
        }

        public void ApplyArenaChestClaims(NetworkArenaChestClaim[] claims,string guestId)
        {
            if (claims==null || !Guid.TryParseExact(guestId,"N",out _)) return;
            var own=claims.Where(c=>c!=null && c.guestId==guestId).ToArray();
            var credited=new HashSet<string>(Profile.arenaChestReceipts ?? Enumerable.Empty<string>(),StringComparer.Ordinal);
            if (own.All(c=>credited.Contains(c.id)) && !own.Any(c=>c.chestId==Profile.arenaChestPayment?.chest &&
                guestId==Profile.arenaChestPayment?.guest)) return;
            Profile=store.Change(p=>
            {
                var ledger=p.arenaChestReceipts ??= new List<string>();
                var used=new HashSet<string>(ledger,StringComparer.Ordinal);
                foreach (var claim in own)
                {
                    if (string.IsNullOrEmpty(claim.chestId) || claim.id!="arena-chest/"+claim.chestId+"/"+guestId ||
                        claim.rewards==null) throw new InvalidDataException("Неверная квитанция сундука Арены.");
                    var pending=p.arenaChestPayment;
                    bool fresh=used.Add(claim.id);
                    if (claim.gemsSpent<0 || (claim.gemsSpent>0 && !Guid.TryParseExact(claim.rushOrder,"N",out _)))
                        throw new InvalidDataException("Некорректная стоимость открытия сундука.");
                    if (pending!=null && pending.guest==guestId && pending.chest==claim.chestId)
                    {
                        if (pending.order==claim.rushOrder && claim.gemsSpent>pending.reserved)
                            throw new InvalidDataException("Цена превысила подтверждённую сумму.");
                        p.gems=checked(p.gems+pending.reserved);
                        p.arenaChestPayment=null;
                    }
                    if (!fresh) continue;
                    if (claim.gemsSpent>0)
                    {
                        if (p.gems<claim.gemsSpent) throw new InvalidDataException("Недостаточно кристаллов по квитанции.");
                        p.gems-=claim.gemsSpent;
                        p.RecordIntroSpend(22,claim.gemsSpent);
                    }
                    foreach (var reward in claim.rewards)
                    {
                        if (reward==null || reward.amount<=0) throw new InvalidDataException("Неверное количество награды.");
                        switch (reward.type)
                        {
                            case 1:
                                if (!ItemCatalog.Load().TryGetItem(reward.itemId,out _))
                                    throw new InvalidDataException("В каталоге отсутствует предмет "+reward.itemId+".");
                                p.AddItem(reward.itemId,reward.amount);
                                break;
                            case 3: p.coins=checked(p.coins+reward.amount); break;
                            case 6: p.arenaCoins=checked(p.arenaCoins+reward.amount); break;
                            case 10: p.gems=checked(p.gems+reward.amount); break;
                            case 12: p.relicCoins=checked(p.relicCoins+reward.amount); break;
                            default: throw new InvalidDataException("Неизвестный тип награды сундука "+reward.type+".");
                        }
                    }
                    p.RecordIntroArenaChest();
                    if (claim.claimedAtUnixSeconds > 0)
                        p.RecordDailyQuestEvent(Quests.DailyQuestCatalog.ArenaChests, expectedDay:claim.claimedAtUnixSeconds / 86400);
                    ledger.Add(claim.id);
                }
            });
        }
    }
}
