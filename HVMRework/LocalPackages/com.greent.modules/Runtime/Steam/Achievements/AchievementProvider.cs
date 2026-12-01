namespace GreenT.Modules.Steam.Achievements
{
    public class AchievementProvider
    {
        public readonly AchievementDTO[] Collection = new AchievementDTO[] 
        {
            new AchievementDTO(AchievementIdType.ACH_FINISH_FIRST_ROOM, "Rookie Room Revamper", "Build the dressing room on the base"),
            new AchievementDTO(AchievementIdType.ACH_FINISH_HEADQUARTERS_ROOM, "Interior Design Endgame Boss", "Build the headquarters room on the base"),
            new AchievementDTO(AchievementIdType.ACH_FINISH_BAR_ROOM, "Villa of Charisma", "Build the bar room on the base"),
            
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_DATES_2,"Charming Strategist","Complete 2 dates"),
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_DATES_5,"Don Juan of Digital Dates","Complete 5 dates"),
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_DATES_15,"Pixel Dating Pro","Complete 15 dates"),
            
            new AchievementDTO(AchievementIdType.ACH_OPEN_LOOTBOX_10,"Randomizer 3000","Open 10 lootboxes"),
            new AchievementDTO(AchievementIdType.ACH_OPEN_LOOTBOX_50,"RNG Mastermind","Open 50 lootboxes"),
            
            new AchievementDTO(AchievementIdType.ACH_BREAK_GATE_2,"Smash-o-Tron","Destroy 2 gates"),
            new AchievementDTO(AchievementIdType.ACH_BREAK_GATE_15,"Smash Gate Crasher","Destroy 15 gates"),
            new AchievementDTO(AchievementIdType.ACH_BREAK_SAFE_20,"Codebreaker Bear","Open 20 safes"),
            new AchievementDTO(AchievementIdType.ACH_HIRE_THIEVES_150,"King of Cool","Summon 150 female thieves"),
            new AchievementDTO(AchievementIdType.ACH_AUTOMIZE_GENERATORS_3,"Idle Tycoon Overlord","Automate 3 generators"),
            new AchievementDTO(AchievementIdType.ACH_ACTIVATE_GENERATORS_25,"Boss-Level Tycoon","Activate 25 generators"),
            
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_LEVEL_2,"Baby Steps, Big Dreams","Complete Level 2"),
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_LEVEL_5,"Epic Quest Kickoff","Complete level 5"),
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_LEVEL_12,"Steady Grind Veteran","Complete 12 levels"),
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_LEVEL_50,"Halfway to Legend Status","Complete level 50"),
            
            new AchievementDTO(AchievementIdType.ACH_COLLECT_EVOLVE_250,"Caffeine-Crazed Tauren Overlord","Collect 250 energy drinks"),
            new AchievementDTO(AchievementIdType.ACH_COLLECT_EVOLVE_2000,"Bullish Energy Tycoon","Collect 2000 energy drinks"),
            new AchievementDTO(AchievementIdType.ACH_COLLECT_EVOLVE_25000,"Overcharged Tycoon","Collect 25000 energy drinks"),
            new AchievementDTO(AchievementIdType.ACH_COLLECT_GOLDBARS_1,"Treasure Tycoon","Obtain 1 gold ingot"),
            new AchievementDTO(AchievementIdType.ACH_COLLECT_GOLDBARS_80,"Midas Mania Master","Collect 80 gold ingots"),
            
            
            new AchievementDTO(AchievementIdType.ACH_COMPLETE_CHAT__3, "Persuasion Prodigy", "Finish chatting with 3 girls"),
            new AchievementDTO(AchievementIdType.ACH_GIRL_IN_COLLECTION_15, "Romantic Pixel Hero", "Unlock 15 girls"),
            new AchievementDTO(AchievementIdType.ACH_PROMOTE_GIRLS_25,"Fashionable Apprentice","Upgrade girls 25 times"),
            
        };
    }
}