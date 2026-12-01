using GreenT.Modules.Steam.Achievements;
using Zenject;

namespace GreenT.Modules.Steam
{
    /// <summary>
    /// Базовый инсталлер для Steam Achievements модуля.
    /// Регистрирует только core компоненты.
    /// Для регистрации проектных TrackServices создайте свой инсталлер.
    /// </summary>
    public class SteamAchievementInstaller : Installer<SteamAchievementInstaller>
    {
        public override void InstallBindings()
        {
            Container.BindInterfacesAndSelfTo<AchievementService>().AsSingle();
            Container.BindInterfacesAndSelfTo<AchievementProvider>().AsSingle();
            Container.BindInterfacesAndSelfTo<AchievementCallbackProvider>().AsSingle();
            Container.BindInterfacesAndSelfTo<AchievementStats>().AsSingle();
            Container.BindInterfacesAndSelfTo<BindCallbackService>().AsSingle();
            Container.BindInterfacesAndSelfTo<AchievementEntryPoint>().AsSingle();

            // IAchievementTrackerFactory должна быть реализована и забинжена в проекте
        }
    }
}