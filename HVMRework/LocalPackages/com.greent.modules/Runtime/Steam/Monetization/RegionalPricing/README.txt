================================================================================
  RegionalPricing - Документация
================================================================================

⚠️  ВАЖНО: ВОПРОС ПО ПОЛЮ "id" В LocalizedPrice
--------------------------------------------------------------------------------

Поле `id` (типа "cwcvaw1p1393098") — это paymentId продукта, который использовался
как ключ для маппинга цен на конкретные лоты.

ВОЗМОЖНО, в вашем проекте от этих айдишников ОТОШЛИ — например, если JSON с ценами
больше не содержит строковых id, или продукты идентифицируются иначе (числовым
item_id, индексом, enum и т.д.).

ЕСЛИ "id" БОЛЬШЕ НЕ ИСПОЛЬЗУЕТСЯ — нужна следующая модификация:

  1. Заменить ключ словаря в BasePriceResolver.GetPrices():
     Сейчас:  .ToDictionary(x => x.id, x => x.Item2)
     Нужно:   использовать другой уникальный ключ из LocalizedPrice
              (например, индекс, item_id как int→string, или enum)

  2. Убрать GetByPaymentId(string) из LocalizedPriceService,
     добавить lookup по новому ключу.

  3. Если JSON вообще не имеет поля-идентификатора — цены можно хранить
     как упорядоченный список и получать по индексу, соответствующему порядку
     продуктов в проекте. Тогда LocalizedPrice.id можно просто удалить.

Пока неизвестно — оставить как есть, но ПРОВЕРИТЬ формат JSON с сервера.

================================================================================
  Что делает этот модуль
================================================================================

Система региональных цен подтягивает с сервера таблицу цен для 23 регионов
(US, RU, DE, FR, BR, IN, JP, ...) и предоставляет нужную цену по региону пользователя.

Поддерживаемые регионы:
  US, RU, ES, PT, DE, FR, IT, PL, BR, IN, MX, HK, TW, CA, UA, AU, VN, TH, JP,
  KZ, LT, nutaku, erolabs

================================================================================
  Файлы модуля
================================================================================

  IRegionPriceResolver.cs     — интерфейс резолвера (CurrentRegion, Prices,
                                Initialize, GetPriceConvertedToUS)

  LocalizedPrice.cs           — модель данных: id + цена на каждый регион +
                                IsGivingPoints/PointsQty

  LocalizedPriceManager.cs    — хранилище LocalizedPrice, реализует IManager<T>
                                из GreenT.Modules.Configs

  LocalizedPriceInitializer.cs — загружает данные в менеджер и вызывает
                                Initialize() резолвера

  BasePriceResolver.cs        — абстрактный базовый резолвер; хранит
                                словарь Prices[paymentId] = decimal

  DefaultRegionPriceResolver.cs — резолвер с фиксированным регионом
                                (передаётся строкой в конструктор)

  RegionPriceResolver.cs      — резолвер для Steam: получает регион через
                                HTTP запрос после авторизации

  SteamRegionRequest.cs       — POST на steam_auth/shop, возвращает
                                Response<SteamMonetizationAuthData> с country

  LocalizedPriceService.cs       — вспомогательный сервис: ищет LocalizedPrice
                                по paymentId (для IsGivingPoints, PointsQty)
  LocalizedPriceServerRequest.cs — загрузка цен с сервера (GET) для прода;
                                вызывает LocalizedPriceInitializer сам

================================================================================
  Поток данных
================================================================================

  [JSON с сервера]
       │
       ▼
  LocalizedPriceInitializer.Initialize(products)
       │  кладёт все LocalizedPrice в LocalizedPriceManager
       │  вызывает IRegionPriceResolver.Initialize()
       ▼
  BasePriceResolver.Setup(region)
       │  для каждого LocalizedPrice берёт цену нужного региона
       │  складывает в Prices["paymentId"] = decimal
       ▼
  Prices["cwcvaw1p1393098"] = 8.99   ← проект читает отсюда


  Параллельно (для Steam) перед Initialize():
  ─────────────────────────────────────────────
  ISteamBridge.InitAuth(onSuccess)
       │
       ▼
  RegionPriceResolver.OnAuth()
       │  POST steam_auth/shop
       │  response.Data.country → _steamRegion = "DE"
       ▼
  LocalizedPriceInitializer.Initialize(products)
       │
       ▼
  RegionPriceResolver.Initialize() → Setup("DE")

================================================================================
  Как интегрировать в проект
================================================================================

ШАГ 1 — Выбрать режим загрузки цен
──────────────────────────────────
Есть два режима, переключаются через bool useServerPrices в инсталлере проекта:

