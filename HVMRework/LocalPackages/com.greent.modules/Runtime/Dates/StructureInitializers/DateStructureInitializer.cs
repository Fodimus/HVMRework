using System.Collections.Generic;
using System.Linq;
using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Configs;
using GreenT.Modules.Dates.Extensions;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    public class DateStructureInitializer : StructureInitializer<IEnumerable<DatePhraseMapper>>
    {
        private readonly DateFactory _dateFactory;
        private readonly DateProvider _dateProvider;

        public DateStructureInitializer(
            DateFactory dateFactory,
            DateProvider dateProvider,
            IEnumerable<IStructureInitializer> others = null)
            : base(others)
        {
            _dateFactory = dateFactory;
            _dateProvider = dateProvider;
        }

        public override UniTask<bool> Initialize(IEnumerable<DatePhraseMapper> mappers, CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();

            var groupedMappers = GroupStepsByDateID(mappers);
            foreach (var group in groupedMappers)
            {
                var date = _dateFactory.Create(group.Key, group);
                _dateProvider.Add(date);
            }

            var datesByCharacter = _dateProvider.Collection
                .Where(x => x.Steps.Count > 0)
                .GroupBy(x => x.Steps.First().CharacterID);

            foreach (var characterDates in datesByCharacter)
            {
                int index = 1;
                foreach (var date in characterDates)
                {
                    date.SetDateNumber(index++);
                }
            }

            isInitialized = true;
            Debug.Log($"[Dates] Initialized {_dateProvider.Collection.Count()} date(s).");
            return UniTask.FromResult(true);
        }

        private static IEnumerable<IGrouping<int, DatePhraseMapper>> GroupStepsByDateID(IEnumerable<DatePhraseMapper> mappers)
            => mappers.GroupBy(x => x.date_id);
    }
}
