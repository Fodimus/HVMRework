# GreenT Shared Modules (HVMRework)

Assembled from:
- `HeroTime/LocalPackages/com.greent.modules` (hardened, UniTask-migrated `Addressables`, `Analytics`, `ConfigTools`, `Localization`, `Net`, `Saves`).
- `modules-unity-main` (`Currency`, `Dates`, `Steam`), ported off UniRx to UniTask 2.5.11 + typed C# events.

## Key adaptations
1. **No UniRx anywhere**: all reactive properties, subjects, and observables replaced with typed C# events (`event Action<T>`), explicit `IDisposable` subscriptions, and `UniTask` with `CancellationToken`.
2. **Modular assembly boundaries**:
   - `GreenT.Modules` (`Addressables`, `Analytics`, `ConfigTools`, `Currency`, `Localization`, `Net`, `Saves`) — cross-platform (Desktop, Mobile, WebGL).
   - `GreenT.Modules.Dates` (`Dates`) — visual-novel/dating dialogue runtime; Editor tooling moved under `GreenT.Modules.Editor`. `BaseDialogueFlowController` supports Unity Input System (`ENABLE_INPUT_SYSTEM`) as well as legacy input. `PathEditor` guards `DG.DOTweenEditor` behind `DOTWEEN_EDITOR_PREVIEW`.
   - `GreenT.Modules.Steam` (`Steam`) — Steam SDK bridge, achievements, monetization, regional pricing; Steamworks.NET API calls guarded by `HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)` so non-Steam targets compile cleanly with `DummySteamBridge`. Fixed `SteamNativeMethods` IL2CPP static `MonoPInvokeCallback` and `SteamSDKService.Dispose()` shutdown guard.
3. **Clean `RequestType` enum**: HeroTime-specific enum members removed and replaced with HVM gameplay categories (`NewPlayer`, `Currencies`, `Heroes`, `Equipment`, `Campaign`, `Combat`, `Shop`, `Payments`, `Dates`, `Quests`, `Events`, `Arena`, `Tower`, `Guild`, `Mail`, `Audio`), keeping `Localization`, `DateSteps`, and `RegionPrice`.
4. **Currency**: `MergeCurrencyAdapter` (MergeCore-only) omitted; `CurrencyContainer`, `SimpleCurrencyService`, `RestorableCurrencyConfig`, and `RestorableCurrencyContainer` ported to typed events + owned UniTask regen loop.

## HVMRework refactoring (2026-12-02)
5. **Runtime no longer calls editor code**: `DateCharacterStories.OnValidate` called `AddressableEditorUtility` from the runtime `GreenT.Modules.Dates` assembly, which cannot reference `GreenT.Modules.Editor` (CS0103), and passed an object where the utility takes an asset path. The runtime now calls `AddressablesEditorBridge.Add` (`Runtime/Addressables`, editor-only), and `AddressableEditorUtility` installs the handler with `[InitializeOnLoadMethod]`, resolving the asset path itself.
6. **Unity `.meta` files are committed** for every package asset so GUIDs stay stable across clones.
7. **Time is a core module**: `IClock` and `SystemClock` moved from `GreenT.Modules.Analytics.Infrastructure` to `GreenT.Modules.Time` so Saves, Currency and hosts share one clock; `ManualClock` added for tests and replays. Analytics now imports `GreenT.Modules.Time`.
8. **Saves: typed single-document store** (`Saves/Documents`): `IDocumentStore<T>`, `IDocumentSession<T>`, `IDocumentSerializer<T>` and `AtomicFileDocumentStore<T>` — a cross-process `.lock`, reads with fallback to the `.bak` copy and an optional validity check, atomic commits (`.writing` flushed to disk, then `File.Replace` keeping the previous file as `.bak`), retries of Windows sharing violations, configurable folder, file name and unreadable-file message. The serializer is the host's, so existing file formats keep working.
9. **Localization: `ILocalizationService`** is bound by `LocalizationInstaller` (`BindInterfacesAndSelfTo`), and `LocalizedTextMeshPro` depends on it. `LocalizationProvider.IsLoaded` and `TryGetText(key, out text)` report a missing key or unloaded configuration instead of returning an empty string.
10. **Tests**: `Tests/Editor` (`GreenT.Modules.Tests`) cover the document store, `ManualClock`, localization and currency.
11. **Net: any method, refusals as data**: `HttpRequestExecutor.Send(method, url, json, headers, timeoutSeconds, token)` returns an `HttpResponse` (status and body) for every answer the server gives, including 4xx/5xx, and throws `UnityWebRequestException` only for transport failures. The game's service clients need PUT and bearer headers and read the service's JSON refusal (`{code, message}`), which the GET/POST helpers did not allow.
12. **Addressables: key loader** (`Addressables/Assets/AddressableKeyLoader`): `Exists` through the loaded resource locators (synchronous `Locate`), `Load` with `WaitForCompletion`, `LoadAsync`, `Release`; a missing address returns null. Used by hosts that load assets by their former `Resources` keys.
13. **ConfigTools: `RequestType.Presentation` (116) and `RequestType.Pets` (117)** for the presentation and pet tables of the HVM manifest.
14. **Currency: balances are `long`**: `ICurrencyService`, `CurrencyContainer`, `SimpleCurrencyService` and the restorable memento use 64-bit amounts. HVM keeps gold and gems as `long` in the profile; a 32-bit wallet would overflow on late-game balances. Arguments widen implicitly, so `int` callers keep compiling.
