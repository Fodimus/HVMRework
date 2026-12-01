namespace GreenT.Modules.Configs
{
    /// <summary>
    /// Configuration folder/file categories recognized by ConfigTools.
    /// Names must match folder/file names inside ConfigTools batches (parsed via Enum.TryParse).
    /// </summary>
    public enum RequestType
    {
        Localization = 0,
        DateSteps = 4,
        RegionPrice = 5,

        // HVM (Hero Wars clone) core gameplay configuration categories
        NewPlayer = 100,
        Currencies = 101,
        Heroes = 102,
        Equipment = 103,
        Campaign = 104,
        Combat = 105,
        Shop = 106,
        Payments = 107,
        Dates = 108,
        Quests = 109,
        Events = 110,
        Arena = 111,
        Tower = 112,
        Guild = 113,
        Mail = 114,
        Audio = 115,
        Presentation = 116,
        Pets = 117
    }
}
