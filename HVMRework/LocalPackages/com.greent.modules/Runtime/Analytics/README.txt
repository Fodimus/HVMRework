================================================================================
                          ANALYTICS MODULE
================================================================================

Переносимый модуль аналитики для Unity-проектов с интеграцией Amplitude.
Отправляет события на Amplitude-совместимый HTTP-эндпоинт (ваш серверный прокси
или напрямую в Amplitude), батчингом из фоновой очереди.

================================================================================
ВОЗМОЖНОСТИ
================================================================================

- Отправка событий и user-properties (identify) в Amplitude
- Переносимость (зависит только от Zenject, UniRx, Newtonsoft.Json)
- Конфигурация через ScriptableObject
- Типобезопасные объекты событий (AmplitudeEvent)
- Поддержка серверного прокси (отправка через свой бэкенд)
- Безопасность в редакторе: по умолчанию в Editor события только логируются

================================================================================
ЗАВИСИМОСТИ
================================================================================

- Zenject          - Dependency Injection
- UniRx            - реактивные расширения (таймер send-loop)
- Newtonsoft.Json  - сериализация JSON
- Unity 2020.2+    - используется UnityWebRequest.Result (гард UNITY_2020_1_OR_NEWER)

================================================================================
БЫСТРЫЙ СТАРТ
================================================================================

1. Создать AmplitudeConfig
   ПКМ в Project -> Create -> GreenT -> Analytics -> Amplitude Config
   Указать API Key и (рекомендуется) Server Proxy Url.

2. Реализовать IAnalyticUser
   Класс User возвращает UserID игрока.

3. Установить модуль
   В Zenject-инсталлере: забиндить IAnalyticUser + AmplitudeConfig, затем
   вызвать AnalyticsInstaller.Install(Container).

4. Слать события
   Заинжектить IAmplitudeSender<AmplitudeEvent> и вызвать AddEvent(...).

================================================================================
КАК РАБОТАЕТ ОТПРАВКА  (прочти — здесь объяснено частое "ничего не шлётся")
================================================================================

- Добавленные события кладутся в очередь. Фоновый таймер (каждые ~0.25с)
  сливает очередь и POST-ит каждое событие.

- ЭНДПОИНТ И ФОРМАТ ТЕЛА:
  Тело запроса:  { "api_key": "<key>", "event": "<base64 от JSON события>" }
  Это формат СЕРВЕРНОГО ПРОКСИ (например, прокси GreenT/pandasdeal,
  эндпоинт `/api/amplitude_event_f`). Пропиши этот URL в "Server Proxy Url".
  ВНИМАНИЕ: собственный HTTP API Amplitude (api2.amplitude.com/2/httpapi) ждёт
  другое тело ({api_key, events:[...]}), поэтому прямой режим с этим телом
  НЕ совместим — используй прокси.

- EDITOR vs BUILD:
  В редакторе Unity события ТОЛЬКО логируются в консоль, по сети НЕ уходят.
  Чтобы отправлять по-настоящему — либо:
    * собрать билд, либо
    * включить "Send In Editor" (см. УСТАНОВКУ) для быстрой локальной проверки.

- ЛОГИРОВАНИЕ:
  Все логи модуля — обычные вызовы UnityEngine.Debug с префиксом "[Analytics]".
  Информационные логи управляются галочкой "Debug Messages" в конфиге; ошибки
  и предупреждения логируются всегда. (Модуль НЕ зависит от проектных логгеров,
  поэтому на него не влияет вырезание логов через [Conditional].)

- УСПЕХ ВЫГЛЯДИТ ТАК:
  [Analytics] Event 'test_event' sent (code 200)
  при этом прокси отвечает, например, {"data":"","error":"","status":200}

================================================================================
КОНФИГУРАЦИЯ  (AmplitudeConfig)
================================================================================

Рабочие настройки:
- Api Key          - ключ платформы (должен быть в allowed-keys прокси).
                     Длина > 8 символов, иначе сендер не инициализируется.
- Server Proxy Url - эндпоинт вашего прокси. Пусто = слать напрямую в Amplitude
                     (см. примечание про формат тела). Рекомендуется задать.
