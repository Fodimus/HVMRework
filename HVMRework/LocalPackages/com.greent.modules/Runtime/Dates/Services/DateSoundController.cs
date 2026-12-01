using System;
using System.Collections.Generic;
using System.Linq;
using DG.Tweening;
using GreenT.Modules.Dates.Extensions;
using GreenT.Modules.Dates.Infrastructure.Audio;
using ModestTree;
using UnityEngine;
using Zenject;

namespace GreenT.Modules.Dates
{
    public class DateSoundController : MonoBehaviour, IDisposable
    {
        [SerializeField] private DatesSoundsProvider _soundsProvider;

        private DateSoundsConfig _activeDateSounds;
        private IDateSoundPlayer _soundController;

        private IEnumerable<DateStepSoundConfig> _activeBackgroundSounds;

        private Sequence _activeSoundSequence;

        [Inject]
        private void InnerInit(IDateSoundPlayer soundController)
        {
            _soundController = soundController;
        }

        public void Init(int dateID)
        {
            _activeDateSounds = _soundsProvider.TryGetDateSoundsConfig(dateID);
        }

        public void TryPlayStepSounds(int stepID)
        {
            Dispose();

            if (_activeDateSounds == null)
                return;

            var stepSequence = _activeDateSounds.DateStepSounds.FirstOrDefault(x => x.StepID == stepID);

            if (stepSequence == null)
                return;
            
            _activeSoundSequence = PlayStepSequence(stepSequence);
            
            PlayBackgroundSounds(stepSequence);
        }

        private void PlayBackgroundSounds(DateStepSoundSequence stepSequence)
        {
            _activeBackgroundSounds = stepSequence
                .Sounds
                .Where(x => x.IsBackground);

            foreach (var backgroundSound in _activeBackgroundSounds)
            {
                _soundController.PlayAudioClip2D(backgroundSound.SoundSo, true);
            }
        }
        private void StopActiveBackgroundSounds()
        {
            if(_activeBackgroundSounds == null || !_activeBackgroundSounds.Any())
                return;
            
            foreach (var activeBackgroundSound in _activeBackgroundSounds)
            {
                _soundController.StopPlayingClip(activeBackgroundSound.SoundSo.Sound);
            }
        }
        private Sequence PlayStepSequence(DateStepSoundSequence stepSequence)
        {
            return PlaySoundSequence(GetLoopSoundsSequence(stepSequence)
                    .Concat(GetOneShotSoundSequence(stepSequence)
                        .Shuffle()))
                .Append(PlaySoundSequence(GetLoopSoundsSequence(stepSequence)).SetLoops(-1));
        }

        private Sequence PlaySoundSequence(IEnumerable<DateStepSoundConfig> sounds)
        {
            var sequence = DOTween.Sequence();

            foreach (var sound in sounds)
            {
                sequence.Append(PlayDelayedSound(sound));
            }

            return sequence;
        }

        private Sequence PlayDelayedSound(DateStepSoundConfig stepSound)
        {
            return DOTween.Sequence()
                .AppendInterval(stepSound.Cooldown)
                .AppendCallback(() => _soundController.PlayAudioClip2D(stepSound.SoundSo))
                .AppendInterval(stepSound.SoundSo.Sound.length)
                .OnComplete(() => _soundController.StopPlayingClip(stepSound.SoundSo.Sound));
        }
        
        private IEnumerable<DateStepSoundConfig> GetLoopSoundsSequence(DateStepSoundSequence stepSoundSequence)
        {
            return stepSoundSequence
                .Sounds
                .Where(x => x.IsLoop && !x.IsBackground)
                .Shuffle();
        }
        private IEnumerable<DateStepSoundConfig> GetOneShotSoundSequence(DateStepSoundSequence stepSoundSequence)
        {
            return stepSoundSequence
                .Sounds
                .Where(x => !x.IsLoop && !x.IsBackground)
                .Shuffle();
        }
        
        private void OnDisable()
        {
            Dispose();
        }

        public void Dispose()
        {
            StopActiveBackgroundSounds();
           _activeSoundSequence?.Kill(true);
        }
    }
}