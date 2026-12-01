namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Базовый класс для флоу диалога
    /// </summary>
    public class Phrase
    {
        public int Step { get; }
        public int[,] CharactersVisible { get; }
        public int CharacterID { get; }
        public string Text { get; private set; }
        public string Name { get; private set; }
        public string[] ChoiceKeys { get; }
        public bool HasChoices => ChoiceKeys != null && ChoiceKeys.Length > 0;

        public bool IsComplete { get; private set; }

        public Phrase(int stepID, int[,] characters_visible, int characterID, string text, string name, string[] choiceKeys = null)
        {
            Step = stepID;
            CharactersVisible = characters_visible;
            CharacterID = characterID;
            Text = text;
            Name = name;
            ChoiceKeys = choiceKeys;
        }
        
        public void Complete()
        {
            IsComplete = true;
        }

        public virtual void Reset()
        {
            IsComplete = false;
        }
    }
}