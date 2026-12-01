using System;
using System.Collections.Generic;
using System.Linq;

namespace GreenT.Modules.Dates.Extensions
{
    /// <summary>
    /// Расширения для IEnumerable
    /// </summary>
    public static class EnumerableExtensions
    {
        /// <summary>
        /// Перемешивает элементы коллекции в случайном порядке
        /// </summary>
        public static IEnumerable<T> Shuffle<T>(this IEnumerable<T> source)
        {
            return source.OrderBy(x => Guid.NewGuid());
        }
    }
}
