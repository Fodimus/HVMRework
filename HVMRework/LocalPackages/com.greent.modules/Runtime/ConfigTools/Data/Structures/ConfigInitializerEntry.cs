using Cysharp.Threading.Tasks;
using System.Threading;
using System;

namespace GreenT.Modules.Configs
{
    /// <summary>
    /// Wrapper для StructureInitializerProxyWithArrayFromConfig.
    /// Позволяет хранить разные типы инициализаторов в одной коллекции.
    /// </summary>
    public class ConfigInitializerEntry<TMapper> : IConfigInitializerEntry
    {
        private readonly StructureInitializerProxyWithArrayFromConfig<TMapper> _proxy;

        public RequestType RequestType { get; }

        public ConfigInitializerEntry(
            StructureInitializerProxyWithArrayFromConfig<TMapper> proxy,
            RequestType requestType)
        {
            _proxy = proxy;
            RequestType = requestType;
        }

        public UniTask<bool> Initialize(ConfigParser.Folder folder, CancellationToken cancellationToken)
        {
            return _proxy.Initialize(folder, RequestType, cancellationToken);
        }
    }

    /// <summary>
    /// Wrapper для StructureInitializerProxyWithElementFromConfig.
    /// Для single-element конфигов.
    /// </summary>
    public class ConfigInitializerEntryElement<TMapper> : IConfigInitializerEntry
    {
        private readonly StructureInitializerProxyWithElementFromConfig<TMapper> _proxy;

        public RequestType RequestType { get; }

        public ConfigInitializerEntryElement(
            StructureInitializerProxyWithElementFromConfig<TMapper> proxy,
            RequestType requestType)
        {
            _proxy = proxy;
            RequestType = requestType;
        }

        public UniTask<bool> Initialize(ConfigParser.Folder folder, CancellationToken cancellationToken)
        {
            return _proxy.Initialize(folder, RequestType, cancellationToken);
        }
    }
}
