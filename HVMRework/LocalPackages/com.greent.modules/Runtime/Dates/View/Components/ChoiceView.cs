using System;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Абстрактный базовый класс для отображения вариантов ответа в диалоге.
    /// Проект должен реализовать конкретный UI (кнопки, тексты, анимации).
    /// </summary>
    public abstract class ChoiceView : MonoBehaviour
    {
        /// <summary>
        /// Вызывается при выборе варианта. Параметр — индекс выбранного варианта (0, 1, ...).
        /// </summary>
        public abstract event Action<int> OnChoiceSelected;

        /// <summary>
        /// Показывает варианты ответа. choiceKeys — массив ключей локализации для каждого варианта.
        /// Реализация должна получить локализованный текст по ключам и отобразить кнопки.
        /// </summary>
        public abstract void ShowChoices(string[] choiceKeys);

        /// <summary>
        /// Скрывает UI вариантов ответа. Вызывается после выбора.
        /// </summary>
        public abstract void HideChoices();
    }
}
