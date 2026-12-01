using UnityEngine;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// ScriptableObject для хранения аудиоклипа
    /// Упрощенная версия для модуля Dates без зависимостей от проекта
    /// </summary>
    [CreateAssetMenu(fileName = "DateSound", menuName = "GreenT/Dates/Sound")]
    public class SoundSo : ScriptableObject
    {
        [SerializeField] private AudioClip sound;

        /// <summary>
        /// Аудиоклип для воспроизведения
        /// </summary>
        public AudioClip Sound => sound;
    }
}
