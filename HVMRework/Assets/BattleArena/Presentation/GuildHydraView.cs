using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class GuildHydraView
    {

        readonly CampaignCanvas core;
        internal GuildHydraView(CampaignCanvas core) => this.core = core;
        public  Action HydraRequested, HydraStartEvent, HydraOpenChest, HydraClaim, HydraSelect, HydraResume, HydraLast, HydraArena, HydraToggleAuto, HydraRanking;

        public void ShowHydra(HydraState state, int teamLevel, Texture2D portrait, string notice, bool busy, int chestCount)
        {
            core.Open("GuildHydra");
            UiWidgets.Picture(core.screen,"Lair",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.CampaignBattleView.LoadField("bg_ch_2_st_6"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(9,18,26,150));
            core.UiWidgets.TopBar("Гильдейская Гидра","Отряд · ур. "+teamLevel,true);
            var mine = UiWidgets.Box(core.screen,"HydraPersonal",36,110,726,663,CampaignCanvas.Panel).rectTransform;
            if (portrait) UiWidgets.Picture(mine,"HydraPortrait",25,22,118,118,portrait,true);
            core.UiWidgets.Label(mine,"BossName","Гидра",157,24,542,61,40,CampaignCanvas.Paper,bold:true);
            string status = state?.status == "active" ? "До " + DateTimeOffset.FromUnixTimeSeconds(state.closesAtUnixSeconds)
                .ToLocalTime().ToString("dd.MM HH:mm") : state?.status == "finished" ? "Событие завершено" : "Событие ещё не началось";
            core.UiWidgets.Label(mine,"EventStatus",state == null ? "" : status,159,90,540,41,23,CampaignCanvas.Gold);
            core.UiWidgets.Label(mine,"Rules","Каждая атака начинается с первого уровня. Герои могут участвовать один раз за событие.",25,151,670,93,24,CampaignCanvas.Paper);
            if (!string.IsNullOrEmpty(notice)) core.UiWidgets.Label(mine,"HydraNotice",notice,25,248,670,98,21,CampaignCanvas.Gold);
            core.UiWidgets.ActionButton(mine,"HydraRefresh","Обновить",25,590,217,53,()=>HydraRequested?.Invoke(),!busy);
            if (state == null || busy) return;

            bool active = state.status == "active";
            bool enoughLevel = teamLevel >= state.requiredTeamLevel;
            bool resumable = state.active?.status == "active";
            string requirement = !enoughLevel ? $"Открывается на уровне отряда {state.requiredTeamLevel}."
                : active && !state.eligible ? "Принять участие смогут игроки, состоявшие в гильдии на момент старта."
                : active ? $"Атак в запасе: {state.attemptsLeft} / {state.maxAttempts}. Использовано героев: {state.usedHeroIds?.Length ?? 0}."
                : state.nextRoundAtUnixSeconds > 0 ? "Ваша гильдия сможет участвовать в следующем событии."
                : !state.leader ? "Событие открывает глава гильдии." : "";
            if (string.IsNullOrEmpty(notice)) core.UiWidgets.Label(mine,"HydraEntry",requirement,25,246,674,69,22,CampaignCanvas.Paper);
            if (!active && state.leader && enoughLevel && state.nextRoundAtUnixSeconds == 0)
                core.UiWidgets.ActionButton(mine,"HydraStartEvent","Начать событие",25,329,670,68,()=>HydraStartEvent?.Invoke(),true,true);
            if (active && state.eligible)
            {
                bool haveUnused = (state.rosterHeroIds?.Length ?? 0) - (state.usedHeroIds?.Length ?? 0) >= state.minHeroes;
                bool mayChoose = state.attemptsLeft > 0 && haveUnused;
                if (resumable)
                    core.UiWidgets.ActionButton(mine,"HydraResume","Продолжить атаку",25,329,670,68,()=>HydraResume?.Invoke(),true,true);
                else
                    core.UiWidgets.ActionButton(mine,"HydraPickSquad",!haveUnused ? "Все герои уже участвовали" :
                        state.attemptsLeft == 0 ? "Для атаки нужен сундук арены" : "Выбрать отряд",
                        25,329,670,68,()=>HydraSelect?.Invoke(),mayChoose,mayChoose);
                int arenaChests = state.arenaChestMatchIds?.Length ?? 0;
                if (arenaChests > 0)
                    core.UiWidgets.ActionButton(mine,"HydraOpenArenaChest",$"Открыть сундук арены · доступно {arenaChests}",25,411,670,60,
                        ()=>HydraOpenChest?.Invoke(),state.attemptsLeft<state.maxAttempts,!mayChoose && !resumable);
                else
                    core.UiWidgets.ActionButton(mine,"HydraVisitArena","На арену за сундуком",25,411,670,60,()=>HydraArena?.Invoke(),true,!mayChoose && !resumable);
            }
            if (state.last?.status == "finished")
                core.UiWidgets.ActionButton(mine,"HydraLastAttack","Итог последней атаки",258,590,437,53,()=>HydraLast?.Invoke());

            var guild = UiWidgets.Box(core.screen,"HydraGuild",785,110,616,663,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(guild,"Alliance","Вклад гильдии",20,16,578,67,34,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.Label(guild,"GuildSouls",$"Души: {state.souls}   ·   Уровень сундука: {state.chestLevel}",20,91,578,55,22,CampaignCanvas.Gold);
            var members = (state.members ?? Array.Empty<HydraMember>()).OrderByDescending(m=>m.souls).ThenByDescending(m=>m.damage).ToArray();
            var list = core.UiWidgets.Scroll(guild,"HydraMembers",20,160,576,292,members.Length*67);
            for (int i=0; i<members.Length; i++)
            {
                var m = members[i];
                var row = UiWidgets.Box(list.content,"Member"+i,0,i*67,566,59,CampaignCanvas.PanelLight).rectTransform;
                core.UiWidgets.Label(row,"Name",m.displayName,11,2,308,53,21,CampaignCanvas.Paper);
                core.UiWidgets.Label(row,"Contribution",$"{m.damage:N0} урона\n{m.souls} душ",321,1,230,55,17,CampaignCanvas.Muted,TextAnchor.MiddleRight);
            }
            core.UiWidgets.Label(guild,"ChestInventory","Получено сундуков Гидры: "+chestCount,20,452,573,54,22,CampaignCanvas.Paper);
            if (state.rankings?.Length > 0)
                core.UiWidgets.ActionButton(guild,"HydraRanking","Рейтинг гильдий",20,514,576,48,()=>HydraRanking?.Invoke());
            if (state.unclaimedEventIds?.Length > 0)
                core.UiWidgets.ActionButton(guild,"HydraClaimChest","Забрать сундук Гидры",20,576,576,65,()=>HydraClaim?.Invoke(),true,true);
        }

        public void ShowHydraResult(HydraAttempt receipt, int guildSouls)
        {
            core.Open("HydraAttackResult");
            UiWidgets.Picture(core.screen,"Lair",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.CampaignBattleView.LoadField("bg_ch_2_st_6"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(9,18,26,159));
            core.UiWidgets.TopBar("Гильдейская Гидра","Итог атаки",true);
            var panel = UiWidgets.Box(core.screen,"Receipt",341,162,758,510,CampaignCanvas.Panel).rectTransform;
            core.UiWidgets.Label(panel,"Heading","Атака завершена",31,27,696,72,44,CampaignCanvas.Paper,TextAnchor.MiddleCenter,true);
            core.UiWidgets.Label(panel,"CreditedDamage",$"Зачтено урона: {receipt.creditedDamage:N0}",43,125,669,57,29,CampaignCanvas.Gold);
            core.UiWidgets.Label(panel,"ReachedLevel","Достигнут уровень Гидры: "+receipt.reachedLevel,43,194,669,54,24,CampaignCanvas.Paper);
            core.UiWidgets.Label(panel,"EarnedSouls",$"Заработано душ: {receipt.souls}   ·   У гильдии: {guildSouls}",43,259,669,63,24,CampaignCanvas.Paper);
            core.UiWidgets.ActionButton(panel,"HydraReturn","К событию гильдии",88,381,582,68,()=>HydraRequested?.Invoke(),true,true);
        }
    }
}
