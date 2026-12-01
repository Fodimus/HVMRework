using System;
using System.Collections.Generic;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    [Serializable]
    public class DateStepsCameraSettings
    {
        [field: SerializeField] public int DateID { get; private set; }
        [field: SerializeField] public List<DateStepCameraSettings> DateSteps { get; private set; } = new List<DateStepCameraSettings>();

        public DateStepsCameraSettings(int dateId)
        {
            DateID = dateId;
        }
    }
}