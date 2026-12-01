using System;
using System.Text;
using UnityEngine;

namespace GreenT.Modules.Net
{
    /// <summary>
    /// Расширения для логирования в Net модуле
    /// </summary>
    public static class NetLogExtensions
    {
        public static Exception LogException(this Exception exception)
        {
            Debug.LogException(exception);
            return exception;
        }

        public static void SendLog(string logMsg, LogType type = LogType.Game)
        {
            if ((type | LogType.Error) == type)
                Debug.LogError(logMsg);
            else if ((type | LogType.Warning) == type)
                Debug.LogWarning(logMsg);
            else
                Debug.Log(logMsg);
        }

        public static void SendLog(this object sender, string logMsg, LogType type = LogType.Game)
        {
            var msg = new StringBuilder($"{type} {sender.GetType().Name}: {logMsg}");
            SendLog(msg.ToString(), type);
        }

        public static Exception SendException(this Exception innerException, string errMsg)
        {
            var exception = new Exception(errMsg, innerException);
            return exception.LogException();
        }
    }
}
