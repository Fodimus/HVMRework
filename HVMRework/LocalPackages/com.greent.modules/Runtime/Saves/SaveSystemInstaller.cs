using GreenT.Modules.Saves;
using GreenT.Modules.Saves.Serialization;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using UnityEngine;
using Zenject;

namespace GreenT.Modules.Saves
{
    public class SaveSystemInstaller : MonoInstaller
    {
        public override void InstallBindings()
        {
            Container.BindInterfacesAndSelfTo<Saver>().AsSingle();
            Container.Bind<FileSerializer>().AsSingle().WithArguments("save.scc");
            Container.BindInterfacesAndSelfTo<SaveController>().AsSingle();
        }
    }
}
