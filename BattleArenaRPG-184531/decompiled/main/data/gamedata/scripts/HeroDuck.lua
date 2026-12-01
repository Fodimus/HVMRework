local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_sp2_mark"
L2_1.sp3_goal = "HeroDuck_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck#animation_HeroDuck_sp3_area"
L2_1.sp3_area = "HeroDuck_sp3_area"
L1_1.HeroDuck = L2_1
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_sp2_mark"
L2_1.sp3_goal = "HeroDuck_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck#animation_HeroDuck_sp3_area"
L2_1.sp3_area = "HeroDuck_sp3_area"
L1_1.HeroDuck_epic_1 = L2_1
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_sp2_mark"
L2_1.sp3_goal = "HeroDuck_epic_2_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck_epic_2#animation_HeroDuck_epic_2_sp3_area"
L2_1.sp3_area = "HeroDuck_epic_2_sp3_area"
L1_1.HeroDuck_epic_2 = L2_1
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_sp2_mark"
L2_1.sp3_goal = "HeroDuck_heroic_1_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck_heroic_1#animation_HeroDuck_heroic_1_sp3_area"
L2_1.sp3_area = "HeroDuck_heroic_1_sp3_area"
L1_1.HeroDuck_heroic_1 = L2_1
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_sp2_mark"
L2_1.sp3_goal = "HeroDuck_epic_3_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck_epic_3#animation_HeroDuck_epic_3_sp3_area"
L2_1.sp3_area = "HeroDuck_epic_3_sp3_area"
L1_1.HeroDuck_epic_3 = L2_1
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_heroic_2_sp2_mark"
L2_1.sp3_goal = "HeroDuck_heroic_2_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck_heroic_2#animation_HeroDuck_heroic_2_sp3_area"
L2_1.sp3_area = "HeroDuck_heroic_2_sp3_area"
L1_1.HeroDuck_heroic_2 = L2_1
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_heroic_2_sp2_mark"
L2_1.sp3_goal = "HeroDuck_heroic_3_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck_heroic_3#animation_HeroDuck_heroic_3_sp3_area"
L2_1.sp3_area = "HeroDuck_heroic_3_sp3_area"
L1_1.HeroDuck_heroic_3 = L2_1
L2_1 = {}
L2_1.sp2_mark = "HeroDuck_sp2_mark"
L2_1.sp3_goal = "HeroDuck_epic_2_sp3_goal"
L2_1.sp3_area_effect = "HeroDuck_epic_2#animation_HeroDuck_epic_2_sp3_area"
L2_1.sp3_area = "HeroDuck_epic_2_sp3_area"
L1_1.HeroDuck_epic_4 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDuck_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDuck_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.buff_def
    L7_2 = {}
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.sp2_mark
    L7_2.effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp2_mark
    L8_2 = L8_2[L9_2]
    L7_2.effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.buff_def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroDuck_pasv2
      if L6_2 then
        L8_2 = A2_2
        L7_2 = A2_2.take_damage
        L9_2 = {}
        L10_2 = A2_2.mp
        L9_2.amount = L10_2
        L10_2 = Constants
        L10_2 = L10_2.damage_type
        L10_2 = L10_2.holy
        L9_2.damage_type = L10_2
        L9_2.field = "mp"
        L10_2 = A1_2.unit
        L9_2.source = L10_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A1_2.unit
        L8_2 = L8_2.skills
        L8_2 = L8_2.HeroDuck_pasv
        if L7_2 and 0 < L7_2 and L8_2 then
          L9_2 = {}
          L10_2 = Constants
          L10_2 = L10_2.damage_type
          L10_2 = L10_2.magic
          L9_2.damage_type = L10_2
          L9_2.field = "hp"
          L10_2 = A1_2.unit
          L9_2.source = L10_2
          L11_2 = L8_2
          L10_2 = L8_2.power
          L10_2 = L10_2(L11_2)
          L11_2 = A2_2.attribs
          L11_2 = L11_2.MP
          L11_2 = L7_2 / L11_2
          L11_2 = 1 + L11_2
          L10_2 = L10_2 * L11_2
          L9_2.amount = L10_2
          L11_2 = A2_2
          L10_2 = A2_2.take_damage
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
          L11_2 = A2_2
          L10_2 = A2_2.is_alive
          L10_2 = L10_2(L11_2)
          if not L10_2 then
            L10_2 = L4_2
            L11_2 = L5_2
            return L10_2, L11_2
          end
        end
      end
      L7_2 = A2_2.def
      L7_2 = L7_2.role
      L8_2 = Constants
      L8_2 = L8_2.unit_role
      L8_2 = L8_2.doctor
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A1_2.affected_doctors
        L9_2 = A2_2
        L7_2(L8_2, L9_2)
      else
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A1_2.affected_targets
        L9_2 = A2_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L4_1(A0_2, A1_2)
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.rand
  L4_2 = L2_2
  L3_2 = L2_2.random
  L5_2 = 1
  L6_2 = #A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2[L3_2]
  L5_2 = L4_2.delegate
  if L5_2 then
    L5_2 = L4_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.make_visible
    L7_2 = {}
    L7_2.alpha = 0
    L7_2.time = 0.5
    L5_2(L6_2, L7_2)
  end
  L6_2 = L4_2
  L5_2 = L4_2.add_hide_hp
  L5_2(L6_2)
  L5_2 = L4_2.battle
  L5_2 = L5_2.delegate
  if L5_2 then
    L5_2 = L4_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroLuna_sp4_hole
    L7_2.def = L8_2
    L8_2 = L4_2.position
    L7_2.origin = L8_2
    L8_2 = L4_2.direction
    L7_2.dir = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.funnel_effect = L5_2
  end
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = A0_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2 = L6_2[L7_2]
  L7_2 = L4_2
  L8_2 = A0_2.unit
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.add_buff
  L8_2 = L5_2
  L9_2 = A0_2.unit
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = table
  L6_2 = L6_2.remove
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  A1_2.affected_doctors = L2_2
  L2_2 = {}
  A1_2.affected_targets = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A1_2.affected_doctors
    L7_2 = L7_2[1]
    if L7_2 then
      L7_2 = L5_1
      L8_2 = A1_2
      L9_2 = A1_2.affected_doctors
      L7_2(L8_2, L9_2)
    else
      L7_2 = A1_2.affected_targets
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = L5_1
        L8_2 = A1_2
        L9_2 = A1_2.affected_targets
        L7_2(L8_2, L9_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.dmg_mod
  A2_2 = A2_2 * L4_2
  L4_2 = A2_2
  L5_2 = A3_2
  return L4_2, L5_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.dmg_mod = L4_2
  return L3_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.amount = L9_2
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "mp"
      L9_2 = A1_2.unit
      L8_2.source = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A1_2.unit
      L7_2 = L7_2.skills
      L7_2 = L7_2.HeroDuck_pasv
      if L6_2 and 0 < L6_2 and L7_2 then
        L8_2 = {}
        L9_2 = Constants
        L9_2 = L9_2.damage_type
        L9_2 = L9_2.magic
        L8_2.damage_type = L9_2
        L8_2.field = "hp"
        L9_2 = A1_2.unit
        L8_2.source = L9_2
        L10_2 = L7_2
        L9_2 = L7_2.power
        L9_2 = L9_2(L10_2)
        L10_2 = A2_2.attribs
        L10_2 = L10_2.MP
        L10_2 = L6_2 / L10_2
        L10_2 = 1 + L10_2
        L9_2 = L9_2 * L10_2
        L8_2.amount = L9_2
        L10_2 = A2_2
        L9_2 = A2_2.take_damage
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skill
  L4_2 = L3_2
  L3_2 = L3_2.take_effect_on
  L5_2 = A2_2
  L6_2 = A1_2.caster
  return L3_2(L4_2, L5_2, L6_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L4_2 = A1_2
  L3_2 = A1_2.select_target
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2.def
  L4_2 = L4_2.skelet
  L5_2 = {}
  L6_2 = L2_2.opp_camp
  L5_2.affected_camp = L6_2
  L6_2 = common
  L6_2 = L6_2.copy
  L7_2 = L3_2.position
  L6_2 = L6_2(L7_2)
  L5_2.position = L6_2
  L5_2.effect_scale = 0.18
  L6_2 = L1_1[L4_2]
  L6_2 = L6_2.sp3_area_effect
  L5_2.effect = L6_2
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  L5_2.interval = L6_2
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L5_2.time = L6_2
  L5_2.z = -999
  L6_2 = {}
  L6_2.caster = L2_2
  L7_2 = A1_2.def
  L7_2 = L7_2.aoe_radius
  L6_2.aoe = L7_2
  L6_2.target = L3_2
  L6_2.skill = A1_2
  L7_2 = L0_1.create
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L10_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroDuck_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.base_value
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L2_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroDuck_ult
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.HeroLuna_sp4_hole
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L13_1.def
  L16_1 = L16_1.script_args
  L16_1 = L16_1[2]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L13_1.do_attack
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_attack = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroDuck_atk2
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L1_1[L18_1]
  L18_1 = L18_1.sp2_mark
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.create_buff
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_buff = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroDuck_atk3
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L1_1[L19_1]
  L19_1 = L19_1.sp3_area
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L1_1[L19_1]
  L19_1 = L19_1.sp3_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
  L16_1 = override_method
  L17_1 = L15_1.do_attack
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_attack = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroDuck_pasv2
if L16_1 then
  L17_1 = override_method
  L18_1 = L13_1.power
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L13_1.power = L17_1
end
