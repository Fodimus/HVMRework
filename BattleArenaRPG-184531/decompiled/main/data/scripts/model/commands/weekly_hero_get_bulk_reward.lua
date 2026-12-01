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
L4_1 = require
L5_1 = "model.actions.bulks_action"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "weekly_hero_get_bulk_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.weekly_hero
  L4_2 = L2_2
  L3_2 = L2_2.is_enabled
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "action not active"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.is_bulk_reward_available
  L5_2 = A1_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = A0_2.throw
    L6_2 = L4_2
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_next_reward_index
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_bulk_reward
  L8_2 = L2_2.hero_id
  L10_2 = L2_2
  L9_2 = L2_2.get_sale_def
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2.bulks
  L9_2 = L9_2[L5_2]
  L11_2 = L2_2
  L10_2 = L2_2.get_info
  L12_2 = A0_2.exec_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2, L12_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2 = {}
  A0_2.rewards = L7_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.rewards
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L2_2.last_bulk_reward_taken = L5_2
end

L5_1.execute_impl = L6_1
return L5_1
