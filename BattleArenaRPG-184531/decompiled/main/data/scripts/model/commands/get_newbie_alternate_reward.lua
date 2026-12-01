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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.sub_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "get_newbie_alternate_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.newbie_offer_alternate
  L2_2 = L2_2.soul_stone
  L3_2 = A1_2.ds
  L3_2 = L3_2.newbie_alternate_subscriptions
  L4_2 = A0_2.args
  L4_2 = L4_2.sub_id
  L3_2 = L3_2[L4_2]
  L4_2 = L2_1.newbie_alternate_subscription
  L4_2 = L4_2.by_id
  L5_2 = A0_2.args
  L5_2 = L5_2.sub_id
  L4_2 = L4_2[L5_2]
  if L2_2 == 0 then
    L5_2 = A0_2.throw
    L6_2 = "soul stone absent"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.donate
  L6_2 = L4_2.donate_id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.get_last_purchased_at
  L5_2 = L5_2(L6_2)
  if L5_2 <= 0 then
    L5_2 = A0_2.throw
    L6_2 = "did not purchase"
    L5_2(L6_2)
  end
  L6_2 = L3_2
  L5_2 = L3_2.daily_reward_available
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "all rewards taken or this day reward taken"
    L5_2(L6_2)
  end
  L5_2 = L3_2.reward_taken
  L5_2 = L5_2 + 1
  L6_2 = L4_2.rewards
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L3_2
    L12_2 = L3_2.is_first_reward
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L12_2 = L11_2.first_amount
      if L12_2 then
        goto lbl_57
      end
      L12_2 = L11_2.amount
      if L12_2 then
        goto lbl_57
      end
    end
    L12_2 = L11_2.amount
    ::lbl_57::
    L13_2 = L11_2.type
    L14_2 = L3_1.drop_type
    L14_2 = L14_2.gems
    if L13_2 == L14_2 then
      A0_2.gems_count = L12_2
      L14_2 = A0_2
      L13_2 = A0_2.add_item
      L15_2 = A1_2
      L16_2 = {}
      L17_2 = L3_1.reward_type
      L17_2 = L17_2.gems
      L16_2.type = L17_2
      L16_2.amount = L12_2
      L13_2(L14_2, L15_2, L16_2)
    else
      L13_2 = L11_2.type
      L14_2 = L3_1.drop_type
      L14_2 = L14_2.soul_stone
      if L13_2 == L14_2 then
        L14_2 = A0_2
        L13_2 = A0_2.add_item
        L15_2 = A1_2
        L16_2 = {}
        L17_2 = L3_1.reward_type
        L17_2 = L17_2.item
        L16_2.type = L17_2
        L16_2.id = L2_2
        L16_2.amount = L12_2
        L13_2(L14_2, L15_2, L16_2)
      end
    end
  end
  L3_2.reward_taken = L5_2
  L7_2 = A1_2.exec_time
  L3_2.last_reward_taken_at = L7_2
  L7_2 = A1_2.ds
  L7_2 = L7_2.newbie_alternate_subscriptions
  L8_2 = L7_2
  L7_2 = L7_2.daily_rewards_period
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = A1_2.ds
    L7_2 = L7_2.newbie_alternate_subscriptions
    L8_2 = L7_2
    L7_2 = L7_2.has_avaliable_subscriptions
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = A1_2.ds
      L7_2 = L7_2.actions
      L7_2 = L7_2.newbie_offer_alternate
      L8_2 = A1_2.exec_time
      L7_2.started_at = L8_2
    end
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.newbie_alternate_subscriptions
  L8_2 = L7_2
  L7_2 = L7_2.remove_subscription_mail
  L7_2(L8_2)
end

L4_1.execute_impl = L5_1
return L4_1