- Debug Messages   - включить info-логи [Analytics] в консоли.

Зарезервированные настройки (есть в SO, но сейчас сендером НЕ применяются;
используются фиксированные дефолты 1 ивент / 10с / 0.25с, recordIP выключен):
- Version Suffix, Record IP, Max Events Per Batch, Max Seconds Per Batch,
  Check Interval.
  При необходимости пробрось их через AnalyticsInstaller/Amplitude.

Event URL Preview в инспекторе показывает итоговый эндпоинт.

================================================================================
СТРУКТУРА МОДУЛЯ
================================================================================

Analytics/
├── Core/
│   ├── Collections/        ListManager, DisposeDictionary
│   ├── Infrastructure/     IAnalyticUser, IClock, SystemClock, DeviceSystem
│   ├── Extensions/         LogExtensions, DateTimeExtensions, UnityWebRequestAwaiter
│   ├── IAnalyticSender.cs / IAmplitudeSender.cs
│   ├── AnalyticsEvent.cs / AmplitudePropertiesEvent.cs
│   └── AnalyticTools.cs / IUrlReader.cs
├── Data/Amplitude/
│   ├── Amplitude.cs                   Главный сендер (очередь + send-loop)
│   ├── AmplitudeEvent.cs              Объект события
│   ├── AmplitudeEventRequest.cs       Очередь событий + HTTP POST
│   ├── AmplitudeIdentificationRequest.cs  Отправка user-properties (identify)
│   ├── AmplitudeRequestData.cs        Wire-объект { api_key, event }
│   ├── AnalyticStarter.cs             Вызывает Track() у аналитик
│   ├── AnalyticSystemManager.cs       Хранит кастомные аналитики
│   ├── BaseAnalytic.cs / BaseEntityAnalytic.cs
├── Config/
│   ├── AmplitudeConfig.cs
│   └── Editor/AmplitudeConfigEditor.cs
├── Test/                   Пример интеграции (TestAnalyticsInstaller/User/Runner)
├── AnalyticsInstaller.cs   Zenject-инсталлер
└── README.txt / INTEGRATION.txt

================================================================================
УСТАНОВКА
================================================================================

using System;
using GreenT.Modules.Analytics;
using GreenT.Modules.Analytics.Config;
using GreenT.Modules.Analytics.Infrastructure;
using UnityEngine;
using Zenject;

public class ProjectInstaller : MonoInstaller
{
    [SerializeField] AmplitudeConfig amplitudeConfig;
    [SerializeField] bool sendInEditor = false; // реальный HTTP из Editor (тест)

    public override void InstallBindings()
    {
        // 1. Ваш пользователь (реализует IAnalyticUser)
        Container.Bind<IAnalyticUser>().To<User>().AsSingle();

        // 2. Конфиг
        Container.Bind<AmplitudeConfig>().FromInstance(amplitudeConfig).AsSingle();

        // 3. Опц.: слать по-настоящему и из редактора
        Container.BindInstance(sendInEditor).WhenInjectedInto<AnalyticsInstaller>();

        // 4. Опц.: доп. user-properties на каждое событие
        // Container.Bind<Action<AmplitudeEvent>>().FromInstance(AddUserProperties).AsSingle();

        // 5. Установка модуля
        AnalyticsInstaller.Install(Container);
    }

    // Опциональный колбэк
    void AddUserProperties(AmplitudeEvent evt)
    {
        evt.AddUserProperty("level", playerLevel);
        evt.AddUserProperty("vip", isVip);
    }
}

Примечания:
- Сендер Amplitude создаётся лениво — когда что-то впервые инжектит
  IAmplitudeSender (или когда создаётся BaseAnalytic, которому он нужен).
- Сендер сам инициализируется в конструкторе, если API key валиден.

================================================================================
РЕАЛИЗАЦИЯ IAnalyticUser
================================================================================

using GreenT.Modules.Analytics.Infrastructure;

public class User : IAnalyticUser
{
    public string UserID => playerID;   // уникальный на игрока
    string playerID;
}

================================================================================
ОТПРАВКА СОБЫТИЙ
================================================================================

