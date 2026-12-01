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
