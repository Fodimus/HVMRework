using System;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace BattleArena.Presentation.Core
{
    // Frame and real-time waits for interface animations. They resume after the scripts' Update, where the
    // coroutines they replaced resumed, so the animations keep their frame timing.
    public static class Frames
    {
        public static UniTask Next(CancellationToken cancel) => UniTask.Yield(PlayerLoopTiming.LastUpdate, cancel);

        public static UniTask Realtime(float seconds, CancellationToken cancel) =>
            UniTask.Delay(TimeSpan.FromSeconds(Math.Max(0f, seconds)), DelayType.Realtime, PlayerLoopTiming.LastUpdate, cancel);
    }
}
