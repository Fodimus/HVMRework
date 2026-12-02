using System;
using System.Linq;
using BattleArena.Pets;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class PetCollectionView
    {

        readonly CampaignView core;
        internal PetCollectionView(CampaignView core) => this.core = core;

        public void ShowPetRoster(string wallet, string notice, Action<PetTab> tab, PetTile[] tiles,
            int page, int pages, int owned, Action<int> select, Action<int> turn)
        {
            core.PetAssignmentView.PetHeader(PetTab.Collection, wallet, notice, tab);
            var panel = CampaignView.Box(core.screen, "PetRoster", 34, 171, 1372, 604, CampaignView.Navy).rectTransform;
            core.Label(panel, "PetCount", $"Получено {owned} из {PetCatalog.Load().All.Count}", 22, 7, 780, 48, 25, CampaignView.Gold, bold:true);
            for (int i = 0; i < tiles.Length; i++)
            {
                var tile = tiles[i];
                var card = CampaignView.Box(panel, "PetRoster"+tile.Id, 20+i%4*335, 64+i/4*143, 324, 132, tile.Selected ? CampaignView.Teal : CampaignView.PanelLight);
                CampaignView.Picture(card.rectTransform, "Portrait", 7, 12, 106, 106, tile.Portrait, true);
                core.Label(card.rectTransform, "Name", tile.Name, 119, 7, 199, 62, 22, CampaignView.Paper, bold:true);
                core.Label(card.rectTransform, "Detail", tile.Detail, 119, 70, 198, 56, 18, CampaignView.Gold);
                CampaignView.ActionOn(card, () => select(tile.Id), true);
            }
            core.ActionButton(panel, "PetPrev", "Назад", 389, 521, 164, 57, () => turn(page-1), page>0);
            core.Label(panel, "PetPage", $"{page+1} / {pages}", 571, 521, 230, 57, 22, CampaignView.Paper, TextAnchor.MiddleCenter);
            core.ActionButton(panel, "PetNext", "Дальше", 819, 521, 164, 57, () => turn(page+1), page+1<pages);
        }

        public void ShowPetDetail(string wallet, string notice, Action<PetTab> tab, PetOptions quote,
            Texture2D portrait, bool active, string owner, string potion, Action<PetAction> act, Action<int> equip)
        {
            core.PetAssignmentView.PetHeader(PetTab.Collection, wallet, notice, tab);
            var def = quote.Definition;
            var record = quote.Record;
            var left = CampaignView.Box(core.screen,"PetIdentity",34,171,387,604,CampaignView.Navy).rectTransform;
            CampaignView.Picture(left,"PetPortrait",65,16,258,219,portrait,true);
            core.Label(left,"PetName",def.Name,15,237,357,56,30,CampaignView.Gold,TextAnchor.MiddleCenter,true);
            core.Label(left,"PetLevels",record == null ? $"Призыв · {def.InitialStars}★" :
                $"{record.stars}★     Уровень {record.level}     Ранг {record.rank}",12,305,363,49,23,CampaignView.Paper,TextAnchor.MiddleCenter);
            core.Label(left,"PetFragments",$"Личные кванты   {quote.StonesOwned:N0}" + (record==null ? $" / {quote.RecruitStones}" : ""),
                12,359,363,53,22,CampaignView.Paper,TextAnchor.MiddleCenter);
            core.ActionButton(left,"PetSkills","Способности",18,429,351,65,()=>act(PetAction.Skills));
            if (record!=null) core.ActionButton(left,"PetActive",active ? "Снять выбор" : "Выбрать питомца",
                18,513,351,65,()=>act(PetAction.Active),true,!active);
            var panel = CampaignView.Box(core.screen,"PetDevelopment",439,171,967,604,CampaignView.Panel).rectTransform;
            if (record==null)
            {
                core.Label(panel,"PetRecruitTitle","Призыв питомца",34,52,895,65,35,CampaignView.Gold,bold:true);
                core.Label(panel,"PetRecruitHelp",$"Соберите {quote.RecruitStones} квантов питомца «{def.Name}» в сферах призыва. Камни для сфер можно получить за экспертные поручения.",
                    34,139,875,151,27,CampaignView.Paper);
                core.ActionButton(panel,"PetRecruit"+def.Id,$"Призвать · {quote.RecruitStones} квантов",34,346,496,78,
                    ()=>act(PetAction.Recruit),string.IsNullOrEmpty(quote.RecruitReason),true);
                core.ActionButton(panel,"PetGoSummon","К сферам",34,452,290,66,()=>tab(PetTab.Spheres));
                return;
            }
            var train = string.IsNullOrEmpty(quote.TrainReason)
                ? (quote.TrainItemCount>0 ? $"{potion} ×{quote.TrainItemCount} · +{quote.TrainExperience} опыта" : "Применить накопленный опыт")
                : quote.TrainReason;
            core.Label(panel,"PetXp",$"Опыт {record.experience:N0} / {quote.ExperienceRequired:N0}",18,6,930,38,22,CampaignView.Gold,bold:true);
            core.ActionButton(panel,"PetTrain",train,18,52,525,65,()=>act(PetAction.Train),string.IsNullOrEmpty(quote.TrainReason));
            core.ActionButton(panel,"PetEvolve",quote.EvolutionStones>0 ? $"Эволюция · {quote.EvolutionStones} кв. / {quote.EvolutionGold:N0} зол." : "Все звёзды открыты",
                555,52,394,65,()=>act(PetAction.Evolve),string.IsNullOrEmpty(quote.EvolveReason));
            core.Label(panel,"PetGearTitle","Снаряжение",18,125,930,38,24,CampaignView.Gold,bold:true);
            foreach (var slot in quote.Slots)
            {
                string cost = slot.Equipped ? "Создано" : record.level<slot.RequiredLevel ? $"Уровень {slot.RequiredLevel}"
                    : $"{slot.GoldCost:N0} зол. · {slot.ScrollCost:N0} св.";
                core.ActionButton(panel,"PetEquip"+slot.Index,slot.Name+"\n"+cost,18+slot.Index%3*312,172+slot.Index/3*84,302,77,
                    ()=>equip(slot.Index),string.IsNullOrEmpty(slot.Reason));
            }
            core.ActionButton(panel,"PetPromote","Слияние",18,350,235,58,()=>act(PetAction.Promote),string.IsNullOrEmpty(quote.PromoteReason));
            core.Label(panel,"PetPromoteInfo",quote.PromoteReason,268,350,675,58,19,CampaignView.Muted);
            bool bondOpen=record.rank>=def.SkillUnlockRanks[4];
            string bond= !bondOpen ? $"Связь с хозяином откроется на ранге {def.SkillUnlockRanks[4]}" :
                record.ownerHeroId==0 ? "Хозяин не назначен" : $"{owner} · связь ур. {record.connectionLevel} · {def.BonusLabel} +{def.ConnectionBase+(record.connectionLevel-1)*def.ConnectionGrowth:0.##}";
            core.Label(panel,"PetOwner",bond,18,426,920,49,23,CampaignView.Gold,bold:true);
            core.ActionButton(panel,"PetOwners","Выбрать хозяина",18,500,383,65,()=>act(PetAction.Owners),bondOpen);
            core.ActionButton(panel,"PetTrainBond",$"Улучшить связь · {quote.ConnectionScrolls:N0} св.",415,500,533,65,
                ()=>act(PetAction.TrainBond),string.IsNullOrEmpty(quote.ConnectionReason));
        }

        public void ShowPetOwners(string wallet,string notice,Action<PetTab> tab,string name,PetTile[] heroes,
            bool bound,Action<int> choose)
        {
            core.PetAssignmentView.PetHeader(PetTab.Collection,wallet,notice,tab);
            var panel=CampaignView.Box(core.screen,"PetOwnersPanel",34,171,1372,604,CampaignView.Navy).rectTransform;
            core.Label(panel,"Title",name+" · совместимые герои в отряде игрока",20,11,995,55,26,CampaignView.Gold,bold:true);
            if (bound) core.ActionButton(panel,"PetUnbind","Снять связь",1070,12,282,53,()=>choose(0));
            if (heroes.Length==0) core.Label(panel,"PetNoOwner","В коллекции пока нет совместимого героя.",20,112,1300,80,25,CampaignView.Paper);
            var scroll=core.Scroll(panel,"PetOwnersList",19,82,1335,505,Math.Max(505,(heroes.Length+3)/4*108));
            for (int i=0;i<heroes.Length;i++)
            {
                var h=heroes[i];
                var tile=CampaignView.Box(scroll.content,"PetOwner"+h.Id,i%4*328,i/4*108,316,99,h.Selected ? CampaignView.Teal : CampaignView.PanelLight);
                CampaignView.Picture(tile.rectTransform,"Portrait",8,10,78,78,h.Portrait,true);
                core.Label(tile.rectTransform,"Name",h.Name,96,3,214,51,21,CampaignView.Paper,bold:true);
                core.Label(tile.rectTransform,"Status",h.Detail,96,51,214,44,17,CampaignView.Gold);
                CampaignView.ActionOn(tile,()=>choose(h.Id),h.Enabled);
            }
        }

        public void ShowPetSkills(string wallet,string notice,Action<PetTab> tab,string name,PetSkillCard[] skills,Action<int> train)
        {
            core.PetAssignmentView.PetHeader(PetTab.Collection,wallet,notice,tab);
            var panel=CampaignView.Box(core.screen,"PetSkillsPanel",34,171,1372,604,CampaignView.Navy).rectTransform;
            core.Label(panel,"Title",name+" · способности",21,8,1320,49,28,CampaignView.Gold,bold:true);
            var scroll=core.Scroll(panel,"PetSkillsList",18,69,1338,512,skills.Length*198);
            for (int i=0;i<skills.Length;i++)
            {
                var row=CampaignView.Box(scroll.content,"PetSkill"+i,0,i*198,1305,189,CampaignView.PanelLight).rectTransform;
                var card=skills[i];
                CampaignView.Picture(row,"Icon",18,14,81,81,card.Icon,true);
                core.Label(row,"Title",card.Title,120,7,835,42,24,CampaignView.Gold,bold:true);
                core.Label(row,"Description",card.Description,120,55,1165,123,21,CampaignView.Paper);
                if (!string.IsNullOrEmpty(card.ButtonText))
                {
                    int slot=i;
                    core.ActionButton(row,"PetSkillTrain"+slot,card.ButtonText,970,6,315,50,()=>train(slot),card.CanTrain);
                }
            }
        }

        public void ShowPetSpheres(string wallet,string notice,Action<PetTab> tab,int league,long stones,string service,
            Action<int> buy,Action refresh,Action arena)
        {
            core.PetAssignmentView.PetHeader(PetTab.Spheres,wallet,notice,tab);
            var panel=CampaignView.Box(core.screen,"PetSummoning",34,171,1372,604,CampaignView.Navy).rectTransform;
            core.Label(panel,"PetLeague",league>0 ? $"Лига Арены {league}" : service,20,13,745,62,24,CampaignView.Paper,bold:true);
            core.ActionButton(panel,"PetRefreshLeague","Обновить лигу",785,17,267,56,refresh);
            core.ActionButton(panel,"PetVisitArena","На Арену",1070,17,282,56,arena);
            var rules=PetCatalog.Load();
            for (int i=0;i<rules.Spheres.Length;i++)
            {
                var sphere=rules.Spheres[i];
                var card=CampaignView.Box(panel,"PetSphereCard"+sphere.Id,17+i*451,99,436,478,CampaignView.PanelLight).rectTransform;
                CampaignView.Picture(card,"SummonStone",143,23,150,137,core.Art("Pets/summon"),true);
                core.Label(card,"Name",sphere.Name,10,164,416,66,27,CampaignView.Gold,TextAnchor.MiddleCenter,true);
                core.Label(card,"Contents",$"{rules.SphereDrops} личных квантов\nТребуется лига {sphere.RequiredLeague}",12,244,412,98,23,CampaignView.Paper,TextAnchor.MiddleCenter);
                core.ActionButton(card,"PetSphere"+sphere.Id,$"Открыть · камней {sphere.StoneCost}",16,371,404,75,()=>buy(sphere.Id),
                    league>=sphere.RequiredLeague && stones>=sphere.StoneCost,true);
            }
        }

        public void ShowPetConfirmation(string wallet,Action<PetTab> tab,string title,string body,Action yes,Action no)
        {
            core.PetAssignmentView.PetHeader(PetTab.Collection,wallet,"",tab);
            var panel=CampaignView.Box(core.screen,"PetConfirmation",283,224,874,430,CampaignView.Navy).rectTransform;
            core.Label(panel,"Title",title,26,22,822,75,32,CampaignView.Gold,bold:true);
            core.Label(panel,"Body",body,26,107,822,149,24,CampaignView.Paper);
            core.ActionButton(panel,"PetCancel","Отмена",26,312,389,77,no);
            core.ActionButton(panel,"PetConfirm","Подтвердить",443,312,405,77,yes,true,true);
        }
    }

    public sealed class PetTile
        {
            public int Id;
            public string Name, Detail;
            public Texture2D Portrait;
            public bool Selected, Enabled = true;
        }

    public enum PetAction { Recruit, Active, Train, Evolve, Promote, Owners, TrainBond, Skills }

    public sealed class PetSkillCard
        {
            public string Title,Description,ButtonText;
            public Texture2D Icon;
            public bool CanTrain;
        }
}
