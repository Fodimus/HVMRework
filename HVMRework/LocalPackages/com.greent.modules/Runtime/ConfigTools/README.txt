===== GreenT.Modules.Configs (ConfigTools) =====

Модуль загрузки и раздачи конфигов для всех GreenT-модулей.

===== СТРУКТУРА =====

ConfigCore/
  ConfigLoader.cs              — ScriptableObject, хранит configBatch (TextAsset) + настройки
  ConfigBuilder.cs             — собирает отдельные JSON-файлы в один batch
  ConfigBatchInitializer.cs    — оркестратор, запускает все IConfigInitializerEntry
  ConfigInitService.cs         — центральный диспетчер (IInitializable), парсит и раздаёт конфиги
  ConfigBootstrapBase.cs       — базовый MonoBehaviour для модульных бутстрапов

Data/
  ConfigSettings.cs            — SO с маппингом RequestType → TextAsset
  ConfigurationFilesDictionary — SerializableDictionary<RequestType, TextAsset>
  ConfigSettingsDictionary     — SerializableDictionary<FileSource, ConfigSettings>

Data/Structures/
  IConfigInitializerEntry.cs   — интерфейс для модульных инициализаторов
  StructureInitializer.cs      — базовый абстрактный инициализатор
  StructureInitializerViaArray — generic mapper→entity через IFactory + IManager
  StructureInitializerProxy*   — прокси для извлечения данных из ConfigParser.Folder

Data/Structures/Dependencies/
  ConfigParser.cs              — парсит JSON → Folder/File дерево
  ContentParser.cs             — достаёт данные из Folder по RequestType
  AbstractInitializerState.cs  — базовый класс с ReactiveProperty<bool> IsInitialized

Utility/
  RequestType.cs               — enum, реестр типов конфигов
  SerializableDictionary.cs    — сериализуемый словарь для Unity

Editor/
  SerializableDictionaryPropertyDrawer.cs  — PropertyDrawer для словарей
  ConfigSettingsEditor.cs                  — CustomEditor для ConfigSettings SO

Examples/
  ConfigExamplesBootstrap.cs   — пример использования
  ConfigExamplesInstaller.cs   — пример Zenject-инсталлера

===== КЛЮЧЕВЫЕ КЛАССЫ =====

--- ConfigLoader (ScriptableObject) ---

Центральный SO, хранящий конфиги проекта.

Поля:
  configurationSettings   — словарь FileSource → ConfigSettings
  configBatch             — TextAsset с объединённым JSON всех конфигов
  source                  — текущий FileSource (EpochaDev, SteamProd, etc.)

Контекстное меню:
  "Собрать конфиг из локальных файлов" — объединяет отдельные файлы в configBatch
  "Разложить конфиг по мелким конфигам" — обратная операция

Создание: Create → GreenT → Editor → Config → Config Loader

--- ConfigSettings (ScriptableObject) ---

Маппинг RequestType → TextAsset для отдельных файлов конфига.
Имеет кастомный редактор (ConfigSettingsEditor) с нормальными +/- кнопками.

Создание: Create → GreenT → Editor → Config → Config Files Settings

--- ConfigInitService (IInitializable) ---

Центральный диспетчер конфигов. Автоматически:
1. Парсит ConfigLoader.configBatch → Folder дерево
2. Собирает все IConfigInitializerEntry из Zenject-контейнера
3. Инициализирует их через ConfigBatchInitializer
4. Стреляет OnConfigLoaded когда всё загружено

Биндинг:
  Container.BindInterfacesAndSelfTo<ConfigInitService>().AsSingle();
  Container.Bind<ConfigBatchInitializer>().AsSingle();
  Container.Bind<ConfigLoader>().FromInstance(configLoaderSO).AsSingle();

Свойства:
  IsInitialized     — загрузка завершена
  OnConfigLoaded    — IObservable, стреляет Folder после инициализации
  Folder            — распарсенное дерево конфигов

--- ConfigBootstrapBase (MonoBehaviour, abstract) ---

Базовый класс для бутстрапов модулей. Автоматически:
1. Ждёт ConfigInitService (конфиги загружены)
2. Вызывает абстрактный OnReady()

НЕ зависит от модуля Saves или других модулей — только от ConfigTools.
Сейвы, если нужны — грузятся в OnReady() самим модулем.

Использование:
  public class MyModuleBootstrap : ConfigBootstrapBase
  {
      [Inject] private MyService _myService;

      protected override void OnReady()
      {
          // Конфиги загружены — запускай что нужно
          _myService.Start();
      }
  }

Подходит для любого модуля, которому нужно дождаться загрузки конфигов.

===== PIPELINE =====

Полный путь данных:

  1. Отдельные JSON файлы (TextAsset) — по одному на RequestType
  2. ConfigSettings SO — маппинг RequestType → TextAsset
  3. ConfigLoader SO → "Собрать конфиг" → configBatch (один JSON)
  4. ConfigInitService.Initialize() → ConfigParser.GetConfigFolder(configBatch.text)
  5. ConfigBatchInitializer.InitializeAll(folder)
  6. Каждый IConfigInitializerEntry:
     → ContentParser.GetContentString(folder, RequestType)
     → Десериализация → заполнение сервисов модуля

