using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using BattleArena.Campaign;
using BattleArena.Ports;
using BattleArena.Progression;
using BattleArena.Tables;
using Cysharp.Threading.Tasks;
using Newtonsoft.Json;
using Object = UnityEngine.Object;

namespace BattleArena.Testing
{
    // Balances kept in a dictionary.
    public sealed class InMemoryWallet : IWallet
    {
        readonly Dictionary<string, long> balances = new Dictionary<string, long>();

        public long Balance(string currency) => balances.TryGetValue(currency, out var amount) ? amount : 0;

        public void Publish(string currency, long amount) => balances[currency] = Math.Max(0, amount);
    }

    // Dialogues given by the test, in task order.
    public sealed class FixedDialogues : IDialogueService
    {
        readonly List<CampaignBattleDialogue> scenes;

        public FixedDialogues(params CampaignBattleDialogue[] scenes) => this.scenes = scenes.OrderBy(s => s.TaskId).ToList();

        public CampaignBattleDialogue NextBattleDialogue(ICollection<int> completedStages) =>
            scenes.FirstOrDefault(s => !completedStages.Contains(s.StageId));
    }

    // Assets registered by the test under their addresses.
    public sealed class InMemoryAssetProvider : IAssetProvider
    {
        readonly Dictionary<string, Object> assets = new Dictionary<string, Object>(StringComparer.Ordinal);

        public List<Object> Released { get; } = new List<Object>();

        public InMemoryAssetProvider Add(string address, Object asset)
        {
            assets[address] = asset;
            return this;
        }

        public T Load<T>(string address) where T : Object => assets.TryGetValue(address, out var asset) ? asset as T : null;

        public UniTask<T> LoadAsync<T>(string address, CancellationToken cancellationToken) where T : Object =>
            UniTask.FromResult(Load<T>(address));

        public void Release(Object asset) => Released.Add(asset);
    }

    // Tables given by the test under their keys.
    public sealed class DictionaryGameDataSource : IGameDataSource
    {
        readonly Dictionary<string, object> tables = new Dictionary<string, object>(StringComparer.Ordinal);

        public DictionaryGameDataSource Add(string key, object table)
        {
            tables[key] = table;
            return this;
        }

        public T Read<T>(string key) where T : class => tables.TryGetValue(key, out var table) ? table as T : null;
    }

    // The profile as plain JSON (Newtonsoft), for tests that do not care about the Unity save format.
    public sealed class JsonNetJourneyFormat : IDocumentFormat<PlayerJourney>
    {
        static readonly JsonSerializerSettings Settings = new JsonSerializerSettings
            { MissingMemberHandling = MissingMemberHandling.Ignore, ObjectCreationHandling = ObjectCreationHandling.Replace };

        public string Serialize(PlayerJourney profile) => JsonConvert.SerializeObject(profile, Settings);

        public PlayerJourney Deserialize(string text)
        {
            try { return JsonConvert.DeserializeObject<PlayerJourney>(text, Settings); }
            catch (JsonException) { return null; }
        }
    }
}
