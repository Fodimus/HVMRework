using System.Threading;
using System.Threading.Tasks;
using GreenT.Modules.Saves;

namespace GreenT.Modules.Saves.Serialization
{
    public interface ISaveProvider : ISaveSerializer, ISaveLoader
    {
    }
    public interface ISaveLoader
    {
        Task<SavedData> LoadAsync(CancellationToken cancellationToken);
    }
    public interface ISaveSerializer
    {
        void Serialize(SavedData state);
    }
}
