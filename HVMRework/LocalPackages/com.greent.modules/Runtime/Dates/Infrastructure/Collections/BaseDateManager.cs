using System;
using System.Collections.Generic;

namespace GreenT.Modules.Dates.Infrastructure.Collections
{
    public interface IDateManager<TEntity> : IDisposable
    {
        IEnumerable<TEntity> Collection { get; }
        event Action<TEntity> OnNew;
        void Add(TEntity entity);
        void AddRange(IEnumerable<TEntity> entities);
    }

    public abstract class BaseDateManager<TEntity> : IDateManager<TEntity>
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
