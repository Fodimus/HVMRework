local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = {}
L1_1 = {}
L1_1.base_skelet = "HeroDragonKnight"
L1_1.additional_skelet = "HeroDragonKnight_Drago"
L0_1.HeroDragonKnight = L1_1
L1_1 = {}
L1_1.base_skelet = "HeroDragonKnight_epic_1"
L1_1.additional_skelet = "HeroDragonKnight_epic_1_Drago"
L0_1.HeroDragonKnight_epic_1 = L1_1
L1_1 = {}
L1_1.base_skelet = "HeroDragonKnight_epic_2"
L1_1.additional_skelet = "HeroDragonKnight_epic_2_Drago"
L0_1.HeroDragonKnight_epic_2 = L1_1
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skelet
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroDragonKnight_ult
  if L2_2 then
    L3_2 = A0_2._origin_def
    if not L3_2 then
      L3_2 = A0_2.def
      A0_2._origin_def = L3_2
      L3_2 = L0_1[L1_2]
      L3_2 = L3_2.base_skelet
      A0_2._origin_skelet = L3_2
    end
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.additional_skelet
    if L6_2 == A0_2 then
      return L5_2
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = 440
  L6_2 = ipairs
  L7_2 = L4_2.buff_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.def
    L11_2 = L11_2.id
    if L11_2 == L5_2 then
      L11_2 = L10_2.def
      L11_2 = L11_2.time
      L10_2.timer = L11_2
      break
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A1_2.change_skeleton = nil
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroDragonKnight_atk
  L3_2 = L2_2.originfo
  if L3_2 then
    L3_2 = L2_2.originfo
    L2_2.def = L3_2
    L2_2.originfo = nil
    L2_2.cd_remaining = 1
  end
  L3_2 = A1_2.unit
  L3_2.is_ult_buff = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.hurt
  L4_2(L5_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A1_2.unit
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A1_2.unit
  L6_2 = L6_2._origin_def
  L7_2 = {}
  L8_2 = A1_2.unit
  L8_2 = L8_2._origin_skelet
  L7_2.skelet = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.def = L5_2
  L4_2 = 442
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L2_1.create
  L7_2 = L5_2
  L8_2 = L3_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.add_buff
  L9_2 = L6_2
  L10_2 = L3_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L3_2
  L7_2 = L3_2.change_unit_skeleton
  L9_2 = 1
  L10_2 = A1_2.unit
  L10_2 = L10_2.def
  L10_2 = L10_2.skelet
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.is_finished
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = L3_2
    L7_2 = L3_2.set_action
    L9_2 = "Appear"
    L10_2 = false
    L11_2 = true
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = 440
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L2_1.create
  L5_2 = L3_2
  L6_2 = L1_2
  L7_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
  L5_2 = L1_2.skills
  L5_2 = L5_2.HeroDragonKnight_atk
  L6_2 = A0_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = L1_2.is_ult_buff
  if not L7_2 then
    L7_2 = L5_2.originfo
    if not L7_2 then
      L7_2 = L5_2.def
      L5_2.originfo = L7_2
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = L5_2.originfo
      L9_2 = {}
      L9_2.cd = L6_2
      L9_2.global_cd = L6_2
      L9_2.gain_mp = 0
      L9_2.aoe_origin = ""
      L9_2.aoe_form = ""
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.HeroDragonKnight_atk_Explosion
      L9_2.impact_effect = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L5_2.def = L7_2
      L5_2.cd_remaining = L6_2
      L7_2 = L5_2.def
      L7_2 = L7_2.max_range
      L5_2.max_range = L7_2
      L7_2 = L4_2.unit
      L7_2.global_cd = L6_2
      L7_2 = L4_2.unit
      L7_2.is_ult_buff = 1
    end
  end
  L7_2 = L1_2.def
  L7_2 = L7_2.skelet
  L7_2 = L0_1[L7_2]
  L7_2 = L7_2.additional_skelet
  L9_2 = L1_2
  L8_2 = L1_2.remove_buff_by_id
  L10_2 = 328
  L8_2(L9_2, L10_2)
  L9_2 = L1_2
  L8_2 = L1_2.change_unit_skeleton
  L10_2 = 1
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L1_2
  L8_2 = L1_2.change_state
  L10_2 = Constants
  L10_2 = L10_2.unit_state
  L10_2 = L10_2.idle
  L8_2(L9_2, L10_2)
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L1_2._origin_def
  L10_2 = {}
  L10_2.skelet = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L1_2.def = L8_2
  L9_2 = L1_2
  L8_2 = L1_2.add_buff
  L10_2 = L4_2
  L11_2 = L1_2
  L8_2(L9_2, L10_2, L11_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.is_ult_buff
  if not L4_2 then
    L4_2 = A1_2.attack_counter
    if L4_2 == 1 then
      L4_2 = L3_2.attribs
      L4_2 = L4_2.HP
      L5_2 = A1_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[2]
      L4_2 = L4_2 * L5_2
      L4_2 = L4_2 / 100
      L5_2 = L3_2.hp
      L5_2 = L5_2 + L4_2
      L7_2 = L3_2
      L6_2 = L3_2.set_hp
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L1_1
      L6_2 = L6_2[L7_2]
      L7_2 = L2_1.create
      L8_2 = L6_2
      L9_2 = L3_2
      L10_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L3_2
      L8_2 = L3_2.add_buff
      L10_2 = L7_2
      L11_2 = L3_2
      L8_2(L9_2, L10_2, L11_2)
      L9_2 = L3_2
      L8_2 = L3_2.change_state
      L10_2 = Constants
      L10_2 = L10_2.unit_state
      L10_2 = L10_2.birth
      L8_2(L9_2, L10_2)
  end
  else
    L4_2 = L3_2.is_ult_buff
    if not L4_2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      L4_2 = L8_1
      L5_2 = A1_2
      L4_2(L5_2)
      L5_2 = A1_2
      L4_2 = A1_2.finish
      L4_2(L5_2)
    end
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = L3_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroDragonKnight_atk
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = L3_2.unit
  L6_2 = L6_2.is_ult_buff
  if not L6_2 then
    L6_2 = L4_2.def
    L4_2.originfo = L6_2
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.originfo
    L8_2 = {}
    L8_2.cd = L5_2
    L8_2.global_cd = L5_2
    L8_2.gain_mp = 0
    L8_2.aoe_origin = ""
    L8_2.aoe_form = ""
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.HeroDragonKnight_atk_Explosion
    L8_2.impact_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
    L4_2.cd_remaining = L5_2
    L6_2 = L4_2.def
    L6_2 = L6_2.max_range
    L4_2.max_range = L6_2
    L6_2 = L3_2.unit
    L6_2.global_cd = L5_2
    L6_2 = L3_2.unit
    L6_2.is_ult_buff = 1
  end
  L6_2 = A1_2.unit
  L6_2 = L6_2.def
  L6_2 = L6_2.skelet
  L6_2 = L0_1[L6_2]
  L6_2 = L6_2.additional_skelet
  L7_2 = A1_2.unit
  L8_2 = L7_2
  L7_2 = L7_2.remove_buff_by_id
  L9_2 = L1_1
  L7_2(L8_2, L9_2)
  L7_2 = A1_2.unit
  L8_2 = L7_2
  L7_2 = L7_2.change_unit_skeleton
  L9_2 = 1
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.unit
  L8_2 = L7_2
  L7_2 = L7_2.change_state
  L9_2 = Constants
  L9_2 = L9_2.unit_state
  L9_2 = L9_2.idle
  L7_2(L8_2, L9_2)
  L7_2 = A1_2.unit
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = A1_2.unit
  L9_2 = L9_2._origin_def
  L10_2 = {}
  L10_2.skelet = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.def = L8_2
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.is_ult_buff
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L5_2 = L5_2.rand
    L6_2 = L5_2
    L5_2 = L5_2.random
    L7_2 = 1
    L8_2 = 3
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = {}
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.phisical
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.magic
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L7_2 = {}
    L8_2 = "atk"
    L9_2 = "atk_magic"
    L10_2 = "atk_holy"
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L4_2
    L10_2 = {}
    L11_2 = L6_2[L5_2]
    L10_2.damage_type = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    A1_2.def = L8_2
    L8_2 = A1_2.phase_list
    L8_2 = L8_2[1]
    L9_2 = L7_2[L5_2]
    L8_2.action_name = L9_2
    A1_2.orig_def = L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = A1_2.unit
  L5_2 = L5_2.is_ult_buff
  if L5_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L4_2 = L6_2
    L3_2 = L5_2
    L5_2 = A1_2.orig_def
    A1_2.def = L5_2
    L5_2 = hero
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroDragonKnight_atk4
    if L3_2 and L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L4_2 = L6_2
    L3_2 = L5_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L8_2.amount = L5_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "mp"
    L9_2 = A1_2.unit
    L8_2.source = L9_2
    L6_2(L7_2, L8_2)
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A2_2.def
  L5_2 = L5_2.role
  L6_2 = Constants
  L6_2 = L6_2.unit_role
  L6_2 = L6_2.killer
  L5_2 = L5_2 == L6_2
  if L3_2 and L5_2 then
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[439]
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0
  L3_2 = 100
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[439]
  L5_2 = L4_2.time
  L6_2 = 10 * L5_2
  L6_2 = L6_2 - 1
  L6_2 = L6_2 * 0.04
  L5_2 = 1 + L6_2
  L6_2 = A1_2.level
  L6_2 = L6_2 * L3_2
  L6_2 = L6_2 * L5_2
  L2_2 = L2_2 + L6_2
  return L2_2
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.is_ult_buff
  if L3_2 then
    L3_2 = false
    L4_2 = "drago skeleton"
    return L3_2, L4_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.is_ult_buff
  if not L3_2 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A1_2.current_skill
    if L3_2 then
      L3_2 = A1_2.current_skill
      L3_2.skillcast = nil
      L3_2 = A1_2.current_skill
      L3_2.casting = false
      A1_2.current_skill = nil
    end
    L4_2 = A1_2
    L3_2 = A1_2.remove_all_buffs
    L3_2(L4_2)
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      if A2_2 then
        A1_2.action_name = "Cheer"
        L3_2 = A1_2.delegate
        if L3_2 then
          L3_2 = A1_2.delegate
          L4_2 = L3_2
          L3_2 = L3_2.start_animation
          L5_2 = "Appear"
          L6_2 = false
          L3_2(L4_2, L5_2, L6_2)
          L3_2 = A1_2.delegate
          L4_2 = L3_2
          L3_2 = L3_2.cheer
          L5_2 = math
          L5_2 = L5_2.min
          L6_2 = 1
          L7_2 = A1_2.action_duration
          L8_2 = A1_2.action_elapsed
          L7_2 = L7_2 - L8_2
          L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2)
          L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        end
      else
        A1_2.collide = false
        L3_2 = A1_2.delegate
        if L3_2 then
          L3_2 = A1_2.delegate
          L4_2 = L3_2
          L3_2 = L3_2.start_animation
          L5_2 = "Appear"
          L6_2 = false
          L3_2(L4_2, L5_2, L6_2)
          L3_2 = A1_2.delegate
          L4_2 = L3_2
          L3_2 = L3_2.add_animation
          L5_2 = "Idle"
          L6_2 = true
          L3_2(L4_2, L5_2, L6_2)
        end
        L4_2 = A1_2
        L3_2 = A1_2.change_state
        L5_2 = Constants
        L5_2 = L5_2.unit_state
        L5_2 = L5_2.idle
        L3_2(L4_2, L5_2)
      end
    else
      A1_2.collide = false
    end
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    A1_2.velocity = L3_2
  end
end

L18_1 = hero
L19_1 = L18_1
L18_1 = L18_1.register_additional_skelet
L20_1 = hero
L20_1 = L20_1.def
L20_1 = L20_1.skelet
L20_1 = L0_1[L20_1]
L20_1 = L20_1.additional_skelet
L21_1 = {}
L22_1 = "Death"
L23_1 = "Damaged"
L24_1 = "Clone"
L25_1 = "atk"
L26_1 = "atk2"
L27_1 = "atk3"
L28_1 = "ult"
L21_1[1] = L22_1
L21_1[2] = L23_1
L21_1[3] = L24_1
L21_1[4] = L25_1
L21_1[5] = L26_1
L21_1[6] = L27_1
L21_1[7] = L28_1
L18_1(L19_1, L20_1, L21_1)
L18_1 = L3_1
L19_1 = hero
L18_1(L19_1)
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroDragonKnight_ult
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L1_1
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = 440
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = 442
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.HeroBabyDragon_transform_ult
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.HeroDragonKnight_atk_Explosion
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L5_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L6_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_buff
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_buff = L19_1
  L19_1 = override_method
  L20_1 = L18_1.can_cast_with_target
  L21_1 = L16_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.can_cast_with_target = L19_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.on_end_battle
  L22_1 = L17_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.on_end_battle = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroDragonKnight_atk
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L11_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroDragonKnight_atk2
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.can_cast_with_target
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.can_cast_with_target = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroDragonKnight_atk3
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = 439
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.take_effect_on
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_on = L22_1
  L22_1 = override_method
  L23_1 = L21_1.gs_by_buff
  L24_1 = L15_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.gs_by_buff = L22_1
  L22_1 = override_method
  L23_1 = L21_1.can_cast_with_target
  L24_1 = L16_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.can_cast_with_target = L22_1
end
