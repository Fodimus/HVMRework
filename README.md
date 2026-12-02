# Battle Arena — перенос в Unity

Battle Arena — командная RPG. Этот репозиторий объединяет игру на C#, локальную службу сетевых режимов и материалы переноса веб-версии. Чтобы узнать, что уже работает и где поведение ещё отличается от оригинала, начните с [обзора переноса](<HVMRework/Docs/Объём переноса.md>) и [отчёта о покрытии интерфейса](<HVMRework/Docs/Покрытие интерфейса.md>).

## Запуск из исходников

1. Добавьте в Unity Hub вложенную папку `HVMRework/`. Версия редактора — **6000.3.24f1**. При первом открытии Unity восстановит пакеты и импортирует игровые ресурсы. [Версия проекта](HVMRework/ProjectSettings/ProjectVersion.txt)
2. Для PvP, гильдий и сетевых экспедиций запустите локальную службу. Из корня репозитория выполните команду ниже. Понадобится **.NET 10 SDK**. По умолчанию служба слушает `127.0.0.1:5184`. [Настройка службы и хранение гостевых профилей](HVMRework/Server/GuildService/README.md)

   ```powershell
   dotnet run --project HVMRework/Server/GuildService/GuildService.csproj -c Release --no-launch-profile
   ```

3. В редакторе откройте `Assets/Scenes/Campaign.unity` и нажмите **Play**. Эта же сцена включена в сборку Windows. [Стартовая сцена](HVMRework/Assets/Scenes/Campaign.unity)

### Сборка Windows через Unity CLI

Сборки описаны профилями `Assets/Settings/Build Profiles/Windows Release` и `Windows Development`: сцена `Campaign`, IL2CPP, содержимое Addressables собирается вместе с Player. Профили создаёт и обновляет команда `ba_build_profiles`. Выходная папка `Builds/` исключена из Git. [Профили сборки](HVMRework/Assets/BattleArena/Editor/Commands/BuildProfiles.cs)

```powershell
unity run HVMRework --command ba_build_profiles
```

Релизная сборка (без сценариев проверки `DevTools`):

```powershell
unity build HVMRework --profile "Windows Release" --output-path Builds/BattleArena-Windows-x64/BattleArena.exe
```

Сборка для разработки и проверок в Player (`Tools/run_verification.ps1`):

```powershell
unity build HVMRework --profile "Windows Development" --output-path Builds/BattleArena-Dev-x64/BattleArena.exe
```

Тесты:

```powershell
unity test HVMRework --mode EditMode
```

```powershell
unity test HVMRework --mode PlayMode
```

## Путеводитель по документации

