using System.Collections.Generic;
using Newtonsoft.Json;

namespace GreenT.Modules.Analytics
{
    public abstract class AnalyticsEvent
    {

        public readonly string EventName;
        protected readonly string paramsKey;

        public IReadOnlyDictionary<string, object> Values => values;
        protected Dictionary<string, object> values = new Dictionary<string, object>();

        public AnalyticsEvent(string key, string event_type, string paramsKey)
        {
            EventName = key;
            this.paramsKey = paramsKey;
            if (!string.IsNullOrEmpty(key))
                AddEventCore(key, event_type);
        }

        /// <summary>
        /// Добавляет поле в тело ивента
        /// Используется для заполнения ивента основными полями.
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public virtual void AddEventCore(string key, object value)
        {
            values.Add(key, value);
        }

        /// <summary>
        /// Добавляет значение, как доп. параметр к ивенту.
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public virtual void AddEventParams(string key, object value)
        {
            if (!values.TryGetValue(paramsKey, out object parameters))
            {
                parameters = new Dictionary<string, object>() { { key, value } };
                values[paramsKey] = parameters;
            }
            else
            {
                var parametersDictionary = parameters as Dictionary<string, object>;
                parametersDictionary[key] = value;
            }
        }

        public virtual string ToJSON()
        {
            return JsonConvert.SerializeObject(values);
        }
    }
}