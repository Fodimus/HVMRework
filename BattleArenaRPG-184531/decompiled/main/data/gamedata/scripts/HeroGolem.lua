local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.count
  if not L6_2 then
    L6_2 = 0
  end
  L6_2 = L6_2 + 1
  A1_2.count = L6_2
  L6_2 = hero
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGolem_atk5
  L7_2 = A1_2.count
  L8_2 = A1_2.max_count
  L8_2 = L8_2 + 1
  if L7_2 < L8_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[3]
    L8_2 = A1_2.unit
    L9_2 = A1_2.count
    L9_2 = L7_2 * L9_2
    L8_2.custom_scale = L9_2
  end
  L7_2 = A1_2.count
  if 1 < L7_2 then
    L7_2 = A1_2.count
    L8_2 = A1_2.max_count
    L8_2 = L8_2 + 1
    if L7_2 <= L8_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L8_2 = A1_2.count
      L8_2 = L8_2 - 1
      L7_2 = L7_2 * L8_2
      A1_2.damage_coeff = L7_2
    end
  end
  L7_2 = A1_2.damage_coeff
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 == 1 then
    L4_2 = A1_2.custom_scale
    L3_2 = L3_2 + L4_2
  end
  L4_2 = A1_2.direction
  L4_2 = L4_2 * L3_2
  L5_2 = L3_2
  return L4_2, L5_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 then
      L8_2 = L7_2.def
      L8_2 = L8_2.id
      if L8_2 == 357 then
        return
      end
    end
  end
  L3_2 = hero
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroGolem_atk4
  L5_2 = L3_2
  L4_2 = L3_2.take_effect_on
  L6_2 = A1_2
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
end

L3_1 = hero
L3_1.custom_scale = 0
L3_1 = hero
L3_1 = L3_1.skills
L3_1 = L3_1.HeroGolem_atk4
if L3_1 then
  L4_1 = hero
  L5_1 = override_method
  L6_1 = hero
  L6_1 = L6_1.update
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.update = L5_1
end
L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroGolem_atk5
if L4_1 then
  L5_1 = hero
  L5_1 = L5_1.skills
  L5_1 = L5_1.HeroGolem_ult
  L6_1 = override_method
  L7_1 = L5_1.power
  L8_1 = L0_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.power = L6_1
  L6_1 = L4_1.def
  L6_1 = L6_1.script_args
  L6_1 = L6_1[2]
  if not L6_1 then
    L6_1 = 1
  end
  L5_1.max_count = L6_1
  L5_1.damage_coeff = 0
  L6_1 = hero
  L7_1 = override_method
  L8_1 = hero
  L8_1 = L8_1.get_runtime_scale
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.get_runtime_scale = L7_1
end
