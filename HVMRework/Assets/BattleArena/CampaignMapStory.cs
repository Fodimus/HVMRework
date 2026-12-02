using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Campaign;
using UnityEngine;
namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        float nextBookClock;
        bool bookOnChapter;
        static readonly string[] ForbiddenBookDialogue =
        {
            "Книга на адском наречии, хм..",
            "Вам никогда не проникнуть в тайны этого фолианта!",
            "Да? А я, кажется, знаю, кто может нам помочь!"
        };

        void ShowBookOnMap()
        {
            int page = progress.Profile.forbiddenBookIntroduction;
            if (page < 1 || progress.SecretMissionSecondsLeft<=0) return;
            bool onChapter = current == Screen.Campaign;
            if (page>=4 && progress.Profile.forbiddenBookOpenWindow==2)
            {
                OpenSecretReader(onChapter,Math.Max(1,progress.Profile.forbiddenBookChapter));
                return;
            }
            if (page>=4 && progress.Profile.forbiddenBookOpenWindow==1)
            {
                OpenSecretMission(onChapter);
                return;
            }
            if (page >= 5)
            {
                view.EpisodeMapPart.AddSecretMissionShortcut(progress.SecretMissionSecondsLeft,()=>OpenSecretMission(onChapter));
                return;
            }
            if (page == 4)
            {
                OpenSecretMission(onChapter);
                return;
            }
            current = Screen.MapStory;
            view.EpisodeModalPart.ShowMapStoryLine(page == 2, ForbiddenBookDialogue[page-1], () =>
            {
                if (current != Screen.MapStory || progress.Profile.forbiddenBookIntroduction != page) return;
                progress.AcknowledgeBookIntroduction(page);
                if (page == 3) view.EpisodeModalPart.CloseEpisodeModal();
                current = onChapter ? Screen.Campaign : Screen.World;
                ShowBookOnMap();
            });
        }

        void OpenSecretMission(bool onChapter)
        {
            if (progress.SecretMissionSecondsLeft<=0)
            {
                if (onChapter) ShowCampaign(); else ShowWorldMap();
                return;
            }
            bookOnChapter=onChapter;
            progress.RememberBookWindow(1);
            current = Screen.SecretMission;
            view.SecretMissionPart.ShowSecretMission(progress.SecretMissionStars, progress.Profile.HasBookReward,
                () =>
                {
                    if (current != Screen.SecretMission) return;
                    progress.RememberBookWindow(0);
                    if (onChapter) ShowCampaign(); else ShowWorldMap();
                },
                chapter =>
                {
                    if (current != Screen.SecretMission) return;
                    OpenSecretReader(onChapter,chapter);
                },
                threshold =>
                {
                    if (current != Screen.SecretMission) return;
                    var receipt=progress.ClaimBookReward(threshold);
                    void Return()
                    {
                        if (onChapter) DrawChapterMap(); else DrawWorldMap();
                        OpenSecretMission(onChapter);
                    }
                    if (receipt==null) Return();
                    else view.SecretMissionPart.ShowBookChestLoot(ProfileText(),receipt.chestId,progress.Profile.gems,ChestLootRows(receipt.rewards),Return);
                });
        }

        void OpenSecretReader(bool onChapter,int chapter)
        {
            if (progress.SecretMissionSecondsLeft<=0)
            {
                if (onChapter) ShowCampaign(); else ShowWorldMap();
                return;
            }
            bookOnChapter=onChapter;
            int readable=StoryBookCatalog.Load().CanOpen(chapter,progress.SecretMissionStars)?chapter:1;
            progress.RememberBookWindow(2,readable);
            current=Screen.SecretBook;
            view.SecretBookPart.ShowSecretBook(readable,progress.SecretMissionStars,turned=>
            {
                if (current==Screen.SecretBook) progress.RememberBookWindow(2,turned);
            },CloseSecretReader);
        }

        void CloseSecretReader()
        {
            if (current!=Screen.SecretBook) return;
            if (bookOnChapter) DrawChapterMap(); else DrawWorldMap();
            OpenSecretMission(bookOnChapter);
        }

        void UpdateSecretMissionClock()
        {
            if (current is Screen.SecretMission or Screen.SecretBook)
            {
#if ENABLE_INPUT_SYSTEM
                bool back=UnityEngine.InputSystem.Keyboard.current?.escapeKey.wasPressedThisFrame==true;
#else
                bool back=Input.GetKeyDown(KeyCode.Escape);
#endif
                if (back)
                {
                    if (current==Screen.SecretBook) CloseSecretReader(); else view.SecretMissionPart.BackFromSecretMission();
                    return;
                }
            }
            if (Time.unscaledTime<nextBookClock || progress.Profile.forbiddenBookStartedAt<=0) return;
            nextBookClock=Time.unscaledTime+1f;
            long remaining=progress.SecretMissionSecondsLeft;
            if (current is Screen.World or Screen.Campaign) view.EpisodeMapPart.UpdateSecretMissionShortcut(remaining);
            else if (remaining==0 && (current is Screen.SecretMission or Screen.SecretBook
                || (current==Screen.MapStory && (progress.Profile.forbiddenBookIntroduction is >= 1 and <= 3))))
            {
                view.SecretMissionPart.CloseSecretMission();
                if (current==Screen.MapStory) { view.EpisodeModalPart.CloseEpisodeModal(); ShowCampaign(); }
                else if (bookOnChapter) ShowCampaign(); else ShowWorldMap();
            }
        }

        void ShowSideIntroduction()
        {
            current = Screen.MapStory;
            int line = progress.Profile.sideIntroductionLinesRead;
            string text = line == 0
                ? "Никогда не видел, чтобы кто-нибудь так сражался! Пора выбирать, на чьей ты стороне!"
                : "Приготовься узнать это!";
            view.EpisodeModalPart.ShowMapStoryLine(line == 0, text, () =>
            {
                if (current != Screen.MapStory || progress.Profile.sideIntroductionLinesRead != line) return;
                progress.AcknowledgeSideIntroduction(line);
                if (progress.HasSideIntroduction) ShowSideIntroduction();
                else
                {
                    view.EpisodeModalPart.CloseEpisodeModal();
                    ReturnToMap();
                }
            });
        }
    }
}
