using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Campaign;
using UnityEngine;
namespace BattleArena
{
    internal sealed class CampaignMapStory
    {

        readonly CampaignScene core;
        internal CampaignMapStory(CampaignScene core) => this.core = core;
        internal float nextBookClock;
        internal bool bookOnChapter;
        internal         static readonly string[] ForbiddenBookDialogue =
        {
            "Книга на адском наречии, хм..",
            "Вам никогда не проникнуть в тайны этого фолианта!",
            "Да? А я, кажется, знаю, кто может нам помочь!"
        };

        internal void ShowBookOnMap()
        {
            int page = core.progress.Profile.forbiddenBookIntroduction;
            if (page < 1 || core.progress.CampaignMapStoryComponent.SecretMissionSecondsLeft<=0) return;
            bool onChapter = core.current == CampaignScreen.Campaign;
            if (page>=4 && core.progress.Profile.forbiddenBookOpenWindow==2)
            {
                OpenSecretReader(onChapter,Math.Max(1,core.progress.Profile.forbiddenBookChapter));
                return;
            }
            if (page>=4 && core.progress.Profile.forbiddenBookOpenWindow==1)
            {
                OpenSecretMission(onChapter);
                return;
            }
            if (page >= 5)
            {
                core.view.EpisodeMapPart.AddSecretMissionShortcut(core.progress.CampaignMapStoryComponent.SecretMissionSecondsLeft,()=>OpenSecretMission(onChapter));
                return;
            }
            if (page == 4)
            {
                OpenSecretMission(onChapter);
                return;
            }
            core.current = CampaignScreen.MapStory;
            core.view.EpisodeModalPart.ShowMapStoryLine(page == 2, ForbiddenBookDialogue[page-1], () =>
            {
                if (core.current != CampaignScreen.MapStory || core.progress.Profile.forbiddenBookIntroduction != page) return;
                core.progress.CampaignMapStoryComponent.AcknowledgeBookIntroduction(page);
                if (page == 3) core.view.EpisodeModalPart.CloseEpisodeModal();
                core.current = onChapter ? CampaignScreen.Campaign : CampaignScreen.World;
                ShowBookOnMap();
            });
        }

        internal void OpenSecretMission(bool onChapter)
        {
            if (core.progress.CampaignMapStoryComponent.SecretMissionSecondsLeft<=0)
            {
                if (onChapter) core.CampaignFlow.ShowCampaign(); else core.CampaignNavigation.ShowWorldMap();
                return;
            }
            bookOnChapter=onChapter;
            core.progress.CampaignMapStoryComponent.RememberBookWindow(1);
            core.current = CampaignScreen.SecretMission;
            core.view.SecretMissionPart.ShowSecretMission(core.progress.CampaignMapStoryComponent.SecretMissionStars, core.progress.Profile.PlayerJourneyCampaignMapStory.HasBookReward,
                () =>
                {
                    if (core.current != CampaignScreen.SecretMission) return;
                    core.progress.CampaignMapStoryComponent.RememberBookWindow(0);
                    if (onChapter) core.CampaignFlow.ShowCampaign(); else core.CampaignNavigation.ShowWorldMap();
                },
                chapter =>
                {
                    if (core.current != CampaignScreen.SecretMission) return;
                    OpenSecretReader(onChapter,chapter);
                },
                threshold =>
                {
                    if (core.current != CampaignScreen.SecretMission) return;
                    var receipt=core.progress.CampaignMapStoryComponent.ClaimBookReward(threshold);
                    void Return()
                    {
                        if (onChapter) core.CampaignFlow.DrawChapterMap(); else core.CampaignNavigation.DrawWorldMap();
                        OpenSecretMission(onChapter);
                    }
                    if (receipt==null) Return();
                    else core.view.SecretMissionPart.ShowBookChestLoot(core.CampaignFlow.ProfileText(),receipt.chestId,core.progress.Profile.gems,core.CampaignBossRaid.ChestLootRows(receipt.rewards),Return);
                });
        }

