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
L4_1 = "model.actions.timetable_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)
L5_1.name = "action_offers"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A0_2.config
  L3_2 = L3_2.action_to_buy
  if L3_2 == 0 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[action_offers] action not setted"
    L4_2(L5_2)
    return
  end
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = A1_2.exec_time
  L7_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[action_offers] \""
    L8_2 = L3_2
    L9_2 = "\" action not started"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2(L7_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_action_level
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_legend_rewards
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2[L6_2]
  if not L8_2 then
    L9_2 = log
    L9_2 = L9_2.error
    L10_2 = "[action_offers] \""
    L11_2 = L3_2
    L12_2 = "\" no legend_offer"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2(L10_2)
    return
  end
  L9_2 = A2_2.args
  L9_2 = L9_2.product_id
  L10_2 = L8_2.donate_id
  if L9_2 ~= L10_2 then
    L9_2 = log
    L9_2 = L9_2.error
    L10_2 = "[action_offers] \""
    L11_2 = L3_2
    L12_2 = "\" invalid donate_id"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2(L10_2)
    return
  end
  L9_2 = A0_2[L3_2]
  L10_2 = L5_2.id
  L9_2.season_id = L10_2
  L9_2 = A0_2[L3_2]
  L9_2.donate_level = L6_2
  L9_2 = A2_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  A2_2.rewards = L9_2
  L9_2 = L4_1
  L10_2 = {}
  L11_2 = A1_2.rand
  L10_2.rand = L11_2
  L11_2 = A1_2.exec_time
  L10_2.at = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = A1_2.ds
  L9_2._ds = L10_2
  L10_2 = {}
  L11_2 = {}
  L12_2 = ipairs
  L13_2 = L8_2.rewards
  if not L13_2 then
    L13_2 = {}
  end
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.type
    L18_2 = L2_1.reward_type
    L18_2 = L18_2.gems
    if L17_2 == L18_2 then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A2_2.rewards
      L19_2 = {}
      L20_2 = L2_1.extra_reward_type
      L20_2 = L20_2.gems
      L19_2.type = L20_2
      L20_2 = A1_2.ds
      L20_2 = L20_2.user
      L21_2 = L20_2
      L20_2 = L20_2.get_vip_bonus_gems
      L22_2 = L16_2.amount
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.amount = L20_2
      L17_2(L18_2, L19_2)
    else
      L17_2 = L16_2.type
      L18_2 = L2_1.extra_reward_type
      L18_2 = L18_2.collection_item
      if L17_2 == L18_2 then
        L18_2 = L9_2
        L17_2 = L9_2.generate
        L19_2 = L10_2
        L20_2 = {}
        L21_2 = L2_1.drop_type
        L21_2 = L21_2.collection_item
        L20_2.drop_type = L21_2
        L21_2 = L16_2.amount
        L20_2.count = L21_2
        L17_2(L18_2, L19_2, L20_2)
      else
        L17_2 = L16_2.type
        L18_2 = L2_1.reward_type
        L18_2 = L18_2.cyber_item
        if L17_2 == L18_2 then
          L18_2 = L9_2
          L17_2 = L9_2.generate
          L19_2 = L11_2
          L20_2 = {}
          L21_2 = L2_1.drop_type
          L21_2 = L21_2.cyber_item
          L20_2.drop_type = L21_2
          L21_2 = L16_2.amount
          L20_2.count = L21_2
          L17_2(L18_2, L19_2, L20_2)
        else
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = A2_2.rewards
          L19_2 = L16_2
          L17_2(L18_2, L19_2)
        end
      end
    end
  end
  L12_2 = #L10_2
  if 0 < L12_2 then
    L12_2 = ipairs
    L13_2 = L10_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A2_2.rewards
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
    A2_2.cards = L10_2
  end
  L12_2 = #L11_2
  if 0 < L12_2 then
    L12_2 = ipairs
    L13_2 = L11_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A2_2.rewards
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
    A2_2.chips = L11_2
  end
end

L5_1.do_purchase = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.legend_offer_rewards
  if L2_2 then
    L3_2 = L2_2[1]
    if L3_2 then
      L3_2 = {}
      L4_2 = ipairs
      L5_2 = L2_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L1_1.legend_hero_offer_rewards
        L9_2 = L9_2.by_id
        L9_2 = L9_2[L8_2]
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
      return L3_2
    end
  end
  L3_2 = {}
  return L3_2
end

L5_1.get_legend_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.config
  L2_2.action_to_buy = A1_2
end

L5_1.set_action = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.legend_offer_rewards
  L4_2 = A0_2[A2_2]
  L4_2 = L4_2.donate_level
  L5_2 = A1_2.id
  L6_2 = A0_2[A2_2]
  L6_2 = L6_2.season_id
  if L5_2 ~= L6_2 then
    L5_2 = 1
    return L5_2
  end
  if L3_2 then
    L5_2 = L3_2[1]
    if L5_2 then
      L4_2 = #L3_2
    end
  end
  L5_2 = A0_2[A2_2]
  L5_2 = L5_2.donate_level
  L6_2 = L5_2 + 1
  if L4_2 < L6_2 then
    L5_2 = L4_2
  else
    L5_2 = L5_2 + 1
  end
  return L5_2
end

L5_1.get_action_level = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L2_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L1_1.items
      L8_2 = L8_2.by_id
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      if L8_2 then
        L9_2 = L8_2.category
        L10_2 = L2_1.item_category_types
        L10_2 = L10_2.soul_stone
        if L9_2 == L10_2 then
          L9_2 = L1_1
          L10_2 = L9_2
          L9_2 = L9_2.get_hero_with_stone
          L11_2 = L7_2.id
          L9_2 = L9_2(L10_2, L11_2)
          L2_2 = L9_2.id
          break
        end
      end
    end
  end
  return L2_2
end

L5_1.get_hero_id = L6_1
return L5_1
