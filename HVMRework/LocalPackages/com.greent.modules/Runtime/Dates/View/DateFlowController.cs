using GreenT.Modules.Dates.Extensions;
using GreenT.Modules.Dates.Focus;
using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.Serialization;
using Zenject;

namespace GreenT.Modules.Dates
{
    public class DateFlowController : BaseDialogueFlowController<DatePhrase>
    {
        [SerializeField] private DateVirtualCameraController virtualCameraController;
        [SerializeField] private BackgroundView _backgroundView;
        [SerializeField] private DateSoundController _dateSoundController;

        private DateStoryProvider _dateStoryProvider;
        
        [Inject]
        public void Init(DateStoryProvider dateStoryProvider)
        {
            _dateStoryProvider = dateStoryProvider;
        }
        private void Awake()
        {
            virtualCameraController.Init();
        }

        public override void StartDialogue(Queue<DatePhrase> phrasesQueue)
        {
            base.StartDialogue(phrasesQueue);
            
            _dateSoundController.Init(_lastPhrase.DateID);
            
            virtualCameraController.SetDate(_lastPhrase.DateID);
            ApplyPhrase(_lastPhrase, true);
            SetSpeakersViews(_lastPhrase);
            _overView.StartView();
        }

        public override void ApplyPhrase(DatePhrase phrase, bool isFirstTime = false)
        {
             if (Application.isPlaying)
                _dateSoundController.TryPlayStepSounds(phrase.Step);
             virtualCameraController.Play(phrase.Step);
            
            _phraseView.ApplyPhrase(phrase);
            _overView.ApplyView(phrase.CharacterID, isFirstTime);
            
            _backgroundView.ResetAnimations();
            
            if (isFirstTime)
            {
                _backgroundView.ApplyBackgroundFirstTime(phrase.BackgroundData);
                ApplyCharacters(phrase, true);
                return;
            }

            if (_backgroundView.Source != phrase.BackgroundData)//Если задники отличаются, необходимо поменять через фейд
            {
                var backgroundChangeSequence = _backgroundView.ApplyBackground(phrase.BackgroundData, phrase.UseFlash);

                backgroundChangeSequence.onComplete += () =>
                {
                    ApplyCharacters(phrase, false);
                };
            }
        }
        
        private void ApplyCharacters(DatePhrase phrase, bool isFirstTime)
        {
            if (_speakersView.HasSpeakers(phrase.CharactersVisible))
            {
                //Если не были проинициализированы нужные девочки, инитим
                _speakersView.InitSpeakers(phrase.CharactersVisible);
                SetSpeakersViews(_lastPhrase);
            }

            var hasCharacters = !phrase.CharactersVisible.IsNullOrEmpty();

            if (hasCharacters)
            {
                _speakersView.ApplySpeaker(phrase.CharacterID, isFirstTime);
            }
        }

        public void SetSpeakersViews(DatePhrase phrase)
        {
            var visibleCharacters = Enumerable.Range(0, phrase.CharactersVisible.GetLength(0))
                .Select(x=> phrase.CharactersVisible[x,0]);
            _speakersView.SetSpeakersViews(_dateStoryProvider.GetMultiple(visibleCharacters, phrase.CharactersView));
        }
    }
}