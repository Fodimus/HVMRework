using GreenT.Modules.Configs;
using System.Collections.Generic;
using System.Linq;
using Zenject;

namespace GreenT.Modules.Dates
{
    public class DateFactory : IFactory<int, IEnumerable<DatePhraseMapper>, Date>
    {
        private readonly DatePhraseFactory _datePhraseFactory;

        public DateFactory(DatePhraseFactory datePhraseFactory)
        {
            _datePhraseFactory = datePhraseFactory;
        }

        public Date Create(int id, IEnumerable<DatePhraseMapper> stepMappers)
        {
            var steps = stepMappers.Select(x => _datePhraseFactory.Create(x));
            return new Date(id, steps);
        }
    }
}