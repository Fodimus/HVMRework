using System.Collections.Generic;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    [CreateAssetMenu(fileName = "DateListConfig", menuName = "GreenT/Dates/Date List Config")]
    public class DateListConfig : ScriptableObject
    {
        [field: SerializeField] public List<DateListGirlData> Girls { get; private set; }
    }

    [System.Serializable]
    public class DateListGirlData
    {
        [field: SerializeField] public int GirlId { get; private set; }
        [field: SerializeField] public List<DateListDateData> Dates { get; private set; }
    }

    [System.Serializable]
    public class DateListDateData
    {
        [field: SerializeField] public Sprite Background { get; private set; }
        [field: SerializeField] public int UnlockPrice { get; private set; }
        [field: SerializeField] public int DateId { get; private set; }
    }
}
