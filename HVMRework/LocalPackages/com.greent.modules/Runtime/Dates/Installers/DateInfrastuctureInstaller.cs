using GreenT.Modules.Configs;
using UnityEngine;
using Zenject;

namespace GreenT.Modules.Dates
{
    public class DateInfrastuctureInstaller : MonoInstaller<DateInfrastuctureInstaller>
    {
        [SerializeField] private DateListConfig _dateListConfig;

        public override void InstallBindings()
        {
            BindWindows();
            BindServices();
            BindFactories();
            BindProviders();
            BindLoaders();
            BindConfigs();
        }

        private void BindWindows()
        {
            Container.Bind<DateLoadingWindow>().FromComponentInHierarchy().AsSingle();
            Container.Bind<DateWindow>().FromComponentInHierarchy().AsSingle();
        }

        private void BindServices()
        {
            Container.Bind<DateUnlockService>().AsSingle();
            Container.BindInterfacesAndSelfTo<DateLoadService>().AsSingle();
            Container.Bind<DateSaveRestoreService>().AsSingle();
            Container.Bind<DateUnloadService>().AsSingle();
            Container.BindInterfacesAndSelfTo<DateController>().AsSingle();
        }

        private void BindLoaders()
        {
            Container.Bind<DateBackgroundDataLoader>().AsSingle();
            Container.Bind<DateStoryLoader>().AsSingle();
        }

        private void BindFactories()
        {
            Container.Bind<DateFactory>().AsSingle();
            Container.Bind<DatePhraseFactory>().AsSingle();
        }

        private void BindProviders()
        {
            Container.Bind<DateProvider>().AsSingle();
            Container.Bind<DateStoryProvider>().AsSingle();
        }

        private void BindConfigs()
        {
            if (_dateListConfig != null)
                Container.Bind<DateListConfig>().FromInstance(_dateListConfig).AsSingle();
        }
    }
}
