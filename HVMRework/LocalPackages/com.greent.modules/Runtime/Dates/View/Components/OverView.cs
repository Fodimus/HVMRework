using DG.Tweening;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Абстрактный базовый класс для управления overlay отображением (затемнение, эффекты, портреты)
    /// </summary>
    public abstract class OverView : MonoBehaviour
    {
        /// <summary>
        /// Начинает отображение overlay (fade-in, анимация появления)
        /// </summary>
        public abstract void StartView();

        /// <summary>
        /// Применяет вид для конкретного персонажа
        /// </summary>
        /// <param name="characterID">ID персонажа</param>
        /// <param name="isFirstTime">Первое ли это применение</param>
        public abstract void ApplyView(int characterID, bool isFirstTime);

        /// <summary>
        /// Завершает отображение overlay (fade-out, анимация скрытия)
        /// </summary>
        /// <returns>Tween анимации для отслеживания завершения (onComplete callback)</returns>
        public abstract Tween EndView();

        public abstract bool HasFade();
    }
}
