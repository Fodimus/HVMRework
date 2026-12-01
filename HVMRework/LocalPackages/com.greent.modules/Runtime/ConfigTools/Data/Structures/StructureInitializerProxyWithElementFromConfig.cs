using Cysharp.Threading.Tasks;
using System.Threading;
using System;


namespace GreenT.Modules.Configs
{
    public class StructureInitializerProxyWithElementFromConfig<T> : IStructureInitializer<ConfigParser.Folder, RequestType>
        , IStructureInitializer<ConfigParser.Folder, RequestType, string>
    {
        public StructureInitializerProxyWithElementFromConfig( IStructureInitializer<T> structureInitializers)
        {
            StructureInitializer = structureInitializers;
        }
        public IStructureInitializer<T> StructureInitializer { get; }
        public bool IsInitialized => StructureInitializer.IsInitialized;
        public bool IsRequiredInitialized => StructureInitializer.IsRequiredInitialized;
        public UniTask<bool> Initialize(ConfigParser.Folder configStructure, RequestType requestType, string version, CancellationToken cancellationToken)
        {
            var value =  ContentParser.GetContent<T>(configStructure, requestType, version);
            return StructureInitializer.Initialize(value, cancellationToken);
        }
        public UniTask<bool> Initialize(ConfigParser.Folder configStructure, RequestType requestType, CancellationToken cancellationToken)
           => Initialize(configStructure, requestType, string.Empty, cancellationToken);
    }
}
