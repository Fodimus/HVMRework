using System;
using System.Collections.Generic;
using BattleArena.Presentation.Core;
using NUnit.Framework;

namespace BattleArena.Tests.Presentation
{
    public sealed class QuantitySelectorTests
    {
        [Test]
        public void StartsAtOneAndStaysWithinOneToMaximum()
        {
            var selector = new QuantitySelector(5);
            Assert.AreEqual(1, selector.Quantity);
            Assert.IsFalse(selector.CanDecrease);
            selector.Decrease();
            Assert.AreEqual(1, selector.Quantity);
            selector.Select(9);
            Assert.AreEqual(5, selector.Quantity);
            Assert.IsFalse(selector.CanIncrease);
            selector.Increase();
            Assert.AreEqual(5, selector.Quantity);
        }

        [Test]
        public void NothingAvailableMeansZeroAndNoInput()
        {
            var selector = new QuantitySelector(0);
            Assert.AreEqual(0, selector.Quantity);
            Assert.IsFalse(selector.CanType);
            Assert.IsFalse(selector.CanSlide);
            Assert.AreEqual(0f, selector.SliderValue);
        }

        [Test]
        public void TypedTextAndSliderMapLikeTheBagWindow()
        {
            var selector = new QuantitySelector(11);
            selector.Type("7");
            Assert.AreEqual(7, selector.Quantity);
            selector.Type("seven");
            Assert.AreEqual(7, selector.Quantity, "Text that is not a number keeps the quantity.");
            Assert.AreEqual(0.6f, selector.SliderValue, 1e-6);
            selector.Slide(0.25f);
            Assert.AreEqual(1 + (long)Math.Round(0.25m * 10), selector.Quantity);
            selector.Slide(0.05f);
            Assert.AreEqual(1, selector.Quantity, "0.5 rounds to even, as decimal Math.Round does.");
        }

        [Test]
        public void ReportsEverySelection()
        {
            var selector = new QuantitySelector(3);
            var seen = new List<long>();
            selector.Changed += seen.Add;
            selector.Increase();
            selector.Increase();
            selector.Decrease();
            CollectionAssert.AreEqual(new long[] { 2, 3, 2 }, seen);
        }
    }

    public sealed class WindowOriginsTests
    {
        [Test]
        public void ReturningRestoresTheOriginOnce()
        {
            var origins = new WindowOrigins<string>();
            int restored = 0;
            origins.Remember("bag", () => restored++);
            Assert.IsTrue(origins.TryReturn("bag"));
            Assert.IsFalse(origins.TryReturn("bag"));
            Assert.AreEqual(1, restored);
        }

        [Test]
        public void RememberingAgainReplacesAndForgetDrops()
        {
            var origins = new WindowOrigins<int>();
            string restored = null;
            origins.Remember(1, () => restored = "city");
            origins.Remember(1, () => restored = "arena");
            origins.TryReturn(1);
            Assert.AreEqual("arena", restored);
            origins.Remember(2, () => restored = "map");
            origins.Forget(2);
            Assert.IsFalse(origins.TryReturn(2));
        }
    }

    public sealed class WindowTransitionTests
    {
        [Test]
        public void RevealFollowsTheEaseOutCubicCurveOverThePreviousDuration()
        {
            Assert.AreEqual(0.32f, WindowTransitions.RevealSeconds);
            foreach (var share in new[] { 0f, .1f, .25f, .5f, .75f, .9f, 1f })
            {
                float previous = 1 - (1 - share) * (1 - share) * (1 - share);
                Assert.AreEqual(previous, WindowTransitions.RevealProgress(share), 1e-5, "share " + share);
            }
        }
    }
}
