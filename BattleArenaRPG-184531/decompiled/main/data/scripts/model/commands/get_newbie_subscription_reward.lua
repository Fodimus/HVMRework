local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.offer_id = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "get_newbie_subscription_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L2_1.newbie_subscription
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.offer_id
  L2_2 = L2_2[L3_2]
  L3_2 = A1_2.ds
  L3_2 = L3_2.donate
  L4_2 = L2_2.product_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2
  L3_2 = L3_2.get_last_purchased_at
  L3_2 = L3_2(L4_2)
  if L3_2 <= 0 then
    L3_2 = A0_2.throw
    L4_2 = "did not purchase"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.newbie_subscriptions
  L4_2 = A0_2.args
  L4_2 = L4_2.offer_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.reward_taken
  L5_2 = L2_2.day_count
  if L4_2 >= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "all rewards taken"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.daily_reward_available
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "this day reward taken"
    L4_2(L5_2)
  end
  L4_2 = L3_2.reward_taken
  L4_2 = L4_2 + 1
  L5_2 = L2_2.rewards
  L6_2 = {}
  L7_2 = {}
  A0_2.rewards = L7_2
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L3_1.newbie_offer_reward
    L13_2 = L13_2.chest
    if L12_2 == L13_2 then
      L12_2 = A1_2.ds
      L12_2 = L12_2.user
      L12_2 = L12_2.pvp_arena
      L13_2 = L12_2
      L12_2 = L12_2.get_current_league
      L14_2 = A1_2.exec_time
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = 1
      L14_2 = L2_1.pvp_arena_leagues
      L14_2 = L14_2.by_id
      L14_2 = L14_2[L12_2]
      if L14_2 then
        L15_2 = L14_2.chest_level
        L13_2 = L15_2 or L13_2
        if not L15_2 then
        end
      end
      L15_2 = {}
      L16_2 = L11_2.subtype
      L15_2.type = L16_2
      L15_2.level = L13_2
      A0_2.chest = L15_2
      L15_2 = {}
      L16_2 = L11_2.subtype
      L15_2.type = L16_2
      L15_2.level = L13_2
      L15_2.mechanics = "newbie_subscriptions"
      L16_2 = L4_1.generate
      L17_2 = A1_2
      L18_2 = L15_2
      L19_2 = A0_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L6_2 = L16_2
    else
      L12_2 = L11_2.type
      L13_2 = L3_1.newbie_offer_reward
      L13_2 = L13_2.resource
      if L12_2 == L13_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L6_2
        L14_2 = 1
        L15_2 = {}
        L16_2 = L3_1.reward_type
        L17_2 = L11_2.subtype
        L16_2 = L16_2[L17_2]
        L15_2.type = L16_2
        L16_2 = L11_2.count
        L15_2.amount = L16_2
        L12_2(L13_2, L14_2, L15_2)
      else
        L12_2 = L11_2.type
        L13_2 = L3_1.newbie_offer_reward
        L13_2 = L13_2.action_quantum
        if L12_2 == L13_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L6_2
          L14_2 = 1
          L15_2 = {}
          L16_2 = L3_1.reward_type
          L16_2 = L16_2.item
          L15_2.type = L16_2
          L16_2 = L2_1.units
          L16_2 = L16_2.by_id
          L17_2 = A1_2.ds
          L17_2 = L17_2.actions
          L17_2 = L17_2.newbie_offer
          L17_2 = L17_2.unit_id
          L16_2 = L16_2[L17_2]
          L16_2 = L16_2.soul_stone_id
          L15_2.id = L16_2
          L16_2 = L11_2.count
          L15_2.amount = L16_2
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    end
  end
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
  L3_2.reward_taken = L4_2
  L7_2 = A1_2.exec_time
  L3_2.last_reward_taken_at = L7_2
  L7_2 = A1_2.ds
  L7_2 = L7_2.newbie_subscriptions
  L8_2 = L7_2
  L7_2 = L7_2.daily_rewards_period
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = A1_2.ds
    L7_2 = L7_2.newbie_subscriptions
    L8_2 = L7_2
    L7_2 = L7_2.has_avaliable_subscriptions
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = A1_2.ds
      L7_2 = L7_2.actions
      L7_2 = L7_2.newbie_offer
      L8_2 = A1_2.exec_time
      L7_2.started_at = L8_2
    end
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.newbie_subscriptions
  L8_2 = L7_2
  L7_2 = L7_2.remove_newbie_subscriptions_mail
  L7_2(L8_2)
end

L5_1.execute_impl = L6_1
return L5_1
