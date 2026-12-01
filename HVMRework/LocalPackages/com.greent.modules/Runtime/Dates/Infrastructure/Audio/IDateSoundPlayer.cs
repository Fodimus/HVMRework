using UnityEngine;

namespace GreenT.Modules.Dates.Infrastructure.Audio
{
    /// <summary>
    /// Интерфейс для воспроизведения звуков в модуле Dates
    /// Позволяет инжектить любую реализацию звукового контроллера из основного проекта
    /// </summary>
    public interface IDateSoundPlayer
    {
        /// <summary>
        /// Воспроизводит 2D аудиоклип из ScriptableObject
        /// </summary>
        /// <param name="sound">ScriptableObject со звуком</param>
        /// <param name="loop">Зациклить воспроизведение (по умолчанию false)</param>
        void PlayAudioClip2D(SoundSo sound, bool loop = false);

        /// <summary>
        /// Останавливает воспроизведение конкретного аудиоклипа
        /// </summary>
        /// <param name="clip">Аудиоклип для остановки</param>
        void StopPlayingClip(AudioClip clip);
    }
}
