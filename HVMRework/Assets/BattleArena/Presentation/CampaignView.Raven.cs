using System.Collections;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public void ShowRavenImpact(int skillId, bool targetAllied, int targetIndex)
        {
            if ((skillId != 42 && skillId != 43) || screenType != "Battle" || !effects || !isActiveAndEnabled) return;
            var team = targetAllied ? allied : hostile;
            if (targetIndex < 0 || targetIndex >= team.Count) return;
            var texture = Art("Effects/RavenImpact" + skillId);
            if (texture) StartCoroutine(PlayRavenImpact(team[targetIndex], texture, skillId == 42 ? 2f : 1.6667f));
        }

        public void ShowNosferatuBats(bool targetAllied, int targetIndex)
        {
            if (screenType != "Battle" || !effects || !isActiveAndEnabled) return;
            var team = targetAllied ? allied : hostile;
            if (targetIndex < 0 || targetIndex >= team.Count) return;
            // The target effect is itself a flock. Repeated picks share the same artwork on that recipient.
            string name = "BatImpact7002-" + (targetAllied ? "ally-" : "enemy-") + targetIndex;
            if (effects.Find(name)) return;
            var texture = Art("Effects/BatImpact7002");
            if (texture) StartCoroutine(PlayRavenImpact(team[targetIndex], texture, 1.3333f, name));
        }

        IEnumerator PlayRavenImpact(BattleToken target, Texture2D texture, float duration, string effectName = null)
        {
            var layer = effects;
            int wave = drawnWave;
            float side = target.BodyHeight * 1.65f;
            var sprite = Picture(layer, effectName ?? texture.name, 0, 0, side, side, texture);
            var rect = sprite.rectTransform;
            rect.pivot = new Vector2(.5f, .5f);
            for (float elapsed = 0; elapsed < duration; elapsed += Time.deltaTime)
            {
                if (!sprite || !target.Root || !layer || !layer.gameObject.activeInHierarchy || drawnWave != wave) break;
                int frame = Mathf.Min(15, (int)(16 * elapsed / duration));
                sprite.uvRect = new Rect(frame % 4 * .25f, (3 - frame / 4) * .25f, .25f, .25f);
                rect.anchoredPosition = new Vector2(target.StartX, -target.StartY);
                yield return null;
            }
            if (sprite) Destroy(sprite.gameObject);
        }
    }
}