        internal void OpenSecretReader(bool onChapter,int chapter)
        {
            if (core.progress.CampaignMapStoryComponent.SecretMissionSecondsLeft<=0)
            {
                if (onChapter) core.CampaignFlow.ShowCampaign(); else core.CampaignNavigation.ShowWorldMap();
                return;
            }
            bookOnChapter=onChapter;
            int readable=StoryBookCatalog.Load().CanOpen(chapter,core.progress.CampaignMapStoryComponent.SecretMissionStars)?chapter:1;
            core.progress.CampaignMapStoryComponent.RememberBookWindow(2,readable);
            core.current=CampaignScreen.SecretBook;
            core.view.SecretBookPart.ShowSecretBook(readable,core.progress.CampaignMapStoryComponent.SecretMissionStars,turned=>
            {
                if (core.current==CampaignScreen.SecretBook) core.progress.CampaignMapStoryComponent.RememberBookWindow(2,turned);
            },CloseSecretReader);
        }

        internal void CloseSecretReader()
        {
            if (core.current!=CampaignScreen.SecretBook) return;
            if (bookOnChapter) core.CampaignFlow.DrawChapterMap(); else core.CampaignNavigation.DrawWorldMap();
            OpenSecretMission(bookOnChapter);
        }

        internal void UpdateSecretMissionClock()
        {
            if (core.current is CampaignScreen.SecretMission or CampaignScreen.SecretBook)
            {
#if ENABLE_INPUT_SYSTEM
                bool back=UnityEngine.InputSystem.Keyboard.current?.escapeKey.wasPressedThisFrame==true;
#else
                bool back=Input.GetKeyDown(KeyCode.Escape);
#endif
                if (back)
                {
                    if (core.current==CampaignScreen.SecretBook) CloseSecretReader(); else core.view.SecretMissionPart.BackFromSecretMission();
                    return;
                }
            }
            if (Time.unscaledTime<nextBookClock || core.progress.Profile.forbiddenBookStartedAt<=0) return;
            nextBookClock=Time.unscaledTime+1f;
            long remaining=core.progress.CampaignMapStoryComponent.SecretMissionSecondsLeft;
            if (core.current is CampaignScreen.World or CampaignScreen.Campaign) core.view.EpisodeMapPart.UpdateSecretMissionShortcut(remaining);
            else if (remaining==0 && (core.current is CampaignScreen.SecretMission or CampaignScreen.SecretBook
                || (core.current==CampaignScreen.MapStory && (core.progress.Profile.forbiddenBookIntroduction is >= 1 and <= 3))))
            {
                core.view.SecretMissionPart.CloseSecretMission();
                if (core.current==CampaignScreen.MapStory) { core.view.EpisodeModalPart.CloseEpisodeModal(); core.CampaignFlow.ShowCampaign(); }
                else if (bookOnChapter) core.CampaignFlow.ShowCampaign(); else core.CampaignNavigation.ShowWorldMap();
            }
        }

        internal void ShowSideIntroduction()
        {
            core.current = CampaignScreen.MapStory;
            int line = core.progress.Profile.sideIntroductionLinesRead;
            string text = line == 0
                ? "Никогда не видел, чтобы кто-нибудь так сражался! Пора выбирать, на чьей ты стороне!"
                : "Приготовься узнать это!";
            core.view.EpisodeModalPart.ShowMapStoryLine(line == 0, text, () =>
            {
                if (core.current != CampaignScreen.MapStory || core.progress.Profile.sideIntroductionLinesRead != line) return;
                core.progress.CampaignMapStoryComponent.AcknowledgeSideIntroduction(line);
                if (core.progress.CampaignMapStoryComponent.HasSideIntroduction) ShowSideIntroduction();
                else
                {
                    core.view.EpisodeModalPart.CloseEpisodeModal();
                    core.CampaignNavigation.ReturnToMap();
                }
            });
        }
    }
}
