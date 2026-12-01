using GreenT.Modules.Configs;
using Zenject;

namespace GreenT.Modules.Dates
{
    public class DatePhraseFactory : IFactory<DatePhraseMapper, DatePhrase>
    {
        private const string LocalizationKey = "date.{0}.phrase.{1}";
        private const string ChoiceLocalizationKey = "date.{0}.phrase.{1}.choice.{2}";
        private const string CharacterNameKey = "character.name.{0}";

        public DatePhrase Create(DatePhraseMapper mapper)
        {
            var textKey = string.Format(LocalizationKey, mapper.date_id, mapper.step);
            var nameKey = string.Format(CharacterNameKey, mapper.character_data);

            string[] choiceKeys = null;
            if (mapper.choice_count > 0)
            {
                choiceKeys = new string[mapper.choice_count];
                for (int i = 0; i < mapper.choice_count; i++)
                {
                    choiceKeys[i] = string.Format(ChoiceLocalizationKey, mapper.date_id, mapper.step, i);
                }
            }

            return new DatePhrase(mapper.step, mapper.date_id, mapper.flash, mapper.characters_visible, mapper.character_data, mapper.characters_view, textKey
                , nameKey, mapper.background, choiceKeys);
        }
    }
}