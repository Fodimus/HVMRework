using BattleArena.CityEvents;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed class SpaceportBorders : MaskableGraphic
    {
        SpaceportTerritories map;
        float stepX,stepY;
        public void SetMap(SpaceportTerritories territories)
        {
            map=territories;raycastTarget=false;
            stepX=rectTransform.rect.width/(map.Width+.5f);
            stepY=rectTransform.rect.height/(SpaceportTerritories.Height+1f/3);
            SetVerticesDirty();
        }
        public Vector2 Cell(int index)
        {
            int y=index/map.Width,x=index%map.Width;
            return new Vector2(stepX*(.5f+x+(y%2)*.5f),stepY*(2f/3+y));
        }
        protected override void OnPopulateMesh(VertexHelper mesh)
        {
            mesh.Clear();if(map==null) return;
            for(int cell=0;cell<map.Owners.Length;cell++)
            {
                Vector2 center=Cell(cell);center.y=-center.y;
                int owner=map.Owners[cell];
                Color32 shade=map.Cleared[owner] ? new Color32(0,234,220,177) :
                    map.Reachable[owner]? new Color32(61,170,224,136) : new Color32(141,163,196,95);
                float w=stepX*.5f,h=stepY/3;
                Vector2[] corners={new(0,h*2),new(w,h),new(w,-h),new(0,-h*2),new(-w,-h),new(-w,h)};
                for(int i=0;i<6;i++)
                {
                    Vector2 a=center+corners[i],b=center+corners[(i+1)%6];
                    var side=b-a;Vector2 n=new Vector2(-side.y,side.x).normalized*.4f;
                    int ix=mesh.currentVertCount;
                    mesh.AddVert(a+n,shade,Vector2.zero);mesh.AddVert(a-n,shade,Vector2.zero);
                    mesh.AddVert(b-n,shade,Vector2.zero);mesh.AddVert(b+n,shade,Vector2.zero);
                    mesh.AddTriangle(ix,ix+1,ix+2);mesh.AddTriangle(ix,ix+2,ix+3);
                }
            }
        }
    }
}
