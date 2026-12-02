#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatAlliedAuraCheck
    {
        private static FighterCatalog catalog;
        const string Attack = "PHYSICAL_DAMAGE", Magic = "MAGIC_STRENGTH", Armor = "PHYSICAL_ARMOR",
            Resistance = "MAGIC_RESISTANCE", Penetration = "PHYSICAL_ARMOR_PENETRATION";

        // Independent expectations from skills and skill_slots. Numbers are raw attribute points.
        static readonly (int owner, int skill, string attribute, float basis, float growth)[] Rows =
        {
            (593,5934,Attack,3,30), (604,6044,Attack,10,10), (636,6364,Attack,1,6),
            (584,5844,Magic,3,10), (592,5924,Magic,3,10), (615,6154,Magic,10,10), (633,6334,Magic,10,10),
            (18,184,Resistance,1,1), (623,6234,Resistance,1,3), (651,6514,Resistance,3,6),
            (100005,1000054,Resistance,1,1), (571,5714,Armor,2,1), (22,224,Penetration,.8f,.8f)
        };

        static ArenaMember Member(int id, int rank = 7, int level = 42, int skill = 0, int trained = 0) =>
            new ArenaMember {UnitId = id, Rank = rank, Level = level, Stars = 1,
                Skills = skill == 0 ? Array.Empty<ArenaSkillLevel>() : new[] {new ArenaSkillLevel {SkillId = skill, Level = trained}}};
        static ArenaParty Party(params ArenaMember[] members) => new ArenaParty {Members = members};
        static BattleSession Duel(ArenaParty left, ArenaParty right, int version = 5) =>
            global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,left,right,5024,90,4,version);

        public static void Run()
        {
            catalog = FighterCatalog.Load();
            foreach (var row in Rows)
            {
                BattleSession Visit(ArenaMember source, int version = 5) =>
                    Duel(Party(source, Member(4,1)), Party(Member(1,1)),version);
                var open = Visit(Member(row.owner,7,41));
                var trained = Visit(Member(row.owner,7,42,row.skill,42));
                var old = Visit(Member(row.owner,7,42,row.skill,42),4);
                float at41 = row.basis + 40 * row.growth;
                float at42 = row.basis + 41 * row.growth;
                Require(open.Heroes[0].TryGetAbility(row.skill,out var skill) && skill.Level == 41 &&
                    Close(skill.Number("base_value"), at41), "initial skill " + row.skill);
                Require(open.Heroes.All(f => Close(f.GetAlliedAuraBonus(row.attribute),at41)) &&
                    trained.Heroes.All(f => Close(f.GetAlliedAuraBonus(row.attribute),at42)) &&
                    Close(trained.Heroes[1].GetAttribute(row.attribute) - old.Heroes[1].GetAttribute(row.attribute), at42) &&
                    trained.Enemies[0].GetAlliedAuraBonus(row.attribute) == 0, "recipient / growth " + row.skill);
                Require(!old.Heroes[0].TryGetAbility(row.skill,out _) &&
                    !Visit(Member(row.owner,6,42,row.skill,42)).Heroes[0].TryGetAbility(row.skill,out _) &&
                    !Visit(Member(row.owner,7,40)).Heroes[0].TryGetAbility(row.skill,out _) &&
                    !Visit(Member(row.owner,7,42,row.skill,0)).Heroes[0].TryGetAbility(row.skill,out _), "closed slot " + row.skill);
            }
            CheckCombat();
            CheckAllegianceAndDeath();
            CheckOriginalAuras();
            CheckHistoricalReplays();
        }

        // Freeze bystanders and isolate one ordinary hit, magic skill or healing skill while the
        // normal tick loop still performs target selection, casts, animation markers and impacts.
        internal static float FirstEffect(BattleSession fight, BattleFighter actor, BattleFighter target, int skill, bool healing)
        {
            foreach (var unit in fight.Heroes.Concat(fight.Enemies))
            {
                unit.CastTime = 100;
                unit.PositionX = unit.IsEnemy ? 1200 : -1200;
                unit.PositionY = 0;
            }
            actor.PositionX = 0;
            target.PositionX = 30;
            actor.CastTime = actor.GlobalTimer = 0;
            actor.AttackTimer = skill == actor.BasicSkill.Id ? 0 : 100;
            foreach (var auto in actor.AutomaticAbilities) auto.CooldownRemaining = auto.SkillId == skill ? 0 : 100;
            if (healing) target.Health = 1;
            float amount = 0;
            fight.EventRaised += e =>
            {
                if (e.Actor == actor && e.Target == target && e.SkillId == skill &&
                    e.Kind == (healing ? BattleEventKind.Heal : BattleEventKind.Damage)) amount = e.Amount;
            };
            for (int i = 0; i < 120 && amount == 0; i++)
            {
                if (fight.ArenaBattle.IsArena) fight.ArenaBattle.AdvanceArenaTo(fight.ArenaBattle.CurrentTick + 1);
                else fight.Tick(1f / BattleSession.ArenaTicksPerSecond);
            }
            Require(amount > 0, "no live impact from " + skill);
            return amount;
        }

        static void CheckCombat()
        {
            var friends = Party(Member(4,2), Member(593), Member(22), Member(584), Member(633));
            var enemies = Party(Member(1), Member(571), Member(18), Member(623));
            foreach (bool mirrored in new[] {false,true})
            {
                BattleSession Match(int v) => mirrored ? Duel(enemies,friends,v) : Duel(friends,enemies,v);
                var reference = Match(4);
                var oldActor = (mirrored ? reference.Enemies : reference.Heroes)[0];
                var oldVictim = (mirrored ? reference.Heroes : reference.Enemies)[0];
                foreach (bool magical in new[] {false,true})
                {
                    var current = Match(5);
                    var actor = (mirrored ? current.Enemies : current.Heroes)[0];
                    var victim = (mirrored ? current.Heroes : current.Enemies)[0];
                    float power = magical ? 80 + .4f * (oldActor.GetAttribute(Magic) + 403 + 410)
                        : oldActor.GetAttribute(Attack) + 1203;
                    float defense = magical ? oldVictim.GetAttribute(Resistance) + 41 + 121 - oldActor.GetAttribute("IGNORE_MAGIC_RESISTANCE")
                        : oldVictim.GetAttribute(Armor) + 42 - oldActor.GetAttribute(Penetration) - 32.8f;
                    float actual = FirstEffect(current, actor, victim, magical ? 42 : 41, false);
                    Require(actual == Mathf.Round(power * 100 / (100 + Math.Max(0,defense))), "defended impact " + magical);
                    if (!mirrored) Debug.Log($"ALLIED_AURAS skill={(magical ? 42 : 41)} damage={actual} defense={defense}");
                }
            }
            var healers = Party(Member(8,2), Member(584), Member(633));
            var oldHeal = Duel(healers,enemies,4);
            var newHeal = Duel(healers,enemies);
            float basePower = 80 + .4f * oldHeal.Heroes[0].GetAttribute(Magic);
            float baseline = FirstEffect(oldHeal, oldHeal.Heroes[0], oldHeal.Heroes[1],82,true);
            float enhanced = FirstEffect(newHeal, newHeal.Heroes[0], newHeal.Heroes[1],82,true);
            Require(baseline == Mathf.Round(basePower) && enhanced == Mathf.Round(basePower + .4f * 813) &&
                enhanced > baseline, "Shaman healing with magic auras");
            Debug.Log($"ALLIED_AURAS skill=82 heal={baseline}/{enhanced}");
        }

        static void CheckAllegianceAndDeath()
        {
            var fight = Duel(Party(Member(4,1),Member(584),Member(633)), Party(Member(4,1),Member(592)));
            var ally = fight.Heroes[0];
            var source = fight.Heroes[1];
            var enemy = fight.Enemies[0];
            Require(ally.GetAlliedAuraBonus(Magic) == 813 && enemy.GetAlliedAuraBonus(Magic) == 403, "two sides");
            source.CharmRemaining = 2;
            Require(ally.GetAlliedAuraBonus(Magic) == 410 && enemy.GetAlliedAuraBonus(Magic) == 806 &&
                source.GetAlliedAuraBonus(Magic) == 806, "charmed emitter");
            ally.CharmRemaining = 2;
            Require(ally.GetAlliedAuraBonus(Magic) == 806, "charmed recipient");
            source.CharmRemaining = ally.CharmRemaining = 0;
            source.Health = 1;
            bool removed = false;
            fight.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Damage && e.Target == source)
                    removed = !source.IsAlive && source.GetAlliedAuraBonus(Magic) == 0 && ally.GetAlliedAuraBonus(Magic) == 410;
            };
            FirstEffect(fight,enemy,source,41,false);
            Require(removed && enemy.GetAlliedAuraBonus(Magic) == 403, "removal during lethal hit");
        }

        static void CheckOriginalAuras()
        {
            var team = Party(Member(1),Member(2),Member(593),Member(687),Member(18));
            var other = Party(Member(4,1));
            var old = Duel(team,other,4);
            var battle = Duel(team,other);
            var light = battle.Heroes[0];
            var elf = battle.Heroes[1];
            Require(light.PhysicalAttackAuraBonus == 164 + 1203 &&
                old.Heroes[0].PhysicalAttackAuraBonus == 164, "old and new attack sources");
            Require(light.AuraMagicResistance == 410 && elf.AuraMagicResistance == 0 &&
                light.GetAlliedAuraBonus(Resistance) == 41 && elf.GetAlliedAuraBonus(Resistance) == 41 &&
                Close(light.GetAttribute(Resistance),old.Heroes[0].GetAttribute(Resistance) + 41), "tagged and untagged resistance");
            battle.Heroes[3].Health = battle.Heroes[4].Health = 0;
            Require(light.GetAlliedAuraBonus(Resistance) == 0 && light.AuraMagicResistance == 410 &&
                Close(light.GetAttribute(Resistance),old.Heroes[0].GetAttribute(Resistance)), "different resistance lifetimes");
        }

        static void CheckHistoricalReplays()
        {
            // Ticks 0 and 360 from the separate, unmodified version-4 rules executable.
            string[] initial = {
                "494b6346f3e3ccde10ebc681b0876ce58835e07998feec0ae99fb87b2c16e6e7",
                "4e0b47bb67ca8de470250dfdc5eadbdbc763bca31f87046e61c530645f621ba2",
                "751730741650380c16f5f4c04b916461707ac9c35ce1944b909a58fa0050d6eb",
                "490f08bca13387ea6f9f0e23a1ea6e7fac5671854a1974fe90d3fe7a67f798b6",
                "17d36401baa012102753db6c3a6e6cdb02472d18213ff3aacfc83bec0e83b494" };
            string[] final = {
                "edae7ebc99392c251e03c9681efbdb13d3e36e54b4511438c9894eca24149dd4",
                "1396224f22643a1c75f0ecb9901f750fa2388c151c06f8458adc942784b00106",
                "77599adeb3d84a42961eb707abc914a1365ec702847c4140bfc782674af92e89",
                "2e5b9fb77ee1d4357f0f4a5a80748a8d2d173817e114e30e9cbd17fbeaa02346",
                "3a31cb3d7009da2dd409e7b49179632aa4df57d13c75eb54012241d381c7825e" };
            var left = Party(Member(584),Member(593),Member(22),Member(4),Member(547));
            var right = Party(Member(18),Member(571),Member(623),Member(2),Member(660));
            for (int v = 0; v < initial.Length; v++)
            {
                var old = Duel(left,right,v);
                Require(old.ArenaBattle.ArenaStateHash() == initial[v], "archived start v" + v);
                old.ArenaBattle.AdvanceArenaTo(360);
                Require(old.ArenaBattle.ArenaStateHash() == final[v], "archived combat v" + v);
            }
            var current = Duel(left,right);
            var replay = Duel(left,right);
            Require(current.ArenaBattle.ArenaStateHash() != initial[4], "new emitter absent from checkpoint");
            current.ArenaBattle.AdvanceArenaTo(360);
            for (int i = 1; i <= 360; i++) replay.ArenaBattle.AdvanceArenaTo(i);
            Require(current.ArenaBattle.ArenaStateHash() == replay.ArenaBattle.ArenaStateHash() && current.ArenaBattle.ArenaStateHash() != final[4], "v5 replay");
        }

        static bool Close(float a, float b) => Math.Abs(a - b) < .002f;
        static void Require(bool condition, string detail)
        {
            if (!condition) throw new InvalidOperationException("Allied aura verification: " + detail);
        }
    }
}
#endif