РЕЖИМ A: LocalConfig (useServerPrices = false) — для разработки/тестирования
  Цены берутся из локального конфиг-батча через ConfigTools.
  Файл цен добавляется в ScriptableObject ConfigLoader:
    configurationSettings[FileSource.SteamDev].configurationFiles[RequestType.RegionPrice]
  Загрузчик: StructureInitializerProxyWithArrayFromConfig<LocalizedPrice>
              → передаёт массив в LocalizedPriceInitializer автоматически

РЕЖИМ B: Server (useServerPrices = true) — для прода
  Цены запрашиваются с сервера при запуске через LocalizedPriceServerRequest.
  Обязательно для прода — цены должны контролироваться серверно, не локально.
  Загрузчик: LocalizedPriceServerRequest.Fetch()
              → вручную передаёт массив в LocalizedPriceInitializer

  // В инсталлере проекта:
  if (useServerPrices)
  {
      // сервер-запрос сам вызовет localizedPriceInitializer.Initialize(prices)
      Container.Bind<LocalizedPriceServerRequest>()
          .AsSingle()
          .WithArguments("https://your-server.com/prices");
  }
  else
  {
      // ConfigTools proxy вызовет Initialize автоматически через ConfigBatchInitializer
      Container.BindInterfacesAndSelfTo<
          StructureInitializerProxyWithArrayFromConfig<LocalizedPrice>>().AsSingle();
  }

Формат JSON (одинаков для обоих режимов):

  [
    { "id": "cwcvaw1p1393098", "US": 9.99, "RU": 299, "DE": 8.99, ... },
    { "id": "another_id",      "US": 4.99, ... }
  ]


ШАГ 2 — Забиндить через Zenject
─────────────────────────────────

  // --- Режим загрузки (один из двух, см. ШАГ 1) ---

  // РЕЖИМ A — локальный конфиг (dev):
  Container.BindInterfacesAndSelfTo<
      StructureInitializerProxyWithArrayFromConfig<LocalizedPrice>>().AsSingle();

  // РЕЖИМ B — сервер (prod):
  Container.Bind<LocalizedPriceServerRequest>()
      .AsSingle()
      .WithArguments("https://your-server.com/api/prices");
  // не забыть вызвать localizedPriceServerRequest.Fetch() в точке входа

  // --- Резолвер региона (один из двух) ---

  // Steam — регион определяется с сервера:
  Container.BindInterfacesAndSelfTo<RegionPriceResolver>().AsSingle();
  Container.Bind<SteamRegionRequest>()
      .AsSingle()
      .WithArguments("https://greent-s.com/steam_auth/shop");

  // Фиксированный регион (Nutaku, Erolabs, тестирование):
  Container.BindInterfacesAndSelfTo<DefaultRegionPriceResolver>().AsSingle()
      .WithArguments("US");

  // --- Общее для всех вариантов ---
  Container.BindInterfacesAndSelfTo<LocalizedPriceManager>().AsSingle();
  Container.Bind<LocalizedPriceInitializer>().AsSingle();
  Container.Bind<LocalizedPriceService>().AsSingle();


ШАГ 3 — Вызвать OnAuth() при Steam авторизации (только для RegionPriceResolver)
─────────────────────────────────────────────────────────────────────────────────
OnAuth() должен вызываться ДО Initialize(), иначе регион будет null и Setup()
упадёт или использует fallback "US".

  steamBridge.InitAuth(user =>
  {
      regionPriceResolver.OnAuth();   // ← запускает HTTP запрос за регионом
      // ... остальная инициализация
  });


ШАГ 4 — Использовать цены в проекте
─────────────────────────────────────
  // Получить цену лота по paymentId:
  decimal price = regionPriceResolver.Prices["cwcvaw1p1393098"];

  // Получить цену в USD (для аналитики):
  decimal usdPrice = regionPriceResolver.GetPriceConvertedToUS("cwcvaw1p1393098");

  // Узнать, даёт ли покупка поинты:
  var priceInfo = localizedPriceService.GetByPaymentId("cwcvaw1p1393098");
  if (priceInfo != null && priceInfo.IsGivingPoints)
      GivePoints(priceInfo.PointsQty);

  // Передать цену строкой при оформлении покупки:
  string priceStr = price.ToString("0.00", CultureInfo.InvariantCulture);
  checkoutRequest.Post(lotId, monetizationId, description, priceStr, analytics);

================================================================================
  URL для запроса региона
================================================================================

  POST https://greent-s.com/steam_auth/shop
  (см. GetDataURL.txt)

  Тело запроса:
    appid    — Steam App ID
    steam_id — SteamID пользователя
    is_dev   — true/false

  Ответ (Response<SteamMonetizationAuthData>):
    data.country  — код региона ("DE", "US", "RU", ...)
    data.currency — код валюты
    data.state    — состояние

================================================================================
