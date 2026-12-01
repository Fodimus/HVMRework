using Cysharp.Threading.Tasks;
using System.Threading;
using System;
using System.Collections.Generic;


namespace GreenT.Modules.Configs
{
    public class StructureInitializerProxyWithArrayFromConfig<T> : IStructureInitializer<ConfigParser.Folder, RequestType>,
        IStructureInitializer<ConfigParser.Folder, RequestType, string>
    {
        public IStructureInitializer<IEnumerable<T>> StructureInitializer { get; }
        public bool IsInitialized => StructureInitializer.IsInitialized;
        public bool IsRequiredInitialized => StructureInitializer.IsRequiredInitialized;
        
        public StructureInitializerProxyWithArrayFromConfig(IStructureInitializer<IEnumerable<T>> structureInitializers)
        {
            StructureInitializer = structureInitializers;
        }
        
        public UniTask<bool> Initialize(ConfigParser.Folder configStructure, RequestType requestType, CancellationToken cancellationToken)
        {
            return Initialize(configStructure, requestType, string.Empty, cancellationToken);
        }

        public UniTask<bool> Initialize(ConfigParser.Folder configStructure, RequestType requestType, string version, CancellationToken cancellationToken)
        {
            var elemntArray = ContentParser.GetContentArray<T>(configStructure, requestType, version);
            return StructureInitializer.Initialize(elemntArray, cancellationToken);
        }
    }
}
