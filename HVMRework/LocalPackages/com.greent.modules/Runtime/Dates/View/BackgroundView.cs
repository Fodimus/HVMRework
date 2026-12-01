using DG.Tweening;
using GreenT.Modules.Dates.Animations;
using UnityEngine;
using UnityEngine.UI;

namespace GreenT.Modules.Dates
{
    public class BackgroundView : DateMonoView<DateBackgroundData>
    {
        [SerializeField] private DateAnimation _flashInAnimation;
        [SerializeField] private DateAnimation _flashOutAnimation;
        [SerializeField] private DateAnimation _fadeInAnimation;
        [SerializeField] private DateAnimation _fadeOutAnimation;

        [SerializeField] private Image _staticBackground;
        [SerializeField] private Transform _animatedBackgroundParent;

        private DateAnimation _lastFadeInAnimation;
        private DateAnimation _lastFadeOutAnimation;
        
        private GameObject _previousAnimatedBackground;
        
        public void ApplyBackgroundFirstTime(DateBackgroundData backgroundData)
        {
            Set(backgroundData);
            ChangeBackground();
        }

        public Sequence ApplyBackground(DateBackgroundData backgroundData, bool useFlash)
        {
            Set(backgroundData);
            
            _lastFadeInAnimation = useFlash ? _flashInAnimation : _fadeInAnimation;
            _lastFadeOutAnimation = useFlash ? _flashOutAnimation : _fadeOutAnimation;
            
            ResetAnimations();
            
            return _lastFadeInAnimation.Play()
                .OnComplete(() =>
                {
                    ChangeBackground();
                    _lastFadeOutAnimation.Play();
                });
        }

        public void ResetAnimations()
        {
           _lastFadeInAnimation?.Stop(true); //Проверка на налл, т.к может не быть никакой анимации последней. Стоп с true, т.к. надо, чтобы при стопе анимация вызвала OnComplete
           _lastFadeOutAnimation?.Stop(true);
           _lastFadeInAnimation?.ResetToAnimStart();
           _lastFadeOutAnimation?.ResetToAnimStart();
        }
        
        private void ChangeBackground()
        {
            if (_previousAnimatedBackground != null)
#if UNITY_EDITOR
            if(!Application.isPlaying)
                DestroyImmediate(_previousAnimatedBackground);
            else
                Destroy(_previousAnimatedBackground);
#else
                Destroy(_previousAnimatedBackground);
#endif
            _staticBackground.gameObject.SetActive(false);

            if (Source.AnimatedBackground == null)
            {
                _staticBackground.sprite = Source.StaticBackground;
                _staticBackground.gameObject.SetActive(true);
            }
            else
                _previousAnimatedBackground =
                    GameObject.Instantiate(Source.AnimatedBackground, _animatedBackgroundParent);
        }
    }
}