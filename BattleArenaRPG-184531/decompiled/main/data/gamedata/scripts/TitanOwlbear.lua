local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2)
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

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A1_2.attack_counter = 0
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

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L8_2 = common
      L8_2 = L8_2.wraptable
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      L10_2 = {}
      L11_2 = L5_2.attribs
      L11_2 = L11_2.PHYSICAL_ARMOR
      L11_2 = -L11_2
      L10_2.PHYSICAL_ARMOR = L11_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = L8_2
      L11_2 = L5_2
      L12_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L11_2 = L5_2
      L10_2 = L5_2.add_buff
      L12_2 = L9_2
      L13_2 = A1_2.unit
      L10_2(L11_2, L12_2, L13_2)
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanOwlbear_ult_support
  if L2_2 then
    L3_2 = A1_2.attack_counter
    if 5 <= L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.take_effect_on
      L5_2 = A1_2.unit
      L6_2 = A1_2.unit
      L3_2(L4_2, L5_2, L6_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.TitanOwlbear_atk_support
  L6_2 = L5_2.use_counter
  L6_2 = L6_2 + 1
  L5_2.use_counter = L6_2
  if L4_2 then
    L6_2 = A1_2.unit
    L7_2 = L5_2.def
    L7_2 = L7_2.base_value
    L8_2 = L5_2.use_counter
    L9_2 = L5_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    if L8_2 >= L9_2 then
      L5_2.use_counter = 0
      L7_2 = L7_2 * 2
    end
    L9_2 = L6_2
    L8_2 = L6_2.take_heal
    L10_2 = L7_2
    L11_2 = "hp"
    L12_2 = L6_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = L6_2
    L8_2 = L6_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.heal_plus
    L10_2.def = L11_2
    L10_2.external = true
    L8_2(L9_2, L10_2)
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.unit
  L6_2 = L5_2.skills
  L6_2 = L6_2.TitanOwlbear_pasv1
  L7_2 = L5_2.hp
  L8_2 = L5_2.attribs
  L8_2 = L8_2.HP
  L7_2 = L7_2 / L8_2
  L7_2 = 1 - L7_2
  L8_2 = L6_2.def
  L8_2 = L8_2.base_value
  L8_2 = L7_2 * L8_2
  L8_2 = 1 + L8_2
  L9_2 = L4_2 * L8_2
  L10_2 = 1
  return L9_2, L10_2
end

L8_1 = titan
L8_1 = L8_1.skills
L8_1 = L8_1.TitanOwlbear_ult
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = L0_1
  L9_1(L10_1, L11_1)
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = L8_1.def
  L11_1 = L11_1.script_args
  L11_1 = L11_1[1]
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.start
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.start = L9_1
  L9_1 = override_method
  L10_1 = L8_1.take_effect_at
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_at = L9_1
  L9_1 = override_method
  L10_1 = L8_1.select_target
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.select_target = L9_1
  L9_1 = override_method
  L10_1 = L8_1.finish
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.finish = L9_1
end
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanOwlbear_atk
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanOwlbear_atk_support
if L9_1 and L10_1 then
  L10_1.use_counter = 0
  L12_1 = L9_1
  L11_1 = L9_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.heal_plus
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L9_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.take_effect_on = L11_1
end
L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanOwlbear_pasv1
if L11_1 then
  if L9_1 then
    L12_1 = override_method
    L13_1 = L9_1.power
    L14_1 = L7_1
    L12_1 = L12_1(L13_1, L14_1)
    L9_1.power = L12_1
  end
  if L8_1 then
    L12_1 = override_method
    L13_1 = L8_1.power
    L14_1 = L7_1
    L12_1 = L12_1(L13_1, L14_1)
    L8_1.power = L12_1
  end
end
