using System;

namespace GreenT.Modules.Steam
{
    /// <summary>
    /// Интерфейс обработчика исключений.
    /// Реализация должна быть предоставлена проектом.
    /// </summary>
    public interface IExceptionHandler
    {
        void Handle(Exception exception);
    }
}
