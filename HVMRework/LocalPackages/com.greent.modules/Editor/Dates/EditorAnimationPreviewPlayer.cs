#if UNITY_EDITOR
namespace GreenT.Modules.Dates.Editor
{
    /// <summary>
    /// Заглушка для Editor Animation Preview Player
    /// TODO: Реализовать функциональность preview анимаций в редакторе
    /// </summary>
    public static class EditorAnimationPreviewPlayer
    {
        private static bool _isPreviewActive = false;

        /// <summary>
        /// Запустить preview режим
        /// </summary>
        public static void StartPreview()
        {
            _isPreviewActive = true;
            // TODO: Реализовать логику запуска preview
        }

        /// <summary>
        /// Остановить preview режим
        /// </summary>
        public static void StopPreview()
        {
            _isPreviewActive = false;
            // TODO: Реализовать логику остановки preview
        }

        /// <summary>
        /// Проверить активен ли preview режим
        /// </summary>
        public static bool IsPreviewActive()
        {
            return _isPreviewActive;
        }
    }
}
#endif
