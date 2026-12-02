#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Ports;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public static class DefensivePetArtCheck
    {
        [Serializable] sealed class Clip { public int Id; public float Idle,Attack,DisplaySize; }
        [Serializable] sealed class SheetCatalog { public Clip[] Clips; }
        static readonly (int id, string tag, string stat)[] Expected = {
            (5113,"elf","MAGIC_RESISTANCE"),(5115,"robot","PHYSICAL_ARMOR"),
            (5116,"elf","MAGIC_RESISTANCE"),(5123,"light","PHYSICAL_ARMOR"),
            (5125,"dwarf","MAGIC_RESISTANCE"),(5128,"fly","MAGIC_RESISTANCE"),
            (5133,"robot","MAGIC_RESISTANCE"),(5145,"sea_guards","MAGIC_RESISTANCE"),
            (5158,"light","MAGIC_RESISTANCE"),(5166,"robot","MAGIC_RESISTANCE")
        };

        public static string Run()
        {
            const string prefix="BattleArena/Presentation/Pets/";
            var sheets=JsonUtility.FromJson<SheetCatalog>(GameAssets.Load<TextAsset>(prefix+"BattleClips").text);
            var fighters=FighterCatalog.Load();
            var stages=CampaignCatalog.Load();
            var rules=PetCatalog.Load();
            string directory=Path.Combine(Path.GetTempPath(),"ba-defensive-pet-art-"+Guid.NewGuid().ToString("N"));
            var store=ProfileStores.OpenJourney(directory,()=>PlayerJourney.Create(stages,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=65;
                p.PlayerJourneyPetProgress.EnsurePetSystem();
                foreach(var e in Expected)
                    p.pets.roster.Add(new PetProgress { id=e.id,level=65,rank=7,stars=2,connectionLevel=1 });
            });
            var game=ProfileStores.OpenProgress(stages,directory);
            foreach(var e in Expected)
            {
                game.PetProgressComponent.SelectActivePet(e.id,game.Profile.pets.revision);
                var pet=store.Load().PlayerJourneyPetProgress.SelectedCampaignPet();
                var rule=rules.Get(e.id);
                if (pet?.Id!=e.id || pet.Rank!=7 || pet.AuraLevel!=41 ||
                    !fighters.TryGetFighter(e.id,out var fighter) || fighter.SourceKey!=rule.SourceKey ||
                    !fighters.TryGetSkill(rule.SkillIds[3],out var skill) || skill.Id!=e.id*10+4 ||
                    skill.Fields.Text("aura_tag")!=e.tag || skill.Fields.Text("passive_attr")!=e.stat)
                    throw new InvalidDataException("Питомец или опубликованная аура "+e.id);
                string hud=HeroSkillDetails.PetAuraStatus(skill,12.5f);
                string expectedStat=e.stat=="PHYSICAL_ARMOR" ? "Броня" : "Сопротивление магии";
                if(hud!=expectedStat+"\n"+HeroSkillDetails.TagName(e.tag)+"   +12,5")
                    throw new InvalidDataException("Неверный получатель или тип защитной ауры "+e.id+": "+hud);
                var clip=sheets.Clips.Single(c=>c.Id==e.id);
                var image=GameAssets.Load<Texture2D>(prefix+e.id+"-idle");
                if (!image || image.width!=512 || image.height!=512 || clip.Idle<=0 || clip.Attack!=0 || clip.DisplaySize!=164)
                    throw new InvalidDataException("Нет исходной стойки "+e.id);
            }
            return "Все десять питомцев выбраны на ранге 7/уровне навыка 41. Для каждой защитной ауры совпали тег, характеристика и боевой лист. Жало — Роботы, Отважный летун — Полет.";
        }
    }
}
#endif
