# Merlin · Light Beam (5163)

## Published records

| Source | Row or clip | Recorded values |
| --- | --- | --- |
| `game-tables/live-balance/skills.json` | 5163, `HeroMerlin_atk3` | Nearest enemy, cast range 450, magical damage, `track_type=2`, `chain_jumps=3`, `chain_gap=0.2`, `chain_length=0`. Base damage 9.9 + 0.45 × magic strength. Initial and repeat cooldowns are both 3 seconds. |
| `game-tables/live-balance/skill_slots.json` | Unit 516, skill 5163 | Rank 4, initial skill level 21, +10 base damage per skill level after the first. |
| `game-tables/live-balance/localization-ru.json` | Skill 5163 | «Выпускает луч света, который рикошетит между противниками, нанося урон». |
| `game-tables/schemas.json` | Skills, `chain_jumps` and `chain_gap` | Numeric fields. The schema supplies no target-ordering or repeat-visit rule. |
| `animation-info/clips.csv` and Unity's `CombatTimings.json` | Rig `HeroMerlin`, action `atk3` | Duration 1.3333 s, one impact marker at 0.6 s. |

## Unity port decisions

* Three links include the initial hit. Each enemy may be hit once per cast. The titan passive 60054 separately pairs three links with two additional targets. This is supporting context for the chosen count.
* The initial target is selected on cast and must still be alive, hostile and within 450 at the marker. Losing it ends the cast. Each subsequent link selects the nearest living, unvisited opponent within 450 of the **previous contact position**, using positions when the new link is due. A defeated recipient can still provide the contact point. Equal distances use the lower roster slot. Ties across a charm-induced side change prefer the natural opponent.
* With normal cast speed, hits occur 18, 24 and 30 simulation ticks after the cast (0.6, 0.8, 1.0 s). Each recipient goes through the same magical damage and resistance calculation. The port uses the same range for a hop as for the first cast; the published beam has no distinct positive hop range. Its unlabeled `script_args[1]=2` is not assigned any additional behavior.
* The chain stops when there are no eligible targets. Caster death or a cast interruption cancels remaining links under the encounter’s existing impact-resolution rules. In arena, impacts already due within the same simultaneous tick retain that tick’s normal resolution. No queued links carry into the next wave or encounter.

The arena checkpoint includes the contact position and the sequence of original side / slot identities struck by each pending beam. `CombatChainCheck.Run()` exercises the ordinary encounter, both arena sides, timing and magic damage, target death, target movement, an actual stun, caster death, wave cleanup and replay hashes.

## Beam artwork

The source effect is `HeroMerlin/animation_HeroMerlin_sp3_laser.bin`, its companion atlas and the shared `HeroMerlin/skeleton.png` in `port-assets/additional/gamedata/anim`. Its `Start` clip runs 0.2 s. Run `python Tools/import_merlin_beam.py` from the Unity project to bake eight RGBA frames into `Resources/BattleArena/Presentation/Effects/MerlinBeam5163.png`. A replacement sheet should contain eight equal horizontal strips arranged from top to bottom, with the beam travelling from left to right.

Each actual damage event identifies the visible origin of that link: Merlin on the initial hit, then the previous recipient. The battle view maps both fighter identities to the current screen sides and fits the original animated texture between their displayed centers. The Windows check `merlin-beam` opens ordinary stage 39 and captures a caster-to-enemy hit and an enemy-to-enemy ricochet.
