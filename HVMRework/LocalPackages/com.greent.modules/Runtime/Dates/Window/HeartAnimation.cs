using DG.Tweening;
using GreenT.Modules.Dates.Animations;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    public class HeartAnimation : DateAnimation
    {
        [SerializeField] private Transform _target;
        [SerializeField] private Vector3 _scale;
        [SerializeField] private float _scaleTime;
        [SerializeField] private DateAnimation _outlineFadeAnimation;
        [SerializeField] private Ease _scaleEase;
        [SerializeField] private float _heartBeatDelay;

        public override Sequence Play()
        {
            return base.Play().Append(BeatSequence(_heartBeatDelay))
                .Append(BeatSequence())
                .SetLoops(-1);
        }

        private Sequence BeatSequence(float delay = 0)
        {
            return DOTween.Sequence().Append(_target.DOScale(_scale, _scaleTime).SetEase(_scaleEase))
                .AppendCallback(_outlineFadeAnimation.ResetToAnimStart)
                .Join(_outlineFadeAnimation.Play())
                .Append(_target.DOScale(Vector3.one, _scaleTime).SetEase(_scaleEase))
                .SetDelay(delay);
        }

        public override void ResetToAnimStart()
        {
            transform.localScale = Vector3.one;
            _outlineFadeAnimation.ResetToAnimStart();
        }

        public override void Stop(bool complete = false)
        {
            base.Stop(complete);
            _outlineFadeAnimation.Stop(complete);
        }
    }
}
