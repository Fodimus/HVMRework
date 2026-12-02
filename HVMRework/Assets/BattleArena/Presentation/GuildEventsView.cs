using System;
using System.Collections;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    public enum GuildHydraAction { Group, Members, Attempts, Battle, Claim }

    internal sealed class GuildEventsView
    {

        readonly CampaignView core;
        internal GuildEventsView(CampaignView core) => this.core = core;
        public Func<bool,Task<HydraState>> ReadGuildEvents;
        public event Action<HydraState,GuildHydraAction> GuildEventSelected;

        internal void DrawGuildEvents(RectTransform panel,string guildId,Action recruitment)
        {
            var cups = CampaignView.Area(panel,"GuildEventCups",13,36,454,44);
            core.GameWindowsPart.WindowArt(cups,"GuildEventCupsStrip",0,0,454,44);
            core.FirstEpisodePart.EpisodeModalText(cups,"GuildEventNoCups","У альянса пока нет кубков",4,7,354,26,11);
            core.FirstEpisodePart.EpisodeModalText(cups,"GuildEventAllCupsLabel","Все кубки",368,8,80,27,11);
            core.FirstEpisodePart.EpisodeClick(cups,"GuildEventAllCups",368,8,80,28,null,false);
            var list=CampaignView.Area(panel,"GuildEventList",13,81,454,191);
            core.GameWindowsPart.WindowButton(panel,"GuildRecruitTab","Вербовка","Blue",13,277,90,28,recruitment);
            core.GameWindowsPart.WindowButton(panel,"GuildHydra","К Гидре","Green",370,277,97,28,()=>core.GuildHydraView.HydraRequested?.Invoke());
            ReadGuildEventList(list,guildId, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask ReadGuildEventList(RectTransform list,string guildId, CancellationToken cancel)
        {
            bool Visible() => list && core.screen && list.parent == core.screen.Find("Window") &&
                core.GuildView.guildTab==GuildTab.Events && core.GuildView.selectedGuild==guildId && core.screen.name=="Guilds";
            RectTransform contents=null;
            while(Visible())
            {
                var fetch=ReadGuildEvents(!contents);
                while(!fetch.IsCompleted && Visible()) await Frames.Next(cancel);
                if(!Visible())
                {
                    // Observe a failed request even if the player left while it was in flight.
                    if(!fetch.IsCompleted) _=fetch.ContinueWith(t=>{_ = t.Exception;},TaskContinuationOptions.OnlyOnFaulted);
                    else if(fetch.IsFaulted) _=fetch.Exception;
                    return;
                }
                if(contents) { contents.gameObject.SetActive(false); global::UnityEngine.Object.Destroy(contents.gameObject); }
                contents=CampaignView.Area(list,"EventCards",0,0,454,191);
                if(fetch.IsCanceled || fetch.IsFaulted)
                {
                    string message=fetch.Exception?.GetBaseException().Message ?? "Запрос прерван.";
                    core.FirstEpisodePart.EpisodeModalText(contents,"GuildEventReadError",message,4,4,340,40,10,TextAnchor.MiddleLeft).supportRichText=false;
                    bool retry=false;
                    core.GameWindowsPart.WindowButton(contents,"GuildEventRetry","Повторить","Blue",356,9,94,28,()=>retry=true);
                    while(Visible() && !retry) await Frames.Next(cancel);
                    continue;
                }
                var state=fetch.Result;
                if(state==null || state.guildId!=guildId) return;
                if(!string.IsNullOrEmpty(state.eventId))
                    DrawHydraEventCard(CampaignView.Area(contents,"GuildBossEvent",0,4,454,54),state);
                else contents.name="EmptyEventList";
                long seconds=state.status=="active" ? state.closesAtUnixSeconds-state.serverTime : 15;
                float next=Time.realtimeSinceStartup+Math.Max(1,Math.Min(15,seconds));
                while(Visible() && Time.realtimeSinceStartup<next) await Frames.Next(cancel);
            }
        }

        internal void DrawHydraEventCard(RectTransform row,HydraState state)
        {
            void Open(GuildHydraAction action) => GuildEventSelected?.Invoke(state,action);
            core.GameWindowsPart.WindowArt(row,"GuildEventBossRow",0,0,454,54);
            core.FirstEpisodePart.EpisodeModalText(row,"GuildEventBossName","Гидра",62,3,76,14,12,TextAnchor.MiddleLeft);
            var rank=state.rankings?.FirstOrDefault(r=>r.guildId==state.guildId);
            string place=rank!=null && state.souls>0 ? rank.place.ToString() : "—";
            core.FirstEpisodePart.EpisodeModalText(row,"GuildEventPlace","Место: "+place,62,18,76,14,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(row,"GuildEventSouls","Души: "+state.souls,62,31,60,15,10,TextAnchor.MiddleLeft);
            core.GameWindowsPart.WindowArt(row,"HydraSoul",120,33,12,12);
            core.GameWindowsPart.WindowButton(row,"GuildEventGroup","Группа","GuildEventGroupButton",138,15,60,26,()=>Open(GuildHydraAction.Group));
            core.GameWindowsPart.WindowButton(row,"GuildEventMembers","Участники","GuildEventGroupButton",202,15,60,26,()=>Open(GuildHydraAction.Members));
            if(state.canClaim)
            {
                var gold=core.GameWindowsPart.WindowArt(row,"GuildEventReward",328,4,122,46);
                core.FirstEpisodePart.EpisodeModalText(row,"GuildEventRewardLabel","Забрать",332,7,64,38,12);
                var chest=core.GameWindowsPart.WindowArt(row,"HydraChestReady",406,5,41,41);
                core.GuildHydraRankings.HydraChestJump(chest, cancel: core.destroyCancellationToken).Forget();
                core.FirstEpisodePart.EpisodeClick(row,"GuildEventClaim",328,4,122,46,()=>Open(GuildHydraAction.Claim),face:gold);
            }
            else if(state.status=="active" && state.eligible)
            {
                var wallet=core.GameWindowsPart.WindowArt(row,"GuildEventWallet",308,15,86,27);
                core.FirstEpisodePart.EpisodeModalText(row,"GuildEventTickets",state.attemptsLeft.ToString(),336,15,38,24,12,TextAnchor.MiddleRight);
                core.FirstEpisodePart.EpisodeClick(row,"GuildEventAddAttempts",308,15,86,27,()=>Open(GuildHydraAction.Attempts),face:wallet);
                bool canAttack=state.active?.status=="active" || (state.attemptsLeft>0 &&
                    (state.rosterHeroIds?.Length??0)-(state.usedHeroIds?.Length??0)>=state.minHeroes);
                var blades=core.GameWindowsPart.WindowArt(row,canAttack?"GuildEventBladesReady":"GuildEventBlades",398,10,50,35);
                core.FirstEpisodePart.EpisodeClick(row,"GuildEventBattle",398,10,50,35,()=>Open(GuildHydraAction.Battle),face:blades);
            }
            else
            {
                string label=state.status=="active" ? "Вы не участвовали в начале события" :
                    state.chestClaimed ? "Награда получена" : "Завершено";
                core.FirstEpisodePart.EpisodeModalText(row,"GuildEventStatus",label,284,7,163,39,11);
            }
        }

        public void ShowGuildEventAttempts(HydraState state,Action close,Action collect)
        {
            var p=core.GameWindowsPart.OpenGameWindow("GuildEventAttempts","GuildEventAttemptsWindow",240,128,close);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Атаки босса",30,3,180,23,15);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildEventAttemptCount",$"Атаки: {state.attemptsLeft} / {state.maxAttempts}",12,37,216,15,11);
            bool allUsed=(state.rosterHeroIds?.Length??0)-(state.usedHeroIds?.Length??0)<state.minHeroes;
            string info=allUsed ? "Все доступные герои уже участвовали." : "Атаки можно получить в сундуках арены.";
            core.FirstEpisodePart.EpisodeModalText(p,"GuildEventAttemptHint",info,12,53,216,31,10);
            bool haveChest=state.arenaChestMatchIds?.Length>0;
            core.GameWindowsPart.WindowButton(p,"GuildEventAttemptSource",haveChest?"Открыть сундук":"На арену","Green",66,90,108,28,
                collect,!haveChest || state.attemptsLeft<state.maxAttempts);
        }
    }
}
