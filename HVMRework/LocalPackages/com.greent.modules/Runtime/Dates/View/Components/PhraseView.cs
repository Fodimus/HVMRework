using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Абстрактный базовый класс для управления отображением фраз диалога
    /// </summary>
    public abstract class PhraseView : MonoBehaviour
    {
        /// <summary>
        /// Применяет фразу для отображения (запускает анимацию печати текста)
        /// </summary>
        /// <param name="phrase">Фраза для отображения</param>
        public abstract void ApplyPhrase(DatePhrase phrase);

        /// <summary>
        /// Пропускает анимацию печати текста и отображает фразу полностью
        /// </summary>
        /// <param name="phrase">Фраза для пропуска анимации</param>
        public abstract void SkipPhraseTyping(Phrase phrase);
    }
}
