#if UNITY_EDITOR
using GreenT.Modules.Addressables;
using GreenT.Modules.Dates.Extensions;
#endif
using UnityEngine;

namespace GreenT.Modules.Dates
{
    [CreateAssetMenu(fileName = "DateStories", menuName = "GreenT/SlutSquad/Date/DateStories")]
    public class DateCharacterStories : BaseDateStories
    {
        private const string BundleName = "date/{0}/story/{1}";

        public int ViewID => _viewId;
        public int DateID => _dateId;

        public GameObject AnimationPrefab => animationPrefab;

        [SerializeField] private int _viewId;
        [SerializeField] private int _dateId;

#if UNITY_EDITOR
        private const string AddressablesGroup = "Dates_Stories";
        const string ALF = "ABCDEFGHIJKLMNOPQASTUWVXYZ";

        public void OnValidate()
        {
            if (Application.isPlaying) return;

            if (characterID > 0)
            {
                var label = string.Format(BundleName, _dateId, characterID);
                AddressableEditorUtility.AddAssetToGroup(this, AddressablesGroup, label, label);
            }

            if (animationPrefab == null)
                AssetsExtension.SetDefaultIfEmpty<GameObject>(this, out animationPrefab, "AnimatedStories_");
            if (storySprite == null)
                AssetsExtension.SetDefaultIfEmpty<Sprite>(this, out storySprite, "stories_");
            if (storySprite == null)
                AssetsExtension.SetDefaultIfEmpty<Sprite>(this, out storySprite, "stories");
            if (storySprite == null)
            {
                foreach (var letter in ALF)
                {
                    AssetsExtension.SetDefaultIfEmpty<Sprite>(this, out storySprite, "stories" + letter);
                    if (storySprite != null)
                        break;
                }
            }
        }
#endif
    }
}