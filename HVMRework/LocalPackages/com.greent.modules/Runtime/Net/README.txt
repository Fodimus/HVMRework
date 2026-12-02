# Net Module — HTTP Requests & Networking

Минимальный HTTP модуль для выполнения веб-запросов через UnityWebRequest.

## Namespace
**GreenT.Modules.Net**

## Структура

```
Net/
├── HttpRequestExecutor.cs           # Основной исполнитель HTTP запросов
├── PostJSONRequest.cs               # POST JSON запросы (generic)
├── PostRequestProcessor.cs          # Базовый процессор POST запросов с множественными слушателями
├── Response.cs                      # DTO ответов (Response, Response<T>)
├── IPostRequest.cs                  # Интерфейсы POST запросов
├── ICustomizablePostRequest.cs      # Интерфейс кастомизируемых запросов
├── IRequest.cs                      # Базовый интерфейс запросов
├── NetLogType.cs                    # Enum типов логов (флаги)
├── NetLogExtensions.cs              # Расширения для логирования
├── UnityWebRequestException.cs      # Исключение для UnityWebRequest ошибок
├── JsonHelper.cs                    # Утилита для парсинга JSON массивов
└── README.txt                       # Этот файл
```

## Основные классы

### HttpRequestExecutor (static)
Выполняет HTTP запросы через UnityWebRequest и UniTask (с CancellationToken).

**Методы:**
```csharp
// Любой метод (GET, POST, PUT, DELETE) с необязательным JSON-телом и заголовками.
// Ответы сервера с любым статусом (включая 4xx/5xx) возвращаются как HttpResponse (StatusCode, Text, IsSuccess);
// UnityWebRequestException бросается только при сбое транспорта (нет соединения, таймаут).
UniTask<HttpResponse> Send(string method, string url, string json, IEnumerable<KeyValuePair<string,string>> headers = null,
    int timeoutSeconds = 40, CancellationToken cancellationToken = default)

// POST JSON / форма
UniTask<string> PostJSONRequest(string url, string json, CancellationToken cancellationToken)
UniTask<string> PostRequest(string url, IDictionary<string, string> fields, CancellationToken cancellationToken)
UniTask<T> PostRequest<T>(string url, IDictionary<string, string> fields, CancellationToken cancellationToken)

// GET
UniTask<string> GetRequest(string url, bool cached = false, IEnumerable<KeyValuePair<string,string>> headers = null, CancellationToken cancellationToken = default)
UniTask<T> GetRequest<T>(string url, bool cached = false, ...)
UniTask<IEnumerable<T>> GetCollectionFromRequest<T>(string url, ...)

// Sprite загрузка
UniTask<Sprite> GetSprite(string url, CancellationToken cancellationToken)
```

### PostJsonRequest<TResponse> / PostObjectJsonRequest<TResponse>
Generic классы для POST JSON запросов.

**Использование:**
```csharp
var request = new PostJsonRequest<Response<MyData>>(url);
request.Post(new Dictionary<string, string> { {"key", "value"} })
    .Subscribe(response => Debug.Log(response.Data));
```

### PostRequestProcessor<T>
Базовый процессор POST запросов с поддержкой множественных слушателей и приоритизацией.

**Использование:**
```csharp
// Создайте наследника и добавьте публичный метод запроса
public class MyAuthProcessor : PostRequestProcessor<Response<AuthData>>
{
    public MyAuthProcessor(IPostRequest<Response<AuthData>> request) : base(request) { }

    public void Auth(string login, string password)
    {
        var form = new Dictionary<string, string> { {"login", login}, {"password", password} };
        PostRequest(form); // Вызов protected метода базового класса
    }
}

// Использование
processor.AddListener(OnAuth, order: 0);  // Меньше order = раньше выполнится
processor.AddExceptionListener(OnError);
processor.Auth("user", "pass");
```

### Response / Response<T>
DTO для стандартных ответов сервера.

```csharp
public class Response
{
    public int Status { get; }
    public string Error { get; }
}

public class Response<T> : Response
{
    public T Data { get; }
}
```

### NetLogType (enum)
Битовые флаги для типов логов:
- Error, Warning, Data, Net, Game, PlayerStats
- Analytic, Messenger, Lootbox, Payments
- Events, Patterns, Tutorial, SaveEvent, etc.

### NetLogExtensions
Расширения для логирования:
```csharp
this.SendLog("message", LogType.Net);
exception.SendException("error message");
```

### UnityWebRequestException
Исключение с контекстом UnityWebRequest:
```csharp
try { ... }
catch (UnityWebRequestException ex)
{
    Debug.Log($"Error: {ex.Error}, Code: {ex.ResponseCode}");
}
```

### JsonHelper
Утилита для парсинга JSON массивов:
```csharp
string json = "[{...}, {...}]";
MyData[] data = json.AsArray<MyData>();
```

## Зависимости

**Внешние:**
- UniRx (Reactive Extensions)
- Newtonsoft.Json (JSON serialization)
- UnityEngine.Networking (UnityWebRequest)

**Модульные:**
- Нет

## Пример использования

```csharp
using GreenT.Modules.Net;
using UniRx;

// Простой POST запрос
var fields = new Dictionary<string, string> { {"player_id", "123"} };
HttpRequestExecutor.PostRequest(url, fields)
    .Subscribe(
        response => Debug.Log(response),
        error => Debug.LogError(error)
    );

// POST JSON с десериализацией
var request = new PostJsonRequest<Response<PlayerData>>(url);
request.Post(new Dictionary<string, string> { {"key", "value"} })
    .Subscribe(response => {
        if (response.Status == 200)
            Debug.Log(response.Data);
        else
            Debug.LogError(response.Error);
    });

// GET запрос с кешированием
HttpRequestExecutor.GetRequest<ConfigData>(configUrl, cached: true)
    .Subscribe(data => Debug.Log(data));
```

```csharp
// Логирование из объектов
this.SendLog("Request started", LogType.Net);

// Логирование исключений
try { ... }
catch (Exception ex)
{
    throw ex.SendException("Failed to process request");
}
```

Флаги `LogType` позволяют фильтровать логи по категориям.

## Особенности

- **Кеширование GET запросов** — включается через параметр `cached: true`
- **Очередь запросов** — автоматическое управление одновременными запросами к одному URL
- **Таймауты** — 40 секунд по умолчанию
- **WebGL поддержка** — автоматические заголовки для WebGL платформы
- **Sprite загрузка** — встроенная поддержка загрузки изображений

## Когда обращаться к этому модулю

- HTTP POST/GET запросы к бэкенду
- Загрузка JSON данных
- Загрузка изображений (Sprite)
- Примеры для Steam Monetization HTTP интеграции
- Работа с Response<T> DTO паттерном