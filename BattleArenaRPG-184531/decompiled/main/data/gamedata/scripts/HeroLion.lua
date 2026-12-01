local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 633

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroLion_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroLion_pasv2
  if L5_2 then
    L6_2 = L4_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.foreach_alive_unit
    L9_2 = L5_2
    L8_2 = L5_2.affected_camp
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      L11_2 = L5_2
      L10_2 = L5_2.take_effect_on
      L12_2 = L9_2
      L13_2 = L4_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.take_effect_on
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
  else
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.heal_plus
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroLion_pasv2
    if L6_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L5_2 = L5_2 + L7_2
    end
    L8_2 = A2_2
    L7_2 = A2_2.take_heal
    L9_2 = L5_2
    L10_2 = "hp"
    L11_2 = L3_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_effect
    L9_2 = {}
    L9_2.def = L4_2
    L7_2(L8_2, L9_2)
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.take_effect_on
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
  else
    L5_2 = L3_2
    L4_2 = L3_2.remove_negative_buffs
    L4_2(L5_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.take_effect_on
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
  else
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L0_1
    L4_2 = L4_2[L5_2]
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A2_2
    L8_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroLion_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_at
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_at = L9_1
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroLion_atk2
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_at
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_at = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroLion_atk3
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = L0_1
  L11_1(L12_1, L13_1)
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroLion_pasv2
if L11_1 then
  L12_1 = override_method
  L13_1 = L8_1.power
  L14_1 = L1_1
  L12_1 = L12_1(L13_1, L14_1)
  L8_1.power = L12_1
end
