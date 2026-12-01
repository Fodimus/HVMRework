using GreenT.Modules.Dates.Extensions;

namespace GreenT.Modules.Dates
{
    public class DateCompletedLocker : Locker
    {
        public int DateID { get; }

        public DateCompletedLocker(int dateID)
        {
            DateID = dateID;
        }

        public void Set(Date date)
        {
            if (date == null || date.ID != DateID) return;
            SetOpen(date.State == EntityStatus.Complete || date.State == EntityStatus.Rewarded);
        }
    }
}
