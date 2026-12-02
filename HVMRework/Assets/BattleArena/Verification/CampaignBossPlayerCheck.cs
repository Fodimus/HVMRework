#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator CampaignBossScenario()
        {
            yield return AwaitButton("Stage3");
            var profile = Saved();
            Require(ButtonNamed("Stage3") && !profile.completedStages.Contains(3),
                "The fixture must have cleared stage 2 and be ready for its first stage 3 battle.");
            Click("Stage1");
            yield return AwaitButton("EpisodeSelectSquad");
            Require(GameObject.Find("Portrait19"), "Stage 1 did not show the Dark Lord.");
            Click("Close");
            yield return AwaitButton("Stage3");
            Click("Stage3");
            yield return AwaitButton("EpisodeSelectSquad");
            Require(GameObject.Find("Portrait10") && GameObject.Find("Boss"), "Stage 3 boss preview missing.");
            yield return new WaitForEndOfFrame();
            Capture("campaign-boss-preview.png");
            Click("EpisodeSelectSquad"); yield return AwaitButton("StartBattle"); Click("StartBattle");
            bool sawFinalWave = false;
            float end = Time.realtimeSinceStartup + 140;
            Time.timeScale = 4;
            try
            {
                while (!ButtonNamed("Next") && !ButtonNamed("Retry") && Time.realtimeSinceStartup < end)
                {
                    if (ButtonNamed("EpisodeDialogNext")) Click("EpisodeDialogNext");
                    if (!sawFinalWave && FindFirstObjectByType<CampaignGame>().CampaignCombatEnergyCheck.CombatCheckBattle?.WaveNumber==3 && GameObject.Find("EnemyStatus3"))
                    {
                        var hunter = GameObject.Find("Enemy3");
                        var ordinary = GameObject.Find("Enemy0");
                        var plate = GameObject.Find("EnemyStatus3");
                        Require(hunter && ordinary && plate && FindFirstObjectByType<CampaignGame>().CampaignCombatEnergyCheck.CombatCheckBattle.Enemies[3].UnitId==10,
                            "Boss formation slot changed.");
                        float bossHeight = ((RectTransform)hunter.transform).rect.height;
                        float normalHeight = ((RectTransform)ordinary.transform).rect.height;
                        Require(bossHeight > 1.25f * normalHeight, "The boss figure did not grow on the battlefield.");
                        sawFinalWave = true;
                        yield return new WaitForEndOfFrame();
                        Capture("campaign-boss-field.png");
                    }
                    foreach (int id in profile.team)
                        if (ButtonNamed("Ultimate" + id)) Click("Ultimate" + id);
                    yield return null;
                }
            }
            finally { Time.timeScale = 1; }
            Require(sawFinalWave && ButtonNamed("Next") && Saved().completedStages.Contains(3),
                "The fight against the first marked boss did not end in victory.");
        }

    }
}
#endif
