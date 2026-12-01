local L0_1, L1_1
L0_1 = {}

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L6_2 = L4_2
  L5_2 = L4_2.add_pet_coins
  L7_2 = A1_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_time
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L0_1.add_coins = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L6_2 = L4_2
  L5_2 = L4_2.spend_pet_coins
  L7_2 = A1_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_time
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L0_1.spend_coins = L1_1

function L1_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.info
  L2_2 = L2_2.last_update
  if A1_2 > L2_2 then
    L2_2 = A0_2.info
    L2_2.last_update = A1_2
  end
end

L0_1.update_time = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_unlocked
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L0_1.have_pet = L1_1
return L0_1
