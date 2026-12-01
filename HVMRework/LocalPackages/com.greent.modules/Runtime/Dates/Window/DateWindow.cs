using System;
using GreenT.Modules.Dates.Editor;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    public class DateWindow : MonoBehaviour
    {
        private const int _bottomPanelSortingOrder = 123;
        
        [field: SerializeField] public DateFlowController DateFlowController { get; private set; }

        [SerializeField] private DateFinalImageView _finalImageView;

        [SerializeField] private DateBuyDateView _buyDateView;
        [SerializeField] private GameObject _selectDate;
        [SerializeField] private GameObject _selectGirl;
        [Space]
        [SerializeField] private Canvas _canvas;
        
        public void ActivateFinalImage()
        {
            _finalImageView.gameObject.SetActive(true);
        }

        public void SetFinalImage(Sprite sprite)
        {
            _finalImageView.SetFinalImage(sprite);
        }

        public void SetSelectGirl()
        {
            _selectGirl.SetActive(true);
            _selectDate.SetActive(false);
        }

        public void ShowBuyDate(int dateId, int price, Sprite img)
        {
            _canvas.sortingOrder = _bottomPanelSortingOrder + 1;
            _buyDateView.gameObject.SetActive(true);
            _buyDateView.SetData(price, dateId, img);
        }

        public void SetSortingOrderBelowBottomPanel()
        {
            _canvas.sortingOrder = _bottomPanelSortingOrder - 1;
        }

        public void SetSortingOrderAboveBottomPanel()
        {
            _canvas.sortingOrder = _bottomPanelSortingOrder + 1;
        }

        public void ResetWindows()
        {
            SetSortingOrderBelowBottomPanel();
            _selectDate.gameObject.SetActive(false);
        }
        
        private void OnEnable()
        {
            ResetWindows();
        }
    }
}