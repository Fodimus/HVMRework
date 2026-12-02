using BattleArena.Combat;

namespace BattleArena.Guilds;

public record SoulReservationRequest(int UtcOffsetMinutes);
public record ReservedSoulChest(int Sequence, int ChestType, int Level, long ReservedAtUnixSeconds);
public record ArenaSoulState(bool Unlocked, int Progress, int Required, int Available, long NextAtUnixSeconds,
    ReservedSoulChest[] Reserved);

public partial class ArenaStore
{
    const int SoulsPerChest = 35, MaximumSoulChests = 2, DaySeconds = 86400, LocalResetSeconds = 32400;
    private sealed record SoulAccount(int Progress, int Stock, long NextAt, int? OffsetMinutes, ReservedSoulChest[] Reserved);
    private static SoulAccount NewSoulAccount => new(0,MaximumSoulChests,0,null,[]);

    private static SoulAccount MatureSoulAccount(SoulAccount? source,long now)
    {
        var account=source ?? NewSoulAccount;
        if (account.NextAt==0 || now<account.NextAt) return account;
        int generated=(int)Math.Min(MaximumSoulChests,1+(now-account.NextAt)/DaySeconds);
        int stock=Math.Min(MaximumSoulChests,account.Stock+generated);
        return account with { Stock=stock, NextAt=stock==MaximumSoulChests?0:account.NextAt+generated*DaySeconds };
    }

    private ArenaSoulState SoulState(ChestWallet wallet,long now)
    {
        var account=MatureSoulAccount(wallet.Soul,now);
        return new(FindEntry(wallet.GuestId)?.Opening!=null,account.Progress,SoulsPerChest,account.Stock,account.NextAt,account.Reserved);
    }

    private static int[] CountArenaSouls(Match match)
    {
        int[] souls=[0,0];
        if (match.Reason!="consensus" || match.Reports[0]==null || match.Turn<1 || match.Turn>90) return souls;
        var players=MatchPlayers(match.Players);
        lock(ServerBattleReplay.Gate)
        {
            var catalog=FighterCatalog.Load();
            if (players.Any(p=>p.Heroes.Any(h=>!catalog.TryGetFighter(h.UnitId,out _)))) return souls;
            var sim=ArenaBattle.CreateArena(catalog,ServerBattleReplay.Party(players[0],false),ServerBattleReplay.Party(players[1],false),
                (uint)match.Seed,rulesVersion:players.Min(p=>p.RulesVersion));
            sim.EventRaised+=hit=>
            {
                if (hit.Kind==BattleEventKind.Death && hit.Target!=null && !hit.Target.IsSummon)
                    souls[hit.Target.IsEnemy?0:1]++;
            };
            foreach (var move in match.Events)
                if(move.Action=="ultimate") sim.ArenaBattle.QueueArenaUltimate((long)(move.Turn-1)*BattleSession.ArenaTicksPerSecond+1,move.Seat,move.UnitId);
            sim.ArenaBattle.AdvanceArenaTo((long)match.Turn*BattleSession.ArenaTicksPerSecond);
            int winner=sim.ArenaBattle.ArenaResult==ArenaBattleResult.LeftVictory?0:sim.ArenaBattle.ArenaResult==ArenaBattleResult.RightVictory?1:-1;
            if (sim.ArenaBattle.ArenaResult==ArenaBattleResult.Running || winner!=match.WinnerSeat ||
                !string.Equals(sim.ArenaBattle.ArenaStateHash(),match.Reports[0]!.StateHash,StringComparison.OrdinalIgnoreCase))
                return [0,0];
        }
        return souls;
    }

    private static Database CreditArenaSouls(Database db,Match match)
    {
        var earned=CountArenaSouls(match);
        for(int side=0;side<2;side++)
        {
            if(earned[side]==0)continue;
            var wallet=Wallet(db,match.Players[side].GuestId);
            var account=MatureSoulAccount(wallet.Soul,match.FinishedAtUnixSeconds);
            int total=Math.Min(account.Stock*SoulsPerChest,account.Progress+earned[side]);
            db=WithWallet(db,wallet with { Soul=account with { Progress=total } });
        }
        return db;
    }

    private void RestoreArenaSoulHistory()
    {
        if(state.SoulHistoryRestored)return;
        var next=state;
        foreach(var match in state.Matches.Where(m=>m.Ranked && m.Status=="finished" && m.Reason=="consensus").OrderBy(m=>m.FinishedAtUnixSeconds))
            next=CreditArenaSouls(next,match);
        Commit(next with { SoulHistoryRestored=true });
    }

    public ChestState ReserveArenaSoulChest(string guest,int sequence,int offsetMinutes)
    {
        lock(gate)
        {
            RestoreArenaSoulHistory();
            long now=utcNow();
            var wallet=Wallet(guest);
            var account=MatureSoulAccount(wallet.Soul,now);
            if(FindEntry(guest)?.Opening==null)throw Conflict("soul_league_locked","Пройдите тренировочный лагерь Арены.");
            if(account.Reserved.Any(r=>r.Sequence==sequence))return ChestResponse(wallet,now);
            if(sequence!=account.Reserved.Length+1)throw Conflict("soul_sequence","Обновите состояние сундука.");
            if(account.Stock<1 || account.Progress<SoulsPerChest)throw Conflict("soul_not_ready","Для сундука нужно 35 душ.");
            if(offsetMinutes is < -840 or > 840)throw Invalid("offset_invalid","Неверный часовой пояс.");
            int offset=account.OffsetMinutes??offsetMinutes;
            long dayStart=(now+offset*60L-LocalResetSeconds)/DaySeconds*DaySeconds+LocalResetSeconds-offset*60L;
            int league=MatchReceipts().LastOrDefault(r=>r.GuestId==guest)?.LeagueAfter ?? 1;
            var reservation=new ReservedSoulChest(sequence,18,Math.Max(1,league),now);
            var saved=account with { Progress=account.Progress-SoulsPerChest,Stock=account.Stock-1,
                NextAt=account.NextAt>0?account.NextAt:dayStart+DaySeconds,OffsetMinutes=offset,Reserved=[..account.Reserved,reservation] };
            wallet=wallet with { Soul=saved };
            Commit(WithWallet(state,wallet));
            return ChestResponse(wallet,now);
        }
    }
}
