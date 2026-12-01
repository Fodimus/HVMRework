using DG.Tweening;
using UnityEngine;

namespace GreenT.Modules.Dates.Focus
{
    public class FocusAnimationController : MonoBehaviour
    {
        public Tween FocusOn(RectTransform target, FocusSettings focusSettings)
        {
            return target
                .DOScale(focusSettings.FocusPower, focusSettings.FocusAnimationDuration)
                .SetDelay(focusSettings.FocusDelay);
        }
    }
}