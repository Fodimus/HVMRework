using System;
using System.Globalization;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Presentation;
using BattleArena.Progression;
using BattleArena.Quests;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        enum HeroSheetMode { Details, Summoned, Evolved }
        int stageFromStoneSources;
        static readonly CultureInfo StatCulture=CultureInfo.GetCultureInfo("ru-RU");

        void ReturnToCollection()
        {
            view.HeroDetailsView.DismissSummonCelebration();
            ShowCollectionHero(collectionHero);
        }

        BattleFighter ProjectCollectionHero(FighterDefinition definition,HeroProgress hero,int stars,bool natural=false) =>
            new BattleFighter(fighters,definition,1,hero.level,stars,false,false,0,1,1,
                natural ? null : hero.equipment,default(CampaignRankStats),_=>false,hero.rank,
                (_,skill)=>natural ? 0 : hero.SkillLevelOverride(skill),
                petBond:natural ? null : PetBondFor(hero.unitId),
                enchantmentLevels:natural ? null : hero.GetEnchantmentLevels());

        HeroParameterValue[] ReadHeroParameterSummary(int id)
        {
            var hero=progress.Profile.Hero(id);
            if(hero==null || !fighters.TryGetFighter(id,out var definition)) return Array.Empty<HeroParameterValue>();
            return HeroParameterValue.Read(ProjectCollectionHero(definition,hero,hero.stars,true),
                ProjectCollectionHero(definition,hero,hero.stars));
        }

        void ShowHeroSheet(HeroSheetMode mode,int oldStars=0,HeroCollectionQuote paid=default)
        {
            var hero=progress.Profile.Hero(collectionHero);
            if(hero==null || !fighters.TryGetFighter(collectionHero,out var definition)) return;
            bool preview=mode==HeroSheetMode.Details && HeroCollectionRules.Load().TryGetEvolution(collectionHero,hero.stars,out _);
            int from=mode==HeroSheetMode.Evolved ? oldStars : hero.stars;
            int to=preview ? hero.stars+1 : hero.stars;
            var before=ProjectCollectionHero(definition,hero,from);
            var after=from==to ? before : ProjectCollectionHero(definition,hero,to);
            string Number(float value) => value.ToString("0.##",StatCulture);
            HeroStatRow Stat(string name,string key) => new HeroStatRow(name,Number(before.GetAttribute(key)),Number(after.GetAttribute(key)));
            HeroStatRow Percent(string name,string key) => new HeroStatRow(name,
                Number(before.GetAttribute(key)*100)+" %",Number(after.GetAttribute(key)*100)+" %");
            HeroStatRow Growth(string name,string key) => new HeroStatRow(name,Number(definition.UnitFields.Number(key+from)),
                Number(definition.UnitFields.Number(key+to)));
            string summary=mode==HeroSheetMode.Summoned ? "Новый герой" : mode==HeroSheetMode.Evolved ? "Эволюция" : "Параметры героя";
            string price=mode==HeroSheetMode.Details ? "" : $"Потрачено квантов: {paid.StonesRequired}    ·    Золото: {paid.GoldRequired.ToString("N0",StatCulture)}";
            current=Screen.HeroSheet;
            string bondText=progress.Profile.TryGetPetBond(hero.unitId,out var bonded,out var pet)
                ? $"{pet.Name} · связь ур. {bonded.connectionLevel} · {pet.BonusLabel} +{Number(before.BondAmount)}" : "";
            view.HeroDetailsView.ShowHeroSheet(new HeroSheetPage
            {
                Title=summary,HeroName=definition.DisplayName,Profile=ProfileText(),Portrait=OwnedHeroPortrait(collectionHero),PetBond=bondText,
                UnitId=hero.unitId,Level=hero.level,Rank=hero.rank,FromStars=from,ToStars=to,Preview=preview,
                NewHero=mode==HeroSheetMode.Summoned,Evolved=mode==HeroSheetMode.Evolved,
                HeaderHealth=(int)Math.Floor((mode==HeroSheetMode.Evolved?after:before).RawMaxHealth),
                Primary=mode==HeroSheetMode.Details ? HeroParameterValue.Read(ProjectCollectionHero(definition,hero,from,true),before) : null,
                Premium=definition.UnitFields.Number("class_type")>=2,
                Power=CollectionHeroRating.Read(fighters,hero,mode==HeroSheetMode.Evolved?after:before),
                RevealSkills=mode==HeroSheetMode.Summoned ? CollectionSkills(definition).Where(s=>s.SkillId!=definition.BasicSkillId).Take(5).ToArray() : null,
                Payment=price,Stats=new[]{Stat("Здоровье","HP"),Stat("Физическая атака","PHYSICAL_DAMAGE"),
                    Stat("Магическая сила","MAGIC_STRENGTH"),Stat("Физическая броня","PHYSICAL_ARMOR"),
                    Stat("Магическая защита","MAGIC_RESISTANCE"),Stat("Сила","STRENGTH"),
                    Stat("Ловкость","AGILITY"),Stat("Интеллект","INTELLIGENCE"),
                    Stat("Меткость","HIT"),Stat("Уклонение","DODGE"),
                    Stat("Рейтинг физического крита","PHYSICAL_CRIT"),Stat("Рейтинг магического крита","MAGICAL_CRIT"),
                    Stat("Пробивание брони","PHYSICAL_ARMOR_PENETRATION"),Stat("Игнорирование сопротивления магии","IGNORE_MAGIC_RESISTANCE")},
                RecoveryStats=new[]{Stat("Здоровье между волнами","HP_RECOVERY"),Stat("Энергия между волнами","ENERGY_RECOVERY"),
                    Stat("Здоровье в секунду","HEALTH_SUPPLY"),Stat("Энергия в секунду","ENERGY_SUPPLY"),
                    Stat("Рейтинг кражи здоровья","VAMPIREV"),Stat("Бонус исцеления навыками, HP","HEAL"),
                    Percent("Бонус получаемого лечения","HEAL_MOD")},
                Growth=new[]{Growth("Сила","INC_STRENGTH"),Growth("Ловкость","INC_AGILITY"),Growth("Интеллект","INC_INTELLIGENCE")}
            });
        }

        void ShowStoneSources()
        {
            if(!HeroCollectionRules.Load().TryGetHero(collectionHero,out var entry)) return;
            var player=progress.Profile;
            var catalog=CampaignQuestCatalog.Load();
            var currentIds=progress.GetCampaignQuests().Select(q=>q.Id).ToHashSet();
            var rows=catalog.FindByRewardItem(entry.SoulStoneId).Select(quest=>
            {
                var status=catalog.Get(player,quest.Id);
                int count=quest.Rewards.Where(r=>r.IsItem && r.ItemId==entry.SoulStoneId).Sum(r=>r.Amount);
                int stageId=0;
                if(currentIds.Contains(quest.Id) && !status.Claimed && !status.Claimable &&
                    player.teamLevel>=quest.RequiredTeamLevel &&
                    campaign.TryGetStage(quest.StageId,out var target) && progress.IsUnlocked(target) &&
                    !player.completedStages.Contains(target.Id)) stageId=target.Id;
                return new StoneSourceRow {QuestId=quest.Id,StageId=stageId,Title=quest.Title,
                    Count=count,Detail=status.Claimable?quest.Description:status.RequirementText,
                    Claimable=status.Claimable,Claimed=status.Claimed,Current=currentIds.Contains(quest.Id)};
            }).OrderBy(r=>r.Claimed).ThenByDescending(r=>r.Claimable).ThenByDescending(r=>r.Current).ToArray();
            current=Screen.StoneSources;
            bool hasQuote=CampaignProgress.TryGetHeroPurchase(player,collectionHero,out var quote);
            view.HeroDetailsView.ShowStoneSources(entry.Name,OwnedHeroPortrait(collectionHero),entry.ClassType,
                player.GetItemCount(entry.SoulStoneId),hasQuote?quote.StonesRequired:0,HeroStoneOrigins.GetText(collectionHero),rows);
        }

        void ClaimStoneQuest(int id)
        {
            if(current!=Screen.StoneSources) return;
            try
            {
                progress.ClaimCampaignQuest(id);
                if(id==40001 && OpenEarnedReward()) return;
                ShowStoneSources();
            }
            catch(Exception e) { ShowError(e); }
        }

        void VisitStoneStage(int id)
        {
            if(current!=Screen.StoneSources || !campaign.TryGetStage(id,out var target) || !progress.IsUnlocked(target)) return;
            stageFromStoneSources=id;
            ShowSquad(id);
        }
    }
}
