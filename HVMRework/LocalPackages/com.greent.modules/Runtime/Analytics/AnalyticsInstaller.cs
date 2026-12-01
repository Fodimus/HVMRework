using System;
using UnityEngine;
using Zenject;
using GreenT.Modules.Analytics.Config;
using GreenT.Modules.Analytics.Infrastructure;
using GreenT.Modules.Time;

namespace GreenT.Modules.Analytics
{
    /// <summary>
    /// Zenject installer for Analytics module.
    /// Binds core Analytics infrastructure (Amplitude, DeviceSystem, etc.)
    /// </summary>
    public class AnalyticsInstaller : Installer<AnalyticsInstaller>
    {
        readonly AmplitudeConfig config;
        readonly Action<AmplitudeEvent> addUserProperties;
        readonly bool sendInEditor;

        /// <summary>
        /// Create installer with required dependencies
        /// </summary>
        /// <param name="config">Amplitude configuration ScriptableObject</param>
        /// <param name="user">User implementation (must implement IAnalyticUser)</param>
        /// <param name="addUserProperties">Optional callback to add custom user properties to events</param>
        public AnalyticsInstaller(AmplitudeConfig config, Action<AmplitudeEvent> addUserProperties = null, bool sendInEditor = false)
        {
            if (config == null)
                throw new ArgumentNullException(nameof(config));
            if (string.IsNullOrEmpty(config.apiKey))
                Debug.LogWarning("[Analytics] AmplitudeConfig.apiKey is empty! Analytics will not be sent.");

            this.config = config;
            this.addUserProperties = addUserProperties;
            this.sendInEditor = sendInEditor || config.sendInEditor;
        }

        public override void InstallBindings()
        {
            // Core infrastructure
            Container.Bind<IClock>().To<SystemClock>().AsSingle();
            Container.Bind<DeviceSystem>().AsSingle();

            // Amplitude sender
            Container.BindInterfacesAndSelfTo<Amplitude>().AsSingle()
                .WithArguments(
                    config.apiKey,
                    config.GetEventUrl(),
                    addUserProperties,
                    sendInEditor,
                    config.debugMessages,
                    config.checkInterval
                );

            // System management
            Container.Bind<AnalyticSystemManager>().AsSingle();
            Container.Bind<AnalyticStarter>().AsSingle();
        }

        /// <summary>
        /// Helper method to bind custom analytics that inherit from BaseAnalytic.
        /// Automatically adds them to AnalyticSystemManager.
        /// </summary>
        /// <typeparam name="T">Type of analytic to bind</typeparam>
        protected void BindAnalytic<T>() where T : BaseAnalytic
        {
            Container.BindInterfacesAndSelfTo<T>().AsSingle()
                .OnInstantiated<T>((context, obj) => Container.Resolve<AnalyticSystemManager>().Add(obj))
                .NonLazy();
        }
    }
}
