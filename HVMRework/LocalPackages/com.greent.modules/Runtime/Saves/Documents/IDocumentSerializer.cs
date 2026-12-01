namespace GreenT.Modules.Saves.Documents
{
    // Converts one saved document to and from text. Deserialize returns null when the text is not a readable document.
    public interface IDocumentSerializer<T> where T : class
    {
        string Serialize(T document);
        T Deserialize(string text);
    }
}
