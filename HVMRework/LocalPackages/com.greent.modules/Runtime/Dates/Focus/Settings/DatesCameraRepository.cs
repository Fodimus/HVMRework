using System.Collections.Generic;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    [CreateAssetMenu(menuName = "GreenT/Dates/Focus Repository")]
    public class DatesCameraRepository : ScriptableObject
    {
        [field: SerializeField] public List<DateStepsCameraSettings> Dates { get; private set; } = new List<DateStepsCameraSettings>();
    }
}