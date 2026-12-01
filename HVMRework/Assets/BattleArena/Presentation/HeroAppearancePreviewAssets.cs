using System;
using System.Collections.Generic;
using BattleArena.Collection;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    // Only the open hero's original JPEGs are decoded. Game-owned base portraits and
    // the opening battle's shared motion sheets stay under their original owners.
    public sealed class HeroAppearancePreviewAssets : MonoBehaviour
    {
        byte[] portraits;
        byte[] motionPacket;
        int packetId;
        Texture2D activeMotion;
        bool createdMotion, ownsImportedMotion;
        public Action Dismiss;
        readonly Dictionary<string, Texture2D> loaded = new(StringComparer.Ordinal);

        public void Open(HeroAppearanceSet hero)
        {
            if (hero.variants.Length == 0) return;
            var asset = GameAssets.Load<TextAsset>("BattleArena/HeroAppearances/" + hero.unitId);
            if (!asset) throw new InvalidOperationException("Отсутствуют портреты героя " + hero.unitId);
            portraits = asset.bytes;
            GameAssets.Release(asset);
        }

        public Texture2D Portrait(HeroAppearance look,Texture2D basePortrait)
        {
            if (look.IsBase) return basePortrait;
            if (loaded.TryGetValue(look.key,out var texture)) return texture;
            var jpeg = new byte[look.length];
            Buffer.BlockCopy(portraits,look.offset,jpeg,0,jpeg.Length);
            texture = new Texture2D(2,2,TextureFormat.RGB24,false)
            {
                name=look.key, wrapMode=TextureWrapMode.Clamp, filterMode=FilterMode.Bilinear
            };
            if (!ImageConversion.LoadImage(texture,jpeg,true))
            {
                Destroy(texture);
                throw new InvalidOperationException("Не удалось прочитать портрет " + look.key);
            }
            loaded.Add(look.key,texture);
            return texture;
        }

        public Texture2D Motion(HeroAppearanceMotion clip)
        {
            ReleaseMotion();
            if (clip.packet==0)
            {
                activeMotion=GameAssets.Load<Texture2D>("BattleArena/Presentation/"+clip.asset);
                ownsImportedMotion=clip.asset.StartsWith("AppearanceMotion/",StringComparison.Ordinal);
                return activeMotion;
            }
            if (packetId!=clip.packet)
            {
                var packet=GameAssets.Load<TextAsset>("BattleArena/Presentation/WardrobeMotion/"+clip.packet);
                motionPacket=packet.bytes;
                GameAssets.Release(packet);
                packetId=clip.packet;
            }
            var png=new byte[clip.length];
            Buffer.BlockCopy(motionPacket,clip.offset,png,0,png.Length);
            activeMotion=new Texture2D(2,2,TextureFormat.RGBA32,false)
            {
                name=clip.key, wrapMode=TextureWrapMode.Clamp, filterMode=FilterMode.Bilinear
            };
            createdMotion=true;
            if (!ImageConversion.LoadImage(activeMotion,png,true))
                throw new InvalidOperationException("Не удалось прочитать анимацию " + clip.key);
            return activeMotion;
        }

        public void ReleaseMotion()
        {
            if (activeMotion)
            {
                if (createdMotion) Destroy(activeMotion);
                else if (ownsImportedMotion) GameAssets.Release(activeMotion);
            }
            activeMotion=null;
            createdMotion=ownsImportedMotion=false;
        }

        void Update()
        {
#if ENABLE_INPUT_SYSTEM
            if (UnityEngine.InputSystem.Keyboard.current?.escapeKey.wasPressedThisFrame==true) Dismiss?.Invoke();
#else
            if (Input.GetKeyDown(KeyCode.Escape)) Dismiss?.Invoke();
#endif
        }

        void OnDestroy()
        {
            ReleaseMotion();
            foreach (var image in loaded.Values)
                if (image) Destroy(image);
            loaded.Clear();
            portraits=motionPacket=null;
            Dismiss=null;
        }
    }
}
