using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    // Each hero has a separate energy value. The source texture already contains its hexagonal mask.
    public sealed class EpisodeChargeIcon : RawImage
    {
        Material chargeMaterial;
        Material glowMaterial;
        bool wasReady;
        float charge=-1;

        public float Charge => charge;

        public void SetIcon(Texture2D icon)
        {
            texture=icon;
            raycastTarget=false;
            enabled=icon;
            if(!icon) return;
            chargeMaterial=new Material(GameAssets.Load<Shader>("BattleArena/Presentation/EpisodeBattle/SkillCharge"));
            material=chargeMaterial;
            SetCharge(0);
        }

        public void SetCharge(float fraction)
        {
            fraction=Mathf.Clamp01(fraction);
            if(!chargeMaterial || charge==fraction) return;
            charge=fraction;
            chargeMaterial.SetFloat("_Charge",charge);
        }

        public void BindReadyPortrait(RawImage glow,Texture2D sourceMask)
        {
            glowMaterial=new Material(GameAssets.Load<Shader>("BattleArena/Presentation/EpisodeBattle/ReadyPortrait"));
            glowMaterial.SetTexture("_FrameMask",sourceMask);
            glow.material=glowMaterial;
        }

        public void SetReady(bool ready)
        {
            if(ready && !wasReady) glowMaterial.SetFloat("_ReadySince",Time.timeSinceLevelLoad);
            wasReady=ready;
        }

        protected override void OnDestroy()
        {
            if(chargeMaterial) Destroy(chargeMaterial);
            if(glowMaterial) Destroy(glowMaterial);
            base.OnDestroy();
        }
    }
}
