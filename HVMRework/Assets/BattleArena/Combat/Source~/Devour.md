# Steel Terror · Devour (5733)

The public Russian description for `HeroDemonRobot_atk3` specifies a sword strike in front of the caster and self-healing for each enemy hit. The public skill row uses a forward semicircle centered on the caster, radius 300, and physical damage. The `HeroDemonRobot` base rig's `atk3` action has one combat marker at 0.866666 seconds in its 1.333333-second clip.

| Field | Value |
| --- | --- |
| Slot unlock / starting skill level | Rank 4 / level 21 |
| Damage before armor | 10 + 20 × (skill level − 1) + physical attack |
| Health restored per enemy hit | 200 + 200 × (skill level − 1), capped at the caster’s missing HP |
| Starting cooldown / cooldown | 7 s / 5 s |

The slot maps damage growth to `base_value` and healing growth to `script_arg1` with the localization key `recovery_hero_health`. A killing hit also counts as an enemy hit. The healing does not depend on the amount of damage dealt to that enemy.

Source rows are in the archive’s `game-tables/live-balance/skills.json`, `skill_slots.json`, and `localization-ru.json`. The Unity import preserves the rows in `Fighters.battlefighters` and the base rig marker in `Combat/Resources/BattleArena/CombatTimings.json`.

