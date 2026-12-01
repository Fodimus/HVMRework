using System;
using System.Collections.Generic;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class PetAssignmentTicket
    {
        public string id;
        public long day, expiresAt, startedAt, endsAt;
        public int place, difficulty, requiredPower;
        public int[] heroes;
        public bool claimed;
    }

    [Serializable]
    public sealed class PetAssignmentJournal
    {
        public bool initialized;
        public long day, firstDay, observedAt, nextKeyAt;
        public int keys, issued, seed;
        public List<PetAssignmentTicket> tickets=new List<PetAssignmentTicket>();
    }

    public sealed partial class PlayerJourney
    {
        public PetAssignmentJournal petAssignments;
    }

    public sealed class PetAssignmentBoard
    {
        public int Keys,MaxKeys,StartCost;
        public long Now,NextKeyAt,ResetsAt;
        public bool Unlocked;
        public PetAssignmentOffer[] Offers=Array.Empty<PetAssignmentOffer>();
    }

    public sealed class PetAssignmentDrop
    {
        public int ItemId,Amount;
    }

    public sealed class PetAssignmentOffer
    {
        public string Id,Name,Status;
        public int Place,Difficulty,DurationSeconds,RequiredPower,RequiredHeroes,Scrolls,Stones;
        public long EndsAt,ExpiresAt;
        public int[] HeroIds=Array.Empty<int>();
        public PetAssignmentDrop[] Items=Array.Empty<PetAssignmentDrop>();
    }

    public sealed class PetAssignmentReceipt
    {
        public string Id;
        public int Scrolls,Stones;
        public PetAssignmentDrop[] Items=Array.Empty<PetAssignmentDrop>();
    }
}
