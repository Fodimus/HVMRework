using BattleArena.Combat;

namespace BattleArena.Guilds;

internal static class ServerBattleReplay
{
    internal static readonly object Gate=new();
    internal static ArenaParty Party(ArenaPlayer player,bool bot)
    {
        var p=player.Companion;
        return new ArenaParty{IsBot=bot,Companion=p==null?null:new CampaignPetLoadout(p.UnitId,p.Rank,p.Level,p.Stars,
            p.EquippedMask,p.PrimaryLevel,p.SupportLevel,p.ThirdLevel,p.AuraLevel),
            Members=player.Heroes.Select(h=>new ArenaMember{UnitId=h.UnitId,Level=h.Level,Stars=h.Stars,Rank=h.Rank,
                Equipment=h.Equipment??[],Enchantments=h.Enchantments,Skills=(h.Skills??[]).Select(s=>new ArenaSkillLevel{SkillId=s.SkillId,Level=s.Level}).ToArray(),
                PetBond=h.BondPetId==0?null:new ArenaPetBond{PetId=h.BondPetId,PetLevel=h.BondPetLevel,PetRank=h.BondPetRank,Level=h.BondLevel}}).ToArray()};
    }
}

internal static class SpaceportReplay
{
    public static bool HasFighters(ArenaPlayer player)
    {
        lock(ServerBattleReplay.Gate)return player.Heroes.All(h=>FighterCatalog.Load().TryGetFighter(h.UnitId,out _));
    }
    public static int Power(ArenaPlayer p)
    {
        lock(ServerBattleReplay.Gate)return SpaceportSquadRating.Party(FighterCatalog.Load(),ServerBattleReplay.Party(p,false).Members,p.RulesVersion);
    }
    public static bool Won(PortTicket ticket,PortOrder[] moves, int timeoutSeconds, float healthMultiplier,out int stars)
    {
        stars=0;
        int maxTick=timeoutSeconds*BattleSession.ArenaTicksPerSecond;
        if(moves.Length>maxTick*5) return false;
        lock(ServerBattleReplay.Gate)
        {
            var sim=ArenaBattle.CreateArena(FighterCatalog.Load(),ServerBattleReplay.Party(ticket.Attacker.Player,false),ServerBattleReplay.Party(ticket.Defender.Player,true),
                (uint)ticket.Seed,timeoutSeconds,healthMultiplier,Math.Min(ticket.Attacker.Player.RulesVersion,ticket.Defender.Player.RulesVersion));
            int previous=0;
            foreach(var move in moves)
            {
                if(move==null || move.Tick<previous || move.Tick<1 || move.Tick>maxTick || !sim.ArenaBattle.QueueArenaUltimate(move.Tick,0,move.Unit)) return false;
                previous=move.Tick;
            }
            sim.ArenaBattle.AdvanceArenaTo(maxTick);
            if(sim.ArenaBattle.ArenaResult!=ArenaBattleResult.LeftVictory)return false;
            stars=Math.Clamp(3-sim.Heroes.Count(h=>!h.IsSummon && !h.IsAlive),1,3);
            return true;
        }
    }
}
