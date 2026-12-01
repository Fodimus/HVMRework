local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "accept_pair_chest_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.chest_id = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.chosen_quantums = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.pair_chests
  L3_2 = A0_2.args
  L3_2 = L3_2.chest_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.state
  L4_2 = L3_1.pair_chest_state
  L4_2 = L4_2.available
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.throw
    L4_2 = "chest not available"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_pairs
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L0_1.tostringf
  L6_2 = L3_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = #L3_2
  L5_2 = A0_2.args
  L5_2 = L5_2.chosen_quantums
  L5_2 = #L5_2
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong chosen count"
    L4_2(L5_2)
  end
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.args
    L8_2 = L8_2.chosen_quantums
    L8_2 = L8_2[L7_2]
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2[1]
    if L8_2 ~= L9_2 then
      L8_2 = A0_2.args
      L8_2 = L8_2.chosen_quantums
      L8_2 = L8_2[L7_2]
      L9_2 = L3_2[L7_2]
      L9_2 = L9_2[2]
      if L8_2 ~= L9_2 then
        L8_2 = A0_2.throw
        L9_2 = "quantum not in pair"
        L8_2(L9_2)
      end
    end
  end
  L4_2 = ipairs
  L5_2 = A0_2.args
  L5_2 = L5_2.chosen_quantums
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.rewards
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.item
    L11_2.type = L12_2
    L11_2.id = L8_2
    L13_2 = L2_2
    L12_2 = L2_2.get_pair_quantums
    L12_2 = L12_2(L13_2)
    L11_2.amount = L12_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = next
  L5_2 = A0_2.rewards
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = ipairs
    L5_2 = A0_2.rewards
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.add_item
      L11_2 = A1_2
      L12_2 = L8_2
      L13_2 = {}
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  else
    A0_2.rewards = nil
  end
  L5_2 = L2_2
  L4_2 = L2_2.on_chest_opened
  L4_2(L5_2)
end

L4_1.execute_impl = L5_1
return L4_1
