-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/HeroArachna.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buffs.fear"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp2_goal = "HeroArachna_sp2_goal"
L3_1.sp3_scythe = "HeroArachna_sp3_scythe"
L3_1.sp3_scythe_effect = "HeroArachna#animation_HeroArachna_sp3_scythe"
L3_1.pasv_goal = "Mantikora_explosion"
L2_1.HeroArachna = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroArachna_epic_1_sp2_goal"
L3_1.sp3_scythe = "HeroArachna_epic_1_sp3_scythe"
L3_1.sp3_scythe_effect = "HeroArachna_epic_1#animation_HeroArachna_epic_1_sp3_scythe"
L3_1.pasv_goal = "HeroArachna_epic_1_sp3_goal"
L2_1.HeroArachna_epic_1 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroArachna_epic_2_sp2_goal"
L3_1.sp3_scythe = "HeroArachna_epic_2_sp3_scythe"
L3_1.sp3_scythe_effect = "HeroArachna_epic_2#animation_HeroArachna_epic_2_sp3_scythe"
L3_1.pasv_goal = "HeroArachna_epic_2_sp3_goal"
L2_1.HeroArachna_epic_2 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroArachna_epic_3_sp2_goal"
L3_1.sp3_scythe = "HeroArachna_epic_3_sp3_scythe"
L3_1.sp3_scythe_effect = "HeroArachna_epic_3#animation_HeroArachna_epic_3_sp3_scythe"
L3_1.pasv_goal = "HeroArachna_epic_3_sp3_goal"
L2_1.HeroArachna_epic_3 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroArachna_epic_4_sp2_goal"
L3_1.sp3_scythe = "HeroArachna_epic_4_sp3_scythe"
L3_1.sp3_scythe_effect = "HeroArachna_epic_4#animation_HeroArachna_epic_4_sp3_scythe"
L3_1.pasv_goal = "HeroArachna_epic_4_sp3_goal"
L2_1.HeroArachna_epic_4 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroArachna_heroic_1_sp2_goal"
L3_1.sp3_scythe = "HeroArachna_heroic_1_sp3_scythe"
L3_1.sp3_scythe_effect = "HeroArachna_heroic_1#animation_HeroArachna_heroic_1_sp3_scythe"
L3_1.pasv_goal = "HeroArachna_heroic_1_sp3_goal"
L2_1.HeroArachna_heroic_1 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroArachna_heroic_2_sp2_goal"
L3_1.sp3_scythe = "HeroArachna_heroic_2_sp3_scythe"
L3_1.sp3_scythe_effect = "HeroArachna_heroic_2#animation_HeroArachna_heroic_2_sp3_scythe"
L3_1.pasv_goal = "HeroArachna_heroic_2_sp3_goal"
L2_1.HeroArachna_heroic_2 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroArachna_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroArachna_pasv
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp2_goal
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
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.pasv_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.pasv_goal
    L7_2.point_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L6_2 = L6_2[L7_2]
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = A1_2.unit
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A1_2.unit
      L8_2 = L8_2.skills
      L8_2 = L8_2.HeroArachna_pasv2
      if L8_2 then
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L10_2 = L8_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        L9_2 = L9_2[L10_2]
        L10_2 = Buff
        L10_2 = L10_2.check_add_buff
        L11_2 = A1_2.unit
        L11_2 = L11_2.battle
        L11_2 = L11_2.rand
        L12_2 = L9_2
        L13_2 = L8_2.level
        L14_2 = A2_2
        L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
        if L10_2 then
          L12_2 = L1_1.create
          L13_2 = L9_2
          L14_2 = A2_2
          L15_2 = A1_2.unit
          L16_2 = A2_2.direction
          L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
          L14_2 = A2_2
          L13_2 = A2_2.add_buff
          L15_2 = L12_2
          L16_2 = A1_2.unit
          L13_2 = L13_2(L14_2, L15_2, L16_2)
          if L13_2 then
            L14_2 = L8_2
            L13_2 = L8_2.take_effect_on
            L15_2 = A2_2
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2[L6_2]
      L6_2 = Buff
      L6_2 = L6_2.check_add_buff
      L7_2 = A1_2.unit
      L7_2 = L7_2.battle
      L7_2 = L7_2.rand
      L8_2 = L5_2
      L9_2 = A1_2.level
      L10_2 = A2_2
      L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      if L6_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L5_2
        L10_2 = A2_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = A2_2
        L9_2 = A2_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.attack_counter
  L4_2 = L4_2 + 1
  A1_2.attack_counter = L4_2
  L4_2 = {}
  L6_2 = A1_2
  L5_2 = A1_2.select_force_target
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.take_effect_on
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L4_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = #L4_2
  if L6_2 == 0 then
    return
  end
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = #L4_2
  if L6_2 > L7_2 then
    L6_2 = #L4_2
  end
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A1_2
    L11_2 = A1_2.take_effect_on
    L13_2 = L4_2[L10_2]
    L14_2 = A1_2.unit
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroArachna_pasv
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_at
    L6_2 = {}
    L7_2 = A1_2.end_x
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
      L5_2 = A1_2.skill
      L6_2 = L5_2
      L5_2 = L5_2.take_effect_on
      L7_2 = A2_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L7_2 = A2_2
        L6_2 = A2_2.is_alive
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L6_2 = table
          L6_2 = L6_2.insert
          L7_2 = A1_2.skill_atk3_affected_units
          L8_2 = A2_2
          L6_2(L7_2, L8_2)
          L7_2 = A2_2
          L6_2 = A2_2.hurt
          L6_2(L7_2)
        end
      end
    end
  end
  return L3_2
