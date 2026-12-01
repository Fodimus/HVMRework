using System;
using System.Collections;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public enum GuildHydraAction { Group, Members, Attempts, Battle, Claim }

    public sealed partial class CampaignView
    {
        public Func<bool,Task<HydraState>> ReadGuildEvents;
        public event Action<HydraState,GuildHydraAction> GuildEventSelected;

        void DrawGuildEvents(RectTransform panel,string guildId,Action recruitment)
        {
            var cups = Area(panel,"GuildEventCups",13,36,454,44);
            WindowArt(cups,"GuildEventCupsStrip",0,0,454,44);
            EpisodeModalText(cups,"GuildEventNoCups","У альянса пока нет кубков",4,7,354,26,11);
            EpisodeModalText(cups,"GuildEventAllCupsLabel","Все кубки",368,8,80,27,11);
            EpisodeClick(cups,"GuildEventAllCups",368,8,80,28,null,false);
            var list=Area(panel,"GuildEventList",13,81,454,191);
            WindowButton(panel,"GuildRecruitTab","Вербовка","Blue",13,277,90,28,recruitment);
            WindowButton(panel,"GuildHydra","К Гидре","Green",370,277,97,28,()=>HydraRequested?.Invoke());
            StartCoroutine(ReadGuildEventList(list,guildId));
        }

        IEnumerator ReadGuildEventList(RectTransform list,string guildId)
        {
            bool Visible() => list && screen && list.parent == screen.Find("Window") &&
                guildTab==GuildTab.Events && selectedGuild==guildId && screen.name=="Guilds";
            RectTransform contents=null;
            while(Visible())
            {
                var fetch=ReadGuildEvents(!contents);
                while(!fetch.IsCompleted && Visible()) yield return null;
                if(!Visible())
                {
                    // Observe a failed request even if the player left while it was in flight.
                    if(!fetch.IsCompleted) _=fetch.ContinueWith(t=>{_ = t.Exception;},TaskContinuationOptions.OnlyOnFaulted);
                    else if(fetch.IsFaulted) _=fetch.Exception;
                    yield break;
                }
                if(contents) { contents.gameObject.SetActive(false); Destroy(contents.gameObject); }
                contents=Area(list,"EventCards",0,0,454,191);
                if(fetch.IsCanceled || fetch.IsFaulted)
                {
                    string message=fetch.Exception?.GetBaseException().Message ?? "Запрос прерван.";
                    EpisodeModalText(contents,"GuildEventReadError",message,4,4,340,40,10,TextAnchor.MiddleLeft).supportRichText=false;
                    bool retry=false;
                    WindowButton(contents,"GuildEventRetry","Повторить","Blue",356,9,94,28,()=>retry=true);
                    while(Visible() && !retry) yield return null;
                    continue;
                }
                var state=fetch.Result;
                if(state==null || state.guildId!=guildId) yield break;
                if(!string.IsNullOrEmpty(state.eventId))
                    DrawHydraEventCard(Area(contents,"GuildBossEvent",0,4,454,54),state);
                else contents.name="EmptyEventList";
                long seconds=state.status=="active" ? state.closesAtUnixSeconds-state.serverTime : 15;
                float next=Time.realtimeSinceStartup+Math.Max(1,Math.Min(15,seconds));
                while(Visible() && Time.realtimeSinceStartup<next) yield return null;
            }
        }

        void DrawHydraEventCard(RectTransform row,HydraState state)
        {
            void Open(GuildHydraAction action) => GuildEventSelected?.Invoke(state,action);
            WindowArt(row,"GuildEventBossRow",0,0,454,54);
            EpisodeModalText(row,"GuildEventBossName","Гидра",62,3,76,14,12,TextAnchor.MiddleLeft);
            var rank=state.rankings?.FirstOrDefault(r=>r.guildId==state.guildId);
            string place=rank!=null && state.souls>0 ? rank.place.ToString() : "—";
            EpisodeModalText(row,"GuildEventPlace","Место: "+place,62,18,76,14,10,TextAnchor.MiddleLeft);
            EpisodeModalText(row,"GuildEventSouls","Души: "+state.souls,62,31,60,15,10,TextAnchor.MiddleLeft);
            WindowArt(row,"HydraSoul",120,33,12,12);
            WindowButton(row,"GuildEventGroup","Группа","GuildEventGroupButton",138,15,60,26,()=>Open(GuildHydraAction.Group));
            WindowButton(row,"GuildEventMembers","Участники","GuildEventGroupButton",202,15,60,26,()=>Open(GuildHydraAction.Members));
            if(state.canClaim)
            {
                var gold=WindowArt(row,"GuildEventReward",328,4,122,46);
                EpisodeModalText(row,"GuildEventRewardLabel","Забрать",332,7,64,38,12);
                var chest=WindowArt(row,"HydraChestReady",406,5,41,41);
                StartCoroutine(HydraChestJump(chest));
                EpisodeClick(row,"GuildEventClaim",328,4,122,46,()=>Open(GuildHydraAction.Claim),face:gold);
            }
            else if(state.status=="active" && state.eligible)
            {
                var wallet=WindowArt(row,"GuildEventWallet",308,15,86,27);
                EpisodeModalText(row,"GuildEventTickets",state.attemptsLeft.ToString(),336,15,38,24,12,TextAnchor.MiddleRight);
                EpisodeClick(row,"GuildEventAddAttempts",308,15,86,27,()=>Open(GuildHydraAction.Attempts),face:wallet);
                bool canAttack=state.active?.status=="active" || (state.attemptsLeft>0 &&
                    (state.rosterHeroIds?.Length??0)-(state.usedHeroIds?.Length??0)>=state.minHeroes);
                var blades=WindowArt(row,canAttack?"GuildEventBladesReady":"GuildEventBlades",398,10,50,35);
                EpisodeClick(row,"GuildEventBattle",398,10,50,35,()=>Open(GuildHydraAction.Battle),face:blades);
            }
            else
            {
                string label=state.status=="active" ? "Вы не участвовали в начале события" :
                    state.chestClaimed ? "Награда получена" : "Завершено";
                EpisodeModalText(row,"GuildEventStatus",label,284,7,163,39,11);
            }
        }

        public void ShowGuildEventAttempts(HydraState state,Action close,Action collect)
        {
            var p=OpenGameWindow("GuildEventAttempts","GuildEventAttemptsWindow",240,128,close);
            EpisodeModalText(p,"Heading","Атаки босса",30,3,180,23,15);
            EpisodeModalText(p,"GuildEventAttemptCount",$"Атаки: {state.attemptsLeft} / {state.maxAttempts}",12,37,216,15,11);
            bool allUsed=(state.rosterHeroIds?.Length??0)-(state.usedHeroIds?.Length??0)<state.minHeroes;
            string info=allUsed ? "Все доступные герои уже участвовали." : "Атаки можно получить в сундуках арены.";
            EpisodeModalText(p,"GuildEventAttemptHint",info,12,53,216,31,10);
            bool haveChest=state.arenaChestMatchIds?.Length>0;
            WindowButton(p,"GuildEventAttemptSource",haveChest?"Открыть сундук":"На арену","Green",66,90,108,28,
                collect,!haveChest || state.attemptsLeft<state.maxAttempts);
        }
    }
}
