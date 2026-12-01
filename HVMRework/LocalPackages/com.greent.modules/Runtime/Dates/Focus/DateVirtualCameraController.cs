using System.Linq;
using DG.Tweening;
using GreenT.Modules.Dates.Animations;
using UnityEngine;
using UnityEngine.Serialization;

namespace GreenT.Modules.Dates.Focus
{
    /// <summary>
    /// Класс, которого не должно существовать
    /// </summary>
    [ExecuteInEditMode]
    public class DateVirtualCameraController : DateAnimation
    {
        [FormerlySerializedAs("_focusRepository")] [SerializeField] private DatesCameraRepository cameraRepository;

        [SerializeField] private VirtualCameraController[] _focusControllers;//Нелучшее решение, чтобы не ломать стори и дейт контроллер

        private DateStepsCameraSettings _activeSettings;

#if UNITY_EDITOR
        public System.Action<Sequence> OnStartEditorPreview;
#endif

        public void Init()
        {
            // Инициализация контроллера виртуальных камер
        }

        public void SetDate(int dateId)
        {
            _activeSettings = cameraRepository.Dates.FirstOrDefault(x => x.DateID == dateId);
        }

        public Sequence Play(int stepId)
        {
            ResetToAnimStart();
            var sequence = base.Play();
            
            if (_activeSettings == null)
                return sequence;

            var stepSequence = _activeSettings.DateSteps.FirstOrDefault(x => x.StepID == stepId);

            if (stepSequence == null)
                return sequence;

            foreach (var sequenceElement in stepSequence.AnimationSequence)
            {
                sequence = sequence.Append(PlayAllFocusControllersOnStep(sequenceElement.Focus, sequenceElement.Path));
            }
#if UNITY_EDITOR
            OnStartEditorPreview?.Invoke(sequence);
#endif
            return sequence;
        }

        private Sequence PlayAllFocusControllersOnStep(FocusSettings focus, PathSettings path)
        {
            var sequence = DOTween.Sequence();

            foreach (var focusController in _focusControllers)
            {
                sequence.Join(focusController.Play(focus, path));
            }

            return sequence;
        }

        public override void ResetToAnimStart()
        {
            Stop();
            foreach (var focusController in _focusControllers)
            {
                focusController.ResetToAnimStart();
            }
        }

        public override void Stop(bool complete = false)
        {
            base.Stop(complete);
            foreach (var focusController in _focusControllers)
            {
                focusController.Stop(complete);
            }
        }
    }
}