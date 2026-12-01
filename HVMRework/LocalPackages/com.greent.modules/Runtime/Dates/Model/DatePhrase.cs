namespace GreenT.Modules.Dates
{
    public class DatePhrase : Phrase
    {
        public string BackgroundID { get; }
        
        public int[] CharactersView { get; }
        
        public int ID { get; }
        
        public int DateID { get; }

        public bool UseFlash { get; }
        
        public DateBackgroundData BackgroundData { get; private set; }

        public DatePhrase(int stepID, int dateID, bool useFlash, int[,] characters_visible, int characterID, int[] charactersView, string text, string name,
            string backgroundID, string[] choiceKeys = null) : base(stepID, characters_visible, characterID, text, name, choiceKeys)
        {
            UseFlash = useFlash;
            DateID = dateID;
            CharactersView = charactersView;
            DateID = dateID;
            BackgroundID = backgroundID;
        }

        public void SetBackgroundData(DateBackgroundData backgroundData)
        {
            BackgroundData = backgroundData;
        }
    }
}