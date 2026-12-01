local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L5_1 = require
L6_1 = "model.drop"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L2_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_slot_def
  L1_2 = L1_2(L2_2)
  return L1_2
end

L6_1.get_def = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L4_2 = A0_2
  L3_2 = A0_2.get_amount_per_purchase
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_price
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_currency
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.get_command_exec_time
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.need_pass
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = A0_2.root
    L9_2 = L9_2.depths_chaos
    L10_2 = L9_2
    L9_2 = L9_2.has_pass
    L11_2 = L7_2
    L12_2 = L8_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    if not L9_2 then
      L11_2 = A1_2.throw
      L12_2 = "item cant be buyed"
      L11_2(L12_2)
    end
  end
  L9_2 = A0_2.root
  L9_2 = L9_2.user
  L10_2 = "spend_"
  L11_2 = L6_2
  L10_2 = L10_2 .. L11_2
  L10_2 = L9_2[L10_2]
  L11_2 = L9_2
  L12_2 = L4_2
  L13_2 = A1_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = {}
  A1_2.rewards = L10_2
  L10_2 = {}
  A1_2.chests = L10_2
  L10_2 = A2_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.pvp_arena
  L11_2 = L10_2
  L10_2 = L10_2.get_current_league
  L12_2 = A2_2.exec_time
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = 1
  L12_2 = L1_1.pvp_arena_leagues
  L12_2 = L12_2.by_id
  L12_2 = L12_2[L10_2]
  if L12_2 then
    L13_2 = L12_2.chest_level
    L11_2 = L13_2 or L11_2
    if not L13_2 then
    end
  end
  L13_2 = {}
  L14_2 = A2_2.rand
  L13_2.rand = L14_2
  L14_2 = A2_2.exec_time
  L13_2.at = L14_2
  L14_2 = {}
  L15_2 = L3_1.extra_reward_type
  L15_2 = L15_2.common_soul_stone_rnd
  L14_2.type = L15_2
  L14_2.reward_amount = L3_2
  L15_2 = L5_1
  L16_2 = L13_2
  L15_2 = L15_2(L16_2)
  L17_2 = L15_2
  L16_2 = L15_2.generate_common_soul_stone_rnd
  L18_2 = A1_2.rewards
  L19_2 = L14_2
  L16_2(L17_2, L18_2, L19_2)
  L16_2 = {}
  L16_2.type = "common_soul_chest"
  L16_2.level = L11_2
  L17_2 = A1_2.rewards
  L16_2.rewards = L17_2
  L17_2 = table
  L17_2 = L17_2.insert
  L18_2 = A1_2.chests
  L19_2 = L16_2
  L17_2(L18_2, L19_2)
  L17_2 = ipairs
  L18_2 = A1_2.rewards
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L23_2 = A1_2
    L22_2 = A1_2.add_item
    L24_2 = A2_2
    L25_2 = L21_2
    L26_2 = {}
    L22_2(L23_2, L24_2, L25_2, L26_2)
  end
  L17_2 = A0_2.buy_count
  L17_2 = L17_2 + 1
  A0_2.buy_count = L17_2
  A1_2.currency = L5_2
  A1_2.spent_currency = L4_2
end

L6_1.buy = L7_1
return L6_1
