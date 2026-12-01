namespace BattleArena.Guilds;

public record DungeonRecordInput(int ReachedFloor, int TeamLevel);
public record DungeonLeader(int Rank, string PlayerId, string Name, string GuildName, int TeamLevel, int ReachedFloor);
public record DungeonBoard(DungeonLeader[] Rows, DungeonLeader? Self);

public sealed partial class GuildStore
{
    public DungeonLeader RecordDungeon(string guestId, DungeonRecordInput input)
    {
        // Completing the last of 3000 battles opens position 3001 on the original ladder.
        if (input.ReachedFloor is < 2 or > 3001 || input.TeamLevel is < 11 or > 351)
            throw new GuildError(400, "invalid_dungeon_record", "Допустимый этаж от 2 до 3001, уровень команды от 11 до 351.");

        lock (gate)
        {
            int index = Array.FindIndex(state.Guests, g => g.Id == guestId);
            var previous = state.Guests[index];
            if (input.ReachedFloor >= previous.DungeonFloor &&
                (input.ReachedFloor > previous.DungeonFloor || input.TeamLevel > previous.DungeonTeamLevel))
            {
                var guests = (Guest[])state.Guests.Clone();
                guests[index] = previous with
                {
                    DungeonFloor = input.ReachedFloor,
                    DungeonTeamLevel = Math.Max(input.TeamLevel, previous.DungeonTeamLevel)
                };
                Commit(state with { Guests = guests });
            }
            return DungeonLeaders(guestId).Self!;
        }
    }

    public DungeonBoard DungeonLeaders(string guestId)
    {
        lock (gate)
        {
            var sorted = state.Guests.Where(g => g.DungeonFloor >= 2)
                .OrderByDescending(g => g.DungeonFloor).ThenBy(g => g.Id, StringComparer.Ordinal).ToArray();
            var rows = sorted.Take(50).Select((g, i) => DungeonRow(g, i + 1)).ToArray();
            int selfIndex = Array.FindIndex(sorted, g => g.Id == guestId);
            var self = selfIndex < 0 ? null : selfIndex < rows.Length ? rows[selfIndex] : DungeonRow(sorted[selfIndex], selfIndex + 1);
            return new DungeonBoard(rows, self);
        }
    }

    private DungeonLeader DungeonRow(Guest guest, int rank) =>
        new(rank, guest.Id, guest.DisplayName, Membership(guest.Id)?.Name ?? "", guest.DungeonTeamLevel, guest.DungeonFloor);
}
