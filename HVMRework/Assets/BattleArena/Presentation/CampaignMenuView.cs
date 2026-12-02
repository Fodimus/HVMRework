using System;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class CampaignMenuView
    {

        readonly CampaignCanvas core;
        internal CampaignMenuView(CampaignCanvas core) => this.core = core;
        internal int chapter, difficulty = 1;
        public void FocusCampaignStage(int chapterId,int stageDifficulty)
        {
            chapter=Mathf.Max(1,chapterId);
            difficulty=Mathf.Max(1,stageDifficulty);
        }
        internal ScrollRect rosterScroll;
        public void ShowCampaign(CampaignPage page)
        {
            if(page==null) throw new ArgumentNullException(nameof(page));
            var stages=page.Stages??Array.Empty<StageCard>();
            var firstAvailable=stages.Where(s=>s.Chapter==chapter && s.Difficulty==difficulty)
                .OrderBy(s=>s.Number).FirstOrDefault(s=>s.Unlocked && !s.Completed);
            void Change(int nextChapter,int nextDifficulty)
            {
                chapter=nextChapter;
                difficulty=nextDifficulty;
                core.NavigationMapView.ChapterFocusChanged?.Invoke(chapter,difficulty);
                ShowCampaign(page);
            }
            core.EpisodeMapPart.ShowOpeningArchipelago(stages,page.Energy??"",page.Gold,difficulty,true,false,false,page.Muted,
                ()=>page.Muted=page.ToggleSound?.Invoke()??page.Muted,mode=>Change(chapter,mode),
                page.Drops??(_=>Array.Empty<EpisodeTrophy>()),()=>core.NavigationMapView.WorldMapRequested?.Invoke(),
                firstAvailable?.Id??0,chapter,id=>Change(id,1));
            if(page.OpenSecretMission!=null && page.SecretMissionTimeLeft?.Invoke()>0)
                core.EpisodeMapPart.AddSecretMissionShortcut(page.SecretMissionTimeLeft(),page.OpenSecretMission);
        }

        public void ShowSquad(SquadPage page)
        {
            if (page == null) throw new ArgumentNullException(nameof(page));
            float prior=core.screenType=="Squad" && rosterScroll ? rosterScroll.verticalNormalizedPosition : 1;
            core.Open("Squad");
            UiWidgets.Picture(core.screen,"SquadHall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(10,18,29,85));
            core.UiWidgets.TopBar("Выбор отряда",page.Profile,true);
            var fighters=page.Fighters??Array.Empty<FighterCard>();
            var chosen=fighters.Where(f=>f.Selected).ToArray();
            var party=UiWidgets.Box(core.screen,"Party",38,114,508,662,CampaignCanvas.Panel).rectTransform;
            UiWidgets.Box(party,"Edge",0,0,508,3,CampaignCanvas.Brass);
            core.UiWidgets.Label(party,"Stage",page.StageName,24,23,460,70,36,CampaignCanvas.Paper,TextAnchor.MiddleLeft,true);
            int cap=Mathf.Max(1,page.Capacity);
            core.UiWidgets.Label(party,"PartyCount","В отряде  "+chosen.Length+" / "+cap,25,98,460,44,24,CampaignCanvas.Gold,TextAnchor.MiddleLeft,true);
            var list=core.UiWidgets.Scroll(party,"SelectedFighters",21,154,466,page.Boss == null ? 408 : 320,Mathf.Max(cap,chosen.Length)*77);
            if (page.Boss != null) core.CampaignBossView.DrawCampaignBossPreview(party, page.Boss);
            for(int i=0;i<Mathf.Max(cap,chosen.Length);i++)
            {
                var slot=UiWidgets.Box(list.content,"Slot"+(i+1),0,i*77,466,69,i<chosen.Length?CampaignCanvas.PanelLight:CampaignCanvas.Navy);
                if(i>=chosen.Length)
                {
                    core.UiWidgets.Label(slot.rectTransform,"Empty","Свободное место",18,0,415,69,19,CampaignCanvas.Muted);
                    continue;
                }
                var member=chosen[i];
                core.UiWidgets.Portrait(slot.rectTransform,5,2,65,member.Portrait);
                core.UiWidgets.Label(slot.rectTransform,"Hero",member.Name,81,4,309,35,23,CampaignCanvas.Paper,TextAnchor.MiddleLeft,true);
                core.UiWidgets.Label(slot.rectTransform,"Details",member.Detail,81,38,309,25,16,CampaignCanvas.Muted);
                core.UiWidgets.Label(slot.rectTransform,"Remove","−",409,0,40,69,30,CampaignCanvas.Gold,TextAnchor.MiddleCenter);
                UiWidgets.ActionOn(slot,()=>core.FighterToggled?.Invoke(member.Id),true);
            }
            if (page.AutoUltimates.HasValue)
            {
                core.UiWidgets.ActionButton(party,"HydraAutoUltimates",page.AutoUltimates.Value ? "Авто · вкл" : "Авто · выкл",24,579,145,61,
                    ()=>core.GuildHydraView.HydraToggleAuto?.Invoke(),true,page.AutoUltimates.Value);
                core.UiWidgets.ActionButton(party,"StartBattle",page.ConfirmText,181,579,303,61,()=>core.FightRequested?.Invoke(),page.CanFight,true);
            }
            else if (page.AutoBattleText == null)
                core.UiWidgets.ActionButton(party,"StartBattle",page.ConfirmText ?? "В бой",24,579,460,61,()=>core.FightRequested?.Invoke(),page.CanFight,true);
            else
            {
                core.UiWidgets.ActionButton(party,"StageAutoBattle",page.AutoBattleText,24,579,293,61,
                    ()=>core.CampaignAutoBattle.StageAutoBattleRequested?.Invoke(page.AutoBattleStage,page.AutoBattleSequence),page.CanAutoBattle);
                core.UiWidgets.ActionButton(party,"StartBattle",page.ConfirmText ?? "В бой",328,579,156,61,()=>core.FightRequested?.Invoke(),page.CanFight,true);
            }
            var roster=UiWidgets.Box(core.screen,"Roster",573,114,829,662,CampaignCanvas.Panel).rectTransform;
            UiWidgets.Box(roster,"Edge",0,0,829,3,CampaignCanvas.Brass);
            core.UiWidgets.Label(roster,"Title","Герои",24,14,560,54,31,CampaignCanvas.Paper,TextAnchor.MiddleLeft,true);
            core.UiWidgets.Label(roster,"Count",fighters.Length.ToString(),659,18,140,43,21,CampaignCanvas.Gold,TextAnchor.MiddleRight,true);
            const int columns=4;
            rosterScroll=core.UiWidgets.Scroll(roster,"RosterScroll",18,79,798,564,Mathf.CeilToInt(fighters.Length/(float)columns)*174);
            for(int i=0;i<fighters.Length;i++)
            {
                var fighter=fighters[i];
                var item=UiWidgets.Box(rosterScroll.content,"Hero"+fighter.Id,i%columns*198,i/columns*174,190,166,
                    fighter.Selected?CampaignCanvas.Teal:CampaignCanvas.PanelLight);
                core.UiWidgets.Portrait(item.rectTransform,50,5,90,fighter.Portrait);
                if(fighter.Selected) core.UiWidgets.Label(item.rectTransform,"Selected","✓",151,4,31,27,23,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
                core.UiWidgets.Label(item.rectTransform,"Name",fighter.Name,5,95,180,34,22,CampaignCanvas.Paper,TextAnchor.MiddleCenter,true);
                core.UiWidgets.Label(item.rectTransform,"Details",fighter.Detail,5,128,180,32,15,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
                UiWidgets.ActionOn(item,()=>core.FighterToggled?.Invoke(fighter.Id),fighter.Selected||chosen.Length<cap);
            }
            rosterScroll.verticalNormalizedPosition=prior;
        }

        public void ShowResult(ResultPage page)
        {
            if (page == null) throw new ArgumentNullException(nameof(page));
            string lastField=core.CampaignBattleView.battleFieldKey;
            core.Open("Result");
            UiWidgets.Picture(core.screen,"Battlefield",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.CampaignBattleView.LoadField(string.IsNullOrEmpty(lastField)?"bg_ch_forest":lastField),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(11,22,33,198));
            var panel=UiWidgets.Box(core.screen,"ResultPanel",325,138,790,536,CampaignCanvas.Panel).rectTransform;
            UiWidgets.Box(panel,"Edge",0,0,790,3,CampaignCanvas.Brass);
            var banner=core.Art("Interface/"+(page.Victory?"Victor":"Defeat"));
            UiWidgets.Picture(panel,"Banner",95,35,600,93,banner);
            core.UiWidgets.Label(panel,"Outcome",page.Victory?"Победа":"Поражение",165,47,460,65,45,
                page.Victory?new Color32(80,50,23,255):CampaignCanvas.Navy,TextAnchor.MiddleCenter,true);
            core.UiWidgets.Label(panel,"Stage",page.StageName,35,150,720,65,36,CampaignCanvas.Paper,TextAnchor.MiddleCenter,true);
            core.UiWidgets.Label(panel,"Summary",page.Summary,56,229,678,73,25,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
            core.UiWidgets.Label(panel,"Reward",page.Reward,46,315,699,88,26,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
            if(!page.Victory) core.UiWidgets.ActionButton(panel,"Retry","Повторить",401,433,344,66,()=>core.RetryRequested?.Invoke(),true,true);
            else if(page.CanContinue) core.UiWidgets.ActionButton(panel,"Next","Далее",401,433,344,66,()=>core.ContinueRequested?.Invoke(),true,true);
            bool single=page.Victory&&!page.CanContinue;
            core.UiWidgets.ActionButton(panel,"Campaign",page.BackText ?? "К кампании",single?223:45,433,344,66,()=>core.BackRequested?.Invoke(),true,single);
        }
    }
}
