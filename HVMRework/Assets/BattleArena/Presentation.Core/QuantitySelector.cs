using System;

namespace BattleArena.Presentation.Core
{
    // The quantity picker shared by selling, crafting and exchanging stacks: minus and plus buttons, a slider and a
    // typed number, all kept on 1..Maximum (0 when nothing is available). Views render the state and forward input.
    public sealed class QuantitySelector
    {
        public QuantitySelector(long maximum)
        {
            Maximum = maximum;
            Select(1);
        }

        public event Action<long> Changed;

        public long Maximum { get; }
        public long Quantity { get; private set; }
        public bool CanDecrease => Quantity > 1;
        public bool CanIncrease => Quantity < Maximum;
        public bool CanType => Maximum > 0;
        public bool CanSlide => Maximum > 1;
        public string Text => Quantity.ToString();

        // Slider position for the current quantity: 0 at one, 1 at the maximum.
        public float SliderValue => Maximum > 1 ? (float)((decimal)(Quantity - 1) / (Maximum - 1)) : 0;

        public void Decrease()
        {
            if (Quantity > 1) Select(Quantity - 1);
        }

        public void Increase()
        {
            if (Quantity < Maximum) Select(Quantity + 1);
        }

        // A typed value; text that is not a number keeps the current quantity.
        public void Type(string text) => Select(long.TryParse(text, out var entered) ? entered : Quantity);

        public void Slide(float value) => Select(1 + (long)Math.Round((decimal)value * (Maximum - 1)));

        public void Select(long value)
        {
            Quantity = Math.Min(Maximum, Math.Max(1L, value));
            Changed?.Invoke(Quantity);
        }
    }
}
