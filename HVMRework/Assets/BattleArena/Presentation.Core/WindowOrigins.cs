using System;
using System.Collections.Generic;

namespace BattleArena.Presentation.Core
{
    // "Close returns to where the window was opened from": each destination remembers how to restore the screen
    // it was opened from. Remembering again replaces the origin; returning forgets it.
    public sealed class WindowOrigins<TScreen>
    {
        private readonly Dictionary<TScreen, Action> origins = new Dictionary<TScreen, Action>();

        public void Remember(TScreen destination, Action restore) =>
            origins[destination] = restore ?? throw new ArgumentNullException(nameof(restore));

        public bool TryReturn(TScreen current)
        {
            if (!origins.TryGetValue(current, out var restore)) return false;
            origins.Remove(current);
            restore();
            return true;
        }

        public bool Has(TScreen destination) => origins.ContainsKey(destination);

        // Drops the origin without restoring it (the window was left another way).
        public void Forget(TScreen destination) => origins.Remove(destination);
    }
}
