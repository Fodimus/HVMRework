using Newtonsoft.Json;

namespace GreenT.Modules.Net
{
    [System.Serializable]
    public class Response<T> : Response
    {
        [JsonProperty] T data;

        [JsonConstructor]
        public Response(T data, int status, string error)
            : base(status, error)
        {
            this.data = data;
        }
        public Response(T data, Response response)
            : this(data, response.Status, response.Error) { }

        public T Data => data;
        public override string ToString()
        {
            return base.ToString() + (Data != null ? ('\n' + Data.ToString()) : string.Empty);
        }
    }
    [System.Serializable]
    public class Response
    {
        [JsonProperty] int status;
        [JsonProperty] string error;
        public int Status => status;
        public string Error => error;
        public Response(int status, string error = "")
        {
            this.status = status;
            this.error = error;
        }

        public override string ToString()
        {
            string message = "Response status: " + status;
            if (error != string.Empty)
                message += " error: " + error;
            return message;
        }
    }
}