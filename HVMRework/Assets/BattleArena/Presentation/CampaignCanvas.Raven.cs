using System.Collections;
using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class RavenPart
    {

        readonly CampaignCanvas core;
        internal RavenPart(CampaignCanvas core) => this.core = core;
        public void ShowRavenImpact(int skillId, bool targetAllied, int targetIndex)
        {
            if ((skillId != 42 && skillId != 43) || core.screenType != "Battle" || !core.CampaignBattleView.effects || !core.isActiveAndEnabled) return;
            var team = targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (targetIndex < 0 || targetIndex >= team.Count) return;
            var texture = core.Art("Effects/RavenImpact" + skillId);
            if (texture) PlayRavenImpact(team[targetIndex], texture, skillId == 42 ? 2f : 1.6667f, cancel: core.destroyCancellationToken).Forget();
        }

        public void ShowNosferatuBats(bool targetAllied, int targetIndex)
        {
            if (core.screenType != "Battle" || !core.CampaignBattleView.effects || !core.isActiveAndEnabled) return;
            var team = targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (targetIndex < 0 || targetIndex >= team.Count) return;
            // The target effect is itself a flock. Repeated picks share the same artwork on that recipient.
            string name = "BatImpact7002-" + (targetAllied ? "ally-" : "enemy-") + targetIndex;
            if (core.CampaignBattleView.effects.Find(name)) return;
            var texture = core.Art("Effects/BatImpact7002");
            if (texture) PlayRavenImpact(team[targetIndex], texture, 1.3333f, name, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask PlayRavenImpact(BattleToken target, Texture2D texture, float duration, string effectName = null, CancellationToken cancel = default)
        {
            var layer = core.CampaignBattleView.effects;
            int wave = core.CampaignBattleView.drawnWave;
            float side = target.BodyHeight * 1.65f;
            var sprite = UiWidgets.Picture(layer, effectName ?? texture.name, 0, 0, side, side, texture);
            var rect = sprite.rectTransform;
            rect.pivot = new Vector2(.5f, .5f);
            for (float elapsed = 0; elapsed < duration; elapsed += Time.deltaTime)
            {
                if (!sprite || !target.Root || !layer || !layer.gameObject.activeInHierarchy || core.CampaignBattleView.drawnWave != wave) break;
                int frame = Mathf.Min(15, (int)(16 * elapsed / duration));
                sprite.uvRect = new Rect(frame % 4 * .25f, (3 - frame / 4) * .25f, .25f, .25f);
                rect.anchoredPosition = new Vector2(target.StartX, -target.StartY);
                await Frames.Next(cancel);
            }
            if (sprite) global::UnityEngine.Object.Destroy(sprite.gameObject);
        }
    }
}
