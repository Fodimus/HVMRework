#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Presentation;
using UnityEngine;
using UnityEngine.UI;
using UnityEngine.Rendering;

namespace BattleArena.Presentation
{
    internal sealed class CampaignProjectileArtCheck
    {

        readonly CampaignCanvas core;
        internal CampaignProjectileArtCheck(CampaignCanvas core) => this.core = core;
        // The gallery uses the same hierarchy, material assets, UVs and facing as an actual flight.
        internal void DrawProjectileArtCheck(int[] skills, int frame, bool light, bool mirror)
        {
            core.Open("ProjectileArtCheck");
            var background=light?new Color32(235,237,244,255):new Color32(24,29,39,255);
            var ink=light?CampaignCanvas.Navy:CampaignCanvas.Paper;
            UiWidgets.Box(core.screen,"Backdrop",0,0,CampaignCanvas.Width,CampaignCanvas.Height,background);
            core.UiWidgets.Label(core.screen,"Title","Снаряды",42,20,1100,76,40,ink,TextAnchor.MiddleLeft,true);
            UiWidgets.Box(core.screen,"Rule",41,104,CampaignCanvas.Width-82,2,CampaignCanvas.Brass);
            for(int i=0;i<skills.Length;i++)
            {
                var clip=ProjectilesPart.ReadProjectileClip(skills[i]);
                float cell=skills[i]==21?236:160;
                var artObject=core.ProjectilesPart.CreateFlightGraphic(core.screen,skills[i],clip,cell*1.125f);
                int x=160+(i%4)*320,y=218+i/4*285;
                artObject.Root.rectTransform.anchoredPosition=new Vector2(x,-y)*1.125f;
                ProjectilesPart.FaceFlight(artObject.Root.rectTransform,new Vector2(mirror?-1:1,0));
                artObject.SetFrame(skills[i]==21?0:frame);
                core.UiWidgets.Label(core.screen,"Name","№"+skills[i],(x-125)*1.125f,(y+94)*1.125f,250*1.125f,51,
                    27,ink,TextAnchor.MiddleCenter,true);
            }
        }
    }
}

namespace BattleArena.Verification
{
    internal sealed class CampaignProjectileArtCheckComponent
    {

        readonly CampaignPlayerCheck core;
        internal CampaignProjectileArtCheckComponent(CampaignPlayerCheck core) => this.core = core;

        internal void CheckFlightMaterials(int frame,bool mirror)
        {
            for(int i=0;i<CampaignPlayerCheck.FlightArtIds.Length;i++)
            {
                int id=CampaignPlayerCheck.FlightArtIds[i];
                var root=GameObject.Find("Projectile"+id).GetComponent<RawImage>();
                CampaignPlayerCheck.Require(root && root.transform.localScale.x==(mirror?-1:1) && 
                    Mathf.Abs(Quaternion.Angle(root.transform.localRotation,Quaternion.identity))<.001f,
                    "Wrong orientation on "+id);
                var modes=CampaignPlayerCheck.FlightArtModes[i];
                CampaignPlayerCheck.Require(root.transform.childCount==modes.Length && root.enabled==(modes.Length==0),"Mixed fallback and layers "+id);
                if (modes.Length==0)
                {
                    CampaignPlayerCheck.Require(root.texture && root.texture.name=="Projectile21" && root.texture.width==236 &&
                        root.texture.height==24 && root.uvRect==new Rect(0,0,1,1),"The original static arrow was resampled.");
                    continue;
                }
                for(int j=0;j<modes.Length;j++)
                {
                    var raw=root.transform.GetChild(j).GetComponent<RawImage>(); string mode=modes[j];
                    CampaignPlayerCheck.Require(raw && raw.enabled && raw.name==$"Layer{j:D2}_{mode}" &&
                        raw.texture.name.EndsWith("-"+mode,StringComparison.Ordinal) &&
                        raw.texture.width==640 && raw.texture.height==640 && raw.material.shader.isSupported &&
                        raw.material.shader.name=="BattleArena/UI/Projectile Layer" && raw.material.name==mode,
                        "Missing authored material/texture or wrong order "+id+"/"+j);
                    BlendMode src=mode=="screen"?BlendMode.One:mode=="multiply"?BlendMode.DstColor:BlendMode.SrcAlpha;
                    BlendMode dst=mode=="screen"?BlendMode.OneMinusSrcColor:mode=="multiply"?BlendMode.Zero:
                        mode=="additive"?BlendMode.One:BlendMode.OneMinusSrcAlpha;
                    CampaignPlayerCheck.Require((int)raw.material.GetFloat("_SrcBlend")==(int)src &&
                        (int)raw.material.GetFloat("_DstBlend")==(int)dst &&
                        (int)raw.material.GetFloat("_Formula")==(mode=="screen"?1:mode=="multiply"?2:0) &&
                        raw.uvRect==new Rect((frame%4)/4f,(3-frame/4)/4f,.25f,.25f),
                        "Incorrect blend factors or UV phase "+id+"/"+j);
                }
            }
        }

