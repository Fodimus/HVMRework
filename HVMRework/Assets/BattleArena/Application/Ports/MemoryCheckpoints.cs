using System.Diagnostics;
using UnityEngine.Profiling;
using Debug = UnityEngine.Debug;

namespace BattleArena.Ports
{
    // Development builds: the managed heap and Unity's reserved memory at named points of the startup, to see which
    // step of the composition costs memory. Calls compile away in release builds.
    public static class MemoryCheckpoints
    {
        [Conditional("DEVELOPMENT_BUILD")]
        public static void Log(string point)
        {
            const long mb = 1024 * 1024;
            Debug.Log($"[Checkpoint] {point} monoHeap={Profiler.GetMonoHeapSizeLong() / mb} monoUsed={Profiler.GetMonoUsedSizeLong() / mb} " +
                      $"unityReserved={Profiler.GetTotalReservedMemoryLong() / mb}");
        }

        [UnityEngine.RuntimeInitializeOnLoadMethod(UnityEngine.RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void BeforeScene() => Log("before-scene");
    }
}
