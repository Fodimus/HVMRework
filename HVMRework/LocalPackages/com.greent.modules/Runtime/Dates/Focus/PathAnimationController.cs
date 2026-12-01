using DG.Tweening;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    public class PathAnimationController : MonoBehaviour
    {
        public Tween MoveAlongPath(RectTransform target, PathSettings pathSettings)
        {
            return target
                .DOPath(pathSettings.Path, pathSettings.PathDuration, PathType.CatmullRom, PathMode.TopDown2D)
                .SetDelay(pathSettings.PathDelay);
        }
    }
}