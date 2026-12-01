local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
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
L5_1 = {}
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "quantum_converter_take"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.quantum_converter
  L4_2 = L2_2
  L3_2 = L2_2.get_actual_reward
  L3_2, L4_2 = L3_2(L4_2)
  if not L3_2 then
    L5_2 = A0_2.throw
    L6_2 = "[quantum_converter_take] not found reward"
    L5_2(L6_2)
  end
  L5_2 = L2_1.units
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L5_2 = L5_2.soul_stone_id
  L6_2 = {}
  L7_2 = {}
  L7_2.id = L5_2
  L8_2 = L3_1.reward_type
  L8_2 = L8_2.item
  L7_2.type = L8_2
  L7_2.amount = L4_2
  L6_2[1] = L7_2
  A0_2.rewards = L6_2
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.reset
  L6_2(L7_2)
end

L4_1.execute_impl = L5_1
return L4_1
