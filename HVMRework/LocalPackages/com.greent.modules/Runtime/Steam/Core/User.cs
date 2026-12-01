namespace GreenT.Modules.Steam
{
    /// <summary>
    /// Базовый класс пользователя Steam.
    /// Содержит минимальную информацию для работы модуля.
    /// </summary>
    public class User
    {
        public string PlayerID { get; set; }
        public string SteamID { get; set; }
        public string Ticket { get; set; }

        public User()
        {
        }

        public User(string playerID, string steamID, string ticket)
        {
            PlayerID = playerID;
            SteamID = steamID;
            Ticket = ticket;
        }
    }
}
