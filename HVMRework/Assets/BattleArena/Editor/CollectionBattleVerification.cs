using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEditor;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class CollectionBattleVerification
    {
        [MenuItem("Tools/Battle Arena/Verify roster and evolution")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            if (catalog.Fighters.Count != 477 || catalog.Fighters.Sum(f=>f.AssignedSkills.Count) != 2405 ||
                catalog.Fighters.Any(f=>!catalog.TryGetFighter(f.UnitId,out var found) || found!=f ||
                    !catalog.TryGetSkill(f.BasicSkillId,out _) || f.AssignedSkills.Any(s=>!catalog.TryGetSkill(s.SkillId,out _))))
                throw new InvalidDataException("Unresolved fighter or skill ID.");
            var rules = HeroCollectionRules.Load();
            if (rules.Heroes.Count!=272 || rules.Heroes.Any(h=>!catalog.TryGetFighter(h.UnitId,out var f) ||
                f.UnitType!=1 || !rules.TryGetBySoulStone(h.SoulStoneId,out var mapped) || mapped.UnitId!=h.UnitId))
                throw new InvalidDataException("Unresolved collection hero or soul stone.");
            var campaign = CampaignCatalog.Load();
            if (!campaign.TryGetStage(1,out var stage)) throw new InvalidDataException("Missing first stage.");
            var directory = Path.Combine(Path.GetTempPath(),"battle-arena-evolution-"+Guid.NewGuid().ToString("N"));
            try
            {
                var progress = ProfileStores.OpenProgress(campaign,directory);
                var store = ProfileStores.OpenJourney(directory,()=>throw new InvalidOperationException());
                long initial = progress.Profile.coins;
                bool denied = false;
                try { progress.HeroRecruitment.PurchaseHero(1,1); }
                catch (InvalidOperationException) { denied=true; }
                if(!denied || store.Load().coins!=initial)
                    throw new InvalidDataException("Unfunded evolution modified the profile.");
                var quoteExists = rules.TryGetEvolution(1,1,out var cost);
                if(!quoteExists || cost.StonesRequired!=50 || cost.GoldRequired!=40000)
                    throw new InvalidDataException("Unexpected first evolution price.");
                store.Change(p=>{p.AddItem(cost.SoulStoneId,cost.StonesRequired); p.coins=cost.GoldRequired;});
                float MaxHealth(PlayerJourney p)
                {
                    var battle=new BattleSession(catalog,campaign,stage,new[]{1},id=>p.Hero(id).level,
                        id=>p.Hero(id).equipment,id=>p.Hero(id).rank,(id,skill)=>p.Hero(id).SkillLevelOverride(skill),id=>p.Hero(id).stars);
                    return battle.Heroes[0].MaxHealth;
                }
                float oldHealth=MaxHealth(store.Load());
                progress.HeroRecruitment.PurchaseHero(1,1);
                var reopened=ProfileStores.OpenProgress(campaign,directory);
                if(reopened.Profile.coins!=0 || reopened.Profile.Hero(1).stars!=2 ||
                    reopened.Profile.items.Any(i=>i.id==cost.SoulStoneId) || MaxHealth(reopened.Profile)<=oldHealth)
                    throw new InvalidDataException("Evolution settlement or battle projection failed.");
                denied=false;
                try { progress.HeroRecruitment.PurchaseHero(1,1); }
                catch(InvalidOperationException) { denied=true; }
                if(!denied || store.Load().Hero(1).stars!=2) throw new InvalidDataException("Stale purchase changed the profile.");
            }
            finally
            {
                if (Directory.Exists(directory)) Directory.Delete(directory, true);
            }
        }
    }
}
