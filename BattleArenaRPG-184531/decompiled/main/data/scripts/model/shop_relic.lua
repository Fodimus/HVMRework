local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.shop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)
L5_1.category = "relic"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.currency
  L4_2 = L2_1.currency
  L4_2 = L4_2.relic_coins
  if L3_2 == L4_2 then
    L3_2 = A1_2.price_relic_coins
    if L3_2 then
      L3_2 = A1_2.price_relic_coins
      if L3_2 ~= 0 then
        L3_2 = A1_2.price_relic_coins
        return L3_2
      end
    end
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = A1_2.price_expedition_coins
    L5_2 = L5_2 / 10
    L4_2 = L4_2(L5_2)
    L5_2 = 1
    return L3_2(L4_2, L5_2)
  end
  L3_2 = L3_1.get_item_price
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.get_item_price = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.get_chest_price
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L5_1.get_chest_price = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = L1_1.relics
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.buy_price
  return L2_2
end

L5_1.get_relic_price = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A2_2.custom
  if L3_2 == "relic" then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.get_context
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.root
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L5_2 = L4_2
    L4_2 = L4_2.get_current_league_level
    L6_2 = L3_2.exec_time
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if L5_2 < 1 then
      L5_2 = 1
    end
    L6_2 = L0_1.at_index_or_last
    L7_2 = L1_1.settings
    L7_2 = L7_2.relic_shop_slots
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L1_1.chest_slots
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L8_2 = error
      L9_2 = "not dound slots_def "
      L10_2 = L6_2
      L9_2 = L9_2 .. L10_2
      L8_2(L9_2)
      L8_2 = nil
      return L8_2
    end
    L8_2 = {}
    L9_2 = A0_2.root
    L9_2 = L9_2.user
    L9_2 = L9_2.team
    L9_2 = L9_2.level
    L10_2 = L2_1.drop_level_plus
    L9_2 = L9_2 + L10_2
    L10_2 = L4_1.generate_slot_rewards
    L11_2 = L3_2
    L12_2 = L7_2
    L13_2 = L5_2
    L14_2 = "shop_relic"
    L15_2 = L8_2
    L16_2 = L9_2
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L10_2 = L8_2[1]
    if not L10_2 then
      L10_2 = error
      L11_2 = "failed generate rewards"
      L10_2(L11_2)
      L10_2 = nil
      return L10_2
    end
    L10_2 = L8_2[1]
    L10_2 = L10_2.type
    L11_2 = L2_1.reward_type
    L11_2 = L11_2.relic
    if L10_2 ~= L11_2 then
      L10_2 = error
      L11_2 = "invalid reward"
      L10_2(L11_2)
    end
    L10_2 = {}
    L11_2 = L8_2[1]
    L11_2 = L11_2.id
    L10_2.id = L11_2
    L12_2 = A0_2
    L11_2 = A0_2.get_relic_price
    L13_2 = L10_2.id
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.buy_price = L11_2
    L11_2 = A2_2.currency
    L10_2.currency = L11_2
    L10_2.count = 1
    L11_2 = assert
    L12_2 = A1_2.id
    L11_2 = L11_2(L12_2)
    L10_2.slot_id = L11_2
    L11_2 = L2_1.shop_slot_type
    L11_2 = L11_2.relic
    L10_2.type = L11_2
    L11_2 = L8_2[1]
    L11_2 = L11_2.tag
    L10_2.tag = L11_2
    L11_2 = log
    L11_2 = L11_2.debug
    L12_2 = "generated relic slot: "
    L13_2 = L10_2.slot_id
    L12_2 = L12_2 .. L13_2
    L11_2(L12_2)
    return L10_2
  end
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.generate_custom_slot
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.generate_custom_slot = L6_1
return L5_1