| Что нужно узнать | Где читать |
| --- | --- |
| Как устроен код: сборки, порты, внедрение зависимостей | [Архитектура сборок](<HVMRework/Docs/Архитектура сборок.md>) · [Как добавить фичу](<HVMRework/Docs/Как добавить фичу.md>) · [План рефакторинга](<HVMRework/Docs/Цели/Рефакторинг архитектуры.md>) |
| Как устроен перенос и какие экраны проверены в игре | [Объём переноса](<HVMRework/Docs/Объём переноса.md>) · [Интерфейс и архитектура](<HVMRework/Docs/Покрытие интерфейса.md#архитектура-переноса>) · [Первый эпизод, видео и журнал прохождения](<HVMRework/Docs/Наблюдения/Первый эпизод/Первый эпизод.md>) |
| Какие герои и противники есть в игре, каковы их характеристики и способности | [Иллюстрированный справочник героев и противников, PDF](<BattleArenaRPG-184531/output/pdf/Battle Arena — герои и противники.pdf>) · [Баланс героев, Excel](<BattleArenaRPG-184531/Баланс героев Battle Arena.xlsx>) · [Извлечённые таблицы баланса](BattleArenaRPG-184531/game-tables/live-balance/) |
| Как рассчитывается бой и какие эффекты навыков реализованы | [Боевые навыки](<HVMRework/Docs/Боевые навыки.md>) · [Покрытие назначений навыков](<HVMRework/Docs/Покрытие назначений навыков.md>) · [Критические удары](<HVMRework/Docs/Критические удары.md>) |
| Как устроены кампания, поздние миссии и сюжет | [Город и карта мира](<HVMRework/Docs/Город и карта мира.md>) · [Выбор региона и миссии](<HVMRework/Docs/Наблюдения/Интерфейс/Карты регионов.md>) · [Сюжетные сцены](<HVMRework/Docs/Наблюдения/Интерфейс/Сюжетные сцены веб-версии.md>) · [Все главы книги](<HVMRework/Docs/Книга секретной миссии.md>) |
| Как работают коллекция, экипировка и рюкзак | [Кванты и экипировка](<HVMRework/Docs/Поиск квантов и экипировка.md>) · [Руны](<HVMRework/Docs/Руны героев в рюкзаке.md>) · [Реликвии и гнёзда](<HVMRework/Docs/Наблюдения/Интерфейс/Реликвии героев.md>) · [Зелья](<HVMRework/Docs/Зелья из рюкзака.md>) |
| Где искать правила PvP, альянсов и сетевых наград | [Арена](HVMRework/Docs/Арена.md) · [Гильдия](<HVMRework/Docs/Наблюдения/Гильдии/Гильдия.md>) · [Гидра](<HVMRework/Docs/Гильдейская Гидра.md>) · [Контракт локальной службы](HVMRework/Server/GuildService/README.md) |
| Где описаны почта, космопорт, дерево доблести и другие режимы | [Городские события](<HVMRework/Docs/Наблюдения/Интерфейс/События города.md>) · [Подземелье](HVMRework/Docs/Подземелье.md) · [Титаны](<HVMRework/Docs/Коллекция титанов.md>) · [Питомцы](<HVMRework/Docs/Питомцы — данные для переноса.md>) |
| Как сверить результат с веб-версией | [Указатель материалов переноса](BattleArenaRPG-184531/PORTING.md) · [Наблюдения, кадры и журналы по режимам](HVMRework/Docs/Наблюдения/) · [Все документы проекта](HVMRework/Docs/) |

## Где вносить изменения

- **Игра.** Код разделён на сборки: бой и правила — `Domain/`, порты и сценарии профиля — `Application/`, адаптеры модулей GreenT — `Infrastructure/`, привязки Zenject — `Composition/`, экраны — `BattleArena.Game` (`CampaignScene`, `CampaignCanvas` и компоненты в папках игровых систем). Таблицы и арт лежат в `Content/` и загружаются через ConfigTools и Addressables. [Архитектура сборок](<HVMRework/Docs/Архитектура сборок.md>) · [Игровые модули](HVMRework/Assets/BattleArena/) · [Содержимое](HVMRework/Assets/BattleArena/Content/BattleArena/)
- **Сетевая часть.** `GuildService` обслуживает гостевые профили и сетевые режимы. Проект `CombatSimulation` подключает общий боевой код из Unity-проекта. [Служба](HVMRework/Server/GuildService/) · [Состав боевой библиотеки](HVMRework/Server/CombatSimulation/CombatSimulation.csproj)
- **Инструменты и проверки.** Импортёры готовят игровые ресурсы, а диагностический Player проверяет действия через интерфейс и сохранение прогресса. [Инструменты](HVMRework/Tools/) · [Проверки в Player](HVMRework/Assets/BattleArena/DevTools/Verification/) · [Подготовка исходных материалов](BattleArenaRPG-184531/recovery-tools/)

## Ресурсы и Git

В Git хранятся игровые ресурсы Unity вместе с их `.meta`, настройки проекта, манифест и файл блокировки пакетов, локальные пакеты и проекты .NET. Для видео и PDF используется **Git LFS**. Если после клонирования вместо документа или записи отображается короткий текстовый указатель, выполните `git lfs install` и `git lfs pull`. [Правила хранения бинарных файлов](.gitattributes)

Для запуска игры достаточно ресурсов внутри `HVMRework/Assets/`. Для повторного извлечения арта или импорта из веб-версии отдельным инструментам нужны файлы локального архива в `BattleArenaRPG-184531/`, в частности `web-build/`, `port-assets/` и `additional-content/objects/`. В репозиторий входят таблицы, каталоги и исходная разметка интерфейса. Тяжёлые загрузки, промежуточные рендеры, кэш редактора и готовые сборки остаются на машине разработчика. [Состав архива](BattleArenaRPG-184531/README.md) · [Правила исключений](.gitignore)
