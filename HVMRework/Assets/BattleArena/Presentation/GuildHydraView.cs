using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class GuildHydraView
    {

        readonly CampaignView core;
        internal GuildHydraView(CampaignView core) => this.core = core;
        public  Action HydraRequested, HydraStartEvent, HydraOpenChest, HydraClaim, HydraSelect, HydraResume, HydraLast, HydraArena, HydraToggleAuto, HydraRanking;

        public void ShowHydra(HydraState state, int teamLevel, Texture2D portrait, string notice, bool busy, int chestCount)
        {
            core.Open("GuildHydra");
            CampaignView.Picture(core.screen,"Lair",0,0,CampaignView.Width,CampaignView.Height,core.CampaignBattleView.LoadField("bg_ch_2_st_6"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(9,18,26,150));
            core.TopBar("Гильдейская Гидра","Отряд · ур. "+teamLevel,true);
            var mine = CampaignView.Box(core.screen,"HydraPersonal",36,110,726,663,CampaignView.Panel).rectTransform;
            if (portrait) CampaignView.Picture(mine,"HydraPortrait",25,22,118,118,portrait,true);
            core.Label(mine,"BossName","Гидра",157,24,542,61,40,CampaignView.Paper,bold:true);
            string status = state?.status == "active" ? "До " + DateTimeOffset.FromUnixTimeSeconds(state.closesAtUnixSeconds)
                .ToLocalTime().ToString("dd.MM HH:mm") : state?.status == "finished" ? "Событие завершено" : "Событие ещё не началось";
            core.Label(mine,"EventStatus",state == null ? "" : status,159,90,540,41,23,CampaignView.Gold);
            core.Label(mine,"Rules","Каждая атака начинается с первого уровня. Герои могут участвовать один раз за событие.",25,151,670,93,24,CampaignView.Paper);
            if (!string.IsNullOrEmpty(notice)) core.Label(mine,"HydraNotice",notice,25,248,670,98,21,CampaignView.Gold);
            core.ActionButton(mine,"HydraRefresh","Обновить",25,590,217,53,()=>HydraRequested?.Invoke(),!busy);
            if (state == null || busy) return;

            bool active = state.status == "active";
            bool enoughLevel = teamLevel >= state.requiredTeamLevel;
            bool resumable = state.active?.status == "active";
            string requirement = !enoughLevel ? $"Открывается на уровне отряда {state.requiredTeamLevel}."
                : active && !state.eligible ? "Принять участие смогут игроки, состоявшие в гильдии на момент старта."
                : active ? $"Атак в запасе: {state.attemptsLeft} / {state.maxAttempts}. Использовано героев: {state.usedHeroIds?.Length ?? 0}."
                : state.nextRoundAtUnixSeconds > 0 ? "Ваша гильдия сможет участвовать в следующем событии."
                : !state.leader ? "Событие открывает глава гильдии." : "";
            if (string.IsNullOrEmpty(notice)) core.Label(mine,"HydraEntry",requirement,25,246,674,69,22,CampaignView.Paper);
            if (!active && state.leader && enoughLevel && state.nextRoundAtUnixSeconds == 0)
                core.ActionButton(mine,"HydraStartEvent","Начать событие",25,329,670,68,()=>HydraStartEvent?.Invoke(),true,true);
            if (active && state.eligible)
            {
                bool haveUnused = (state.rosterHeroIds?.Length ?? 0) - (state.usedHeroIds?.Length ?? 0) >= state.minHeroes;
                bool mayChoose = state.attemptsLeft > 0 && haveUnused;
                if (resumable)
                    core.ActionButton(mine,"HydraResume","Продолжить атаку",25,329,670,68,()=>HydraResume?.Invoke(),true,true);
                else
                    core.ActionButton(mine,"HydraPickSquad",!haveUnused ? "Все герои уже участвовали" :
                        state.attemptsLeft == 0 ? "Для атаки нужен сундук арены" : "Выбрать отряд",
                        25,329,670,68,()=>HydraSelect?.Invoke(),mayChoose,mayChoose);
                int arenaChests = state.arenaChestMatchIds?.Length ?? 0;
                if (arenaChests > 0)
                    core.ActionButton(mine,"HydraOpenArenaChest",$"Открыть сундук арены · доступно {arenaChests}",25,411,670,60,
                        ()=>HydraOpenChest?.Invoke(),state.attemptsLeft<state.maxAttempts,!mayChoose && !resumable);
                else
                    core.ActionButton(mine,"HydraVisitArena","На арену за сундуком",25,411,670,60,()=>HydraArena?.Invoke(),true,!mayChoose && !resumable);
            }
            if (state.last?.status == "finished")
                core.ActionButton(mine,"HydraLastAttack","Итог последней атаки",258,590,437,53,()=>HydraLast?.Invoke());

            var guild = CampaignView.Box(core.screen,"HydraGuild",785,110,616,663,CampaignView.Navy).rectTransform;
            core.Label(guild,"Alliance","Вклад гильдии",20,16,578,67,34,CampaignView.Paper,bold:true);
            core.Label(guild,"GuildSouls",$"Души: {state.souls}   ·   Уровень сундука: {state.chestLevel}",20,91,578,55,22,CampaignView.Gold);
            var members = (state.members ?? Array.Empty<HydraMember>()).OrderByDescending(m=>m.souls).ThenByDescending(m=>m.damage).ToArray();
            var list = core.Scroll(guild,"HydraMembers",20,160,576,292,members.Length*67);
            for (int i=0; i<members.Length; i++)
            {
                var m = members[i];
                var row = CampaignView.Box(list.content,"Member"+i,0,i*67,566,59,CampaignView.PanelLight).rectTransform;
                core.Label(row,"Name",m.displayName,11,2,308,53,21,CampaignView.Paper);
                core.Label(row,"Contribution",$"{m.damage:N0} урона\n{m.souls} душ",321,1,230,55,17,CampaignView.Muted,TextAnchor.MiddleRight);
            }
            core.Label(guild,"ChestInventory","Получено сундуков Гидры: "+chestCount,20,452,573,54,22,CampaignView.Paper);
            if (state.rankings?.Length > 0)
                core.ActionButton(guild,"HydraRanking","Рейтинг гильдий",20,514,576,48,()=>HydraRanking?.Invoke());
            if (state.unclaimedEventIds?.Length > 0)
                core.ActionButton(guild,"HydraClaimChest","Забрать сундук Гидры",20,576,576,65,()=>HydraClaim?.Invoke(),true,true);
        }

        public void ShowHydraResult(HydraAttempt receipt, int guildSouls)
        {
            core.Open("HydraAttackResult");
            CampaignView.Picture(core.screen,"Lair",0,0,CampaignView.Width,CampaignView.Height,core.CampaignBattleView.LoadField("bg_ch_2_st_6"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(9,18,26,159));
            core.TopBar("Гильдейская Гидра","Итог атаки",true);
            var panel = CampaignView.Box(core.screen,"Receipt",341,162,758,510,CampaignView.Panel).rectTransform;
            core.Label(panel,"Heading","Атака завершена",31,27,696,72,44,CampaignView.Paper,TextAnchor.MiddleCenter,true);
            core.Label(panel,"CreditedDamage",$"Зачтено урона: {receipt.creditedDamage:N0}",43,125,669,57,29,CampaignView.Gold);
            core.Label(panel,"ReachedLevel","Достигнут уровень Гидры: "+receipt.reachedLevel,43,194,669,54,24,CampaignView.Paper);
            core.Label(panel,"EarnedSouls",$"Заработано душ: {receipt.souls}   ·   У гильдии: {guildSouls}",43,259,669,63,24,CampaignView.Paper);
            core.ActionButton(panel,"HydraReturn","К событию гильдии",88,381,582,68,()=>HydraRequested?.Invoke(),true,true);
        }
    }
}
