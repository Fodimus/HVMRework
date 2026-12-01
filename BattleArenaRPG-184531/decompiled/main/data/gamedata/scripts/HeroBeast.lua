local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.skills
  L1_2 = L1_2.HeroBeast_atk5
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.take_effect_on
    L4_2 = A0_2
    L5_2 = A0_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.set_position_near_target
      L7_2 = A1_2.target
      L8_2 = -70
      L9_2 = 1
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L5_2 = L0_1
      L6_2 = L4_2
      L5_2(L6_2)
    end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroBeast_atk2
  L5_2 = L4_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L8_2 = A2_2
    L7_2 = A2_2.take_damage
    L9_2 = {}
    L9_2.amount = L5_2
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroBeast_atk2
  L4_2 = L3_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = 40
  L6_2 = L4_2 * L5_2
  L6_2 = L2_2 + L6_2
  return L6_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.set_position_near_target
      L7_2 = A1_2.target
      L8_2 = 70
      L9_2 = 1
      L10_2 = 140
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      L5_2 = L0_1
      L6_2 = L4_2
      L5_2(L6_2)
    end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A2_2 - L5_2
  if 0 < L6_2 then
    L8_2 = L4_2
    L7_2 = L4_2.take_heal
    L9_2 = L6_2
    L10_2 = "hp"
    L11_2 = L4_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L4_2
    L7_2 = L4_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.heal_plus
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
  end
  return L5_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  return L3_2
end

L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroBeast_ult
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.take_effect_at
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_at = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroBeast_atk2
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_at
  L11_1 = L1_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_at = L9_1
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
  L9_1 = override_method
  L10_1 = L8_1.gs_by_damage_type
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.gs_by_damage_type = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroBeast_atk5
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.heal_plus
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.create_buff
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_buff = L10_1
end
