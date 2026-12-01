-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/HeroDroid.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.sp1_effect = "HeroDroid_sp1_goal"
L2_1.atk_goal = "HeroCyberGirl_atk_goal"
L2_1.sp3_goal = "HeroDroid_sp3_goal"
L2_1.bug = "HeroDroid_sp2_bug"
L2_1.bug_effect = "HeroDroid#animation_HeroDroid_sp2_bug"
L1_1.HeroDroid = L2_1
L2_1 = {}
L2_1.sp1_effect = "HeroDroid_epic_1_sp1_goal"
L2_1.atk_goal = "HeroCyberGirl_epic_1_atk_goal"
L2_1.sp3_goal = "HeroDroid_epic_1_sp3_goal"
L2_1.bug = "HeroDroid_epic_1_sp2_bug"
L2_1.bug_effect = "HeroDroid_epic_1#animation_HeroDroid_epic_1_sp2_bug"
L1_1.HeroDroid_epic_1 = L2_1
L2_1 = {}
L2_1.sp1_effect = "HeroDroid_sp1_goal"
L2_1.atk_goal = "HeroCyberGirl_atk_goal"
L2_1.sp3_goal = "HeroDroid_epic_2_sp3_goal"
L2_1.bug = "HeroDroid_sp2_bug"
L2_1.bug_effect = "HeroDroid#animation_HeroDroid_sp2_bug"
L1_1.HeroDroid_epic_2 = L2_1
L2_1 = 6861

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDroid_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDroid_atk3
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroDroid_ult
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.buff_def
    L8_2 = {}
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp1_effect
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.sp1_effect
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.buff_def = L6_2
  end
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk_impact
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.damage
    L4_2(L5_2, L6_2)
  end
  return L3_2
end

function L5_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f2, listing line 322, source lines 78-108.
  error("Unrecovered function: L5_1 (unluac line 113)", 2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = common
  L5_2 = L5_2.copy
  L6_2 = L4_2.position
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.direction
  if L6_2 == 1 then
    L6_2 = 900
    if L6_2 then
      goto lbl_13
    end
  end
  L6_2 = -100
  ::lbl_13::
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.phisical
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L8_2 = A1_2.def
  L8_2 = L8_2.base_value
  L7_2.amount = L8_2
  L7_2.source = L4_2
  L8_2 = {}
  L9_2 = L4_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L5_2
  L9_2 = A1_2.unit
  L9_2 = L9_2.def
  L9_2 = L9_2.skelet
  L9_2 = L1_1[L9_2]
  L9_2 = L9_2.bug_effect
  L8_2.effect = L9_2
  L8_2.z = 1
  L9_2 = L4_2.direction
  L9_2 = L9_2 == -1
  L8_2.reflection = L9_2
  L9_2 = L8_2.reflection
  if L9_2 then
    L9_2 = math
    L9_2 = L9_2.max
    L10_2 = L6_2
    L11_2 = -100
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      goto lbl_59
      L6_2 = L9_2 or L6_2
    end
  end
  L9_2 = math
  L9_2 = L9_2.min
  L10_2 = L6_2
  L11_2 = L4_2.battle
  L11_2 = L11_2.stage_rect
  L11_2 = L11_2.maxX
  L11_2 = L11_2 + 100
  L9_2 = L9_2(L10_2, L11_2)
  L6_2 = L9_2
  ::lbl_59::
  L9_2 = {}
  L9_2.caster = L4_2
  L10_2 = common
  L10_2 = L10_2.copy
  L11_2 = A1_2.unit
  L11_2 = L11_2.direction
  L10_2 = L10_2(L11_2)
  L9_2.direction = L10_2
  L10_2 = {}
  L11_2 = A1_2.unit
  L11_2 = L11_2.direction
  L11_2 = L11_2 * 100
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.velocity = L10_2
  L9_2.end_x = L6_2
  L9_2.aoe = 100
  L9_2.damage = L7_2
  L9_2.step = 0
  L10_2 = L0_1.create
  L11_2 = L4_2
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L5_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L4_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L11_2 = L4_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L2_1
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroDroid_pasv2
    if L7_2 then
      L9_2 = A2_2
      L8_2 = A2_2.take_damage
      L10_2 = {}
      L11_2 = L7_2.def
      L11_2 = L11_2.base_value
      L10_2.amount = L11_2
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.holy
      L10_2.damage_type = L11_2
      L10_2.field = "mp"
      L11_2 = A1_2.unit
      L10_2.source = L11_2
      L8_2(L9_2, L10_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 0
  L4_2 = A1_2.buff_def
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroDroid_pasv2
  if L5_2 then
    L6_2 = L4_2.HEALTH_SUPPLY
    L7_2 = L5_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L3_2 = L6_2 + L7_2
  end
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L4_2
  L8_2 = {}
  L8_2.HEALTH_SUPPLY = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L4_2
  return L6_2
end

L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.reset
L12_1 = L3_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.reset = L10_1
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroDroid_ult
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L13_1 = hero
  L13_1 = L13_1.def
  L13_1 = L13_1.skelet
  L13_1 = L1_1[L13_1]
  L13_1 = L13_1.sp1_effect
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroDroid_atk
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L1_1[L14_1]
  L14_1 = L14_1.atk_goal
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroDroid_atk2
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L1_1[L15_1]
  L15_1 = L15_1.bug
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroDroid_atk3
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L1_1[L16_1]
  L16_1 = L16_1.sp3_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroDroid_pasv2
if L9_1 and L13_1 then
  L14_1 = override_method
  L15_1 = L9_1.create_buff
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L9_1.create_buff = L14_1
end
