using GreenT.Modules.Saves;
using System;
using GreenT.Modules.Configs;
using UnityEngine;
using Zenject;

namespace GreenT.Modules.Dates.Editor
{
    public class DateBuyDateView : MonoBehaviour
    {
        private int price;
        private int dateId;
        private Sprite img;

        private DateWindow _dateWindow;
        private IDateConfigService _dateConfigService;
        private SaveController _saveController;
        private DateUnlockService _dateUnlockService;
        private DateController _dateController;

        [Inject]
        private void Init(DateWindow dateWindow, IDateConfigService dateConfigService, SaveController saveController,
        DateUnlockService dateUnlockService, DateController dateController)
        {
            _dateConfigService = dateConfigService;
            _dateWindow = dateWindow;
            _saveController = saveController;
            _dateUnlockService = dateUnlockService;
            _dateController = dateController;
        }

        public void SetData(int price, int dateId, Sprite img)
        {
            this.price = price;
            this.dateId = dateId;
            this.img = img;
        }
        public void OnBuyDateClick()
        {
            // if (_currencyDataHandler.Data.Spend(new CurrencySpendArgs(price)))
            // {
                StartDate();
            // }
        }

        private void StartDate()
        {
            var date = _dateConfigService.GetDate(dateId);

            if (date == null)
            {
                throw new NullReferenceException($"No date with such id: {dateId}").LogException();
            }

            _dateUnlockService.Unlock(date);
            _saveController.SaveToLocal();

            _dateWindow.SetFinalImage(img);

            _dateController.OnDateCompleted += dateCompleted;
            _dateController.StartDate(date);
        }

        private void dateCompleted()
        {
            _dateController.OnDateCompleted -= dateCompleted;
            _dateWindow.ActivateFinalImage();
        }
    }
}