===== RequestType =====

Enum, реестр типов конфигов. Файл ищется по ИМЕНИ (Enum.TryParse).
Числовое значение не важно.

  Localization = 0
  Walks = 1
  Trees = 2
  Bushes = 3
  DateSteps = 4
  RegionPrice = 5
  MahjongLevels = 6
  MahjongConfig = 7

Добавление нового типа:
  1. Добавить значение в RequestType enum
  2. Создать JSON файл с данными
  3. Добавить маппинг в ConfigSettings SO
  4. Создать IConfigInitializerEntry (или StructureInitializerProxy)
  5. Забиндить в Zenject-инсталлере
  6. "Собрать конфиг" на ConfigLoader

===== ФОРМАТ JSON =====

ConfigBatch (объединённый файл):

{
  "batch_folder": {
    "files": [
      {"name": "MahjongLevels", "content": "[...]"},
      {"name": "MahjongConfig", "content": "{...}"}
    ]
  }
}

Отдельный файл (до объединения):
  Plain JSON — массив или объект, без обёртки.
  ConfigBuilder.Combine() сам оборачивает в batch_folder/files.

===== ДОБАВЛЕНИЕ НОВОГО КОНФИГА (пример: Beds) =====

1. RequestType — добавить значение:
   Beds = 8,

2. Mapper — класс-маппер из JSON:
   public class BedMapper
   {
       public string bed_id;
       public int water_level;
   }

3. Entity — доменный объект:
   public class BedEntity
   {
       public string Id { get; }
       public int WaterLevel { get; }
       public BedEntity(string id, int water) { Id = id; WaterLevel = water; }
   }

4. Factory — преобразование mapper → entity:
   public class BedFactory : IFactory<BedMapper, BedEntity>
   {
       public BedEntity Create(BedMapper m) => new BedEntity(m.bed_id, m.water_level);
   }

5. Manager — хранилище сущностей (пример в Examples):
   public class BedManager : IManager<BedEntity>
   {
       private readonly List<BedEntity> _items = new List<BedEntity>();
       private readonly Subject<BedEntity> _onNew = new Subject<BedEntity>();
       public IEnumerable<BedEntity> Collection => _items;
       public IObservable<BedEntity> OnNew => _onNew;
       public void Add(BedEntity e) { _items.Add(e); _onNew.OnNext(e); }
       public void AddRange(IEnumerable<BedEntity> entities)
       {
           foreach (var e in entities) Add(e);
           OnDataLoaded();
       }
       private void OnDataLoaded() { /* твоя логика */ }
   }

6. Installer — биндинг в Zenject (пример в Examples):
   Container.Bind<IManager<BedEntity>>().To<BedManager>().AsSingle();
   Container.Bind<IFactory<BedMapper, BedEntity>>().To<BedFactory>().AsSingle();
   Container.Bind<IStructureInitializer<IEnumerable<BedMapper>>>()
       .To<StructureInitializerViaArray<BedMapper, BedEntity>>().AsSingle();
   Container.Bind<StructureInitializerProxyWithArrayFromConfig<BedMapper>>().AsSingle();

7. Bootstrap — регистрация в ConfigBatchInitializer:
   [Inject] private StructureInitializerProxyWithArrayFromConfig<BedMapper> _bedsInit;
   // В Start():
   _batchInitializer.Add(_bedsInit, RequestType.Beds);

   Или используй ConfigInitService + IConfigInitializerEntry — тогда
   регистрация автоматическая, bootstrap не нужен.

8. JSON — файл beds.json:
   [{"bed_id": "b1", "water_level": 50}, {"bed_id": "b2", "water_level": 30}]

   В configBatch:
   {"name": "Beds", "content": "[{\"bed_id\":\"b1\",\"water_level\":50}]"}

9. ConfigSettings SO — добавить маппинг:
   RequestType.Beds → beds.json (TextAsset)
   Затем на ConfigLoader: ПКМ → "Собрать конфиг из локальных файлов"

Копипаст: замени Bed/bed на своё имя, готово.

===== АЛЬТЕРНАТИВА: IConfigInitializerEntry =====

Вместо Mapper/Factory/Manager/Proxy можно напрямую реализовать IConfigInitializerEntry.
Проще, если не нужна generic инфраструктура:

  public class MyConfigInitializer : AbstractInitializerState, IConfigInitializerEntry
  {
      private readonly MyService _service;
      public RequestType RequestType { get { return RequestType.MyConfig; } }

      public MyConfigInitializer(MyService service) : base(null) { _service = service; }

      public IObservable<bool> Initialize(ConfigParser.Folder folder)
      {
          var json = folder.GetContentString(RequestType.MyConfig);
          var config = JsonConvert.DeserializeObject<MyConfig>(json);
          _service.SetConfig(config);
          return Observable.Return(true).Do(init => isInitialized.Value = init);
      }
  }

Забиндить:
  Container.BindInterfacesAndSelfTo<MyConfigInitializer>().AsSingle();

ConfigInitService подхватит автоматически (собирает все IConfigInitializerEntry).
