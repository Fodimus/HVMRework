using Cysharp.Threading.Tasks;
using System.Threading;
using System;
using System.Collections.Generic;

namespace GreenT.Modules.Configs
{
    public abstract class StructureInitializer<T> : AbstractInitializerState, IStructureInitializer<T>, IDisposable
    {
        public StructureInitializer(IEnumerable<IStructureInitializer> others = null) : base(others) { }
        public abstract UniTask<bool> Initialize(T param, CancellationToken cancellationToken);
    }
}
