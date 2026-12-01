-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/HeroLizard.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buffs.fear"
L1_1 = L1_1(L2_1)
L2_1 = 696
L3_1 = {}
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_rare_1_sp1_goal"
L4_1.sp3_goal = "HeroLizard_rare_1_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_rare_1_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_rare_1#animation_HeroLizard_rare_1_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_rare_1_sp2_goal"
L3_1.HeroLizard_rare_1 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_epic_1_sp1_goal"
L4_1.sp3_goal = "HeroLizard_epic_1_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_1_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_1#animation_HeroLizard_epic_1_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_epic_1_sp2_goal"
L3_1.HeroLizard_epic_1 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_epic_1_sp2_goal"
L3_1.HeroLizard_epic_2 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_epic_1_sp1_goal"
L4_1.sp3_goal = "HeroLizard_epic_1_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_1_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_1#animation_HeroLizard_epic_1_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_epic_1_sp2_goal"
L3_1.HeroLizard_epic_3 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_epic_4_sp1_goal"
L4_1.sp3_goal = "HeroLizard_rare_1_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_rare_1_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_rare_1#animation_HeroLizard_rare_1_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_rare_1_sp2_goal"
L3_1.HeroLizard_epic_4 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_5 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_6 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_heroic_1 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_7 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_8 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_epic_4_sp1_goal"
L4_1.sp3_goal = "HeroLizard_rare_1_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_rare_1_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_rare_1#animation_HeroLizard_rare_1_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_rare_1_sp2_goal"
L3_1.HeroLizard_epic_9 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_10 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_epic_11_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_11_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_11#animation_HeroLizard_epic_11_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_11 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_12 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_13 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_heroic_2_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_11_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_11#animation_HeroLizard_epic_11_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_heroic_2 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_epic_4_sp1_goal"
L4_1.sp3_goal = "HeroLizard_epic_14_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_14_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_14#animation_HeroLizard_epic_14_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_14 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard#animation_HeroLizard_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_15 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_epic_16_sp1_goal"
L4_1.sp3_goal = "HeroLizard_epic_14_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_14_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_14#animation_HeroLizard_epic_14_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_epic_16 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_heroic_2_sp1_goal"
L4_1.sp3_goal = "HeroLizard_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_11_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_11#animation_HeroLizard_epic_11_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_heroic_3 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroLizard_heroic_2_sp1_goal"
L4_1.sp3_goal = "HeroLizard_epic_14_sp3_goal"
L4_1.sp3_bullet_name = "HeroLizard_epic_14_sp3_bullet"
L4_1.sp3_bullet = "HeroLizard_epic_14#animation_HeroLizard_epic_14_sp3_bullet"
L4_1.sp3_buff = "HeroLizard_sp2_goal"
L3_1.HeroLizard_heroic_4 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroLizard_ult
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.affected_unit
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.remove_buff
    L5_2 = A1_2.affected_unit
    L5_2 = L5_2[A2_2]
    L3_2(L4_2, L5_2)
  end
  L3_2 = 0
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroLizard_pasv2
  if L4_2 then
    L5_2 = L4_2.def
    L5_2 = L5_2.script_args
    L3_2 = L5_2[1]
  end
  L5_2 = A1_2.buff_def
  L6_2 = L5_2.shield_value
  L6_2 = L6_2 + L3_2
  L7_2 = A1_2.unit
  if A2_2 ~= L7_2 or not L6_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2 = L6_2 * L7_2
  end
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L5_2
  L9_2 = {}
  L9_2.shield_value = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.buff_def = L7_2
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L8_2 = A1_2.affected_unit
  L8_2[A2_2] = L7_2
  A1_2.buff_def = L5_2
  return L7_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = 1.2
  L5_2 = A1_2.buff_def
  L5_2 = L5_2.shield_value
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L2_1
    L4_2 = L4_2[L5_2]
    L5_2 = Buff
    L5_2 = L5_2.check_add_buff
    L6_2 = L3_2.battle
    L6_2 = L6_2.rand
    L7_2 = L4_2
    L8_2 = A1_2.level
    L9_2 = A2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    if L5_2 then
      L7_2 = L1_1.create
      L8_2 = L4_2
      L9_2 = A2_2
      L10_2 = A1_2.unit
      L11_2 = A2_2.direction
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = L3_2
      L8_2(L9_2, L10_2, L11_2)
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.is_element_in_table
    L5_2 = A1_2.skill_atk3_affected_units
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L5_2 = A1_2.skill_attack
      L6_2 = L5_2
      L5_2 = L5_2.take_effect_on
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = A1_2.skill_atk3_affected_units
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
  return L3_2
