using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Arena
{
    internal enum ChestSlotState { Empty, Locked, Sealed, Waiting, Opening, Ready }

    internal static class ArenaChestSlots
    {
        [Serializable] internal sealed class Reward { public int type, amount, level_from, level_to; }
        [Serializable] internal sealed class Kind { public int id, duration; public string art; public Reward[] rewards; }
        [Serializable] sealed class Catalog { public int capacity; public Kind[] types; }
        static Catalog data;
        static Catalog Data => data ??= JsonUtility.FromJson<Catalog>(Resources.Load<TextAsset>("BattleArena/ChestDock/Types").text);
        internal static Kind Type(int type) => Data.types.First(k=>k.id==type);
        internal static NetworkArenaChest At(NetworkArenaChestState state,int slot) =>
            state?.chests?.FirstOrDefault(c=>c!=null && c.slot==slot && !string.IsNullOrEmpty(c.id));

        internal static ChestSlotState Read(NetworkArenaChestState state,int slot,long now)
        {
            var chest=At(state,slot);
            if (chest==null) return slot >= (state?.capacity??Data.capacity) ? ChestSlotState.Locked : ChestSlotState.Empty;
            if (chest.startedAtUnixSeconds>0) return now>=chest.readyAtUnixSeconds ? ChestSlotState.Ready : ChestSlotState.Opening;
            return state.chests.Any(c=>c!=null && c.startedAtUnixSeconds>0 && c.readyAtUnixSeconds>now)
                ? ChestSlotState.Waiting : ChestSlotState.Sealed;
        }

        internal static long Seconds(NetworkArenaChest chest,long now) => chest.startedAtUnixSeconds>0
            ? Math.Max(0,chest.readyAtUnixSeconds-now) : Type(chest.typeId).duration;

        internal static int RushCost(NetworkArenaChest chest,long now) =>
            (int)Math.Ceiling(.07*Math.Pow(Seconds(chest,now),.73));
    }
}
