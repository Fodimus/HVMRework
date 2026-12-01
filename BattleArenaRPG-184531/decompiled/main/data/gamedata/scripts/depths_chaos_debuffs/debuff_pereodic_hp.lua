local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = 1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2[1]
  if not L3_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "hp"
    L8_2.source = L7_2
    L9_2 = L7_2.attribs
    L9_2 = L9_2.HP
    L10_2 = A1_2.def
    L10_2 = L10_2.value
    L10_2 = L10_2 / 100
    L9_2 = L9_2 * L10_2
    L8_2.amount = L9_2
    L10_2 = A1_2
    L9_2 = A1_2.do_damage
    L11_2 = L7_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 >= L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.apply
    L3_2(L4_2)
  end
end

L3_1 = battle_debuff
L4_1 = override_method
L5_1 = battle_debuff
L5_1 = L5_1.update
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = battle_debuff
L4_1 = override_method
L5_1 = battle_debuff
L5_1 = L5_1.apply
L6_1 = L1_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.apply = L4_1
