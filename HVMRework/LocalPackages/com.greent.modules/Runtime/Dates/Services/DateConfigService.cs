namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Default implementation: thin wrapper over DateProvider.Get().
    /// Bind via: Container.Bind&lt;IDateConfigService&gt;().To&lt;DateConfigService&gt;().AsSingle();
    /// </summary>
    public class DateConfigService : IDateConfigService
    {
        private readonly DateProvider _dateProvider;

        public DateConfigService(DateProvider dateProvider)
        {
            _dateProvider = dateProvider;
        }

        public Date GetDate(int dateId)
        {
            return _dateProvider.Get(dateId);
        }
    }
}
