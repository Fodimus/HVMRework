using System;
using System.Collections.Generic;

namespace GreenT.Modules.Configs
{
    public interface IManager<TEntity>
    {
        IEnumerable<TEntity> Collection { get; }
        event Action<TEntity> OnNew;

        void Add(TEntity entity);
        void AddRange(IEnumerable<TEntity> entities);
    }
    
    public interface ICollectionSetter<in T>
    {
        void Add(params T[] obj);
    }
}

namespace GreenT.Modules.Configs.Managers
{
    public interface ICollectionSetter<T>
    {
        void SetItems(params T[] items);
    }
}
