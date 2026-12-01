using System;
using UnityEngine;
using Zenject;

namespace BattleArena.Composition
{
    // Installed by the ProjectContext prefab (Composition/Resources/ProjectContext.prefab) before any scene.
    public sealed class ProjectInstaller : MonoInstaller
    {
        public override void InstallBindings()
        {
            var environment = EnvironmentResolver.Resolve(Environment.GetCommandLineArgs(), Debug.isDebugBuild);
            InfrastructureInstaller.Install(Container, environment);
        }
    }
}
