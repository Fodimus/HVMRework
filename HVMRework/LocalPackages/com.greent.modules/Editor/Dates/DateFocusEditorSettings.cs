using GreenT.Modules.Dates.Focus;
using UnityEngine;

namespace GreenT.Modules.Dates.Editor
{
    [CreateAssetMenu(menuName = "GreenT/Dates/Editor Focus Settings")]
    public class DateFocusEditorSettings : ScriptableObject
    {
        [field: SerializeField] public DatesCameraRepository Repository { get; private set; }
        [field: SerializeField] public Object EditorScene { get; private set; }
        [field: SerializeField] public TextAsset DatesConfig { get; private set; }
    }
}