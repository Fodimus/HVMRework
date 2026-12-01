using System;
using DG.Tweening;
using GreenT.Modules.Dates.Animations;
using TMPro;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    public class TypewritingAnimation : DateAnimation
    {
        [SerializeField] private int _loops;
        [SerializeField] private float _duration;
        [SerializeField] private string _targetString;
        [SerializeField] private TextMeshProUGUI _targetText;
        
        public override void ResetToAnimStart()
        {
            _targetText.text = string.Empty;
        }

        public override Sequence Play()
        {
            return base.Play()
                .Append(Typewrite())
                .SetLoops(_loops);
        }

        private Tween Typewrite()
        {
            string text = String.Empty;
            var tween = DOTween.To(() => text, x => text = x, _targetString, _duration)
                .OnUpdate(()=> _targetText.text = text);
            return tween;
        }
    }
}