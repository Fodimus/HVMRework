namespace GreenT.Modules.Analytics
{
    public class EditorUrlReader : IUrlReader
    {
        private string url;
        const string referrer = "https://unity_editor.com";

        public EditorUrlReader(string url)
        {
            this.url = url;
        }
        public string ReadURL() => url;
        public string ReadReferrer() => referrer;
    }
}