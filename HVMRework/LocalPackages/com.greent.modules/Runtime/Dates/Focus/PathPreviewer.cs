using DG.Tweening;
using UnityEngine;
using System.Collections.Generic;
namespace GreenT.Modules.Dates.Focus
{
    [ExecuteInEditMode]
    public class PathPreviewer : MonoBehaviour
    {
        public static PathPreviewer Instance;
        private void OnEnable()
        {
            Instance = this;
        }

        public Tween GetPreviewPath(List<Vector3> path)
        {
            return transform.DOPath(path.ToArray(), 1, PathType.CatmullRom, PathMode.Ignore, 8);
        }
    }
}