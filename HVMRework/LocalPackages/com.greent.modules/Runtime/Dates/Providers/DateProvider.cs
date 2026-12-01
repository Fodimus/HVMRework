using System.Collections.Generic;
using System.Linq;
using GreenT.Modules.Dates.Infrastructure.Collections;

namespace GreenT.Modules.Dates
{
    public class DateProvider : DateListManager<Date>
    {
        public Date Get(int id)
        {
            var item = collection.Find(x => x.ID == id);

            return item;
        }

        public IEnumerable<Date> GetByCharacter(int characterId)//Берем по первому, потому что у первым всегда идет тот с кем свидание
        {
            return collection.Where(x => x.Steps.FirstOrDefault(x => x.CharacterID == characterId) != null);
        }
    }
}