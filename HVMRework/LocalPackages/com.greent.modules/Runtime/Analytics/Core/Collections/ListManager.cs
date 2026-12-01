using System;
using System.Collections.Generic;
using System.Linq;


namespace GreenT.Modules.Analytics.Collections
{
    public class ListManager<TEntity> : BaseManager<TEntity>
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

    public abstract class BaseManager<TEntity> : IDisposable
    {
        public abstract IEnumerable<TEntity> Collection { get; }

        public event Action<TEntity> OnNew;

        public virtual void Add(TEntity entity)
        {
            OnNew?.Invoke(entity);
        }

        public virtual void AddRange(IEnumerable<TEntity> entities)
        {
            foreach (var entity in entities)
                OnNew?.Invoke(entity);
        }

        public virtual void Dispose()
        {
            OnNew = null;
        }
    }
}
