namespace GreenT.Modules.Net
{
    // A completed HTTP exchange: the status and body of any answer, including the server's refusals (4xx, 5xx).
    public sealed class HttpResponse
    {
        public HttpResponse(long statusCode, string text)
        {
            StatusCode = statusCode;
            Text = text ?? "";
        }

        public long StatusCode { get; }
        public string Text { get; }
        public bool IsSuccess => StatusCode >= 200 && StatusCode < 300;
    }
}
