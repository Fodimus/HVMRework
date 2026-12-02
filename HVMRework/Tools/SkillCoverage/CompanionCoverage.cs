using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using BattleArena.Pets;

internal static class CompanionCoverage
{
    // Count a conditional action only after the normal combat path has changed HP or an attribute.
    public static Dictionary<int,string> Measure(FighterCatalog catalog)
    {
        var routes = new Dictionary<int,string>();
        foreach (int petId in new[]{5104,5105,5110})
        {
            var pet=new CampaignPetLoadout(petId,7,110,8,5,11,7,24,43);
            var left=new ArenaParty { Companion=pet, Members=new[]{
                new ArenaMember { UnitId=petId==5110 ? 15 : 8, Level=150, Stars=7, Rank=7 } } };
            var right=new ArenaParty { Members=new[]{new ArenaMember { UnitId=1, Level=150, Stars=7, Rank=7 }} };
            var battle=ArenaBattle.CreateArena(catalog,left,right,771u,60,20,rulesVersion:13);
            var ally=battle.Heroes[0];
            var enemy=battle.Enemies[0];
            void Count(int id,string route,bool observed)
            {
                if (!observed) throw new InvalidDataException("Missing companion effect: "+id);
                routes.Add(id,route);
            }
            if (petId==5104) Count(51044,"companion_allied_aura",ally.GetAlliedAuraBonus("MAGIC_STRENGTH")>0);
            int misses=0, plainMisses=0;
            if (petId==5105)
            {
                var plain=ArenaBattle.CreateArena(catalog,new ArenaParty{Members=left.Members},right,771u,60,20,rulesVersion:13);
                float penalty=enemy.GetHostileAuraPenalty("HIT");
                battle.EventRaised+=e=>{ if(e.Actor==enemy && e.Kind==BattleEventKind.Miss) misses++; };
                plain.EventRaised+=e=>{ if(e.Actor==plain.Enemies[0] && e.Kind==BattleEventKind.Miss) plainMisses++; };
                plain.ArenaBattle.AdvanceArenaTo(650);
                // The fixture has a neutral base HIT and DODGE. Only the contact with the aura rolls.
                bool changed=penalty<0 && enemy.GetAttribute("HIT")==plain.Enemies[0].GetAttribute("HIT")+penalty;
                if (!changed) throw new InvalidDataException("The Octopus aura did not reduce its opponent's HIT.");
            }
            if (petId==5110) Count(51104,"companion_allied_aura",ally.GetAlliedAuraBonus("MAGIC_RESISTANCE")>0);
            var hits=new HashSet<int>();
            bool armor=false,resistance=false;
            battle.EventRaised+=e=>{
                if (e.Actor!=battle.CompanionPart.PetActor(false) || e.Target!=enemy) return;
                if (e.Kind==BattleEventKind.Damage && e.Amount>0) hits.Add(e.SkillId);
                if (e.Kind==BattleEventKind.PetPulse)
                {
                    armor|=enemy.BattleSessionOctopus.OctopusArmorDelta<0;
                    resistance|=enemy.BattleSessionOctopus.OctopusResistanceDelta<0;
                }
            };
            battle.ArenaBattle.AdvanceArenaTo(650);
            int basic=petId*10+1;
            Count(basic,"companion_basic",hits.Contains(basic));
            if (petId==5105)
            {
                Count(51054,"companion_hostile_accuracy",misses>plainMisses);
                Count(51052,"companion_armor_penalty",armor);
                Count(51053,"companion_resistance_penalty",resistance);
            }
            else
            {
                Count(basic+1,petId==5110 ? "companion_tank_bonus" : "companion_area_damage",hits.Contains(basic+1));
                Count(basic+2,petId==5110 ? "companion_magnetic_mine" : "companion_napalm",hits.Contains(basic+2));
            }
        }
        foreach (var definition in PetCatalog.Load().All)
        {
            if (!CampaignPetLoadout.SupportsTaggedAura(definition.Id)) continue;
            int auraId=definition.SkillIds[3];
            if (!catalog.TryGetSkill(auraId,out var skill)) throw new InvalidDataException("Missing pet aura "+auraId);
            string tag=skill.Fields.Text("aura_tag");
            var beneficiary=catalog.Fighters.First(f=>f.UnitType==1 && f.UnitFields.Texts.Any(
                field=>field.key.StartsWith("tags[",System.StringComparison.Ordinal) && field.value==tag));
            var member=new ArenaMember { UnitId=beneficiary.UnitId, Level=65, Stars=2, Rank=1 };
            var owner=new ArenaParty { Members=new[]{member}, Companion=new CampaignPetLoadout(definition.Id,
                7,65,definition.InitialStars,0,1,1,21,41) };
            var mirror=new ArenaParty { Members=new[]{member} };
            var combat=ArenaBattle.CreateArena(catalog,owner,mirror,771u);
            string attribute=skill.Fields.Text("passive_attr");
            float difference=combat.Heroes[0].GetAttribute(attribute)-combat.Enemies[0].GetAttribute(attribute);
            float strength=combat.CompanionPart.PetAuraStrength(false);
            if (combat.CompanionPart.PetAuraSkillId(false)!=auraId || strength<=0 || System.Math.Abs(difference-strength)>.01f)
                throw new InvalidDataException("Missing measurable one-sided pet aura "+auraId);
            routes.Add(auraId,"companion_allied_aura");
        }
        return routes;
    }
}
