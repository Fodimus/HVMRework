using System;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    [Serializable]
    public class FocusSettings
    {
        [field: SerializeField] public float FocusDelay { get; private set; } = 0;
        [field: SerializeField] public float FocusPower { get; private set; } = 1;
        [field: SerializeField] public float FocusAnimationDuration { get; private set; } = 0;
    }
}