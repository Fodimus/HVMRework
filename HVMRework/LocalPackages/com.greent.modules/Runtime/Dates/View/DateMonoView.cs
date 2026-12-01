using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Простой базовый класс для MonoBehaviour с источником данных
    /// </summary>
    public abstract class DateMonoView<T> : MonoBehaviour where T : class
    {
        public T Source { get; protected set; }

        public void Set(T source)
        {
            Source = source;
        }
    }
}
