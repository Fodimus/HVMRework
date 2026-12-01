using System.Collections.Generic;

namespace GreenT.Modules.Analytics
{
    public static class AnalyticTools
    {
        public static Dictionary<string, object> InnerDict(Dictionary<string, object> dict, string _key) => (dict[_key] as Dictionary<string, object>);
    }
}