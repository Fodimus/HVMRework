using Cysharp.Threading.Tasks;
using System.Threading;
using System;


namespace GreenT.Modules.Configs
{
    public interface IInitializerState
    {
        bool IsInitialized { get; }
        bool IsRequiredInitialized { get; }
    }
    
    public interface IStructureInitializer : IInitializerState
    {
        UniTask<bool> Initialize(CancellationToken cancellationToken);
    }

    public interface IStructureInitializer<in T> : IInitializerState
    {
        UniTask<bool> Initialize(T param, CancellationToken cancellationToken);
    }

    public interface IStructureInitializer<in T1, in T2> : IInitializerState
    {
        UniTask<bool> Initialize(T1 param1, T2 param2, CancellationToken cancellationToken);
    }
    public interface IStructureInitializer<in T1, in T2, in T3> : IInitializerState
    {
        UniTask<bool> Initialize(T1 param1, T2 param2, T3 param3, CancellationToken cancellationToken);
    }
}
