local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.fear"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.sp1_goal = "HeroNosferatu_sp1_goal"
L3_1.HeroNosferatu = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroNosferatu_epic_1_sp1_goal"
L3_1.HeroNosferatu_epic_1 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroNosferatu_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L3_1[L2_2]
    L7_2 = L7_2.sp1_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = #L3_2
  if L4_2 < 1 then
    return
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L6_2 = L2_2.battle
    L6_2 = L6_2.rand
    L7_2 = 1
    L8_2 = L5_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L6_2
      L11_2 = L6_2.random
      L13_2 = 1
      L14_2 = #L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2[L11_2]
      A1_2.target = L12_2
      L12_2 = A0_2
      L13_2 = A1_2
      L12_2(L13_2)
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L3_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  else
    L6_2 = ipairs
    L7_2 = L3_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      A1_2.target = L10_2
      L11_2 = A0_2
      L12_2 = A1_2
      L11_2(L12_2)
    end
    L5_2 = L5_2 - L4_2
    L6_2 = L2_2.battle
    L6_2 = L6_2.rand
    L7_2 = 1
    L8_2 = L5_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L6_2
      L11_2 = L6_2.random
      L13_2 = 1
      L14_2 = #L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2[L11_2]
      A1_2.target = L12_2
      L12_2 = A0_2
      L13_2 = A1_2
      L12_2(L13_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L5_2
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroNosferatu_pasv
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = A2_2
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      if L9_2 and 0 < L9_2 then
        L6_2 = L6_2 + L9_2
      end
    end
    L9_2 = L3_2
    L8_2 = L3_2.take_heal
    L10_2 = L6_2
    L11_2 = "hp"
    L12_2 = L3_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2 = L6_2[L7_2]
  L7_2 = {}
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L7_2.HEALTH_SUPPLY = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_1.create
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

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L7_2 = L4_2
    L6_2 = L4_2.remove_buff_by_id
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L6_2(L7_2, L8_2)
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L0_1
    L6_2 = L6_2[L7_2]
    L7_2 = L2_1.create
    L8_2 = L6_2
    L9_2 = L4_2
    L10_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L4_2
    L8_2 = L4_2.add_buff
    L10_2 = L7_2
    L11_2 = L4_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A1_2.target
    if L8_2 then
      L10_2 = L4_2
      L9_2 = L4_2.set_position_near_target
      L11_2 = L8_2
      L12_2 = -65
      L13_2 = 1
      L14_2 = 100
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.target = nil
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 < L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroNosferatu_pasv2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A1_2.unit
    L5_2(L6_2, L7_2)
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.attack_counter
  if L4_2 and L6_2 == 3 then
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroNosferatu_pasv2
    if L7_2 then
      L8_2 = L7_2.def
      L8_2 = L8_2.plus_mul
      L9_2 = A1_2.unit
      L9_2 = L9_2.attribs
      L10_2 = L7_2.def
      L10_2 = L10_2.plus_attr
      L9_2 = L9_2[L10_2]
      if not L9_2 then
        L9_2 = 0
      end
      L10_2 = L8_2 * L9_2
      L11_2 = L7_2.def
      L11_2 = L11_2.script_args
      L11_2 = L11_2[2]
      L10_2 = L10_2 + L11_2
      L12_2 = A2_2
      L11_2 = A2_2.take_damage
      L13_2 = {}
      L13_2.amount = L10_2
      L14_2 = Constants
      L14_2 = L14_2.damage_type
      L14_2 = L14_2.holy
      L13_2.damage_type = L14_2
      L13_2.field = "hp"
      L14_2 = A1_2.unit
      L13_2.source = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroNosferatu_pasv2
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
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L4_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroNosferatu_atk2
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.do_attack
  L20_1 = L5_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.do_attack = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroNosferatu_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_buff
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_buff = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.select_target
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.select_target = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroNosferatu_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L3_1[L23_1]
  L23_1 = L23_1.sp1_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroNosferatu_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L19_1.power
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.power = L21_1
  L21_1 = override_method
  L22_1 = L19_1.take_effect_at
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L19_1.take_effect_on
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.take_effect_on = L21_1
end
