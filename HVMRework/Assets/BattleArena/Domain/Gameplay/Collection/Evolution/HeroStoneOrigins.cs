namespace BattleArena.Collection
{
    public static class HeroStoneOrigins
    {
        // Only heroes identified by name in the captured collection or their own quantum window.
        // Direct quest rewards are looked up separately through CampaignQuestCatalog.
        public static string GetText(int unitId)
        {
            switch (unitId)
            {
                case 665: // Рокэ Алва
                case 666: // Альдо Ракан
                case 669: // Айрис Окделл
                case 674: // Магнус Клемент
                case 687: // Фердинанд Блэкуотер
                case 691: // Амелия Хоуторн
                    return "Можно встретить в специальных акциях.";
                case 689: // Убийца драконов
                    return "Сундуки Арены 16-го уровня. Также указаны легендарные сундуки Мастерской и сундуки Экспедиции.";
                case 718: // Железный гнев
                    return "Доступен в специальном предложении.";
                default:
                    return string.Empty;
            }
        }
    }
}
