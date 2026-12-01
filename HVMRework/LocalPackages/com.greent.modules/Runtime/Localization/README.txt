LOCALIZATION MODULE — imported HeroTime integration

Install LocalizationInstaller with an explicit language code (for example ru).
Build the Localization/files envelope with ConfigBuilder.CombineLocalization.
Parse with ConfigParser and LocalizationStructureInitializer; load the validated
language dictionaries into LocalizationProvider before reading LocalizationService.

Provider replaces the whole set atomically after validation. No default dictionary,
ScriptableObject fallback, PlayerPrefs or internal Saver registration exists.
The application owns persistence of its selected language; call SetLanguage with a
supported code after the application commits that choice. Unsupported languages fail.
Missing text keys return empty text. Validate required keys during content authoring.

ObservableText returns a cold IObservable; dispose its subscription with the view.
The provider is IDisposable and its lifetime is registered by the Zenject installer.
LocalizedTextMeshPro supports this observable for authored TMP objects.

HeroTime authoring instructions: Documentation/CONFIG_PIPELINE.md.
