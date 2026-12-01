local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_newbie_pack_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1
L3_1 = {}
L4_1 = {}
L4_1.type = "number"
L3_1.offer_id = L4_1
L4_1 = {}
L4_1.type = "number"
L4_1.optional = true
L3_1.day = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.newbie_packs
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "newbie pack not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.newbie_packs_offers
  L4_2 = A0_2.args
  L4_2 = L4_2.offer_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_solded
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "newbie pack not purchased"
    L4_2(L5_2)
  end
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = {}
  A0_2.days_taken = L4_2
  L4_2 = A0_2.args
  L4_2 = L4_2.day
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.take_pack_day_reward
    L6_2 = A1_2
    L7_2 = A0_2.args
    L7_2 = L7_2.day
    L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = L3_2
    L4_2 = L3_2.have_rewards
    L6_2 = A1_2.exec_time
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = ipairs
    L7_2 = L5_2 or L7_2
    if not L5_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = A0_2
      L11_2 = A0_2.take_pack_day_reward
      L13_2 = A1_2
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  L4_2 = ipairs
  L5_2 = A0_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = {}
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
end

L2_1.execute_impl = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.newbie_packs_offers
  L4_2 = A0_2.args
  L4_2 = L4_2.offer_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_taken
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "newbie pack is taken"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.day_available
  L6_2 = A2_2
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "newbie pack is not available for today"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.on_take_reward
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_days_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 or L5_2
  if not L4_2 then
    L5_2 = {}
  end
  L5_2 = L5_2[A2_2]
  L6_2 = ipairs
  L7_2 = L5_2 or L7_2
  if not L5_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L3_2
    L11_2 = L3_2.do_take_reward
    L13_2 = A1_2
    L14_2 = A0_2
    L15_2 = L10_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A0_2.days_taken
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

L2_1.take_pack_day_reward = L3_1
return L2_1