end

function L9_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f5, listing line 628, source lines 239-247.
  error("Unrecovered function: L9_1 (unluac line 313)", 2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.def
  L5_2 = L5_2.skelet
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = L4_2.position
  L7_2 = L7_2(L8_2)
  L8_2 = L4_2.direction
  L8_2 = L8_2 * L6_2
  L9_2 = L7_2[1]
  L8_2 = L8_2 + L9_2
  L9_2 = {}
  L10_2 = L4_2.opp_camp
  L9_2.affected_camp = L10_2
  L9_2.position = L7_2
  L9_2.effect_scale = 0.045
  L10_2 = L3_1[L5_2]
  L10_2 = L10_2.sp3_bullet
  L9_2.effect = L10_2
  L9_2.interval = 0.15
  L9_2.time = 10
  L9_2.z = 1
  L10_2 = L4_2.direction
  L10_2 = L10_2 == -1
  L9_2.reflection = L10_2
  L10_2 = L9_2.reflection
  if L10_2 then
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = L8_2
    L12_2 = -100
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      goto lbl_51
      L8_2 = L10_2 or L8_2
    end
  end
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L8_2
  L12_2 = L4_2.battle
  L12_2 = L12_2.stage_rect
  L12_2 = L12_2.maxX
  L12_2 = L12_2 + 100
  L10_2 = L10_2(L11_2, L12_2)
  L8_2 = L10_2
  ::lbl_51::
  L10_2 = {}
  L10_2.caster = L4_2
  L11_2 = common
  L11_2 = L11_2.copy
  L12_2 = A1_2.unit
  L12_2 = L12_2.direction
  L11_2 = L11_2(L12_2)
  L10_2.direction = L11_2
  L11_2 = {}
  L12_2 = A1_2.unit
  L12_2 = L12_2.direction
  L12_2 = L12_2 * 300
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.velocity = L11_2
  L10_2.end_x = L8_2
  L10_2.aoe = 100
  L10_2.skill_attack = A1_2
  L10_2.step = 0
  L11_2 = {}
  L10_2.skill_atk3_affected_units = L11_2
  L11_2 = L0_1.create
  L12_2 = L4_2
  L13_2 = L9_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L9_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L12_2 = override_method
  L13_2 = L11_2.take_effect_on
  L14_2 = L8_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_on = L12_2
  L12_2 = L4_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroLizard_pasv2
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroLizard_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroLizard_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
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
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.buff_def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp3_buff
    L7_2.effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp3_buff
    L8_2 = L8_2[L9_2]
    L7_2.effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.buff_def = L5_2
  end
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroLizard_ult
if L13_1 then
  L14_1 = {}
  L13_1.affected_unit = L14_1
  L14_1 = override_method
  L15_1 = L13_1.create_buff
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.create_buff = L14_1
  L14_1 = override_method
  L15_1 = L13_1.gs_by_buff
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.gs_by_buff = L14_1
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L3_1[L17_1]
  L17_1 = L17_1.sp1_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroLizard_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L2_1
  L15_1(L16_1, L17_1)
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroLizard_atk3
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L3_1[L19_1]
  L19_1 = L19_1.sp3_bullet_name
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
  L19_1 = L3_1[L19_1]
  L19_1 = L19_1.sp3_buff
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L17_1 = L13_1
  L16_1 = L13_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L3_1[L19_1]
  L19_1 = L19_1.sp3_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroLizard_pasv2
if L16_1 then
  L17_1 = override_method
  L18_1 = L13_1.take_effect_on
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L13_1.take_effect_on = L17_1
end