        internal Color32[] ReadProjectileCapture(string basename)
        {
            var texture=new Texture2D(2,2,TextureFormat.RGB24,false);
            try
            {
                CampaignPlayerCheck.Require(texture.LoadImage(File.ReadAllBytes(Path.Combine(core.folder,basename+".png"))) &&
                    texture.width==1280 && texture.height==720,"Missing native capture "+basename);
                return texture.GetPixels32();
            }
            finally { global::UnityEngine.Object.Destroy(texture); }
        }

        internal 
        static int ChannelDelta(Color32 a,Color32 b) =>
            Mathf.Max(Math.Abs(a.r-b.r),Math.Max(Math.Abs(a.g-b.g),Math.Abs(a.b-b.b)));

        internal 
        static int PixelAt(int x,int topY)=>(719-topY)*1280+x;

        internal void VerifyProjectileImages(Color32[] right,Color32[] left,Color32[] next,System.Text.StringBuilder report,string background)
        {
            for(int i=0;i<CampaignPlayerCheck.FlightArtIds.Length;i++)
            {
                int id=CampaignPlayerCheck.FlightArtIds[i],cx=160+320*(i%4),cy=218+285*(i/4);
                int halfW=id==21?118:80,halfH=id==21?12:80;
                var bg=right[PixelAt(cx-135,cy-83)];
                int visible=0,differentFrame=0,mirrorError=0;
                for(int y=cy-halfH;y<cy+halfH;y++)
                for(int x=cx-halfW;x<cx+halfW;x++)
                {
                    var a=right[PixelAt(x,y)]; var b=left[PixelAt(2*cx-1-x,y)];
                    if (ChannelDelta(a,bg)>6) visible++;
                    if (ChannelDelta(a,b)>6) mirrorError++;
                    if (ChannelDelta(a,next[PixelAt(x,y)])>3) differentFrame++;
                }
                CampaignPlayerCheck.Require(visible>16 && mirrorError<=Math.Max(16,visible/8),
                    $"Empty/mirrored incorrectly: {background} #{id}, visible {visible}, mirror error {mirrorError}.");
                CampaignPlayerCheck.Require(id==21?differentFrame<=4:differentFrame>4,
                    $"Wrong static/animated phases: {background} #{id} ({differentFrame} changed pixels).");
                report.AppendLine($"{background}\t{id}\t{bg.r},{bg.g},{bg.b}\t{visible}\t{mirrorError}\t{differentFrame}");
            }
        }

        internal IEnumerator ProjectileArtScenario()
        {
            var view=global::UnityEngine.Object.FindFirstObjectByType<CampaignCanvas>();
            var report=new System.Text.StringBuilder("background\tskill\tbackground_rgb\tvisible_pixels\tmirror_mismatches_gt6\tphase_changes_gt3\n");
            foreach(bool light in new[]{false,true})
            {
                string prefix="projectile-art-"+(light?"light":"dark");
                string[] names={prefix+"-right",prefix+"-left",prefix+"-phase"};
                for(int j=0;j<3;j++)
                {
                    int frame=j==2?13:4; bool mirror=j==1;
                    new CampaignProjectileArtCheck(view).DrawProjectileArtCheck(CampaignPlayerCheck.FlightArtIds,frame,light,mirror);
                    yield return new WaitForEndOfFrame();
                    CheckFlightMaterials(frame,mirror);
                    core.Capture(names[j]+".png");
                }
                VerifyProjectileImages(ReadProjectileCapture(names[0]),ReadProjectileCapture(names[1]),
                    ReadProjectileCapture(names[2]),report,light?"light":"dark");
            }
            File.WriteAllText(Path.Combine(core.folder,"projectile-art-v27.tsv"),report.ToString());
        }
    }
}
#endif
