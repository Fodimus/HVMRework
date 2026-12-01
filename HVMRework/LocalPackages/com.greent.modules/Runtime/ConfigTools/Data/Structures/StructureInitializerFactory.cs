using Zenject;

namespace GreenT.Modules.Configs
{
    public class StructureInitializerFactory<TInitializer>
        : IFactory<ConfigParser.Folder, TInitializer>
        where TInitializer : IStructureInitializer
    {
        private readonly DiContainer diContainer;
        private readonly RequestType requestType;

        public StructureInitializerFactory(DiContainer diContainer, RequestType requestType)
        {
            this.diContainer = diContainer;
            this.requestType = requestType;
        }

        public TInitializer Create(ConfigParser.Folder configStructure)
        {
            var args = new object[] { configStructure, requestType };
            return diContainer.Instantiate<TInitializer>(args);
        }
    }
}