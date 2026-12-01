using System;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    [Serializable]
    public class PathSettings
    {
        [HideInInspector] [SerializeField] public Vector3[] Path = new [] { Vector3.zero };
        public float PathDuration;
        public float PathDelay;
    }
}