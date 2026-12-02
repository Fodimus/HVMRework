using System;

namespace BattleArena
{
    // Arithmetic helpers for the engine-free domain. Each method reproduces UnityEngine.Mathf exactly
    // (same comparisons, same rounding, same clamping), so combat results and replay hashes stay identical
    // in the Unity Player, the guild service and the replay tools.
    public static class DomainMath
    {
        public static float Max(float a, float b) => a > b ? a : b;
        public static int Max(int a, int b) => a > b ? a : b;
        public static float Min(float a, float b) => a < b ? a : b;
        public static int Min(int a, int b) => a < b ? a : b;
        public static float Abs(float value) => Math.Abs(value);
        public static int Abs(int value) => Math.Abs(value);
        public static float Round(float value) => (float)Math.Round(value);
        public static int RoundToInt(float value) => (int)Math.Round(value);
        public static float Sqrt(float value) => (float)Math.Sqrt(value);
        public static float Sign(float value) => value >= 0f ? 1f : -1f;
        public static float Lerp(float a, float b, float t) => a + (b - a) * Clamp01(t);

        public static float Clamp01(float value)
        {
            if (value < 0f) return 0f;
            return value > 1f ? 1f : value;
        }

        public static float Clamp(float value, float min, float max)
        {
            if (value < min) value = min;
            else if (value > max) value = max;
            return value;
        }

        public static int Clamp(int value, int min, int max)
        {
            if (value < min) value = min;
            else if (value > max) value = max;
            return value;
        }
    }
}