end

L9_1 = 3001
L10_1 = require
L11_1 = "model.battle.buffs.retract"
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.walk_velocity
  L5_2 = A1_2.force_velocity
  L4_2[1] = L5_2
  L4_2 = L3_2.walk_velocity
  L4_2[2] = 0
  L5_2 = L3_2
  L4_2 = L3_2.update_velocity
  L4_2(L5_2)
end

function L12_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f7, listing line 762, source lines 186-206.
  error("Unrecovered function: L12_1 (unluac line 379)", 2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L7_2 = L4_2
  L6_2 = L4_2.get_jump_borders
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = L4_2.direction
  L8_2 = L8_2 * L5_2
  L9_2 = L7_2[1]
  L8_2 = L8_2 + L9_2
  L9_2 = L6_2.maxX
  L9_2 = L9_2 - 50
  if L8_2 > L9_2 then
    L9_2 = L6_2.maxX
    L8_2 = L9_2 - 50
  end
  L9_2 = L6_2.minX
  if L8_2 < L9_2 then
    L8_2 = L6_2.minX
  end
  L9_2 = {}
  L10_2 = L4_2.opp_camp
  L9_2.affected_camp = L10_2
  L10_2 = {}
  L11_2 = L7_2[1]
  L12_2 = L4_2.position
  L12_2 = L12_2[2]
  L12_2 = L12_2 - 40
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.position = L10_2
  L9_2.effect_scale = 0.14
  L10_2 = L4_2.def
  L10_2 = L10_2.skelet
  L10_2 = L2_1[L10_2]
  L10_2 = L10_2.sp3_scythe_effect
  L9_2.effect = L10_2
  L9_2.interval = 0.1
  L9_2.time = 10
  L9_2.z = 1
  L10_2 = L4_2.direction
  L10_2 = L10_2 == -1
  L9_2.reflection = L10_2
  L10_2 = L7_2[1]
  L10_2 = L8_2 - L10_2
  L11_2 = {}
  L11_2.caster = L4_2
  L12_2 = L4_2.direction
  L11_2.direction = L12_2
  L12_2 = {}
  L13_2 = L10_2
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.velocity = L12_2
  L11_2.end_x = L8_2
  L11_2.aoe = 100
  L11_2.skill = A1_2
  L11_2.step = 0
  L12_2 = {}
  L11_2.skill_atk3_affected_units = L12_2
  L12_2 = L0_1.create
  L13_2 = L4_2
  L14_2 = L9_2
  L15_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = override_method
  L14_2 = L12_2.update
  L15_2 = L12_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.update = L13_2
  L13_2 = override_method
  L14_2 = L12_2.take_effect_on
  L15_2 = L8_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.take_effect_on = L13_2
  L13_2 = L4_2.skills
  L13_2 = L13_2.HeroArachna_pasv
  if L13_2 then
    L14_2 = override_method
    L15_2 = L12_2.terminate
    L16_2 = L7_1
    L14_2 = L14_2(L15_2, L16_2)
    L12_2.terminate = L14_2
  end
  L14_2 = L4_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_area
  L16_2 = L12_2
  L14_2(L15_2, L16_2)
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = 1
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = A3_2.def
  L6_2 = L6_2.role
  L7_2 = Constants
  L7_2 = L7_2.unit_role
  L7_2 = L7_2.doctor
  if L6_2 == L7_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L4_2 = L6_2[3]
  else
    L6_2 = A3_2.def
    L6_2 = L6_2.role
    L7_2 = Constants
    L7_2 = L7_2.unit_role
    L7_2 = L7_2.killer
    if L6_2 == L7_2 then
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L4_2 = L6_2[2]
    end
  end
  L6_2 = L5_2 * L4_2
  return L6_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroArachna_pasv2
  L4_2 = A1_2.buff_def
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = A1_2.buff_def
  L8_2 = L8_2.HEALTH_SUPPLY
  L9_2 = L3_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[2]
  L8_2 = L8_2 + L9_2
  L7_2.HEALTH_SUPPLY = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L4_2
  return L5_2
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L3_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroArachna_ult
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroArachna_atk2
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L2_1[L21_1]
  L21_1 = L21_1.sp2_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L5_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroArachna_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L2_1[L22_1]
  L22_1 = L22_1.sp3_goal
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L2_1[L22_1]
  L22_1 = L22_1.sp3_scythe
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L16_1.power
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.power = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroArachna_pasv
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L2_1[L23_1]
  L23_1 = L23_1.pasv_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroArachna_pasv2
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroJackVlad_sp3
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L16_1.create_buff
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L16_1.create_buff = L21_1
end
