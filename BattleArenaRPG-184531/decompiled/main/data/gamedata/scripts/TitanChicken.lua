local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.buff_def
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A2_2.attribs
  L7_2 = L7_2.MAGIC_RESISTANCE
  L6_2.MAGIC_RESISTANCE = L7_2
  L7_2 = A2_2.attribs
  L7_2 = L7_2.PHYSICAL_ARMOR
  L7_2 = -L7_2
  L6_2.PHYSICAL_ARMOR = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A1_2.buff_def = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  A1_2.buff_def = L3_2
  return L4_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.pasv_timer
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.pasv_timer
      L3_2 = L3_2 - A2_2
      A1_2.pasv_timer = L3_2
      L3_2 = A1_2.pasv_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.TitanChicken_pasv1
        if L3_2 then
          L4_2 = A1_2.pasv_timer
          L5_2 = L3_2.def
          L5_2 = L5_2.script_args
          L5_2 = L5_2[1]
          L4_2 = L4_2 + L5_2
          A1_2.pasv_timer = L4_2
          L5_2 = L3_2
          L4_2 = L3_2.select_target
          L4_2(L5_2)
          L5_2 = L3_2
          L4_2 = L3_2.do_attack
          L4_2(L5_2)
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanChicken_ult_support
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.TitanChicken_ult_support
    L7_2 = A1_2.shield_needed
    L8_2 = L6_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2 = L7_2 + L8_2
    A1_2.shield_needed = L7_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.shield_needed
  if 0 < L4_2 then
    L4_2 = A1_2.unit
    L5_2 = L4_2.skills
    L5_2 = L5_2.TitanChicken_ult_support
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L8_2 = L5_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L7_2 = L7_2[L8_2]
    L8_2 = {}
    L9_2 = A1_2.shield_needed
    L8_2.shield_value = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = L4_2
    L10_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L4_2
    L8_2 = L4_2.add_buff
    L10_2 = L7_2
    L11_2 = L4_2
    L8_2(L9_2, L10_2, L11_2)
    A1_2.shield_needed = 0
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[3]
  L6_2 = L6_2[L7_2]
  L7_2 = {}
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2.PHYSICAL_ARMOR = L8_2
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L7_2.MAGIC_RESISTANCE = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[3]
  L8_2 = L8_2[L9_2]
  L9_2 = {}
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[1]
  L10_2 = -L10_2
  L9_2.PHYSICAL_ARMOR = L10_2
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[2]
  L10_2 = -L10_2
  L9_2.MAGIC_RESISTANCE = L10_2
  L9_2.effect_name = "HeroSeaWolf_shield"
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.HeroSeaWolf_shield
  L9_2.effect = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = Buff
  L8_2 = L8_2.create
  L9_2 = L7_2
  L10_2 = A2_2
  L11_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = A2_2
  L9_2 = A2_2.add_buff
  L11_2 = L8_2
  L12_2 = L4_2
  L9_2(L10_2, L11_2, L12_2)
end

L8_1 = titan
L8_1 = L8_1.skills
L8_1 = L8_1.TitanChicken_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L1_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanChicken_ult_support
if L8_1 and L9_1 then
  L8_1.shield_needed = 0
  L10_1 = override_method
  L11_1 = L8_1.take_effect_at
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L8_1.take_effect_at = L10_1
  L10_1 = override_method
  L11_1 = L8_1.take_effect_on
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L8_1.take_effect_on = L10_1
  L10_1 = override_method
  L11_1 = L8_1.power
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L8_1.power = L10_1
end
L10_1 = titan
L10_1 = L10_1.support_skills
L10_1 = L10_1.TitanChicken_atk_support
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.HeroSeaWolf_shield
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
end
L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanChicken_pasv1
if L11_1 then
  L12_1 = titan
  L13_1 = L11_1.def
  L13_1 = L13_1.script_args
  L13_1 = L13_1[1]
  L12_1.pasv_timer = L13_1
  L12_1 = titan
  L13_1 = override_method
  L14_1 = titan
  L14_1 = L14_1.update
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.update = L13_1
  L12_1 = override_method
  L13_1 = L11_1.create_buff
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_buff = L12_1
end
