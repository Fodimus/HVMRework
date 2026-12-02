using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Campaign;
using UnityEngine;
namespace BattleArena.Progression
{

    public sealed partial class PlayerJourney
    {
        // The two pages of the conversation after the starter rune use separate checkpoints.
        public int sideIntroductionLinesRead;
        public long forbiddenBookStartedAt;
        public int forbiddenBookIntroduction;
        public int forbiddenBookOpenWindow;
        public int forbiddenBookChapter;
        public bool forbiddenBookFirstRewardClaimed;
        public bool forbiddenBookGoldClaimed;
        public List<int> forbiddenBookClaimedMilestones;
        public List<BookChestReceipt> forbiddenBookChests;

        public bool HasBookReward(int stars) =>
            (stars == 3 && forbiddenBookFirstRewardClaimed) || (stars == 12 && forbiddenBookGoldClaimed)
            || forbiddenBookClaimedMilestones?.Contains(stars) == true;
    }

    public sealed partial class CampaignProgress
    {
        internal const int ForbiddenBookItem = 100022;
        // The fresh guest sees "2д. 23ч." immediately after receiving the book.
        // 72 hours is the offline approximation of the unpublished action length.
        const long ForbiddenBookSeconds = 72 * 60 * 60;
        static long BookSecondsLeft(PlayerJourney player)
        {
            if (player.forbiddenBookStartedAt <= 0) return 0;
            long age=Math.Max(0,DateTimeOffset.UtcNow.ToUnixTimeSeconds()-player.forbiddenBookStartedAt);
            return Math.Max(0,ForbiddenBookSeconds-age);
        }

        public long SecretMissionSecondsLeft => BookSecondsLeft(Profile);
        public bool HasSideIntroduction => CanReadSideIntroduction(Profile);
        public bool HasBookIntroduction => (Profile.forbiddenBookIntroduction is >= 1 and <= 4) && SecretMissionSecondsLeft>0;
        public bool HasOpenBookWindow => (Profile.forbiddenBookOpenWindow is 1 or 2) && SecretMissionSecondsLeft>0;
        public int SecretMissionStars => Profile.completedStages.Distinct().Sum(Profile.BestStageStars);

        internal static void StartForbiddenBook(PlayerJourney player, StageOutcome outcome)
        {
            // Two fresh guests received the distinctive 100022 item on their first clear of stage 2.
            // The published settings schema has a different fallback stage. Restore the observed
            // starter journey only, without retroactively granting the book to existing accounts.
            if (player.forbiddenBookStartedAt != 0 || player.sideIntroductionLinesRead != 2
                || !player.introductoryBattleWon || player.teamLevel != 1
                || player.completedStages.Count != 2 || !player.completedStages.Contains(1)) return;
            if (player.GetItemCount(ForbiddenBookItem) == 0)
            {
                player.AddItem(ForbiddenBookItem, 1);
                outcome.Items.Add(new ItemQuantity { id = ForbiddenBookItem, count = 1 });
            }
            player.forbiddenBookStartedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            player.forbiddenBookIntroduction = 1;
        }

        public void AcknowledgeBookIntroduction(int expectedPage)
        {
            Profile = store.Change(player =>
            {
                if (expectedPage is >= 1 and <= 4 && player.forbiddenBookIntroduction == expectedPage)
                    player.forbiddenBookIntroduction++;
            });
        }

        public void RememberBookWindow(int window,int chapter=0)
        {
            if (Profile.forbiddenBookOpenWindow==window && (chapter==0 || Profile.forbiddenBookChapter==chapter)
                && !(window==0 && Profile.forbiddenBookIntroduction==4)) return;
            Profile=store.Change(player=>
            {
                if (window==2 && chapter>0)
                {
                    int stars=player.completedStages.Distinct().Sum(player.BestStageStars);
                    if (!StoryBookCatalog.Load().CanOpen(chapter,stars) || BookSecondsLeft(player)<=0) return;
                    player.forbiddenBookChapter=chapter;
                }
                player.forbiddenBookOpenWindow=window;
                if (window==0 && player.forbiddenBookIntroduction==4) player.forbiddenBookIntroduction=5;
            });
        }

        public void ClaimForbiddenBookGold() => ClaimBookReward(12);
        public void ClaimFirstForbiddenBookReward() => ClaimBookReward(3);

        public BookChestReceipt ClaimBookReward(int stars)
        {
            var reward = StoryBookCatalog.Load().RewardAt(stars);
            if (reward == null || !reward.CanGrant) return null;
            BookChestReceipt receipt = null;
            Profile = store.Change(player =>
            {
                receipt = player.forbiddenBookChests?.Find(c => c.stars == stars);
                if (BookSecondsLeft(player) <= 0 || player.forbiddenBookIntroduction < 4
                    || player.HasBookReward(stars) || Pending(player)
                    || player.completedStages.Distinct().Sum(player.BestStageStars) < stars) return;
                switch (reward.kind)
                {
                    case "energy":
                        Regenerate(player);
                        player.energy = checked(player.energy + reward.amount);
                        if (campaign.TryGetTeamLevel(player.teamLevel, out var team) && player.energy >= team.MaxEnergy)
                            player.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                        break;
                    case "gold":
                        player.coins = checked(player.coins + reward.amount);
                        break;
                    case "skillPoints":
                        RegenerateSkillPoints(player);
                        player.skillPoints = checked(player.skillPoints + reward.amount);
                        if (player.skillPoints >= SkillRules.MaxSkillPoints) player.nextSkillPointAt = 0;
                        break;
                    case "item":
                        player.AddItem(reward.itemId, reward.amount);
                        break;
                    case "chest":
                        long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                        int level = Math.Max(1,Math.Min(16,player.workshopLeague));
                        var loot = new List<BossRaidChestReward>();
                        var random = new System.Random(Guid.NewGuid().GetHashCode());
                        for (int i=0; i<reward.amount; i++)
                            loot.AddRange(BossRaidChestCatalog.Load().Roll(reward.chestId,now,random,level));
                        player.GrantChestLoot(loot);
                        receipt = new BookChestReceipt { stars=stars,chestId=reward.chestId,count=reward.amount,
                            level=level,rewards=loot };
                        (player.forbiddenBookChests ??= new List<BookChestReceipt>()).Add(receipt);
                        break;
                    default:
                        throw new InvalidOperationException("Неизвестный тип награды книги.");
                }
                (player.forbiddenBookClaimedMilestones ??= new List<int>()).Add(stars);
                if (stars == 3) player.forbiddenBookFirstRewardClaimed = true;
                if (stars == 12) player.forbiddenBookGoldClaimed = true;
            });
            return receipt;
        }

        static bool CanReadSideIntroduction(PlayerJourney profile)
        {
            if (profile.sideIntroductionLinesRead == 1) return true;
            if (profile.sideIntroductionLinesRead != 0 || !profile.introductoryBattleWon
                || profile.completedStages.Contains(2)) return false;
            var thunder = profile.Hero(1);
            return thunder?.rank == 1 && thunder.equipment != null
                && Array.IndexOf(thunder.equipment, 102) >= 0;
        }

        public void AcknowledgeSideIntroduction(int expectedLine)
        {
            Profile = store.Change(profile =>
            {
                if (!CanReadSideIntroduction(profile) || profile.sideIntroductionLinesRead != expectedLine) return;
                profile.sideIntroductionLinesRead++;
                if (profile.sideIntroductionLinesRead == 2)
                {
                    profile.landingMap = LandingMap.Chapter;
                    profile.mapChapter = 1;
                    profile.mapDifficulty = 1;
                }
            });
        }
    }
}
