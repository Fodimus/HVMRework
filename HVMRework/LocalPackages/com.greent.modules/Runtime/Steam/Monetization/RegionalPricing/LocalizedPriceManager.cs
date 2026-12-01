using System;
using System.Collections.Generic;
using GreenT.Modules.Configs;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    public class LocalizedPriceManager : IManager<LocalizedPrice>
    {
        private readonly List<LocalizedPrice> _collection = new List<LocalizedPrice>();

        public IEnumerable<LocalizedPrice> Collection => _collection;
        public event Action<LocalizedPrice> OnNew;

        public void Add(LocalizedPrice entity)
        {
            _collection.Add(entity);
            OnNew?.Invoke(entity);
        }

        public void AddRange(IEnumerable<LocalizedPrice> entities)
        {
            foreach (var entity in entities)
                Add(entity);
        }
    }
}
