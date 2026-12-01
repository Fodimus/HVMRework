using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using Cysharp.Threading.Tasks;
namespace GreenT.Modules.Configs
{
    public abstract class AbstractInitializerState : IInitializerState, IDisposable
    {
        protected bool isInitialized;
        readonly IStructureInitializer[] required;
        bool disposed;
        public bool IsInitialized => isInitialized;
        public bool IsRequiredInitialized => required.All(x => x.IsInitialized);
        protected AbstractInitializerState(IEnumerable<IStructureInitializer> others = null)
            => required = others?.ToArray() ?? Array.Empty<IStructureInitializer>();
        protected async UniTask WaitForRequired(CancellationToken cancellationToken)
        {
            if (disposed) throw new ObjectDisposedException(GetType().Name);
            foreach (var entry in required)
            {
                cancellationToken.ThrowIfCancellationRequested();
                if (!entry.IsInitialized && !await entry.Initialize(cancellationToken))
                    throw new InvalidOperationException("Required configuration initialization failed.");
            }
        }
        public virtual void Dispose() => disposed = true;
    }
}
