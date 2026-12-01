using System;
using System.Collections.Generic;
using UnityEngine;
#if ENABLE_INPUT_SYSTEM
using UnityEngine.InputSystem;
#endif

namespace GreenT.Modules.Dates
{
    public abstract class BaseDialogueFlowController<TPhrase> : MonoBehaviour, IDisposable where TPhrase : Phrase
    {
        public bool IsLaunched { get; private set; }

        public event Action OnEnd;

        private Queue<TPhrase> _phrasesQueue;
        protected TPhrase _lastPhrase;

        [SerializeField] protected SpeakersView _speakersView;
        [SerializeField] protected OverView _overView;
        [SerializeField] protected PhraseView _phraseView;
        [SerializeField] protected ChoiceView _choiceView;
        [SerializeField] private GameObject _dialogueWindow;

        private bool _isListeningClicks;
        private bool _isWaitingForChoice;

        public virtual void StartDialogue(Queue<TPhrase> phrasesQueue)
        {
            if (_dialogueWindow != null && _dialogueWindow.activeSelf)
                return;

            IsLaunched = true;
            _isWaitingForChoice = false;
            _phrasesQueue = phrasesQueue;
            _lastPhrase = _phrasesQueue.Dequeue();

            if (_dialogueWindow != null)
                _dialogueWindow.SetActive(true);

            _isListeningClicks = true;
        }

        public abstract void ApplyPhrase(TPhrase phrase, bool isFirstTime = false);

        private void Update()
        {
            if (!_isListeningClicks || _isWaitingForChoice)
                return;

            if (WasAdvancePressedThisFrame())
                ApplyNextPhrase();
        }

        private static bool WasAdvancePressedThisFrame()
        {
#if ENABLE_INPUT_SYSTEM
            var pointer = Pointer.current;
            if (pointer != null && pointer.press.wasPressedThisFrame)
                return true;
#endif
#if ENABLE_LEGACY_INPUT_MANAGER
            if (Input.GetMouseButtonDown(0))
                return true;
#endif
            return false;
        }

        private void ApplyNextPhrase()
        {
            if (_lastPhrase.IsComplete)
            {
                if (_lastPhrase.HasChoices && _choiceView != null)
                {
                    ShowChoices();
                    return;
                }

                AdvanceToNextPhrase();
            }
            else
            {
                _phraseView.SkipPhraseTyping(_lastPhrase);
                _lastPhrase.Complete();
            }
        }

        private void ShowChoices()
        {
            _isWaitingForChoice = true;
            _choiceView.OnChoiceSelected += OnChoiceSelected;
            _choiceView.ShowChoices(_lastPhrase.ChoiceKeys);
        }

        private void OnChoiceSelected(int choiceIndex)
        {
            _choiceView.OnChoiceSelected -= OnChoiceSelected;
            _choiceView.HideChoices();
            _isWaitingForChoice = false;

            AdvanceToNextPhrase();
        }

        private void AdvanceToNextPhrase()
        {
            if (_phrasesQueue.Count == 0)
            {
                EndDialogue();
                return;
            }

            _lastPhrase = _phrasesQueue.Dequeue();
            ApplyPhrase(_lastPhrase, false);
        }

        public void EndDialogue()
        {
            _isListeningClicks = false;

            if (_isWaitingForChoice && _choiceView != null)
            {
                _choiceView.OnChoiceSelected -= OnChoiceSelected;
                _choiceView.HideChoices();
                _isWaitingForChoice = false;
            }

            if (_overView != null && _overView.HasFade())
            {
                _overView.EndView().onComplete += End;
            }
            else
            {
                End();
            }
        }

        private void End()
        {
            if (_dialogueWindow != null)
                _dialogueWindow.SetActive(false);

            IsLaunched = false;
            OnEnd?.Invoke();
        }

        private void OnDestroy()
        {
            Dispose();
        }

        public void Dispose()
        {
            _isListeningClicks = false;
            OnEnd = null;
        }
    }
}
