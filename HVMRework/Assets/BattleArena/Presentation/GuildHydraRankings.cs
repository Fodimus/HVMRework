using System;
using System.Collections;
using System.Linq;
using BattleArena.GuildBosses;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class GuildHydraRankings
    {

        readonly CampaignCanvas core;
        internal GuildHydraRankings(CampaignCanvas core) => this.core = core;
        public event Action<HydraStanding> HydraRankingGuild;
        public event Action HydraRankingClaim, HydraRankingRefresh;

        public void ShowHydraRankings(HydraState state, float readAt)
        {
            var p = core.GameWindowsPart.OpenGameWindow("HydraRankings", "HydraRanking", 480, 320, () => core.BackRequested?.Invoke());
            var clockIcon=core.GameWindowsPart.WindowArt(p, "HydraClock", 11, 9, 16, 16);
            var clock = core.FirstEpisodePart.EpisodeModalText(p,"HydraCountdown","",29,4,58,24,10,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
            HydraClock(clock,clockIcon,state,readAt, cancel: core.destroyCancellationToken).Forget();
            core.GameWindowsPart.WindowButton(p,"HydraRankingRules","Правила","Blue",95,3,80,28,ShowHydraRules);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Гидра",178,1,124,28,15);
            core.GameWindowsPart.WindowButton(p,"HydraRankingMembers","Участники","Green",394,43,70,28,()=>ShowHydraMembers(state));

            var leagueName = core.FirstEpisodePart.EpisodeModalText(p,"HydraLeagueName","Лиги альянсов",55,37,198,17,11,TextAnchor.MiddleLeft);
            // The local service ranks the round but has no authenticated league assignment.
            // Show the eight published badges without marking any as the guild's current league.
            for (int n=8;n>=1;n--)
            {
                int league=n;
                int x=55+(8-n)*25;
                var badge=core.GameWindowsPart.WindowArt(p,"HydraLeagues",x,49,26,28);
                badge.uvRect=new Rect((league-1)/8f,0,1/8f,1);
                core.FirstEpisodePart.EpisodeClick(p,"HydraLeague"+league,x,49,25,28,()=>leagueName.text="Лига "+league,face:badge);
            }
            if (!string.IsNullOrEmpty(state.eventId)) HydraChestStatus(p,state);
            var rows=state.rankings??Array.Empty<HydraStanding>();
            var scroll=core.UiWidgets.Scroll(p,"RankingsList",5,80,470,233,rows.Length*38);
            for(int i=0;i<rows.Length;i++)
            {
                var standing=rows[i];
                var row=UiWidgets.Area(scroll.content,"GuildRank"+i,5,i*38,460,38);
                var strip=core.GameWindowsPart.WindowArt(row,"HydraRow",0,1,460,36);
                if (standing.guildId==state.guildId)
                {
                    strip.color=new Color(.68f,1f,.77f);
                    UiWidgets.Box(row,"OwnGuild",0,3,2,31,new Color(.55f,.86f,.23f));
                }
                core.FirstEpisodePart.EpisodeModalText(row,"Rank",standing.place.ToString(),3,1,26,36,15,TextAnchor.MiddleRight);
                core.GuildView.GuildBadge(row,standing.badgeBackground,standing.badgeEmblem,53,2,28);
                core.FirstEpisodePart.EpisodeModalText(row,"GuildName",standing.guildName,87,1,200,36,13,TextAnchor.MiddleLeft).supportRichText=false;
                core.GameWindowsPart.WindowArt(row,"HydraPoints",350,6,75,26);
                core.FirstEpisodePart.EpisodeModalText(row,"RankSouls",standing.souls.ToString(),350,7,51,23,11);
                core.GameWindowsPart.WindowArt(row,"HydraSoul",400,9,20,20);
                HydraInfoButton(row,"HydraGuildInfo"+i,430,10,()=>HydraRankingGuild?.Invoke(standing));
            }
            if(rows.Length<4)
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"HydraGroupCount",rows.Length==0?"Пока нет участников":"Альянсов в группе: "+rows.Length,
                    0,rows.Length*38,460,20,10);
        }

        internal async UniTask HydraClock(Text label, RawImage icon, HydraState state, float readAt, CancellationToken cancel)
        {
            long end=state.closesAtUnixSeconds>0?state.closesAtUnixSeconds:state.nextRoundAtUnixSeconds;
            while(label)
            {
                long now=state.serverTime>0?state.serverTime+(long)(Time.realtimeSinceStartup-readAt):
                    core.clock.UnixSeconds();
                long left=Math.Max(0,end-now);
                var time=TimeSpan.FromSeconds(left);
                icon.enabled=left>0;
                label.text=left==0 ? "Завершено" : time.Days>0 ? $"{time.Days}д. {time.Hours:00}ч." :
                    time.Hours>0 ? $"{time.Hours}ч. {time.Minutes:00}м." : $"{time.Minutes}м. {time.Seconds:00}с.";
                if(left==0 && state.status=="active" && core.screen && core.screen.name=="HydraRankings")
                {
                    await Frames.Next(cancel);
                    if(label && core.screen && core.screen.name=="HydraRankings") HydraRankingRefresh?.Invoke();
                    return;
                }
                await Frames.Realtime(.25f, cancel);
            }
        }

        internal void HydraChestStatus(RectTransform p, HydraState state)
        {
            if(state.canClaim && !state.chestClaimed)
            {
                core.GameWindowsPart.WindowButton(p,"HydraRankingTake","Забрать","GoldButton",289,38,99,36,()=>HydraRankingClaim?.Invoke());
                var image=core.GameWindowsPart.WindowArt(p,"HydraChestReady",356,39,30,30);
                HydraChestJump(image, cancel: core.destroyCancellationToken).Forget();
                return;
            }
            if(state.status=="finished")
            {
                core.FirstEpisodePart.EpisodeModalText(p,"HydraChestStatus",state.chestClaimed?"Получено":"Завершено",259,42,131,27,12);
                return;
            }
            int[] stages=state.chestStages??Array.Empty<int>();
            int stage=Array.FindIndex(stages,goal=>goal>state.souls);
            bool full=stage<0 && stages.Length>0;
            int next=stage<0?stages.Length-1:stage;
            int previous=next>0?stages[next-1]:0;
            int goal=next<0?0:stages[next]-previous;
            int count=Math.Max(0,Math.Min(goal,state.souls-previous));
            string level=next<0?"Этап "+state.chestLevel:"Этап "+(next+1)+" / "+stages.Length;
            core.FirstEpisodePart.EpisodeModalText(p,"HydraChestStage",level,277,37,82,16,10);
            core.GameWindowsPart.WindowArt(p,"QuantityTrack",270,56,89,13);
            if(count>0) core.GameWindowsPart.WindowArt(p,"QuantityFill",270,57,89f*count/goal,11);
            core.FirstEpisodePart.EpisodeModalText(p,"HydraChestProgress",next<0?state.souls.ToString():count+" / "+goal,282,56,69,13,9);
            core.GameWindowsPart.WindowArt(p,"HydraSoul",263,51,24,24);
            core.GameWindowsPart.WindowArt(p,"HydraChest",353,37,31,35);
            core.FirstEpisodePart.EpisodeClick(p,"HydraChestDetails",260,34,130,44,()=>ShowHydraChestInfo(state,level,full));
        }

        internal async UniTask HydraChestJump(RawImage chest, CancellationToken cancel)
        {
            float start=Time.unscaledTime;
            while(chest)
            {
                int pose=(int)((Time.unscaledTime-start)*12)%12;
                chest.uvRect=new Rect(pose/12f,0,1/12f,1);
                await Frames.Next(cancel);
            }
        }

        internal void ReturnToHydraRanking() => core.GuildHydraView.HydraRanking?.Invoke();

        internal void ShowHydraRules()
        {
            var p=core.GameWindowsPart.OpenGameWindow("HydraRules","HydraRules",392,286,ReturnToHydraRanking);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Правила участия",42,1,308,26,15);
            var text=GuildBossCatalog.Load().ParticipationText;
            var lines=text.Replace("\r","").Split('\n');
            var scroll=core.UiWidgets.Scroll(p,"HydraRulesText",13,41,367,227,lines.Length*34);
            for(int i=0;i<lines.Length;i++)
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"HydraRule"+i,lines[i],4,i*34,356,32,11,TextAnchor.MiddleLeft);
        }

        public void ShowHydraMembers(HydraState state,Action close=null)
        {
            var p=core.GameWindowsPart.OpenGameWindow("HydraParticipants","HydraMembers",480,320,close ?? ReturnToHydraRanking);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Участники",90,2,300,26,15);
            var members=(state.members??Array.Empty<HydraMember>()).OrderByDescending(m=>m.souls)
                .ThenByDescending(m=>m.damage).ThenBy(m=>m.displayName,StringComparer.Ordinal).ToArray();
            var scroll=core.UiWidgets.Scroll(p,"HydraMemberList",8,36,464,274,members.Length*36);
            for(int i=0;i<members.Length;i++)
            {
                var member=members[i];
                var row=UiWidgets.Area(scroll.content,"HydraParticipant"+i,5,i*36,455,36);
                var face=core.GameWindowsPart.WindowArt(row,"HydraRow",0,1,455,35);
                if(member.isSelf) face.color=new Color(.68f,1f,.77f);
                core.FirstEpisodePart.EpisodeModalText(row,"MemberPlace",(i+1).ToString(),4,0,24,36,14,TextAnchor.MiddleRight);
                HydraAvatar(row,member,30,1,35);
                core.FirstEpisodePart.EpisodeModalText(row,"MemberName",member.displayName,79,3,136,15,12,TextAnchor.MiddleLeft).supportRichText=false;
                core.FirstEpisodePart.EpisodeModalText(row,"MemberRole",HydraRole(member),79,17,130,14,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                core.GameWindowsPart.WindowArt(row,"HydraPoints",314,5,105,26);
                core.FirstEpisodePart.EpisodeModalText(row,"SoulLabel","Души",321,5,47,26,10,TextAnchor.MiddleRight);
                core.FirstEpisodePart.EpisodeModalText(row,"MemberSouls",member.souls.ToString(),374,5,38,26,11,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                HydraInfoButton(row,"HydraMemberInfo"+i,423,9,()=>ShowHydraMember(state,member,close));
            }
            if(members.Length==0) core.FirstEpisodePart.EpisodeModalText(scroll.content,"Empty","Нет участников этого события",8,18,442,38,12);
        }

        internal 
        static string HydraRole(HydraMember member) => member.role=="leader" ? "Глава альянса" :
            member.role=="member" ? "Участник" : "";

        internal void HydraInfoButton(RectTransform row,string id,int x,int y,Action pressed)
        {
            var face=core.GameWindowsPart.WindowArt(row,"HydraInfo",x,y,27,20);
            core.FirstEpisodePart.EpisodeModalText(row,id+"Label","i",x+6,y,13,17,13);
            core.FirstEpisodePart.EpisodeClick(row,id,x-3,y-5,30,30,pressed,face:face);
        }

        internal void HydraAvatar(RectTransform panel,HydraMember member,float x,float y,float w)
        {
            core.GameWindowsPart.WindowArt(panel,"HydraAvatar",x,y,w,w);
            if(member.teamLevel<=0) return;
            float s=w/35f;
            core.GameWindowsPart.WindowArt(panel,"HydraPlayerLevel",x+21*s,y+20*s,14*s,13*s);
            core.FirstEpisodePart.EpisodeModalText(panel,"MemberLevel",member.teamLevel.ToString(),x+21*s,y+20*s,14*s,13*s,(int)(8*s));
        }

        internal void ShowHydraMember(HydraState state,HydraMember member,Action close)
        {
            var p=core.GameWindowsPart.OpenGameWindow("HydraMemberInfo","HydraMemberInfo",370,240,()=>ShowHydraMembers(state,close));
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Информация об игроке",45,1,280,26,14);
            HydraAvatar(p,member,35,36,70);
            core.FirstEpisodePart.EpisodeModalText(p,"PlayerName",member.displayName,126,38,213,29,16,TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p,"PlayerRole",HydraRole(member),126,69,203,21,11,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            string guild=state.rankings?.FirstOrDefault(g=>g.guildId==state.guildId)?.guildName;
            core.FirstEpisodePart.EpisodeModalText(p,"Alliance",guild??"",126,90,206,19,12,TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p,"Damage","Урон: "+member.damage.ToString("N0"),24,126,185,25,12,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"Attacks","Атак: "+member.attempts,24,154,145,25,12,TextAnchor.MiddleLeft);
            core.GameWindowsPart.WindowArt(p,"HydraSoul",222,135,26,26);
            core.FirstEpisodePart.EpisodeModalText(p,"Souls","Души: "+member.souls,254,133,91,30,12,TextAnchor.MiddleLeft);
        }

        internal void ShowHydraChestInfo(HydraState state,string level,bool full)
        {
            var p=core.GameWindowsPart.OpenGameWindow("HydraChestDetails","HydraChestInfo",258,106,ReturnToHydraRanking);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Сундук босса",12,9,137,28,15,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeModalText(p,"Tier",level,12,39,137,20,12,TextAnchor.MiddleRight);
            core.GameWindowsPart.WindowArt(p,"HydraChest",161,8,57,56);
            core.FirstEpisodePart.EpisodeModalText(p,"ChestCount",full?"Достигнут последний этап":"Собрано душ: "+state.souls,10,69,238,26,11);
        }

        public void ShowHydraGuild(HydraStanding standing,GuildInfo guild,string error)
        {
            var p=core.GameWindowsPart.OpenGameWindow("HydraGuildInfo","HydraGuildInfo",480,320,ReturnToHydraRanking);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Информация об альянсе",70,1,340,27,15);
            core.GuildView.GuildBadge(p,guild?.badgeBackground??standing.badgeBackground,guild?.badgeEmblem??standing.badgeEmblem,28,41,62);
            core.FirstEpisodePart.EpisodeModalText(p,"HydraGuildName",guild?.name??standing.guildName,98,40,216,23,15,TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p,"HydraGuildDescription",guild?.description??error??"Загрузка…",98,67,242,45,11,TextAnchor.UpperLeft).supportRichText=false;
            if(guild==null)return;
            core.FirstEpisodePart.EpisodeModalText(p,"RosterCount","Участники: "+guild.memberCount,327,82,116,22,11,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"RoundStanding","Гидра  ·  Место "+standing.place+"  ·  Души "+standing.souls,13,127,446,32,12);
            var members=guild.members??Array.Empty<GuildMember>();
            var scroll=core.UiWidgets.Scroll(p,"GuildMemberList",13,164,447,140,members.Length*37);
            for(int i=0;i<members.Length;i++)
            {
                var member=members[i];
                core.GameWindowsPart.WindowArt(scroll.content,"HydraRow",0,37*i,447,35);
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"GuildMember"+i,member.displayName,14,37*i,247,35,12,TextAnchor.MiddleLeft).supportRichText=false;
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"Role"+i,member.isLeader?"Глава альянса":"Участник",270,37*i,162,35,11,TextAnchor.MiddleRight,FirstEpisodePart.EpisodeIce);
            }
        }
    }
}
