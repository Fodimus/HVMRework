using GreenT.Modules.Configs;
using Newtonsoft.Json.Linq;
using System;
using TMPro;
using UnityEngine;
using UnityEngine.UI;
using Zenject;

namespace GreenT.Modules.Dates.Cheats
{
    public class DateCheat : MonoBehaviour
    {
        [SerializeField] private int dateId = 1;
        [SerializeField] private Button _startButton;

        private DateProvider _dateProvider;
        private DateController _dateController;

        private IDateConfigService _dateConfigService;

        [Inject]
        private void Init(DateProvider dateProvider, DateController dateController, IDateConfigService dateConfigService)
        {
            _dateProvider = dateProvider;
            _dateController = dateController;
            _dateConfigService = dateConfigService;
        }
        
        private void Start()
        {
            _startButton.onClick.AddListener(StartDate);
        }

        private void StartDate()
        {
            var date = _dateConfigService.GetDate(dateId);

            if (date == null)
            {
                throw new NullReferenceException($"No date with such id: {dateId}").LogException();
            }

            _dateController.StartDate(date);
        }

        private void OnDestroy()
        {
            _startButton.onClick.RemoveListener(StartDate);
        }
    }
}