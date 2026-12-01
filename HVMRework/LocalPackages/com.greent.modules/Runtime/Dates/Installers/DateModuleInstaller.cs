using GreenT.Modules.Configs;
using GreenT.Modules.Dates;
using GreenT.Modules.Dates.Infrastructure.Audio;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using UnityEngine;
using Zenject;
namespace GreenT.Modules.Dates
{
    public class DateModuleInstaller : MonoInstaller
    {
        public override void InstallBindings()
        {
            // IDateSoundPlayer — bind your project implementation here:
            // Container.Bind<IDateSoundPlayer>().To<YourSoundPlayer>().FromComponentInHierarchy().AsSingle();

            Container.Bind<IDateConfigService>()
                .To<DateConfigService>()
                .AsSingle();
        }
    }
}
