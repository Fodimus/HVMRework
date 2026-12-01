using Newtonsoft.Json;
using System;
using System.Text;
using UnityEngine;

namespace GreenT.Modules.Net
{
    /// <summary>
    /// Утилиты для работы с JSON массивами
    /// </summary>
    public static class JsonHelper
    {
        [Serializable]
        private class Wrapper<T>
        {
            public T[] array = null;
        }

        public static T[] AsArray<T>(this string json)
        {
            StringBuilder newJson = WrapJson(json);
            try
            {
                Wrapper<T> wrapper = JsonConvert.DeserializeObject<Wrapper<T>>(newJson.ToString());
                return wrapper.array;
            }
            catch (Exception ex)
            {
                Debug.LogError(ex);
                throw ex;
            }
        }

        public static StringBuilder WrapJson(string json)
        {
            bool hasSquareBrackets = json[0].Equals('[');
            StringBuilder newJson = new StringBuilder("{ \"array\": ");
            if (!hasSquareBrackets) newJson.Append('[');
            newJson.Append(json);
            if (!hasSquareBrackets) newJson.Append(']');
            newJson.Append('}');
            return newJson;
        }
    }
}
