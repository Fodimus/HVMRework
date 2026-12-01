using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    // A sampled pose retains the draw order, mesh deformation and tint of the source.
    // Negative texture indices bind the same motion to a supplied group of atlas regions.
    public sealed class IllustrationMotionGraphic : MaskableGraphic
    {
        sealed class Shape
        {
            public int region;
            public Vector2[] uv;
            public ushort[] indices;
        }

        sealed class Layer
        {
            public Shape shape;
            public Color32 tint;
            public Vector2[] positions;
        }

        sealed class Clip
        {
            public int fps;
            public Rect[] atlasRects;
            public Layer[][] frames;

            public Clip(TextAsset asset)
            {
                using var stream = new BinaryReader(new MemoryStream(asset.bytes));
                if (stream.ReadUInt32()!=0x314D4253) throw new InvalidDataException(asset.name);
                fps=stream.ReadUInt16();
                frames=new Layer[stream.ReadUInt16()][];
                atlasRects=new Rect[stream.ReadUInt16()];
                var shapes=new Shape[stream.ReadUInt16()];
                for (int i=0;i<atlasRects.Length;i++)
                    atlasRects[i]=new Rect(stream.ReadSingle(),stream.ReadSingle(),stream.ReadSingle(),stream.ReadSingle());
                for (int i=0;i<shapes.Length;i++)
                {
                    var shape=new Shape { region=stream.ReadInt16() };
                    int vertices=stream.ReadUInt16(), indices=stream.ReadUInt16();
                    shape.uv=Points(stream,vertices);
                    shape.indices=new ushort[indices];
                    for (int k=0;k<indices;k++) shape.indices[k]=stream.ReadUInt16();
                    shapes[i]=shape;
                }
                for (int i=0;i<frames.Length;i++)
                {
                    var layers=new Layer[stream.ReadUInt16()];
                    for (int n=0;n<layers.Length;n++)
                    {
                        var shape=shapes[stream.ReadUInt16()];
                        var tint=new Color32(stream.ReadByte(),stream.ReadByte(),stream.ReadByte(),stream.ReadByte());
                        layers[n]=new Layer { shape=shape, tint=tint, positions=Points(stream,shape.uv.Length) };
                    }
                    frames[i]=layers;
                }
                if (stream.BaseStream.Position!=stream.BaseStream.Length) throw new InvalidDataException(asset.name);
            }

            static Vector2[] Points(BinaryReader stream,int count)
            {
                var points=new Vector2[count];
                for (int i=0;i<count;i++) points[i]=new Vector2(stream.ReadSingle(),stream.ReadSingle());
                return points;
            }
        }

        static readonly Dictionary<TextAsset,Clip> clips = new();
        Clip clip;
        Texture2D atlas;
        int frame, firstDynamicRegion;
        bool loop;
        double started;
        public string ClipName { get; private set; }
        public bool Finished => clip!=null && !loop && Time.unscaledTimeAsDouble-started>=clip.frames.Length/(double)clip.fps;
        public override Texture mainTexture => atlas ? atlas : base.mainTexture;

        public void Play(TextAsset asset,Texture2D texture,int firstRegion,bool repeat,string clipName)
        {
            if (!clips.TryGetValue(asset,out clip)) clips.Add(asset,clip=new Clip(asset));
            atlas=texture;
            raycastTarget=false;
            firstDynamicRegion=firstRegion;
            loop=repeat;
            ClipName=clipName;
            frame=0;
            started=Time.unscaledTimeAsDouble;
            SetAllDirty();
        }

        void Update()
        {
            if (clip==null || canvasRenderer.cull) return;
            int elapsed=(int)((Time.unscaledTimeAsDouble-started)*clip.fps);
            int index=loop ? elapsed%clip.frames.Length : Math.Min(elapsed,clip.frames.Length-1);
            if (frame==index) return;
            frame=index;
            SetVerticesDirty();
        }

        protected override void OnPopulateMesh(VertexHelper mesh)
        {
            mesh.Clear();
            if (clip==null) return;
            var bounds=rectTransform.rect;
            foreach (var layer in clip.frames[frame])
            {
                var shape=layer.shape;
                int index=shape.region<0 ? firstDynamicRegion-shape.region-1 : shape.region;
                var tile=clip.atlasRects[index];
                Color32 tint=(Color)layer.tint*color;
                int start=mesh.currentVertCount;
                for (int i=0;i<layer.positions.Length;i++)
                {
                    var pos=layer.positions[i];
                    var uv=shape.uv[i];
                    mesh.AddVert(new Vector3(bounds.xMin+pos.x*bounds.width,bounds.yMax-pos.y*bounds.height),
                        tint,new Vector2(tile.x+Mathf.Clamp01(uv.x)*tile.width,1-tile.y-Mathf.Clamp01(uv.y)*tile.height));
                }
                for (int i=0;i<shape.indices.Length;i+=3)
                    mesh.AddTriangle(start+shape.indices[i],start+shape.indices[i+1],start+shape.indices[i+2]);
            }
        }
    }
}
