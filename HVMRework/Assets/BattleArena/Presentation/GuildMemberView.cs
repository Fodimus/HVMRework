using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class GuildMemberView
    {

        readonly CampaignCanvas core;
        internal GuildMemberView(CampaignCanvas core) => this.core = core;
        internal bool guildLeavePrompt, guildActivity;
        internal GuildMember inspectedGuildMember;

        internal void GuildPublicAvatar(RectTransform parent, float x, float y, int level)
        {
            var mask = core.GameWindowsPart.WindowArt(parent, "GuildAvatarMask", x+6, y+4, 24, 25);
            mask.gameObject.AddComponent<Mask>().showMaskGraphic = false;
            UiWidgets.Picture(mask.rectTransform, "Avatar", 0, 0, 24, 25, core.Art("Dungeon/HeroThunder_rare_1"), true);
            core.GameWindowsPart.WindowArt(parent, "GuildAvatarFrame", x, y, 35, 35);
            if (level <= 0) return;
            core.GameWindowsPart.WindowArt(parent, "GuildAvatarLevel", x+21, y+20, 14, 13);
            core.FirstEpisodePart.EpisodeModalText(parent, "TeamLevel", level.ToString(), x+21, y+20, 14, 12, 8);
        }

        internal void DrawGuildMemberRow(RectTransform parent, GuildMember member, int index, float top, bool own, bool activity=false, Action<GuildMember> inspect=null)
        {
            var row = core.GameWindowsPart.WindowArt(parent, own ? "GuildRosterOwnRow" : "GuildRosterRow", 0, top+1, 454, 35).rectTransform;
            core.FirstEpisodePart.EpisodeModalText(row, "Position"+index, (index+1).ToString(), 4, 0, 24, 35, 13);
            GuildPublicAvatar(row, 30, 1, member.teamLevel);
            core.FirstEpisodePart.EpisodeModalText(row, "Member"+index, member.displayName, 79, 4, 135, 14, 12, TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(row, "Rank"+index, member.isLeader ? "Глава альянса" : "Участник", 79, 17, 135, 13, 10, TextAnchor.MiddleLeft, FirstEpisodePart.EpisodeIce);
            if(activity)
            {
                core.GameWindowsPart.WindowArt(row,"GuildActivityPanel",280,5,130,27);
                core.FirstEpisodePart.EpisodeModalText(row,"ActivityCaption","Очки",288,11,45,14,10,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(row,"ActivityPoints", member.activityKnown ? member.activityPoints.ToString() : "-",337,11,45,14,10,TextAnchor.MiddleRight,FirstEpisodePart.EpisodeIce);
                core.GameWindowsPart.WindowArt(row,"GuildActivityIcon",385,8,20,20);
            }
            else
            {
                core.GameWindowsPart.WindowArt(row, "GuildRatingPanel", 314, 5, 105, 26);
                core.FirstEpisodePart.EpisodeModalText(row, "RatingCaption", "Рейтинг", 326, 10, 45, 15, 10, TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(row, "MemberRating", member.fame.ToString(), 374, 10, 37, 15, 10, TextAnchor.MiddleRight, FirstEpisodePart.EpisodeIce);
            }
            if (inspect == null) return;
            var info = core.GameWindowsPart.WindowArt(row, "GuildMemberInfoFace", 423, 9, 27, 20);
            core.FirstEpisodePart.EpisodeModalText(row,"InfoGlyph","i",429,9,13,16,13);
            core.FirstEpisodePart.EpisodeClick(row, "MemberInfo"+index, 420, 2, 34, 31, ()=>inspect(member), face:info);
        }

        internal void DrawGuildMembers(RectTransform p, GuildInfo guild, string ownId, Action redraw)
        {
            void Inspect(GuildMember m) { inspectedGuildMember=m; redraw(); }
            core.GuildView.GuildBadge(p, guild.badgeBackground, guild.badgeEmblem, 25, 41, 47);
            core.FirstEpisodePart.EpisodeModalText(p, "GuildName", guild.name, 83, 43, 150, 16, 15, TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p, "GuildDescription", guild.description, 83, 61, 170, 44, 10, TextAnchor.UpperLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p, "GuildRegion", "Язык: "+GuildEntryRules.Language(guild.region), 335, 44, 123, 12, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p, "MinimumRating", "Мин. рейтинг: "+guild.minFame, 335, 58, 123, 12, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p, "AdmissionType", GuildEntryRules.TypeName(guild.entryType), 335, 72, 96, 12, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p, "MemberCount", "Участников: "+guild.memberCount+" / "+GuildEntryRules.Capacity, 335, 86, 96, 12, 10, TextAnchor.MiddleLeft);
            var leave = core.GameWindowsPart.WindowArt(p, "GuildLeaveFace", 433, 76, 26, 26);
            core.GameWindowsPart.WindowArt(p, "GuildExitSign", 436, 79, 20, 20);
            core.FirstEpisodePart.EpisodeClick(p, "Leave", 433, 76, 26, 26, ()=> {guildLeavePrompt=true; redraw();}, face:leave);
            core.GameWindowsPart.WindowButton(p, "GuildOrderRating", "Рейтинг", guildActivity ? "GuildOrder" : "GuildOrderActive", 18, 115, 100, 27, ()=> {guildActivity=false; redraw();});
            core.GameWindowsPart.WindowButton(p, "GuildOrderActivity", "Активность", guildActivity ? "GuildOrderActive" : "GuildOrder", 121, 115, 100, 27, ()=> {guildActivity=true; redraw();});
            core.GuildExpeditionShopView.DrawGuildShopButton(p,redraw);
            core.GameWindowsPart.WindowButton(p, "GuildHydra", "Гидра", "Green", 393, 114, 70, 28, ()=>core.GuildHydraView.HydraRequested?.Invoke());
            var members=guild.members ?? Array.Empty<GuildMember>();
            var roster=guildActivity ? members.OrderByDescending(m=>m.activityKnown ? m.activityPoints : 0).ToArray()
                                     : members.OrderByDescending(m=>m.fame).ToArray();
            var list=core.UiWidgets.Scroll(p, "Members", 13, 148, 454, 155, roster.Length*36);
            for(int i=0; i<roster.Length; i++)
                DrawGuildMemberRow(list.content, roster[i], i, 36*i, roster[i].id==ownId, guildActivity, Inspect);
        }

        internal void DrawGuildLeavePrompt(Action cancel)
        {
            DrawGuildMessageBox("GuildLeavePrompt","Выход из альянса","Выйти из альянса?",15,
                ("CancelGuildLeave","Нет",cancel),("ConfirmGuildLeave","Выйти",()=>{guildLeavePrompt=false; core.GuildView.GuildLeave?.Invoke();}),redConfirm:true);
        }

        internal void DrawGuildMessageBox(string route,string title,string message,int textHeight,
            (string id,string label,Action click) cancel,(string id,string label,Action click) confirm,bool redConfirm,bool busy=false)
        {
            const int width=226;
            int extra=textHeight-15;
            var p=core.GameWindowsPart.OpenGameWindow(route,extra==0?"GuildLeavePrompt":"MercenarySendPrompt",width,105+extra,cancel.click,showClose:false);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading",title,(width-181)*.5f,2,181,25,14);
            core.FirstEpisodePart.EpisodeModalText(p,"Prompt",message,13,36,200,textHeight,12);
            core.GameWindowsPart.WindowButton(p,cancel.id,cancel.label,redConfirm?"Green":"GuildLeaveConfirmFace",23,64+extra,89,28,cancel.click,!busy);
            core.GameWindowsPart.WindowButton(p,confirm.id,confirm.label,redConfirm?"GuildLeaveConfirmFace":"Green",114,64+extra,89,28,confirm.click,!busy);
        }

        internal void DrawGuildMemberDetails(GuildMember member, Action close)
        {
            var p=core.GameWindowsPart.OpenGameWindow("GuildMemberDetails", "GuildLeavePrompt", 226, 105, close);
            core.FirstEpisodePart.EpisodeModalText(p, "Heading", member.displayName, 9, 2, 181, 25, 14).supportRichText=false;
            GuildPublicAvatar(p, 14, 41, member.teamLevel);
            core.FirstEpisodePart.EpisodeModalText(p, "Role", member.isLeader?"Глава альянса":"Участник", 60, 35, 153, 22, 12, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p, "Rating", "Рейтинг: "+member.fame, 60, 57, 153, 25, 12, TextAnchor.MiddleLeft, FirstEpisodePart.EpisodeIce);
        }
    }
}
