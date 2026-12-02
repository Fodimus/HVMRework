using System;
using System.Collections.Generic;
using NUnit.Framework;
using UnityEngine;

namespace BattleArena.Tests.Domain
{
    // DomainMath replaces UnityEngine.Mathf in the engine-free domain; any difference would change combat results.
    public sealed class DomainMathTests
    {
        static IEnumerable<float> Samples()
        {
            var random = new System.Random(20261202);
            foreach (var value in new[] { 0f, -0f, 0.5f, -0.5f, 1.5f, 2.5f, -2.5f, 1f, -1f, 0.49999997f, 1e-7f, 123456.5f, float.MaxValue, float.MinValue, float.Epsilon, float.PositiveInfinity, float.NegativeInfinity })
                yield return value;
            for (int i = 0; i < 2000; i++)
                yield return (float)((random.NextDouble() - 0.5) * Math.Pow(10, random.Next(-3, 7)));
        }

        [Test]
        public void UnaryFunctionsMatchMathf()
        {
            foreach (var x in Samples())
            {
                Assert.AreEqual(Mathf.Round(x), DomainMath.Round(x), "Round " + x);
                if (Math.Abs(x) < 2e9f) Assert.AreEqual(Mathf.RoundToInt(x), DomainMath.RoundToInt(x), "RoundToInt " + x);
                Assert.AreEqual(Mathf.Abs(x), DomainMath.Abs(x), "Abs " + x);
                Assert.AreEqual(Mathf.Sign(x), DomainMath.Sign(x), "Sign " + x);
                Assert.AreEqual(Mathf.Clamp01(x), DomainMath.Clamp01(x), "Clamp01 " + x);
                if (x >= 0) Assert.AreEqual(Mathf.Sqrt(x), DomainMath.Sqrt(x), "Sqrt " + x);
            }
        }

        [Test]
        public void BinaryAndTernaryFunctionsMatchMathf()
        {
            var values = new List<float>(Samples());
            for (int i = 0; i + 2 < values.Count; i += 3)
            {
                float a = values[i], b = values[i + 1], t = values[i + 2];
                Assert.AreEqual(Mathf.Max(a, b), DomainMath.Max(a, b), $"Max {a} {b}");
                Assert.AreEqual(Mathf.Min(a, b), DomainMath.Min(a, b), $"Min {a} {b}");
                Assert.AreEqual(Mathf.Lerp(a, b, t), DomainMath.Lerp(a, b, t), $"Lerp {a} {b} {t}");
                float lo = Mathf.Min(a, b), hi = Mathf.Max(a, b);
                Assert.AreEqual(Mathf.Clamp(t, lo, hi), DomainMath.Clamp(t, lo, hi), $"Clamp {t} {lo} {hi}");
                int ia = (int)Mathf.Clamp(a, -1e6f, 1e6f), ib = (int)Mathf.Clamp(b, -1e6f, 1e6f), it = (int)Mathf.Clamp(t, -1e6f, 1e6f);
                Assert.AreEqual(Mathf.Max(ia, ib), DomainMath.Max(ia, ib));
                Assert.AreEqual(Mathf.Min(ia, ib), DomainMath.Min(ia, ib));
                Assert.AreEqual(Mathf.Abs(ia), DomainMath.Abs(ia));
                Assert.AreEqual(Mathf.Clamp(it, Math.Min(ia, ib), Math.Max(ia, ib)), DomainMath.Clamp(it, Math.Min(ia, ib), Math.Max(ia, ib)));
            }
        }
    }
}
