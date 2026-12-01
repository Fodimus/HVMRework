using GreenT.Modules.Configs;
using Zenject;

namespace GreenT.Modules.Dates.Editor
{
    public class EditorDatePhraseFactory : IFactory<DatePhraseMapper, DatePhrase>
    {
        public DatePhrase Create(DatePhraseMapper mapper)
        {
            return new DatePhrase(mapper.step, mapper.date_id, mapper.flash, mapper.characters_visible, mapper.character_data,
                mapper.characters_view, "", "", mapper.background);
        }
    }
}