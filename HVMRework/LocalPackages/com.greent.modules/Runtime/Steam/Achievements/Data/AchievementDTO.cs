namespace GreenT.Modules.Steam.Achievements
{
    public class AchievementDTO
    {
        public AchievementIdType AchievementIdType;
        public string Name;
        public string Description;
        public bool Achieved;

        /// <summary>
        /// Creates an Achievement.
        /// You must also mirror the data provided here in https://partner.steamgames.com/apps/achievements/yourappid
        /// </summary>
        /// <param name="achievementIdType">The "API Name Progress Stat" used to uniquely identify the achievement.</param>
        /// <param name="name">The "Display Name" that will be shown to players in game and on the Steam Community.</param>
        /// <param name="desc">The "Description" that will be shown to players in game and on the Steam Community.</param>
        public AchievementDTO(AchievementIdType achievementIdType, string name, string desc) {
            AchievementIdType = achievementIdType;
            Name = name;
            Description = desc;
            Achieved = false;
        }
    }
}