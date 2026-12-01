using System;
using UnityEngine.Networking;

namespace GreenT.Modules.Net
{
    /// <summary>
    /// Исключение для ошибок UnityWebRequest
    /// </summary>
    public class UnityWebRequestException : Exception
    {
        public long ResponseCode { get; }
        public string Error { get; }

        public UnityWebRequestException(UnityWebRequest request)
            : base(BuildMessage(request))
        {
            ResponseCode = request.responseCode;
            Error = request.error;
        }

        private static string BuildMessage(UnityWebRequest request)
        {
            return $"UnityWebRequest error: {request.error}\n" +
                   $"URL: {request.url}\n" +
                   $"Response Code: {request.responseCode}\n" +
                   $"Method: {request.method}\n" +
                   (request.isNetworkError ? "Network Error\n" : "") +
                   (request.isHttpError ? "HTTP Error\n" : "");
        }
    }
}
