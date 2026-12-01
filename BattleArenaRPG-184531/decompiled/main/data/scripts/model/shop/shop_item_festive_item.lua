local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = require
L5_1 = "model.shop.shop_item"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_id
  L1_2 = L1_2(L2_2)
  if 0 < L1_2 then
    L2_2 = L2_1.festive_event_settings
    L2_2 = L2_2.festive_elements
    if L1_2 <= L2_2 then
      L2_2 = {}
      L2_2.id = L1_2
      return L2_2
  end
  else
    L2_2 = error
    L3_2 = "unknown item in festive shop "
    L5_2 = A0_2
    L4_2 = A0_2.get_id
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
    L2_2(L3_2)
  end
end

L3_1.get_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = {}
  L6_2 = L0_1.reward_type
  L6_2 = L6_2.festive_item
  L5_2.type = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_id
  L6_2 = L6_2(L7_2)
  L5_2.id = L6_2
  L5_2.amount = A1_2
  L3_2(L4_2, L5_2)
  return L2_2
end

L3_1._get_rewards = L4_1
return L3_1
