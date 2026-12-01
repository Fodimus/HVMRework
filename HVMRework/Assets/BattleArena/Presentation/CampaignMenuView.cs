using System;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        private int chapter, difficulty = 1;
        public void FocusCampaignStage(int chapterId,int stageDifficulty)
        {
            chapter=Mathf.Max(1,chapterId);
            difficulty=Mathf.Max(1,stageDifficulty);
        }
        private ScrollRect rosterScroll;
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
                ChapterFocusChanged?.Invoke(chapter,difficulty);
                ShowCampaign(page);
            }
            ShowOpeningArchipelago(stages,page.Energy??"",page.Gold,difficulty,true,false,false,page.Muted,
                ()=>page.Muted=page.ToggleSound?.Invoke()??page.Muted,mode=>Change(chapter,mode),
                page.Drops??(_=>Array.Empty<EpisodeTrophy>()),()=>WorldMapRequested?.Invoke(),
                firstAvailable?.Id??0,chapter,id=>Change(id,1));
            if(page.OpenSecretMission!=null && page.SecretMissionTimeLeft?.Invoke()>0)
                AddSecretMissionShortcut(page.SecretMissionTimeLeft(),page.OpenSecretMission);
        }

        public void ShowSquad(SquadPage page)
        {
            if (page == null) throw new ArgumentNullException(nameof(page));
            float prior=screenType=="Squad" && rosterScroll ? rosterScroll.verticalNormalizedPosition : 1;
            Open("Squad");
            Picture(screen,"SquadHall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(10,18,29,85));
            TopBar("Выбор отряда",page.Profile,true);
            var fighters=page.Fighters??Array.Empty<FighterCard>();
            var chosen=fighters.Where(f=>f.Selected).ToArray();
            var party=Box(screen,"Party",38,114,508,662,Panel).rectTransform;
            Box(party,"Edge",0,0,508,3,Brass);
            Label(party,"Stage",page.StageName,24,23,460,70,36,Paper,TextAnchor.MiddleLeft,true);
            int cap=Mathf.Max(1,page.Capacity);
            Label(party,"PartyCount","В отряде  "+chosen.Length+" / "+cap,25,98,460,44,24,Gold,TextAnchor.MiddleLeft,true);
            var list=Scroll(party,"SelectedFighters",21,154,466,page.Boss == null ? 408 : 320,Mathf.Max(cap,chosen.Length)*77);
            if (page.Boss != null) DrawCampaignBossPreview(party, page.Boss);
            for(int i=0;i<Mathf.Max(cap,chosen.Length);i++)
            {
                var slot=Box(list.content,"Slot"+(i+1),0,i*77,466,69,i<chosen.Length?PanelLight:Navy);
                if(i>=chosen.Length)
                {
                    Label(slot.rectTransform,"Empty","Свободное место",18,0,415,69,19,Muted);
                    continue;
                }
                var member=chosen[i];
                Portrait(slot.rectTransform,5,2,65,member.Portrait);
                Label(slot.rectTransform,"Hero",member.Name,81,4,309,35,23,Paper,TextAnchor.MiddleLeft,true);
                Label(slot.rectTransform,"Details",member.Detail,81,38,309,25,16,Muted);
                Label(slot.rectTransform,"Remove","−",409,0,40,69,30,Gold,TextAnchor.MiddleCenter);
                ActionOn(slot,()=>FighterToggled?.Invoke(member.Id),true);
            }
            if (page.AutoUltimates.HasValue)
            {
                ActionButton(party,"HydraAutoUltimates",page.AutoUltimates.Value ? "Авто · вкл" : "Авто · выкл",24,579,145,61,
                    ()=>HydraToggleAuto?.Invoke(),true,page.AutoUltimates.Value);
                ActionButton(party,"StartBattle",page.ConfirmText,181,579,303,61,()=>FightRequested?.Invoke(),page.CanFight,true);
            }
            else if (page.AutoBattleText == null)
                ActionButton(party,"StartBattle",page.ConfirmText ?? "В бой",24,579,460,61,()=>FightRequested?.Invoke(),page.CanFight,true);
            else
            {
                ActionButton(party,"StageAutoBattle",page.AutoBattleText,24,579,293,61,
                    ()=>StageAutoBattleRequested?.Invoke(page.AutoBattleStage,page.AutoBattleSequence),page.CanAutoBattle);
                ActionButton(party,"StartBattle",page.ConfirmText ?? "В бой",328,579,156,61,()=>FightRequested?.Invoke(),page.CanFight,true);
            }
            var roster=Box(screen,"Roster",573,114,829,662,Panel).rectTransform;
            Box(roster,"Edge",0,0,829,3,Brass);
            Label(roster,"Title","Герои",24,14,560,54,31,Paper,TextAnchor.MiddleLeft,true);
            Label(roster,"Count",fighters.Length.ToString(),659,18,140,43,21,Gold,TextAnchor.MiddleRight,true);
            const int columns=4;
            rosterScroll=Scroll(roster,"RosterScroll",18,79,798,564,Mathf.CeilToInt(fighters.Length/(float)columns)*174);
            for(int i=0;i<fighters.Length;i++)
            {
                var fighter=fighters[i];
                var item=Box(rosterScroll.content,"Hero"+fighter.Id,i%columns*198,i/columns*174,190,166,
                    fighter.Selected?Teal:PanelLight);
                Portrait(item.rectTransform,50,5,90,fighter.Portrait);
                if(fighter.Selected) Label(item.rectTransform,"Selected","✓",151,4,31,27,23,Gold,TextAnchor.MiddleCenter,true);
                Label(item.rectTransform,"Name",fighter.Name,5,95,180,34,22,Paper,TextAnchor.MiddleCenter,true);
                Label(item.rectTransform,"Details",fighter.Detail,5,128,180,32,15,Muted,TextAnchor.MiddleCenter);
                ActionOn(item,()=>FighterToggled?.Invoke(fighter.Id),fighter.Selected||chosen.Length<cap);
            }
            rosterScroll.verticalNormalizedPosition=prior;
        }

        public void ShowResult(ResultPage page)
        {
            if (page == null) throw new ArgumentNullException(nameof(page));
            string lastField=battleFieldKey;
            Open("Result");
            Picture(screen,"Battlefield",0,0,Width,Height,LoadField(string.IsNullOrEmpty(lastField)?"bg_ch_forest":lastField),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(11,22,33,198));
            var panel=Box(screen,"ResultPanel",325,138,790,536,Panel).rectTransform;
            Box(panel,"Edge",0,0,790,3,Brass);
            var banner=Art("Interface/"+(page.Victory?"Victor":"Defeat"));
            Picture(panel,"Banner",95,35,600,93,banner);
            Label(panel,"Outcome",page.Victory?"Победа":"Поражение",165,47,460,65,45,
                page.Victory?new Color32(80,50,23,255):Navy,TextAnchor.MiddleCenter,true);
            Label(panel,"Stage",page.StageName,35,150,720,65,36,Paper,TextAnchor.MiddleCenter,true);
            Label(panel,"Summary",page.Summary,56,229,678,73,25,Muted,TextAnchor.MiddleCenter);
            Label(panel,"Reward",page.Reward,46,315,699,88,26,Gold,TextAnchor.MiddleCenter,true);
            if(!page.Victory) ActionButton(panel,"Retry","Повторить",401,433,344,66,()=>RetryRequested?.Invoke(),true,true);
            else if(page.CanContinue) ActionButton(panel,"Next","Далее",401,433,344,66,()=>ContinueRequested?.Invoke(),true,true);
            bool single=page.Victory&&!page.CanContinue;
            ActionButton(panel,"Campaign",page.BackText ?? "К кампании",single?223:45,433,344,66,()=>BackRequested?.Invoke(),true,single);
        }
    }
}
