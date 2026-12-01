using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.Presentation
{
    // Adjacent islands overlap in screen-space; the coastline decides which one receives a tap.
    public sealed class CampaignIslandHit : MonoBehaviour, ICanvasRaycastFilter
    {
        internal NavigationLandmark Island;
        public bool IsRaycastLocationValid(Vector2 screenPoint,Camera camera)
        {
            var area=(RectTransform)transform;
            if(!RectTransformUtility.ScreenPointToLocalPointInRectangle(area,screenPoint,camera,out var point)) return false;
            var map=CampaignAtlasMasks.Load();
            var patch=map.Regions[Island.Id];
            int x=Mathf.FloorToInt((Island.X+point.x/area.rect.width*Island.Width)*map.Width/10396)-patch.Left;
            int y=Mathf.FloorToInt((Island.Y-point.y/area.rect.height*Island.Height)*map.Height/720)-patch.Top;
            return x>=0 && y>=0 && x<patch.Width && y<patch.Height && patch.Pixels[y*patch.Width+x]>128;
        }
    }
}
