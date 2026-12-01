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
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "string"
L4_1.action_name = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "action_get_bulk_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.args
  L4_2 = L4_2.action_name
  L5_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "action not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L4_2 = A0_2.args
  L4_2 = L4_2.action_name
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_bulk_reward_available
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L6_2 = A0_2.throw
    L7_2 = L5_2
    L6_2(L7_2)
  end
  L7_2 = L3_2
  L6_2 = L3_2.get_next_reward_index
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1
  L8_2 = L7_2
  L7_2 = L7_2.get_hero_with_stone
  L9_2 = L2_2.sale_def
  L9_2 = L9_2.item_id
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.get_bulk_reward
  L10_2 = L7_2.id
  L11_2 = L2_2.sale_def
  L11_2 = L11_2.bulks
  L11_2 = L11_2[L6_2]
  L12_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = {}
  A0_2.rewards = L9_2
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A0_2
    L14_2 = A0_2.add_item
    L16_2 = A1_2
    L17_2 = L13_2
    L18_2 = {}
    L14_2(L15_2, L16_2, L17_2, L18_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A0_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L10_2 = L3_2
  L9_2 = L3_2.bulk_reward_taken
  L11_2 = L6_2
  L9_2(L10_2, L11_2)
end

L3_1.execute_impl = L4_1
return L3_1
