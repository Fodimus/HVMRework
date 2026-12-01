using Cysharp.Threading.Tasks;
using System.Threading;
using System;

namespace GreenT.Modules.Configs
{
    /// <summary>
    /// Унифицированный интерфейс для записи инициализатора конфига.
    /// Позволяет хранить разные generic инициализаторы в одной коллекции.
    /// </summary>
    public interface IConfigInitializerEntry
    {
        RequestType RequestType { get; }
        UniTask<bool> Initialize(ConfigParser.Folder folder, CancellationToken cancellationToken);
    }
}
