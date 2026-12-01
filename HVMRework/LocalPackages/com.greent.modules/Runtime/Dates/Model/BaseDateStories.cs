using UnityEngine;

namespace GreenT.Modules.Dates
{
    public abstract class BaseDateStories : ScriptableObject
    {
        public int CharacterID => characterID;

        [SerializeField] protected int characterID;
        [SerializeField] protected GameObject animationPrefab;
        [SerializeField] protected Sprite storySprite;
    }
}
