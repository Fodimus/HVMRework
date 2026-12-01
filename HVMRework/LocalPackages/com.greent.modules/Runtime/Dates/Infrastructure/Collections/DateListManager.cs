using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace GreenT.Modules.Dates.Infrastructure.Collections
{
    public class DateListManager<TEntity> : BaseDateManager<TEntity>
    {
        protected List<TEntity> collection = new List<TEntity>();
        public override IEnumerable<TEntity> Collection => collection.AsEnumerable();

        public override void Add(TEntity entity)
        {
            collection.Add(entity);
            base.Add(entity);
        }

        public override void AddRange(IEnumerable<TEntity> entities)
        {
            collection.AddRange(entities);
            base.AddRange(entities);
        }
    }
}
