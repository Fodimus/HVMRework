using System;
using UnityEngine;

namespace GreenT.Modules.Analytics.Extensions
{
    public enum LogType
    {
        Log,
        Warning,
        Error,
        Analytic
    }

    public static class LogExtensions
    {
        public static void SendLog(this object obj, string message, LogType type = LogType.Log)
        {
            switch (type)
            {
                case LogType.Error:
                    Debug.LogError($"[Analytics] {message}");
                    break;
                case LogType.Warning:
                    Debug.LogWarning($"[Analytics] {message}");
                    break;
                case LogType.Analytic:
                    Debug.Log($"[Analytics] {message}");
                    break;
                default:
                    Debug.Log($"[Analytics] {message}");
                    break;
            }
        }

        public static Exception LogException(this Exception ex)
        {
            Debug.LogException(ex);
            return ex;
        }

        public static Exception SendException(this Exception ex, string message = null)
        {
            if (!string.IsNullOrEmpty(message))
                Debug.LogError($"[Analytics] {message}");
            Debug.LogException(ex);
            return ex;
        }
    }
}
