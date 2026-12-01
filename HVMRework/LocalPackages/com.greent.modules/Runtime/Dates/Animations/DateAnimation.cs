using DG.Tweening;
using UnityEngine;

namespace GreenT.Modules.Dates.Animations
{
    /// <summary>
    /// Базовый класс для DOTween анимаций в модуле Dates
    /// </summary>
    public abstract class DateAnimation : MonoBehaviour
    {
        [SerializeField] protected float delay = 0;

        protected Sequence sequence;

        /// <summary>
        /// Запускает анимацию, возвращает DOTween Sequence для chaining
        /// </summary>
        public virtual Sequence Play()
        {
            Stop();
            sequence = DOTween.Sequence().SetDelay(delay);
            return sequence;
        }

        /// <summary>
        /// Останавливает анимацию
        /// </summary>
        /// <param name="complete">Если true, анимация завершится мгновенно со всеми OnComplete callbacks</param>
        public virtual void Stop(bool complete = false)
        {
            if (sequence != null && sequence.IsActive())
            {
                sequence.Kill(complete);
                sequence = null;
            }
        }

        /// <summary>
        /// Сбрасывает анимацию к начальному состоянию
        /// </summary>
        public abstract void ResetToAnimStart();

        protected virtual void OnDisable()
        {
            Stop();
        }

        [ContextMenu("Test Play")]
        protected virtual void TestPlay()
        {
            ResetToAnimStart();
            Play();
        }

        [ContextMenu("Reset To Start")]
        protected virtual void TestReset()
        {
            ResetToAnimStart();
        }
    }
}
