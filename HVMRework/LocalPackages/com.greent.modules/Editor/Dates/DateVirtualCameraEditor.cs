using GreenT.Modules.Configs;
using GreenT.Modules.Dates.Editor;
using GreenT.Modules.Dates.Focus;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace GreenT.Modules.Dates.Editor
{
    public class DateVirtualCameraEditor : EditorWindow
    {
        private int _dateId;
        private int _stepId;

        private DateFocusEditorSettings _settings;

        private DatePhraseMapper[] _mappers;

        private DateFlowController _dateFlowController;
        private DateVirtualCameraController _dateVirtualCameraController;
        private EditorDatePhraseFactory _editorDatePhraseFactory;
        private DateStoryProvider _dateStoryProvider;

        private bool _initialized = false;

        private void OnEnable()
        {
            if (!_initialized)
            {
                Initialize();
            }
        }

        private void Initialize()
        {
            string cacheSettingsPath = EditorPrefs.GetString("DateFocusEditorSettings");
            if (!string.IsNullOrEmpty(cacheSettingsPath))
                _settings = AssetDatabase.LoadAssetAtPath<DateFocusEditorSettings>(cacheSettingsPath);

            LoadEditorScene();
            SelectRepository();
            ParseMappers();

            _editorDatePhraseFactory = new EditorDatePhraseFactory();
            _dateStoryProvider = new DateStoryProvider();

            _dateFlowController = Object.FindAnyObjectByType<DateFlowController>();
            _dateVirtualCameraController = Object.FindAnyObjectByType<DateVirtualCameraController>();

            if (_dateFlowController != null && _dateStoryProvider != null)
                _dateFlowController.Init(_dateStoryProvider);

            _initialized = true;
        }

        private void OnGUI()
        {
            if (!_initialized)
            {
                Initialize();
            }

            LoadSettings();

            _dateId = EditorGUILayout.IntField("Date ID", _dateId);
            _stepId = EditorGUILayout.IntField("Step ID", _stepId);

            if (GUILayout.Button("Preview step"))
            {
                PreviewStep();
            }

            if (GUILayout.Button("Reset Preview"))
            {
                if (_dateVirtualCameraController != null)
                    _dateVirtualCameraController.ResetToAnimStart();
            }
        }

        private void LoadSettings()
        {
            bool settingsIsNull = _settings == null;
            _settings = (DateFocusEditorSettings)EditorGUILayout.ObjectField("Settings:", _settings,
                typeof(DateFocusEditorSettings), false);
            EditorUtility.SetDirty(this);
            if (_settings != null && settingsIsNull)
            {
                EditorPrefs.SetString("DateFocusEditorSettings", AssetDatabase.GetAssetPath(_settings));
            }
        }

        private void LoadEditorScene()
        {
            if (Application.isPlaying)
                return;
            if (_settings == null)
                return;
            if (SceneManager.GetActiveScene().name == _settings.EditorScene.name)
                return;
            EditorSceneManager.OpenScene(AssetDatabase.GetAssetPath(_settings.EditorScene));
        }

        private void SelectRepository()
        {
            if (_settings != null && _settings.Repository != null)
                Selection.activeObject = _settings.Repository;
        }

        private void PreviewStep()
        {
            if (_mappers == null || _mappers.Length == 0)
            {
                Debug.LogWarning("Mappers not loaded!");
                return;
            }

            var mapper = _mappers.FirstOrDefault(x => x.step == _stepId);
            if (mapper == null)
            {
                Debug.LogWarning($"Mapper for step {_stepId} not found!");
                return;
            }

            var phrase = _editorDatePhraseFactory.Create(mapper);

            var backgrounds = AssetDatabaseUtility.GetAssets<DateBackgroundData>();
            var background = backgrounds.FirstOrDefault(x => x.ID == phrase.BackgroundID);
            if (background != null)
                phrase.SetBackgroundData(background);

            var stories = AssetDatabaseUtility.GetAssets<DateCharacterStories>()
                .Where(x => x.DateID == phrase.DateID);
            _dateStoryProvider.AddRange(stories);

            EditorAnimationPreviewPlayer.StartPreview();

            if (_dateVirtualCameraController != null)
            {
                _dateVirtualCameraController.Init();
                _dateVirtualCameraController.SetDate(_dateId);
            }

            if (_dateFlowController != null)
            {
                _dateFlowController.ApplyPhrase(phrase);
                _dateFlowController.SetSpeakersViews(phrase);
            }
        }

        private void ParseMappers()
        {
            if (_settings == null || _settings.DatesConfig == null)
            {
                Debug.LogWarning("Settings or DatesConfig is null!");
                return;
            }

            _mappers = Newtonsoft.Json.JsonConvert
                .DeserializeObject<DatePhraseMapper[]>(_settings.DatesConfig.text);
        }

        [MenuItem("Editors/Date Virtual Camera Editor")]
        public static void ShowWindow()
        {
            var window = GetWindow<DateVirtualCameraEditor>();
            window.titleContent = new GUIContent("Date Virtual Camera Editor");
            window.Show();
        }

        [MenuItem("Editors/Close Date Virtual Camera Editor")]
        public static void CloseWindow()
        {
            var window = GetWindow<DateVirtualCameraEditor>();
            window.Close();
        }
    }
}
