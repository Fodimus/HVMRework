using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        bool guildLeavePrompt, guildActivity;
        GuildMember inspectedGuildMember;

        void GuildPublicAvatar(RectTransform parent, float x, float y, int level)
        {
            var mask = WindowArt(parent, "GuildAvatarMask", x+6, y+4, 24, 25);
            mask.gameObject.AddComponent<Mask>().showMaskGraphic = false;
            Picture(mask.rectTransform, "Avatar", 0, 0, 24, 25, Art("Dungeon/HeroThunder_rare_1"), true);
            WindowArt(parent, "GuildAvatarFrame", x, y, 35, 35);
            if (level <= 0) return;
            WindowArt(parent, "GuildAvatarLevel", x+21, y+20, 14, 13);
            EpisodeModalText(parent, "TeamLevel", level.ToString(), x+21, y+20, 14, 12, 8);
        }

        void DrawGuildMemberRow(RectTransform parent, GuildMember member, int index, float top, bool own, bool activity=false, Action<GuildMember> inspect=null)
        {
            var row = WindowArt(parent, own ? "GuildRosterOwnRow" : "GuildRosterRow", 0, top+1, 454, 35).rectTransform;
            EpisodeModalText(row, "Position"+index, (index+1).ToString(), 4, 0, 24, 35, 13);
            GuildPublicAvatar(row, 30, 1, member.teamLevel);
            EpisodeModalText(row, "Member"+index, member.displayName, 79, 4, 135, 14, 12, TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(row, "Rank"+index, member.isLeader ? "Глава альянса" : "Участник", 79, 17, 135, 13, 10, TextAnchor.MiddleLeft, EpisodeIce);
            if(activity)
            {
                WindowArt(row,"GuildActivityPanel",280,5,130,27);
                EpisodeModalText(row,"ActivityCaption","Очки",288,11,45,14,10,TextAnchor.MiddleLeft);
                EpisodeModalText(row,"ActivityPoints", member.activityKnown ? member.activityPoints.ToString() : "-",337,11,45,14,10,TextAnchor.MiddleRight,EpisodeIce);
                WindowArt(row,"GuildActivityIcon",385,8,20,20);
            }
            else
            {
                WindowArt(row, "GuildRatingPanel", 314, 5, 105, 26);
                EpisodeModalText(row, "RatingCaption", "Рейтинг", 326, 10, 45, 15, 10, TextAnchor.MiddleLeft);
                EpisodeModalText(row, "MemberRating", member.fame.ToString(), 374, 10, 37, 15, 10, TextAnchor.MiddleRight, EpisodeIce);
            }
            if (inspect == null) return;
            var info = WindowArt(row, "GuildMemberInfoFace", 423, 9, 27, 20);
            EpisodeModalText(row,"InfoGlyph","i",429,9,13,16,13);
            EpisodeClick(row, "MemberInfo"+index, 420, 2, 34, 31, ()=>inspect(member), face:info);
        }

        void DrawGuildMembers(RectTransform p, GuildInfo guild, string ownId, Action redraw)
        {
            void Inspect(GuildMember m) { inspectedGuildMember=m; redraw(); }
            GuildBadge(p, guild.badgeBackground, guild.badgeEmblem, 25, 41, 47);
            EpisodeModalText(p, "GuildName", guild.name, 83, 43, 150, 16, 15, TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(p, "GuildDescription", guild.description, 83, 61, 170, 44, 10, TextAnchor.UpperLeft).supportRichText=false;
            EpisodeModalText(p, "GuildRegion", "Язык: "+GuildEntryRules.Language(guild.region), 335, 44, 123, 12, 10, TextAnchor.MiddleLeft);
            EpisodeModalText(p, "MinimumRating", "Мин. рейтинг: "+guild.minFame, 335, 58, 123, 12, 10, TextAnchor.MiddleLeft);
            EpisodeModalText(p, "AdmissionType", GuildEntryRules.TypeName(guild.entryType), 335, 72, 96, 12, 10, TextAnchor.MiddleLeft);
            EpisodeModalText(p, "MemberCount", "Участников: "+guild.memberCount+" / "+GuildEntryRules.Capacity, 335, 86, 96, 12, 10, TextAnchor.MiddleLeft);
            var leave = WindowArt(p, "GuildLeaveFace", 433, 76, 26, 26);
            WindowArt(p, "GuildExitSign", 436, 79, 20, 20);
            EpisodeClick(p, "Leave", 433, 76, 26, 26, ()=> {guildLeavePrompt=true; redraw();}, face:leave);
            WindowButton(p, "GuildOrderRating", "Рейтинг", guildActivity ? "GuildOrder" : "GuildOrderActive", 18, 115, 100, 27, ()=> {guildActivity=false; redraw();});
            WindowButton(p, "GuildOrderActivity", "Активность", guildActivity ? "GuildOrderActive" : "GuildOrder", 121, 115, 100, 27, ()=> {guildActivity=true; redraw();});
            DrawGuildShopButton(p,redraw);
            WindowButton(p, "GuildHydra", "Гидра", "Green", 393, 114, 70, 28, ()=>HydraRequested?.Invoke());
            var members=guild.members ?? Array.Empty<GuildMember>();
            var roster=guildActivity ? members.OrderByDescending(m=>m.activityKnown ? m.activityPoints : 0).ToArray()
                                     : members.OrderByDescending(m=>m.fame).ToArray();
            var list=Scroll(p, "Members", 13, 148, 454, 155, roster.Length*36);
            for(int i=0; i<roster.Length; i++)
                DrawGuildMemberRow(list.content, roster[i], i, 36*i, roster[i].id==ownId, guildActivity, Inspect);
        }

        void DrawGuildLeavePrompt(Action cancel)
        {
            DrawGuildMessageBox("GuildLeavePrompt","Выход из альянса","Выйти из альянса?",15,
                ("CancelGuildLeave","Нет",cancel),("ConfirmGuildLeave","Выйти",()=>{guildLeavePrompt=false; GuildLeave?.Invoke();}),redConfirm:true);
        }

        void DrawGuildMessageBox(string route,string title,string message,int textHeight,
            (string id,string label,Action click) cancel,(string id,string label,Action click) confirm,bool redConfirm,bool busy=false)
        {
            const int width=226;
            int extra=textHeight-15;
            var p=OpenGameWindow(route,extra==0?"GuildLeavePrompt":"MercenarySendPrompt",width,105+extra,cancel.click,showClose:false);
            EpisodeModalText(p,"Heading",title,(width-181)*.5f,2,181,25,14);
            EpisodeModalText(p,"Prompt",message,13,36,200,textHeight,12);
            WindowButton(p,cancel.id,cancel.label,redConfirm?"Green":"GuildLeaveConfirmFace",23,64+extra,89,28,cancel.click,!busy);
            WindowButton(p,confirm.id,confirm.label,redConfirm?"GuildLeaveConfirmFace":"Green",114,64+extra,89,28,confirm.click,!busy);
        }

        void DrawGuildMemberDetails(GuildMember member, Action close)
        {
            var p=OpenGameWindow("GuildMemberDetails", "GuildLeavePrompt", 226, 105, close);
            EpisodeModalText(p, "Heading", member.displayName, 9, 2, 181, 25, 14).supportRichText=false;
            GuildPublicAvatar(p, 14, 41, member.teamLevel);
            EpisodeModalText(p, "Role", member.isLeader?"Глава альянса":"Участник", 60, 35, 153, 22, 12, TextAnchor.MiddleLeft);
            EpisodeModalText(p, "Rating", "Рейтинг: "+member.fame, 60, 57, 153, 25, 12, TextAnchor.MiddleLeft, EpisodeIce);
        }
    }
}
