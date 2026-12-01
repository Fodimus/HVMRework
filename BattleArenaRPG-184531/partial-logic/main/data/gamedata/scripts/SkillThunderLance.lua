-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/SkillThunderLance.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.is_element_in_table
    L5_2 = A1_2.relic513_affected_units
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L6_2 = A2_2
      L5_2 = A2_2.take_damage
      L7_2 = A1_2.damage
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L7_2 = A2_2
        L6_2 = A2_2.is_alive
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L6_2 = Buff
          L6_2 = L6_2.create
          L7_2 = A1_2.buff
          L8_2 = A2_2
          L9_2 = A1_2.caster
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L8_2 = A2_2
          L7_2 = A2_2.add_buff
          L9_2 = L6_2
          L10_2 = A1_2.caster
          L7_2(L8_2, L9_2, L10_2)
          L7_2 = A2_2.mp
          if 0 < L7_2 then
            L8_2 = A2_2
            L7_2 = A2_2.take_damage
            L9_2 = {}
            L10_2 = A2_2.attribs
            L10_2 = L10_2.MP
            L11_2 = A1_2.mp_dmg_mod
            L10_2 = L10_2 * L11_2
            L9_2.amount = L10_2
            L10_2 = Constants
            L10_2 = L10_2.damage_type
            L10_2 = L10_2.holy
            L9_2.damage_type = L10_2
            L9_2.field = "mp"
            L10_2 = A1_2.caster
            L9_2.source = L10_2
            L7_2(L8_2, L9_2)
          end
          L8_2 = A2_2
          L7_2 = A2_2.add_effect
          L9_2 = {}
          L10_2 = Defs
          L10_2 = L10_2.effects
          L10_2 = L10_2.by_name
          L10_2 = L10_2.HeroOdin_sp3_goal
          L9_2.def = L10_2
          L7_2(L8_2, L9_2)
          L7_2 = table
          L7_2 = L7_2.insert
          L8_2 = A1_2.relic513_affected_units
          L9_2 = A2_2
          L7_2(L8_2, L9_2)
        end
      end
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
  -- Original prototype main/f2, listing line 220, source lines 47-66.
  error("Unrecovered function: L5_1 (unluac line 99)", 2)
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = {}
  L3_2 = L1_2.position
  L3_2 = L3_2[1]
  L4_2 = L1_2.position
  L4_2 = L4_2[2]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.phisical
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L3_2.source = L1_2
  L4_2 = {}
  L5_2 = L1_2.opp_camp
  L4_2.affected_camp = L5_2
  L4_2.position = L2_2
  L4_2.effect_scale = 0.14
  L4_2.effect = "HeroOdin_epic_2#animation_HeroOdin_epic_2_sp3_spear"
  L4_2.interval = 0.1
  L4_2.time = 10
  L4_2.z = 1
  L5_2 = L1_2.direction
  L5_2 = L5_2 == -1
  L4_2.reflection = L5_2
  L5_2 = L4_2.reflection
  if L5_2 then
    L5_2 = -100
    if L5_2 then
      goto lbl_48
    end
  end
  L5_2 = L1_2.battle
  L5_2 = L5_2.stage_rect
  L5_2 = L5_2.maxX
  L5_2 = L5_2 + 100
  ::lbl_48::
  L6_2 = {}
  L6_2.caster = L1_2
  L7_2 = L1_2.direction
  L6_2.direction = L7_2
  L7_2 = {}
  L8_2 = L1_2.direction
  L8_2 = L8_2 * 400
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.velocity = L7_2
  L6_2.end_x = L5_2
  L6_2.aoe = 100
  L6_2.damage = L3_2
  L6_2.step = 0
  L7_2 = {}
  L6_2.relic513_affected_units = L7_2
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2.buff = L7_2
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2.mp_dmg_mod = L7_2
  L7_2 = L0_1.create
  L8_2 = L1_2
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L1_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = L1_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
      L2_2 = relic
      L2_2.trigger_counter = 1
      return
    end
  end
  L2_2 = relic
  L2_2 = L2_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  if not (L2_2 <= L3_2) then
    L3_2 = relic
    L3_2 = L3_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_33
    end
  end
  do return end
  ::lbl_33::
  L3_2 = L6_1
  L4_2 = relic
  L3_2(L4_2)
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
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
  L5_2 = L5_2.HeroOdin_epic_2_sp3_spear
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroOdin_sp3_goal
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
L14_1.name = "apply"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
