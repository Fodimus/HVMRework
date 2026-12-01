local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.depths_chaos.shop_slot_item"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.action_take_reward_base"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_slot_def
  L1_2 = L1_2(L2_2)
  return L1_2
end

L5_1.get_def = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_amount_per_purchase
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_price
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_currency
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.get_command_exec_time
  L8_2 = L8_2(L9_2)
  L10_2 = A0_2
  L9_2 = A0_2.need_pass
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L10_2 = A0_2.root
    L10_2 = L10_2.depths_chaos
    L11_2 = L10_2
    L10_2 = L10_2.has_pass
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
    if not L10_2 then
      L12_2 = A1_2.throw
      L13_2 = "item cant be buyed"
      L12_2(L13_2)
    end
  end
  L10_2 = A0_2.root
  L10_2 = L10_2.user
  L11_2 = "spend_"
  L12_2 = L7_2
  L11_2 = L11_2 .. L12_2
  L11_2 = L10_2[L11_2]
  L12_2 = L10_2
  L13_2 = L5_2
  L14_2 = A1_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = L3_2.drop_type
  L12_2 = L3_1.drop_type
  L12_2 = L12_2.titans_rune_rnd
  L11_2 = L11_2 == L12_2
  L12_2 = {}
  if L11_2 then
    L13_2 = L3_1.extra_reward_type
    L13_2 = L13_2.titans_rune_rnd
    if L13_2 then
      goto lbl_53
    end
  end
  L13_2 = L3_1.extra_reward_type
  L13_2 = L13_2.rune_rnd
  ::lbl_53::
  L12_2.type = L13_2
  L12_2.amount = L4_2
  L13_2 = L3_2.quality
  L12_2.tag = L13_2
  L13_2 = {}
  A1_2.rewards = L13_2
  L13_2 = L4_1.take_one_reward
  L14_2 = {}
  L15_2 = A2_2
  L16_2 = A1_2
  L17_2 = L12_2
  L18_2 = {}
  L19_2 = "depths_chaos_sale"
  L18_2[1] = L19_2
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  L13_2 = ipairs
  L14_2 = A1_2.rewards
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L19_2 = A1_2
    L18_2 = A1_2.add_item
    L20_2 = A2_2
    L21_2 = L17_2
    L22_2 = {}
    L18_2(L19_2, L20_2, L21_2, L22_2)
  end
  L13_2 = A0_2.buy_count
  L13_2 = L13_2 + 1
  A0_2.buy_count = L13_2
  A1_2.currency = L6_2
  A1_2.spent_currency = L5_2
end

L5_1.buy = L6_1
return L5_1
