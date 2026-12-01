using System;
using System.Collections.Generic;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    [Serializable]
    public class DateStepCameraSettings
    {
        [field: SerializeField] public int StepID { get; private set; }
        [field: SerializeField] public List<VirtualCameraSettings> AnimationSequence { get; private set; } = new List<VirtualCameraSettings>();
    }
}