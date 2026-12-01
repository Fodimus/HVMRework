using System;
using System.Text;


namespace GreenT.Modules.Configs
{
    public static class LoggingExtension
    {
        public static Exception LogException(this Exception exception)
        {
            UnityEngine.Debug.LogException(exception);
            return exception;
        }
        public static void SendLog(string logMsg, LogType type = LogType.Game)
        {
            if ((type | LogType.Error) == type)                
                UnityEngine.Debug.LogError(logMsg);
            else if ((type | LogType.Warning) == type)
                UnityEngine.Debug.LogWarning(logMsg);
            else 
                UnityEngine.Debug.Log(logMsg);
        }
        public static void SendLog(this Object sender, string logMsg, LogType type = LogType.Game)
        {
            var msg = new StringBuilder($"{type.ToString()} {sender.GetType().Name}: {logMsg}");
            SendLog(msg.ToString(), type);
        }
        public static Exception SendException(this Exception innerException, string errMsg)
        {
            var exception = new Exception(errMsg);
            return exception.LogException();
        }
    }
}
