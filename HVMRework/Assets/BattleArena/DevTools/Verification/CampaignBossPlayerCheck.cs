#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignBossPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBossPlayerCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator CampaignBossScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Stage3");
            var profile = core.Saved();
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage3") && !profile.completedStages.Contains(3),
                "The fixture must have cleared stage 2 and be ready for its first stage 3 battle.");
            CampaignPlayerCheck.Click("Stage1");
            yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            CampaignPlayerCheck.Require(GameObject.Find("Portrait19"), "Stage 1 did not show the Dark Lord.");
            CampaignPlayerCheck.Click("Close");
            yield return CampaignPlayerCheck.AwaitButton("Stage3");
            CampaignPlayerCheck.Click("Stage3");
            yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            CampaignPlayerCheck.Require(GameObject.Find("Portrait10") && GameObject.Find("Boss"), "Stage 3 boss preview missing.");
            yield return new WaitForEndOfFrame();
            core.Capture("campaign-boss-preview.png");
            CampaignPlayerCheck.Click("EpisodeSelectSquad"); yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            bool sawFinalWave = false;
            float end = Time.realtimeSinceStartup + 140;
            Time.timeScale = 4;
            try
            {
                while (!CampaignPlayerCheck.ButtonNamed("Next") && !CampaignPlayerCheck.ButtonNamed("Retry") && Time.realtimeSinceStartup < end)
                {
                    if (CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext")) CampaignPlayerCheck.Click("EpisodeDialogNext");
                    if (!sawFinalWave && global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle?.WaveNumber==3 && GameObject.Find("EnemyStatus3"))
                    {
                        var hunter = GameObject.Find("Enemy3");
                        var ordinary = GameObject.Find("Enemy0");
                        var plate = GameObject.Find("EnemyStatus3");
                        CampaignPlayerCheck.Require(hunter && ordinary && plate && global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle.Enemies[3].UnitId==10,
                            "Boss formation slot changed.");
                        float bossHeight = ((RectTransform)hunter.transform).rect.height;
                        float normalHeight = ((RectTransform)ordinary.transform).rect.height;
                        CampaignPlayerCheck.Require(bossHeight > 1.25f * normalHeight, "The boss figure did not grow on the battlefield.");
                        sawFinalWave = true;
                        yield return new WaitForEndOfFrame();
                        core.Capture("campaign-boss-field.png");
                    }
                    foreach (int id in profile.team)
                        if (CampaignPlayerCheck.ButtonNamed("Ultimate" + id)) CampaignPlayerCheck.Click("Ultimate" + id);
                    yield return null;
                }
            }
            finally { Time.timeScale = 1; }
            CampaignPlayerCheck.Require(sawFinalWave && CampaignPlayerCheck.ButtonNamed("Next") && core.Saved().completedStages.Contains(3),
                "The fight against the first marked boss did not end in victory.");
        }

    }
}
#endif
