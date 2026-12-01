-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/SkillHolyTrident.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.is_element_in_table
    L5_2 = A1_2.affected_units
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L6_2 = A2_2
      L5_2 = A2_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.hit
      L7_2.def = L8_2
      L5_2(L6_2, L7_2)
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = A1_2.affected_units
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
  return L3_2
end

L2_1 = 3001
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.walk_velocity
  L5_2 = A1_2.force_velocity
  L6_2 = A1_2.speed_mod
  L5_2 = L5_2 * L6_2
  L4_2[1] = L5_2
  L4_2 = L3_2.walk_velocity
  L4_2[2] = 0
  L5_2 = L3_2
  L4_2 = L3_2.update_velocity
  L4_2(L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f2, listing line 163, source lines 31-55.
  error("Unrecovered function: L5_1 (unluac line 58)", 2)
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = common
  L3_2 = L3_2.copy
  L4_2 = L1_2.position
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.direction
  L4_2 = L4_2 * L2_2
  L5_2 = L3_2[1]
  L4_2 = L4_2 + L5_2
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.time = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L1_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L3_2
  L6_2.effect_scale = 0.14
  L6_2.effect = "HeroOdin_epic_5#animation_HeroOdin_epic_5_sp3_spear"
  L6_2.interval = 0.1
  L6_2.time = 10
  L6_2.z = 1
  L7_2 = L1_2.direction
  L7_2 = L7_2 == -1
  L6_2.reflection = L7_2
  L7_2 = L6_2.reflection
  if L7_2 then
    L7_2 = math
    L7_2 = L7_2.max
    L8_2 = L4_2
    L9_2 = -50
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      goto lbl_65
      L4_2 = L7_2 or L4_2
    end
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = L4_2
  L9_2 = L1_2.battle
  L9_2 = L9_2.stage_rect
  L9_2 = L9_2.maxX
  L9_2 = L9_2 + 50
  L7_2 = L7_2(L8_2, L9_2)
  L4_2 = L7_2
  ::lbl_65::
  L7_2 = {}
  L7_2.caster = L1_2
  L8_2 = common
  L8_2 = L8_2.copy
  L9_2 = L1_2.direction
  L8_2 = L8_2(L9_2)
  L7_2.direction = L8_2
  L8_2 = {}
  L9_2 = L1_2.direction
  L9_2 = L9_2 * 400
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.velocity = L8_2
  L7_2.end_x = L4_2
  L7_2.aoe = 100
  L7_2.step = 0
  L8_2 = {}
  L7_2.affected_units = L8_2
  L7_2.buff_def = L5_2
  L8_2 = L0_1.create
  L9_2 = L1_2
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.update
  L11_2 = L5_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.update = L9_2
  L9_2 = override_method
  L10_2 = L8_2.take_effect_on
  L11_2 = L1_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_on = L9_2
  L9_2 = L1_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      return
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L7_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroOdin_epic_5_sp3_spear
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
