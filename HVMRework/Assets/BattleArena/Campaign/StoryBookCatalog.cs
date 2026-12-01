using System;
using UnityEngine;

namespace BattleArena.Campaign
{
    [Serializable]
    public sealed class StoryBookChapter
    {
        public int number;
        public int stars;
        public int art;
        public string cover;
    }

    [Serializable]
    public sealed class StoryBookReward
    {
        public int stars, amount, itemId, chestId;
        public string kind, icon, name;
        public bool CanGrant => kind is "energy" or "gold" or "skillPoints" or "item" || (kind=="chest" && chestId>0);
    }

    [Serializable]
    public sealed class StoryBookCatalog
    {
        public StoryBookReward[] rewards;
        public StoryBookChapter[] chapters;
        static StoryBookCatalog instance;

        public static StoryBookCatalog Load()
        {
            if (instance != null) return instance;
            var resource = Resources.Load<TextAsset>("BattleArena/Presentation/SecretBook/Catalog");
            var catalog = JsonUtility.FromJson<StoryBookCatalog>(resource.text);
            int previous = 0;
            foreach (var reward in catalog.rewards)
            {
                if (reward.stars <= previous || reward.amount <= 0 || (!reward.CanGrant && reward.kind != "chest")
                    || (reward.kind == "item" && reward.itemId <= 0))
                    throw new InvalidOperationException("Invalid story book reward at " + reward.stars);
                previous = reward.stars;
            }
            for (int i = 0; i < catalog.chapters.Length; i++)
            {
                var chapter = catalog.chapters[i];
                if (chapter.number != i + 1 || string.IsNullOrEmpty(chapter.cover) ||
                    (i == 0 ? chapter.stars != 0 : chapter.stars <= catalog.chapters[i-1].stars))
                    throw new InvalidOperationException("Invalid story book chapter " + (i + 1));
            }
            return instance = catalog;
        }

        public StoryBookReward RewardAt(int stars) => Array.Find(rewards, reward => reward.stars == stars);

        public bool CanOpen(int chapter, int stars) =>
            chapter >= 1 && chapter <= chapters.Length && stars >= chapters[chapter-1].stars;

        // The reward track includes its boundary. The reader's next arrow requires passing it.
        public int LastChapterForArrows(int stars)
        {
            int last = 1;
            while (last < chapters.Length && stars > chapters[last].stars) last++;
            return last;
        }
    }
}
