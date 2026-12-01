using System.Collections.Generic;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Абстрактный базовый класс для управления отображением персонажей в диалоге
    /// </summary>
    public abstract class SpeakersView : MonoBehaviour
    {
        /// <summary>
        /// Проверяет, инициализированы ли персонажи для данного набора
        /// </summary>
        /// <param name="charactersVisible">Массив видимых персонажей [n, 2] где [i,0] - ID, [i,1] - позиция</param>
        /// <returns>True если персонажи уже инициализированы</returns>
        public abstract bool HasSpeakers(int[,] charactersVisible);

        /// <summary>
        /// Инициализирует персонажей для отображения
        /// </summary>
        /// <param name="charactersVisible">Массив видимых персонажей [n, 2]</param>
        public abstract void InitSpeakers(int[,] charactersVisible);

        /// <summary>
        /// Применяет состояние персонажа (активация, анимация, fade/unfade)
        /// </summary>
        /// <param name="characterID">ID активного персонажа</param>
        /// <param name="isFirstTime">Первое ли это применение в диалоге</param>
        public abstract void ApplySpeaker(int characterID, bool isFirstTime);

        /// <summary>
        /// Устанавливает виды персонажей (истории, спрайты, анимации)
        /// </summary>
        /// <param name="stories">Коллекция историй персонажей для отображения</param>
        public abstract void SetSpeakersViews(IEnumerable<DateCharacterStories> stories);
    }
}
