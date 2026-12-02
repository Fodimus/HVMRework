using System;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace BattleArena.Presentation.Core
{
    // Frame and real-time waits for interface animations, with the timing of the coroutines they replaced:
    // they always resume in a later frame (never the frame they were called in), after the scripts' Update.
    public static class Frames
    {
        public static UniTask Next(CancellationToken cancel) => UniTask.NextFrame(PlayerLoopTiming.LastUpdate, cancel);

        public static UniTask Realtime(float seconds, CancellationToken cancel) => seconds <= 0
            ? Next(cancel)
            : UniTask.Delay(TimeSpan.FromSeconds(seconds), DelayType.Realtime, PlayerLoopTiming.LastUpdate, cancel);
    }
}
