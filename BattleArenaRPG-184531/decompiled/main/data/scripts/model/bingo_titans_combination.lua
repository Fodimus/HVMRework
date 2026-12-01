local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2
  A0_2.collected = 0
  A0_2.completed = 0
end

L2_1.activate = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L1_1.bingo_grid_combinations
  L2_2 = L2_2.by_id_sorted
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = {}
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L5_2 = L4_2
  L4_2 = L4_2.get_reward_coeficent
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.rewards
  if L5_2 then
    L5_2 = ipairs
    L6_2 = L2_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.type
      L11_2 = L0_1.extra_reward_type
      L11_2 = L11_2.item
      if L10_2 == L11_2 then
        L10_2 = L9_2.id
        if L10_2 then
          L10_2 = L9_2.id
          if L10_2 ~= 0 then
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = L3_2
            L12_2 = {}
            L13_2 = L0_1.reward_type
            L13_2 = L13_2.item
            L12_2.type = L13_2
            L13_2 = L9_2.id
            L12_2.id = L13_2
            L13_2 = L9_2.amount
            L13_2 = L13_2 * L4_2
            L12_2.amount = L13_2
            L10_2(L11_2, L12_2)
          end
        end
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = {}
        L13_2 = L9_2.type
        L12_2.type = L13_2
        L13_2 = L9_2.amount
        L13_2 = L13_2 * L4_2
        L12_2.amount = L13_2
        L10_2(L11_2, L12_2)
      end
    end
    return L3_2
  end
end

L2_1.get_rewards = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A1_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  A0_2.collected = 1
end

L2_1.collect = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.bingo_grid_combinations
  L1_2 = L1_2.by_id_sorted
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.grid_id_array
  L2_2 = #L2_2
  return L2_2
end

L2_1.get_length = L3_1
return L2_1
