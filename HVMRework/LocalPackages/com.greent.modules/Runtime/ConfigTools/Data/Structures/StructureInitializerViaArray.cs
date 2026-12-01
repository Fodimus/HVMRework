using Cysharp.Threading.Tasks;
using System.Threading;
using System;
using System.Collections.Generic;
using System.Linq;

using Zenject;

namespace GreenT.Modules.Configs
{
    public class StructureInitializerViaArray<TMapper, TEntity> : StructureInitializer<IEnumerable<TMapper>>
    {
        protected readonly IManager<TEntity> manager;
        protected readonly IFactory<TMapper, TEntity> factory;

        public StructureInitializerViaArray(IManager<TEntity> manager, IFactory<TMapper, TEntity> factory, IEnumerable<IStructureInitializer> others = null)
            : base(others)
        {
            this.manager = manager;
            this.factory = factory;
        }

        public override async UniTask<bool> Initialize(IEnumerable<TMapper> mappers, CancellationToken cancellationToken)
        {
            await WaitForRequired(cancellationToken);
            cancellationToken.ThrowIfCancellationRequested();
            try
            {
                // FIX: Заменили цикл с Add() на AddRange(), чтобы вызывался OnDataLoaded() в менеджере.
                // Было: foreach + manager.Add(entity) — OnDataLoaded не вызывался.
                // Стало: AddRange — менеджер сам вызовет OnDataLoaded после добавления всех элементов.
                var entities = mappers
                    .Select(factory.Create)
                    .Where(e => e != null);

                manager.AddRange(entities);

                isInitialized = true;
                return true;
            }
            catch (Exception ex)
            {
                throw ex.LogException();
            }
        }
    }
    public class StructureInitializerViaArray<TMapper, TEntity, TEntityBase> : StructureInitializer<IEnumerable<TMapper>>
        where TEntity : TEntityBase
    {
        public readonly IManager<TEntityBase> Manager;
        public readonly IFactory<TMapper, TEntity> Factory;
        
        public StructureInitializerViaArray(IManager<TEntityBase> manager, IFactory<TMapper, TEntity> factory, IEnumerable<IStructureInitializer> others = null)
            : base( others)
        {
            this.Manager = manager;
            this.Factory = factory;
        }

        public override async UniTask<bool> Initialize(IEnumerable<TMapper> mappers, CancellationToken cancellationToken)
        {
            await WaitForRequired(cancellationToken);
            cancellationToken.ThrowIfCancellationRequested();
            try
            {
                var objects = mappers.Select(Factory.Create).OfType<TEntityBase>().ToArray();
                Manager.AddRange(objects);
                isInitialized = true;
                return true;
            }
            catch (Exception ex)
            {
                 ex.SendLog($"{typeof(TMapper)}", LogType.Error);
                 throw;
            }
        }
    }
    public class StructureInitializerViaArray2<TMapper, TEntity> : StructureInitializer<IEnumerable<TMapper>>
    {
        private readonly ICollectionSetter<TEntity> lockerSetter;
        private readonly IFactory<TMapper, TEntity> factory;

        public StructureInitializerViaArray2(ICollectionSetter<TEntity> lockerSetter, IFactory<TMapper, TEntity> factory, IEnumerable<IStructureInitializer> others = null) : base(others)
        {
            this.lockerSetter = lockerSetter;
            this.factory = factory;
        }

        public override async UniTask<bool> Initialize(IEnumerable<TMapper> mappers, CancellationToken cancellationToken)
        {
            await WaitForRequired(cancellationToken);
            cancellationToken.ThrowIfCancellationRequested();
            try
            {
                var objects = mappers.Select(factory.Create).ToArray();
                lockerSetter.Add(objects);
                isInitialized = true;
                return true;
            }
            catch (Exception ex)
            {
                throw ex.LogException();
            }
        }
    }
    public enum LogType
    {
        Error = 1 << 1,
        Warning = 1 << 2,
        Data = 1 << 3,
        Net = 1 << 4,
        Game = 1 << 5,
        PlayerStats = 1 << 6,
        BundleLoad = 1 << 8,
        // ConfigLoad = 1 << 9,
        Analytic = 1 << 10,
        Messenger = 1 << 11,
        Lootbox = 1 << 12,
        Payments = 1 << 14,
        Events = 1 << 15,
        Patterns = 1 << 16,
        Tutorial = 1 << 17,
        SaveEvent = 1 << 18,
        RoomObject = 1 << 22,
        Sellout = 1 << 23,
        ScreenIndicator = 1 << 24,
        Banner = 1 << 25,
        Save = 1 << 26,
        Dates = 1 << 27,
        Auction = 1 << 28,
        SelloutBank = 1 << 29,
        Develop = 1 << 62,
    }
}
