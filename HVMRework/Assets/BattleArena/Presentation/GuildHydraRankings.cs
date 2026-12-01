using System;
using System.Collections;
using System.Linq;
using BattleArena.GuildBosses;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action<HydraStanding> HydraRankingGuild;
        public event Action HydraRankingClaim, HydraRankingRefresh;

        public void ShowHydraRankings(HydraState state, float readAt)
        {
            var p = OpenGameWindow("HydraRankings", "HydraRanking", 480, 320, () => BackRequested?.Invoke());
            var clockIcon=WindowArt(p, "HydraClock", 11, 9, 16, 16);
            var clock = EpisodeModalText(p,"HydraCountdown","",29,4,58,24,10,TextAnchor.MiddleCenter,EpisodeIce);
            StartCoroutine(HydraClock(clock,clockIcon,state,readAt));
            WindowButton(p,"HydraRankingRules","Правила","Blue",95,3,80,28,ShowHydraRules);
            EpisodeModalText(p,"Heading","Гидра",178,1,124,28,15);
            WindowButton(p,"HydraRankingMembers","Участники","Green",394,43,70,28,()=>ShowHydraMembers(state));

            var leagueName = EpisodeModalText(p,"HydraLeagueName","Лиги альянсов",55,37,198,17,11,TextAnchor.MiddleLeft);
            // The local service ranks the round but has no authenticated league assignment.
            // Show the eight published badges without marking any as the guild's current league.
            for (int n=8;n>=1;n--)
            {
                int league=n;
                int x=55+(8-n)*25;
                var badge=WindowArt(p,"HydraLeagues",x,49,26,28);
                badge.uvRect=new Rect((league-1)/8f,0,1/8f,1);
                EpisodeClick(p,"HydraLeague"+league,x,49,25,28,()=>leagueName.text="Лига "+league,face:badge);
            }
            if (!string.IsNullOrEmpty(state.eventId)) HydraChestStatus(p,state);
            var rows=state.rankings??Array.Empty<HydraStanding>();
            var scroll=Scroll(p,"RankingsList",5,80,470,233,rows.Length*38);
            for(int i=0;i<rows.Length;i++)
            {
                var standing=rows[i];
                var row=Area(scroll.content,"GuildRank"+i,5,i*38,460,38);
                var strip=WindowArt(row,"HydraRow",0,1,460,36);
                if (standing.guildId==state.guildId)
                {
                    strip.color=new Color(.68f,1f,.77f);
                    Box(row,"OwnGuild",0,3,2,31,new Color(.55f,.86f,.23f));
                }
                EpisodeModalText(row,"Rank",standing.place.ToString(),3,1,26,36,15,TextAnchor.MiddleRight);
                GuildBadge(row,standing.badgeBackground,standing.badgeEmblem,53,2,28);
                EpisodeModalText(row,"GuildName",standing.guildName,87,1,200,36,13,TextAnchor.MiddleLeft).supportRichText=false;
                WindowArt(row,"HydraPoints",350,6,75,26);
                EpisodeModalText(row,"RankSouls",standing.souls.ToString(),350,7,51,23,11);
                WindowArt(row,"HydraSoul",400,9,20,20);
                HydraInfoButton(row,"HydraGuildInfo"+i,430,10,()=>HydraRankingGuild?.Invoke(standing));
            }
            if(rows.Length<4)
                EpisodeModalText(scroll.content,"HydraGroupCount",rows.Length==0?"Пока нет участников":"Альянсов в группе: "+rows.Length,
                    0,rows.Length*38,460,20,10);
        }

        IEnumerator HydraClock(Text label, RawImage icon, HydraState state, float readAt)
        {
            long end=state.closesAtUnixSeconds>0?state.closesAtUnixSeconds:state.nextRoundAtUnixSeconds;
            while(label)
            {
                long now=state.serverTime>0?state.serverTime+(long)(Time.realtimeSinceStartup-readAt):
                    DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                long left=Math.Max(0,end-now);
                var time=TimeSpan.FromSeconds(left);
                icon.enabled=left>0;
                label.text=left==0 ? "Завершено" : time.Days>0 ? $"{time.Days}д. {time.Hours:00}ч." :
                    time.Hours>0 ? $"{time.Hours}ч. {time.Minutes:00}м." : $"{time.Minutes}м. {time.Seconds:00}с.";
                if(left==0 && state.status=="active" && screen && screen.name=="HydraRankings")
                {
                    yield return null;
                    if(label && screen && screen.name=="HydraRankings") HydraRankingRefresh?.Invoke();
                    yield break;
                }
                yield return new WaitForSecondsRealtime(.25f);
            }
        }

        void HydraChestStatus(RectTransform p, HydraState state)
        {
            if(state.canClaim && !state.chestClaimed)
            {
                WindowButton(p,"HydraRankingTake","Забрать","GoldButton",289,38,99,36,()=>HydraRankingClaim?.Invoke());
                var image=WindowArt(p,"HydraChestReady",356,39,30,30);
                StartCoroutine(HydraChestJump(image));
                return;
            }
            if(state.status=="finished")
            {
                EpisodeModalText(p,"HydraChestStatus",state.chestClaimed?"Получено":"Завершено",259,42,131,27,12);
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
            EpisodeModalText(p,"HydraChestStage",level,277,37,82,16,10);
            WindowArt(p,"QuantityTrack",270,56,89,13);
            if(count>0) WindowArt(p,"QuantityFill",270,57,89f*count/goal,11);
            EpisodeModalText(p,"HydraChestProgress",next<0?state.souls.ToString():count+" / "+goal,282,56,69,13,9);
            WindowArt(p,"HydraSoul",263,51,24,24);
            WindowArt(p,"HydraChest",353,37,31,35);
            EpisodeClick(p,"HydraChestDetails",260,34,130,44,()=>ShowHydraChestInfo(state,level,full));
        }

        IEnumerator HydraChestJump(RawImage chest)
        {
            float start=Time.unscaledTime;
            while(chest)
            {
                int pose=(int)((Time.unscaledTime-start)*12)%12;
                chest.uvRect=new Rect(pose/12f,0,1/12f,1);
                yield return null;
            }
        }

        void ReturnToHydraRanking() => HydraRanking?.Invoke();

        void ShowHydraRules()
        {
            var p=OpenGameWindow("HydraRules","HydraRules",392,286,ReturnToHydraRanking);
            EpisodeModalText(p,"Heading","Правила участия",42,1,308,26,15);
            var text=GuildBossCatalog.Load().ParticipationText;
            var lines=text.Replace("\r","").Split('\n');
            var scroll=Scroll(p,"HydraRulesText",13,41,367,227,lines.Length*34);
            for(int i=0;i<lines.Length;i++)
                EpisodeModalText(scroll.content,"HydraRule"+i,lines[i],4,i*34,356,32,11,TextAnchor.MiddleLeft);
        }

        public void ShowHydraMembers(HydraState state,Action close=null)
        {
            var p=OpenGameWindow("HydraParticipants","HydraMembers",480,320,close ?? ReturnToHydraRanking);
            EpisodeModalText(p,"Heading","Участники",90,2,300,26,15);
            var members=(state.members??Array.Empty<HydraMember>()).OrderByDescending(m=>m.souls)
                .ThenByDescending(m=>m.damage).ThenBy(m=>m.displayName,StringComparer.Ordinal).ToArray();
            var scroll=Scroll(p,"HydraMemberList",8,36,464,274,members.Length*36);
            for(int i=0;i<members.Length;i++)
            {
                var member=members[i];
                var row=Area(scroll.content,"HydraParticipant"+i,5,i*36,455,36);
                var face=WindowArt(row,"HydraRow",0,1,455,35);
                if(member.isSelf) face.color=new Color(.68f,1f,.77f);
                EpisodeModalText(row,"MemberPlace",(i+1).ToString(),4,0,24,36,14,TextAnchor.MiddleRight);
                HydraAvatar(row,member,30,1,35);
                EpisodeModalText(row,"MemberName",member.displayName,79,3,136,15,12,TextAnchor.MiddleLeft).supportRichText=false;
                EpisodeModalText(row,"MemberRole",HydraRole(member),79,17,130,14,10,TextAnchor.MiddleLeft,EpisodeIce);
                WindowArt(row,"HydraPoints",314,5,105,26);
                EpisodeModalText(row,"SoulLabel","Души",321,5,47,26,10,TextAnchor.MiddleRight);
                EpisodeModalText(row,"MemberSouls",member.souls.ToString(),374,5,38,26,11,TextAnchor.MiddleLeft,EpisodeIce);
                HydraInfoButton(row,"HydraMemberInfo"+i,423,9,()=>ShowHydraMember(state,member,close));
            }
            if(members.Length==0) EpisodeModalText(scroll.content,"Empty","Нет участников этого события",8,18,442,38,12);
        }

        static string HydraRole(HydraMember member) => member.role=="leader" ? "Глава альянса" :
            member.role=="member" ? "Участник" : "";

        void HydraInfoButton(RectTransform row,string id,int x,int y,Action pressed)
        {
            var face=WindowArt(row,"HydraInfo",x,y,27,20);
            EpisodeModalText(row,id+"Label","i",x+6,y,13,17,13);
            EpisodeClick(row,id,x-3,y-5,30,30,pressed,face:face);
        }

        void HydraAvatar(RectTransform panel,HydraMember member,float x,float y,float w)
        {
            WindowArt(panel,"HydraAvatar",x,y,w,w);
            if(member.teamLevel<=0) return;
            float s=w/35f;
            WindowArt(panel,"HydraPlayerLevel",x+21*s,y+20*s,14*s,13*s);
            EpisodeModalText(panel,"MemberLevel",member.teamLevel.ToString(),x+21*s,y+20*s,14*s,13*s,(int)(8*s));
        }

        void ShowHydraMember(HydraState state,HydraMember member,Action close)
        {
            var p=OpenGameWindow("HydraMemberInfo","HydraMemberInfo",370,240,()=>ShowHydraMembers(state,close));
            EpisodeModalText(p,"Heading","Информация об игроке",45,1,280,26,14);
            HydraAvatar(p,member,35,36,70);
            EpisodeModalText(p,"PlayerName",member.displayName,126,38,213,29,16,TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(p,"PlayerRole",HydraRole(member),126,69,203,21,11,TextAnchor.MiddleLeft,EpisodeIce);
            string guild=state.rankings?.FirstOrDefault(g=>g.guildId==state.guildId)?.guildName;
            EpisodeModalText(p,"Alliance",guild??"",126,90,206,19,12,TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(p,"Damage","Урон: "+member.damage.ToString("N0"),24,126,185,25,12,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"Attacks","Атак: "+member.attempts,24,154,145,25,12,TextAnchor.MiddleLeft);
            WindowArt(p,"HydraSoul",222,135,26,26);
            EpisodeModalText(p,"Souls","Души: "+member.souls,254,133,91,30,12,TextAnchor.MiddleLeft);
        }

        void ShowHydraChestInfo(HydraState state,string level,bool full)
        {
            var p=OpenGameWindow("HydraChestDetails","HydraChestInfo",258,106,ReturnToHydraRanking);
            EpisodeModalText(p,"Heading","Сундук босса",12,9,137,28,15,TextAnchor.MiddleRight);
            EpisodeModalText(p,"Tier",level,12,39,137,20,12,TextAnchor.MiddleRight);
            WindowArt(p,"HydraChest",161,8,57,56);
            EpisodeModalText(p,"ChestCount",full?"Достигнут последний этап":"Собрано душ: "+state.souls,10,69,238,26,11);
        }

        public void ShowHydraGuild(HydraStanding standing,GuildInfo guild,string error)
        {
            var p=OpenGameWindow("HydraGuildInfo","HydraGuildInfo",480,320,ReturnToHydraRanking);
            EpisodeModalText(p,"Heading","Информация об альянсе",70,1,340,27,15);
            GuildBadge(p,guild?.badgeBackground??standing.badgeBackground,guild?.badgeEmblem??standing.badgeEmblem,28,41,62);
            EpisodeModalText(p,"HydraGuildName",guild?.name??standing.guildName,98,40,216,23,15,TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(p,"HydraGuildDescription",guild?.description??error??"Загрузка…",98,67,242,45,11,TextAnchor.UpperLeft).supportRichText=false;
            if(guild==null)return;
            EpisodeModalText(p,"RosterCount","Участники: "+guild.memberCount,327,82,116,22,11,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"RoundStanding","Гидра  ·  Место "+standing.place+"  ·  Души "+standing.souls,13,127,446,32,12);
            var members=guild.members??Array.Empty<GuildMember>();
            var scroll=Scroll(p,"GuildMemberList",13,164,447,140,members.Length*37);
            for(int i=0;i<members.Length;i++)
            {
                var member=members[i];
                WindowArt(scroll.content,"HydraRow",0,37*i,447,35);
                EpisodeModalText(scroll.content,"GuildMember"+i,member.displayName,14,37*i,247,35,12,TextAnchor.MiddleLeft).supportRichText=false;
                EpisodeModalText(scroll.content,"Role"+i,member.isLeader?"Глава альянса":"Участник",270,37*i,162,35,11,TextAnchor.MiddleRight,EpisodeIce);
            }
        }
    }
}
