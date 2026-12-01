local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroRanger_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRanger_sp2_bullet"
L1_1.sp3_mob_skelet = "HeroRanger_ZombieBomb"
L0_1.HeroRanger = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroRanger_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRanger_epic_1_sp2_bullet"
L1_1.sp3_mob_skelet = "HeroRanger_ZombieBomb_heroic_1"
L0_1.HeroRanger_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroRanger_epic_2_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRanger_epic_2_sp2_bullet"
L1_1.sp3_mob_skelet = "HeroRanger_ZombieBomb"
L0_1.HeroRanger_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroRanger_epic_3_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRanger_epic_3_sp2_bullet"
L1_1.sp3_mob_skelet = "HeroRanger_ZombieBomb_heroic_1"
L0_1.HeroRanger_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroRanger_epic_3_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRanger_heroic_1_sp2_bullet"
L1_1.sp3_mob_skelet = "HeroRanger_ZombieBomb_heroic_1"
L0_1.HeroRanger_heroic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRanger_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroRanger_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.caster
  L1_2 = L1_2.skills
  L1_2 = L1_2.HeroRanger_ult
  if L1_2 then
    L2_2 = {}
    L4_2 = L1_2
    L3_2 = L1_2.power
    L5_2 = A0_2.caster
    L6_2 = A0_2.unit
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2.amount = L3_2
    L3_2 = Constants
    L3_2 = L3_2.damage_type
    L3_2 = L3_2.phisical
    L2_2.damage_type = L3_2
    L2_2.field = "hp"
    L3_2 = A0_2.caster
    L2_2.source = L3_2
    L3_2 = A0_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.take_damage
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  L2_2 = A0_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroRanger_pasv2
  if L2_2 then
    L3_2 = {}
    L5_2 = L2_2
    L4_2 = L2_2.power
    L6_2 = A0_2.caster
    L7_2 = A0_2.unit
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2.amount = L4_2
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.holy
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L4_2 = A0_2.caster
    L3_2.source = L4_2
    L4_2 = A0_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.take_damage
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.delayed_actions
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.delayed_actions = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.delayed_actions
  L4_2 = 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.delayed_actions
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.delayed_actions
      L3_2 = #L3_2
      L4_2 = L3_2
      L5_2 = 1
      L6_2 = -1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A1_2.delayed_actions
        L8_2 = L8_2[L7_2]
        L9_2 = L2_1
        L10_2 = L8_2
        L9_2(L10_2)
        L9_2 = A1_2.delayed_actions
        L9_2[L7_2] = nil
      end
      A1_2.delayed_actions = nil
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 0
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L3_2 = A1_2
  L2_2 = A1_2.add_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.battle
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.add_effect
    L4_2 = {}
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.HeroLuna_sp4_hole
    L4_2.def = L5_2
    L5_2 = A1_2.position
    L4_2.origin = L5_2
    L5_2 = A1_2.direction
    L4_2.dir = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.funnel_effect = L2_2
  end
  L2_2 = Buff
  L2_2 = L2_2.create
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = A0_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L3_2 = L3_2[L4_2]
  L4_2 = A1_2
  L5_2 = A0_2.unit
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = override_method
  L4_2 = L2_2.on_removed
  L5_2 = L3_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.on_removed = L3_2
  L3_2 = override_method
  L4_2 = L2_2.on_removed_damage
  L5_2 = L4_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.on_removed_damage = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.add_buff
  L5_2 = L2_2
  L6_2 = A0_2.unit
  L3_2(L4_2, L5_2, L6_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRanger_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroRanger_pasv2
    if L6_2 then
      L8_2 = A2_2
      L7_2 = A2_2.add_buff
      L10_2 = L6_2
      L9_2 = L6_2.create_buff
      L11_2 = A2_2
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
    L7_2 = A2_2.attribs
    L7_2 = L7_2.HP
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2 = L7_2 * L8_2
    L9_2 = A2_2
    L8_2 = A2_2.is_alive
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = A2_2.hp
      if L7_2 > L8_2 then
        L8_2 = L6_1
        L9_2 = A1_2
        L10_2 = A2_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2(L4_2, L5_2)
  return L2_2
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  return L2_2
end

L11_1 = 1538

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.summon_mobs
  L4_2 = #L4_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2.summon_mobs
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.do_die
        L10_2(L11_2)
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.config
  L4_2 = L4_2.summoner
  L5_2 = ipairs
  L6_2 = L4_2.summon_mobs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == A1_2 then
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L4_2.summon_mobs
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      break
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L11_1
  L2_2.id = L3_2
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = L1_2.proto
  L3_2 = L3_2.selected_at
  L2_2.selected_at = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_skill = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  L5_2 = override_method
  L6_2 = L4_2.do_die
  L7_2 = L13_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.do_die = L5_2
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2.def
  L7_2 = {}
  L8_2 = L1_2.def
  L8_2 = L8_2.skelet
  L8_2 = L0_1[L8_2]
  L8_2 = L8_2.sp3_mob_skelet
  L7_2.skelet = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.def = L5_2
  return L4_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = L14_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L3_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.direction
  L7_2 = L7_2 * 100
  L6_2 = L6_2 + L7_2
  L7_2 = L3_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L3_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.summon_unit
  L8_2 = L4_2
  L9_2 = L5_2
  L10_2 = L3_2
  L11_2 = "Birth"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L3_2.summon_mobs
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L1_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroRanger_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.HeroLuna_sp4_hole
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L0_1[L21_1]
  L21_1 = L21_1.sp1_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_delay_damage
  L21_1 = L5_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_delay_damage = L19_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroRanger_atk2
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.preload_resources
  L21_1 = L16_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_projectile
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_projectile = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_track_multiplier
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_track_multiplier = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroRanger_atk3
if L19_1 then
  L20_1 = hero
  L21_1 = {}
  L20_1.summon_mobs = L21_1
  L20_1 = hero
  L21_1 = L20_1
  L20_1 = L20_1.register_additional_unit
  L22_1 = L11_1
  L23_1 = {}
  L24_1 = "Death"
  L25_1 = "atk"
  L26_1 = "Move"
  L27_1 = "Idle"
  L28_1 = "Birth"
  L29_1 = "Damaged"
  L23_1[1] = L24_1
  L23_1[2] = L25_1
  L23_1[3] = L26_1
  L23_1[4] = L27_1
  L23_1[5] = L28_1
  L23_1[6] = L29_1
  L20_1(L21_1, L22_1, L23_1)
  L20_1 = hero
  L21_1 = L20_1
  L20_1 = L20_1.register_additional_skelet
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L0_1[L22_1]
  L22_1 = L22_1.sp3_mob_skelet
  L23_1 = {}
  L24_1 = "Death"
  L25_1 = "atk"
  L26_1 = "Move"
  L27_1 = "Idle"
  L28_1 = "Birth"
  L29_1 = "Damaged"
  L23_1[1] = L24_1
  L23_1[2] = L25_1
  L23_1[3] = L26_1
  L23_1[4] = L27_1
  L23_1[5] = L28_1
  L23_1[6] = L29_1
  L20_1(L21_1, L22_1, L23_1)
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.do_die
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_die = L21_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroRanger_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L17_1.power
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L17_1.power = L21_1
end
