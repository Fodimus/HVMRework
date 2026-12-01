using GreenT.Modules.Dates.Animations;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    public class DateLoadingWindow : MonoBehaviour
    {
        [SerializeField] private DateAnimation _loadingAnimation;
        [SerializeField] private DateAnimation _heartbeatAnimation;

        private void OnEnable()
        {
            if (_heartbeatAnimation != null)
            {
                _heartbeatAnimation.ResetToAnimStart();
                _heartbeatAnimation.Play();
            }

            if (_loadingAnimation != null)
            {
                _loadingAnimation.ResetToAnimStart();
                _loadingAnimation.Play();
            }
        }

        private void OnDisable()
        {
            if (_heartbeatAnimation != null)
            {
                _heartbeatAnimation.Stop(false);
            }

            if (_loadingAnimation != null)
            {
                _loadingAnimation.Stop(false);
            }
        }
    }
}