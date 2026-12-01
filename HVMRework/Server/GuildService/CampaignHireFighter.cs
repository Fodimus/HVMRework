using BattleArena.Combat;
using BattleArena.Items;

namespace BattleArena.Guilds;

internal static class CampaignHireFighter
{
    // Reuse the local game's published-attribute squad rating for both the offer and the receipt.
    internal static int Power(ArenaHero hero) =>
        SpaceportReplay.Power(new ArenaPlayer("","",[hero],BattleSession.CurrentRulesVersion));

    internal static ArenaHero ForTeam(ArenaHero posted,int teamLevel)
    {
        // The camp's display cap and the hire command's tariff level check are separate.
        int level=Math.Min(posted.Level,teamLevel+5);
        if(level==posted.Level) return posted;
        lock(ServerBattleReplay.Gate)
        {
            var items=ItemCatalog.Load();
            int rank=1;
            while(rank<posted.Rank && items.TryGetEquipment(posted.UnitId,rank,out var tier) && level>=tier.RequiredHeroLevel)
                rank++;
            int[]? equipment=posted.Equipment, enchantments=posted.Enchantments;
            if(rank!=posted.Rank && items.TryGetEquipment(posted.UnitId,rank,out var slots))
            {
                equipment=slots.ItemIds.Select(id=>items.TryGetItem(id,out var item) && item.RequiredHeroLevel<=level?id:0).ToArray();
                enchantments=null;
            }
            if(!FighterCatalog.Load().TryGetFighter(posted.UnitId,out var fighter))
                throw new GuildError(409,"hire_fighter_missing","Боец отсутствует в каталоге кампании.");
            var skills=(posted.Skills??[]).Where(s=>fighter.AssignedSkills.Any(slot=>slot.SkillId==s.SkillId &&
                (!slot.Fields.TryGetNumber("unlock",out var unlock) || unlock<=rank)))
                .Select(s=>s with { Level=s.SkillId==fighter.BasicSkillId?1:Math.Min(s.Level,level) }).ToArray();
            return posted with { Level=level, Rank=rank, Equipment=equipment, Enchantments=enchantments, Skills=skills };
        }
    }
}
