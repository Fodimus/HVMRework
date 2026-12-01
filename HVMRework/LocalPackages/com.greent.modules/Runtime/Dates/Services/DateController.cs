using System;
using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Dates.Extensions;
using UnityEngine;
using Zenject;

namespace GreenT.Modules.Dates
{
    public class DateController : IInitializable, IDisposable
    {
        public Action OnDateCompleted;
        public event Action<Date> DateCompleted;

        private readonly DateLoadingWindow _loadingWindow;
        private readonly DateWindow _dateWindow;
        private readonly DateLoadService _dateLoadService;
        private readonly DateUnloadService _dateUnloadService;

        private readonly CancellationTokenSource _lifetimeCts = new();
        private CancellationTokenSource _activeDateCts;
        private DateFlowController _dateFlowController;
        private bool _disposed;

        public DateController(
            DateLoadingWindow loadingWindow,
            DateWindow dateWindow,
            DateLoadService dateLoadService,
            DateUnloadService dateUnloadService)
        {
            _loadingWindow = loadingWindow;
            _dateWindow = dateWindow;
            _dateLoadService = dateLoadService;
            _dateUnloadService = dateUnloadService;
        }

        public void Initialize() { }

        public void StartDate(Date date)
        {
            if (date == null || _disposed) return;
            StartDateAsync(date, _lifetimeCts.Token).Forget();
        }

        public async UniTask StartDateAsync(Date date, CancellationToken cancellationToken = default)
        {
            if (date == null) throw new ArgumentNullException(nameof(date));
            if (_disposed) throw new ObjectDisposedException(nameof(DateController));

            CancelActiveDate();
            _activeDateCts = CancellationTokenSource.CreateLinkedTokenSource(_lifetimeCts.Token, cancellationToken);
            var token = _activeDateCts.Token;

            OpenLoadingWindow();
            try
            {
                await _dateLoadService.LoadDate(date, token);
            }
            catch (OperationCanceledException)
            {
                CloseLoadingWindow();
                return;
            }
            catch (Exception ex)
            {
                CloseLoadingWindow();
                Debug.LogError($"[Dates] Failed to load date {date.ID}: {ex.Message}");
                throw;
            }

            CloseLoadingWindow();
            await RunDialogueFlowAsync(date, token);
        }

        public void TutorDateInitialize(Date firstDate)
        {
            if (firstDate == null || _disposed) return;
            if (firstDate.State is EntityStatus.Complete or EntityStatus.Rewarded)
                return;

            CancelActiveDate();
            _activeDateCts = CancellationTokenSource.CreateLinkedTokenSource(_lifetimeCts.Token);
            RunDialogueFlowAsync(firstDate, _activeDateCts.Token).Forget();
        }

        private async UniTask RunDialogueFlowAsync(Date date, CancellationToken token)
        {
            if (_dateFlowController == null)
                _dateFlowController = _dateWindow.DateFlowController;

            ResetDatePhrases(date);

            var tcs = new UniTaskCompletionSource();
            void HandleEnd() => tcs.TrySetResult();

            _dateFlowController.OnEnd += HandleEnd;
            try
            {
                _dateFlowController.StartDialogue(new Queue<DatePhrase>(date.Steps));
                using (token.Register(() => tcs.TrySetCanceled(token)))
                {
                    await tcs.Task;
                }
            }
            catch (OperationCanceledException)
            {
                if (_dateFlowController != null && _dateFlowController.IsLaunched)
                    _dateFlowController.EndDialogue();
                return;
            }
            finally
            {
                if (_dateFlowController != null)
                    _dateFlowController.OnEnd -= HandleEnd;
            }

            CompleteDate(date);
        }

        private void OpenLoadingWindow()
        {
            if (_loadingWindow != null)
                _loadingWindow.gameObject.SetActive(true);
        }

        private void CloseLoadingWindow()
        {
            if (_loadingWindow != null)
                _loadingWindow.gameObject.SetActive(false);
        }

        private void CompleteDate(Date date)
        {
            date.SetState(EntityStatus.Complete);
            OnDateCompleted?.Invoke();
            DateCompleted?.Invoke(date);
            ReleaseDateData(date);
        }

        private void ReleaseDateData(Date date)
        {
            _dateUnloadService.Unload(date);
        }

        private static void ResetDatePhrases(Date date)
        {
            foreach (var step in date.Steps)
            {
                step.Reset();
            }
        }

        private void CancelActiveDate()
        {
            if (_activeDateCts != null)
            {
                _activeDateCts.Cancel();
                _activeDateCts.Dispose();
                _activeDateCts = null;
            }
        }

        public void Dispose()
        {
            if (_disposed) return;
            _disposed = true;
            CancelActiveDate();
            _lifetimeCts.Cancel();
            _lifetimeCts.Dispose();
            DateCompleted = null;
            OnDateCompleted = null;
        }
    }
}
