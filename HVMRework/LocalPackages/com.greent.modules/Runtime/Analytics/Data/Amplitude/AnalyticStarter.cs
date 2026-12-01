using System;
using GreenT.Modules.Analytics.Extensions;

namespace GreenT.Modules.Analytics
{
    /// <summary>
    /// Запускает системы аналитики, которые смотрят за игрой и логают события.
    /// </summary>
    public class AnalyticStarter : IDisposable
    {
        //Properties
        IDisposable stream;
        AnalyticSystemManager manager;
        public AnalyticStarter(AnalyticSystemManager manager)
        {
            this.manager = manager;
        }

        public void Start()
        {
            try
            {
                foreach (var system in manager.Collection)
                    system.Track();
            }
            catch (Exception ex)
            {
                throw ex.LogException();
            }
        }

        public void Dispose()
        {
            stream?.Dispose();
            foreach (var system in manager.Collection)
                system?.Dispose();
        }
    }
}