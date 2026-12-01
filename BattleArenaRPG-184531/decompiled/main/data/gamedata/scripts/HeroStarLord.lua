local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.buff_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.id
    if L6_2 == 279 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = L0_1
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = A2_2.field
  if L6_2 == "hp" and L5_2 then
    L7_2 = A2_2.source
    L8_2 = A1_2.skills
    L8_2 = L8_2.HeroStarLord_atk3
    L9_2 = L8_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L9_2 = L3_2 * L9_2
    L9_2 = L9_2 / 100
    if L3_2 <= L9_2 then
      L9_2 = L3_2
    end
    L10_2 = L8_2.reflected_damage
    L10_2[L7_2] = L9_2
  end
  L7_2 = L3_2
  L8_2 = L4_2
  return L7_2, L8_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroStarLord_atk3
  L4_2 = L0_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = pairs
    L5_2 = L3_2.reflected_damage
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L7_2
      L9_2 = L7_2.is_alive
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = L7_2
        L9_2 = L7_2.take_damage
        L11_2 = {}
        L11_2.amount = L8_2
        L12_2 = Constants
        L12_2 = L12_2.damage_type
        L12_2 = L12_2.holy
        L11_2.damage_type = L12_2
        L11_2.field = "hp"
        L11_2.source = A1_2
        L9_2(L10_2, L11_2)
      end
    end
    L4_2 = {}
    L3_2.reflected_damage = L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroStarLord_atk3
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L3_2 = L3_2 * 100
  L4_2 = 40
  L5_2 = L2_2.level
  L5_2 = L5_2 - 1
  L5_2 = 30 * L5_2
  L5_2 = L3_2 + L5_2
  L6_2 = L2_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 / 100
  L5_2 = L5_2 * L4_2
  return L5_2
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroStarLord_atk3
if L4_1 then
  L5_1 = {}
  L4_1.reflected_damage = L5_1
  L5_1 = hero
  L6_1 = override_method
  L7_1 = hero
  L7_1 = L7_1.take_damage
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_damage = L6_1
  L5_1 = hero
  L6_1 = override_method
  L7_1 = hero
  L7_1 = L7_1.update
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.update = L6_1
  L5_1 = override_method
  L6_1 = L4_1.gs_by_damage_type
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.gs_by_damage_type = L5_1
end
