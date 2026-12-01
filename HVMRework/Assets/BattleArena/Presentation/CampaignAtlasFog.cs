using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class CampaignAtlasMasks
    {
        internal sealed class Patch
        {
            internal int Left, Top, Width, Height;
            internal byte[] Pixels;
        }
        internal readonly Dictionary<int,Patch> Regions=new Dictionary<int,Patch>();
        internal readonly int Width,Height;
        static CampaignAtlasMasks instance;
        internal static CampaignAtlasMasks Load() => instance ??= new CampaignAtlasMasks();

        CampaignAtlasMasks()
        {
            using var reader=new BinaryReader(new MemoryStream(GameAssets.Load<TextAsset>("BattleArena/Presentation/Maps/AtlasReveal").bytes));
            Width=reader.ReadInt16(); Height=reader.ReadInt16();
            int count=reader.ReadInt16();
            for(int i=0;i<count;i++)
            {
                int id=reader.ReadInt16();
                var patch=new Patch { Left=reader.ReadInt16(),Top=reader.ReadInt16(),Width=reader.ReadInt16(),Height=reader.ReadInt16() };
                patch.Pixels=reader.ReadBytes(patch.Width*patch.Height);
                Regions.Add(id,patch);
            }
        }

        internal Texture2D MakeFogMask(IEnumerable<int> revealed)
        {
            var values=new byte[Width*Height];
            foreach(int id in revealed)
            {
                var patch=Regions[id];
                for(int y=0;y<patch.Height;y++)
                {
                    int target=(Height-1-y-patch.Top)*Width+patch.Left;
                    for(int x=0;x<patch.Width;x++)
                    {
                        byte alpha=patch.Pixels[y*patch.Width+x];
                        if(values[target+x]<alpha) values[target+x]=alpha;
                    }
                }
            }
            var mask=new Texture2D(Width,Height,TextureFormat.R8,false,true) { wrapMode=TextureWrapMode.Clamp, filterMode=FilterMode.Bilinear };
            mask.LoadRawTextureData(values);
            mask.Apply(false,true);
            return mask;
        }
    }

    public sealed class CampaignAtlasFog : MonoBehaviour
    {
        Material material;
        Texture2D reveal, previous;
        HashSet<int> openChapters;
        internal void Initialize(RawImage image,IEnumerable<int> unlocked)
        {
            openChapters=new HashSet<int>(unlocked);
            reveal=CampaignAtlasMasks.Load().MakeFogMask(openChapters);
            material=new Material(GameAssets.Load<Shader>("BattleArena/Presentation/Maps/CampaignClouds"));
            material.SetTexture("_Reveal",reveal);
            image.material=material;
        }
        internal void BeginChapterReveal(int chapter)
        {
            previous=CampaignAtlasMasks.Load().MakeFogMask(openChapters.Where(id=>id!=chapter));
            material.SetTexture("_PreviousReveal",previous);
            material.EnableKeyword("CHAPTER_REVEAL");
            SetChapterReveal(0,0,0);
        }

        internal void SetChapterReveal(float progress,float light,float elapsed)
        {
            material.SetVector("_ChapterLight",new Vector4(progress,light,elapsed,0));
        }

        internal void EndChapterReveal()
        {
            material.DisableKeyword("CHAPTER_REVEAL");
            material.SetTexture("_PreviousReveal",null);
            if(previous) Destroy(previous);
            previous=null;
        }

        void OnDestroy()
        {
            if(previous) Destroy(previous);
            if(material) Destroy(material);
            if(reveal) Destroy(reveal);
        }
    }
}
