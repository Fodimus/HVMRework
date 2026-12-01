using System;
using TMPro;

using UnityEngine;
using Zenject;

namespace GreenT.Modules.Localization
{
    public class LocalizedTextMeshPro : MonoBehaviour
    {
        [SerializeField] protected TMP_Text text = null;
        [SerializeField] protected string key = null;
        public string Key => key;
        public TMP_Text Text => text;
        private object[] arguments = new object[0];

        bool subscribed;

        private ILocalizationService _localizationService;

        [Inject]
        public void InnerInit(ILocalizationService localizationService)
        {
            this._localizationService = localizationService;
        }

        protected virtual void Awake()
        {
            Debug.Assert(text != null, "TMP_Text is not assigned on " + gameObject.name, this);
        }

        void OnEnable()
        {
            if (!String.IsNullOrEmpty(key))
                Init(key, arguments);
        }

        public void Init(string key, params object[] arguments)
        {
            Unsubscribe();
            this.key = key;

            if (string.IsNullOrEmpty(key))
            {
                text.text = string.Empty;
                return;
            }
            SetArguments(arguments);
        }
        public void SetArguments(params object[] arguments)
        {
            this.arguments = arguments;

            Unsubscribe();

            _localizationService.LanguageChanged += OnLanguageChanged;
            subscribed = true;
            Refresh();
        }
        void OnLanguageChanged(string _) => Refresh();
        void Refresh()
        {
            string value = _localizationService.Text(key);
            text.text = arguments.Length > 0 ? string.Format(value, arguments) : value;
        }
        void Unsubscribe()
        {
            if (!subscribed) return;
            _localizationService.LanguageChanged -= OnLanguageChanged;
            subscribed = false;
        }
        private void OnDisable()
        {
            Unsubscribe();
        }
        void OnDestroy()
        {
            Unsubscribe();
        }

#if UNITY_EDITOR
        private void OnValidate()
        {
            if (text == null)
                text = GetComponentInChildren<TextMeshProUGUI>();
        }
#endif
    }
}
