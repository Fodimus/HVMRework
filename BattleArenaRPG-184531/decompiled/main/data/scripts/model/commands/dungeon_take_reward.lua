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
L4_1 = "model.drop"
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
  L4_2 = "dungeon_take_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.get_rewards
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "unknown rewards"
    L4_2(L5_2)
  end
  L4_2 = L2_2.info
  L4_2 = L4_2.take_rewards
  L5_2 = L4_2 + 1
  L5_2 = L3_2[L5_2]
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "not found reward"
    L6_2(L7_2)
  end
  L6_2 = L2_1.dungeon_rewards
  L6_2 = L6_2.by_id
  L7_2 = L5_2.id
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "not found reward_def"
    L7_2(L8_2)
  end
  L8_2 = L2_2
  L7_2 = L2_2.get_chest_price
  L7_2 = L7_2(L8_2)
  if L7_2 and 0 < L7_2 then
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L8_2 = L8_2.gems
    if L7_2 > L8_2 then
      L9_2 = A0_2.throw
      L10_2 = "need more gems"
      L9_2(L10_2)
    end
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.spend_gems
    L11_2 = L7_2
    L12_2 = A0_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L8_2 = {}
  A0_2.rewards = L8_2
  L8_2 = L6_2.drop
  L8_2 = L8_2[1]
  L8_2 = L8_2.drop_type
  L9_2 = L3_1.drop_type_to_reward_type
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = nil
  L11_2 = L5_2.item_id
  if L11_2 then
    L11_2 = L5_2.item_id
    if L11_2 ~= 0 then
      L10_2 = L5_2.item_id
    end
  end
  L11_2 = {}
  L12_2 = {}
  L12_2.id = L10_2
  L12_2.type = L9_2
  L13_2 = L5_2.amount
  L12_2.amount = L13_2
  L11_2[1] = L12_2
  A0_2.rewards = L11_2
  L11_2 = ipairs
  L12_2 = A0_2.rewards
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = A0_2
    L16_2 = A0_2.add_item
    L18_2 = A1_2
    L19_2 = L15_2
    L16_2(L17_2, L18_2, L19_2)
  end
  L12_2 = L2_2
  L11_2 = L2_2.take_reward
  L11_2(L12_2)
end

L4_1.execute_impl = L5_1
return L4_1