using GreenT.Modules.Analytics;
using Zenject;

public class GameController
{
    [Inject] IAmplitudeSender<AmplitudeEvent> amplitude;

    public void OnLevelComplete(int level, int score)
    {
        var evt = new AmplitudeEvent("level_complete");
        evt.AddEventParams("level", level);
        evt.AddEventParams("score", score);
        evt.AddEventParams("cleared", true);     // bool -> true/false (JSON)
        evt.AddEventParams("rating", 4.5f);      // float -> число (JSON)
        amplitude.AddEvent(evt);
    }
}

Покупка / revenue-событие:

    var evt = new AmplitudeEvent(productId, price, quantity, AmplitudeEvent.RevenueType.Purchase);
    amplitude.AddEvent(evt);

Параметры событий поддерживают string / int / long / float / bool и вложенные
значения; всё сериализуется в валидный JSON через Newtonsoft.

================================================================================
КАСТОМНАЯ АНАЛИТИКА (авто-трекинг)
================================================================================

Класс подписывается на игровые события и шлёт аналитику. Важно: Track() у
зарегистрированной аналитики вызывает AnalyticStarter — убедись, что бутстрап
один раз вызывает AnalyticStarter.Start() (или резолвит его там, где стартует
игра). Прямые вызовы amplitude.AddEvent(...) работают без стартера.

public class LevelAnalytic : BaseAnalytic
{
    readonly LevelManager levels;

    public LevelAnalytic(IAmplitudeSender<AmplitudeEvent> amplitude, LevelManager levels)
        : base(amplitude)
    {
        this.levels = levels;
    }

    public override void Track()
    {
        levels.OnLevelComplete
            .Subscribe(SendLevelComplete)
            .AddTo(onNewStream);
    }

    void SendLevelComplete(int level)
    {
        var evt = new AmplitudeEvent("level_complete");
        evt.AddEventParams("level", level);
        amplitude.AddEvent(evt);
    }
}

Регистрация:

public class GameAnalyticsInstaller : Installer<GameAnalyticsInstaller>
{
    public override void InstallBindings()
    {
        Container.BindInterfacesAndSelfTo<LevelAnalytic>().AsSingle()
            .OnInstantiated<LevelAnalytic>((ctx, obj) =>
                Container.Resolve<AnalyticSystemManager>().Add(obj))
            .NonLazy();
    }
}

Для трекинга множества сущностей (карты/персонажи) наследуй BaseEntityAnalytic<T>.

================================================================================
ХОРОШИЕ ПРАКТИКИ
================================================================================

1. Имена событий: snake_case (level_complete, item_purchased).
2. Свойства события — плоские и простые.
3. User-properties (AddUserProperty) — для долгоживущих атрибутов.
4. Реальную отправку проверяй в билде или через "Send In Editor".

================================================================================
ЧАСТЫЕ ПРОБЛЕМЫ
================================================================================

Ничего не шлётся / нет логов:
- В редакторе по умолчанию не шлётся — включи "Send In Editor" или собери билд.
- "Debug Messages" выкл — info-логи скрыты (ошибки всё равно видны).
- Если в проекте свой логгер-расширение — на модуль это НЕ влияет
  (модуль логирует напрямую через UnityEngine.Debug).

Сервер отклоняет события / не 200:
- Проверь, что "Server Proxy Url" указывает на эндпоинт amplitude_event_f
  твоего прокси (тело = {api_key, event}). Прямой API Amplitude это тело не примет.
- Проверь, что API key есть в allowed-keys прокси.

Сендер не инициализируется:
- API key должен быть задан и длиннее 8 символов.

Предупреждение "Amplitude already initialized":
- Сендер инициализировали дважды — проверь, что инсталлер добавлен один раз.

Ошибка компиляции вокруг UnityWebRequest.result:
- Нужен Unity 2020.2+ (UnityWebRequest.Result). Код гардит на
  UNITY_2020_1_OR_NEWER и ниже откатывается на isNetworkError/isHttpError.

================================================================================
ЛИЦЕНЗИЯ
================================================================================

Внутренний модуль GreenT. Не для внешнего распространения.

================================================================================
