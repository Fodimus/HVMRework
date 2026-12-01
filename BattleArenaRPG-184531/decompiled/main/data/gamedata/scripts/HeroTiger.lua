local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)
L3_1 = 705
L4_1 = {}
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_rare_1_sp1_goal"
L4_1.HeroTiger_rare_1 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_epic_1 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_epic_2 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_epic_3 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_epic_4 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_heroic_1 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_epic_5 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_epic_6 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_rare_1_sp1_goal"
L4_1.HeroTiger_epic_7 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_rare_1_sp1_goal"
L4_1.HeroTiger_epic_8 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_heroic_2_sp1_goal"
L4_1.HeroTiger_heroic_2 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_sp1_goal"
L4_1.HeroTiger_epic_9 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_heroic_3_sp1_goal"
L4_1.HeroTiger_heroic_3 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_heroic_2_sp1_goal"
L4_1.HeroTiger_heroic_4 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_heroic_5_sp1_goal"
L4_1.HeroTiger_heroic_5 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroTiger_heroic_2_sp1_goal"
L4_1.HeroTiger_epic_10 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroTiger_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.sp1_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.target
  if A2_2 == L3_2 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    return L3_2(L4_2, L5_2)
  else
    L3_2 = Defs
    L3_2 = L3_2.buffs
    L3_2 = L3_2.by_id
    L4_2 = L3_1
    L3_2 = L3_2[L4_2]
    L4_2 = Buff
    L4_2 = L4_2.check_add_buff
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L5_2 = L5_2.rand
    L6_2 = L3_2
    L7_2 = A1_2.level
    L8_2 = A2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    if L4_2 then
      L6_2 = L2_1.create
      L7_2 = L3_2
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L10_2 = A2_2.direction
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L8_2 = A2_2
      L7_2 = A2_2.add_buff
      L9_2 = L6_2
      L10_2 = A1_2.unit
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroTiger_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroTiger_pasv2
  if L6_2 and L4_2 then
    L7_2 = A2_2.def
    L7_2 = L7_2.role
    L8_2 = Constants
    L8_2 = L8_2.unit_role
    L8_2 = L8_2.doctor
    if L7_2 == L8_2 then
      L8_2 = A2_2
      L7_2 = A2_2.take_damage
      L9_2 = {}
      L10_2 = L6_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[1]
      L9_2.amount = L10_2
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.holy
      L9_2.damage_type = L10_2
      L9_2.field = "hp"
      L10_2 = A1_2.unit
      L9_2.source = L10_2
      L7_2(L8_2, L9_2)
      L8_2 = A2_2
      L7_2 = A2_2.take_damage
      L9_2 = {}
      L10_2 = L6_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[2]
      L9_2.amount = L10_2
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.holy
      L9_2.damage_type = L10_2
      L9_2.field = "mp"
      L10_2 = A1_2.unit
      L9_2.source = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L18_1 = hero
L19_1 = override_method
L20_1 = hero
L20_1 = L20_1.reset
L21_1 = L5_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.reset = L19_1
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroTiger_ult
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L4_1[L22_1]
  L22_1 = L22_1.sp1_goal
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroTiger_atk2
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = L0_1
  L20_1(L21_1, L22_1)
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = L3_1
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L7_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
  L20_1 = override_method
  L21_1 = L19_1.select_target
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.select_target = L20_1
  L20_1 = override_method
  L21_1 = L19_1.finish
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.finish = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroTiger_atk3
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L0_1
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.select_target
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.select_target = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroTiger_ult
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroTiger_pasv2
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.calc_gs
  L25_1 = L15_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
  L23_1 = override_method
  L24_1 = L21_1.take_effect_on
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L21_1.take_effect_on = L23_1
  L23_1 = override_method
  L24_1 = L21_1.power
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L21_1.power = L23_1
end
