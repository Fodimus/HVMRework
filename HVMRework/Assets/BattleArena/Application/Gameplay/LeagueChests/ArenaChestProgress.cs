using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Items;
using BattleArena.Online;
namespace BattleArena.Progression
{

    internal sealed class ArenaChestProgressComponent
    {

        readonly PlayerJourney core;
        internal ArenaChestProgressComponent(PlayerJourney core) => this.core = core;
    }

    internal sealed class ArenaChestProgress
    {

        readonly CampaignProgress core;
        internal ArenaChestProgress(CampaignProgress core) => this.core = core;
        public ArenaChestPayment ReserveArenaChest(string guest,string chest,int quotedCost)
        {
            core.Profile=core.store.Change(p=>
            {
                if (!string.IsNullOrEmpty(p.arenaChestPayment?.order)) throw new InvalidOperationException("Ожидается подтверждение предыдущего открытия.");
                if (quotedCost<=0 || p.gems<quotedCost) throw new InvalidOperationException("Недостаточно кристаллов.");
                p.gems-=quotedCost;
                p.arenaChestPayment=new ArenaChestPayment { guest=guest,chest=chest,reserved=quotedCost,order=Guid.NewGuid().ToString("N") };
            });
            return core.Profile.arenaChestPayment;
        }

        public void ReleaseArenaChestReservation(string order)
        {
            core.Profile=core.store.Change(p=>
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
            var credited=new HashSet<string>(core.Profile.arenaChestReceipts ?? Enumerable.Empty<string>(),StringComparer.Ordinal);
            if (own.All(c=>credited.Contains(c.id)) && !own.Any(c=>c.chestId==core.Profile.arenaChestPayment?.chest &&
                guestId==core.Profile.arenaChestPayment?.guest)) return;
            core.Profile=core.store.Change(p=>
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
                        p.IntroQuestProgressComponent.RecordIntroSpend(22,claim.gemsSpent);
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
                    p.IntroQuestProgressComponent.RecordIntroArenaChest();
                    if (claim.claimedAtUnixSeconds > 0)
                        p.DailyQuestProgressComponent.RecordDailyQuestEvent(core.DailyQuestProgress.CurrentQuestDay, Quests.DailyQuestCatalog.ArenaChests, expectedDay:claim.claimedAtUnixSeconds / 86400);
                    ledger.Add(claim.id);
                }
            });
        }
    }
}
