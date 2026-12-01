using DG.Tweening;
using GreenT.Modules.Dates.Animations;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    public class VirtualCameraController : DateAnimation
    {
        [SerializeField] private RectTransform _target;
        [SerializeField] private PathAnimationController _pathAnimationController;
        [SerializeField] private FocusAnimationController _focusAnimationController;

        private Vector3 _initialSize;
        private Vector3 _initialPosition;

        private void Awake()
        {
            _initialSize = _target.localScale;
            _initialPosition = _target.localPosition;
        }

        public Sequence Play(FocusSettings focusSettings, PathSettings pathSettings)
        {
            return base.Play()
                .Join(_focusAnimationController.FocusOn(_target, focusSettings))
                .Join(_pathAnimationController.MoveAlongPath(_target, pathSettings));
        }

        public override void ResetToAnimStart()
        {
            Stop();

            _target.localScale = _initialSize;
            _target.localPosition = _initialPosition;
        }
    }
}