local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.offer_id = L5_1
L5_1 = {}
L5_1.type = "string"
L4_1.fund_type = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "get_ressourse_fund_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.args
  L2_2 = L2_2.fund_type
  L3_2 = A1_2.exec_time
  L4_2 = A1_2.ds
  L4_2 = L4_2.offer_shop
  L5_2 = A0_2.args
  L5_2 = L5_2.offer_id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_curr_taken
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 < 1 then
    L6_2 = A0_2.throw
    L7_2 = "not available: need purchase"
    L6_2(L7_2)
  end
  L6_2 = L4_2.def
  L6_2 = L6_2.action_name
  L7_2 = "offer_shop_"
  L8_2 = L2_2
  L9_2 = "_fund"
  L7_2 = L7_2 .. L8_2 .. L9_2
  if L6_2 ~= L7_2 then
    L6_2 = A0_2.throw
    L7_2 = "invalid offer_id"
    L6_2(L7_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.offer_shop
  L7_2 = L6_2
  L6_2 = L6_2.get_res_fund_data
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.offer_def
  if L7_2 then
    L7_2 = L6_2.rewards
    L7_2 = L7_2.available_rewards
    if L7_2 then
      goto lbl_45
    end
  end
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "[get_ressourse_fund_reward] dont have rewards now"
  L7_2(L8_2)
  do return end
  ::lbl_45::
  L7_2 = nil
  L8_2 = ipairs
  L9_2 = L6_2.rewards
  L9_2 = L9_2.available_rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_2 or L13_2
    if not L7_2 then
      L13_2 = 0
    end
    L14_2 = L12_2.amount
    L7_2 = L13_2 + L14_2
    L13_2 = A1_2.ds
    L13_2 = L13_2.offer_shop
    L14_2 = L13_2
    L13_2 = L13_2.set_res_fund_reward_got
    L15_2 = L2_2
    L16_2 = L12_2.level
    L17_2 = A1_2.exec_time
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  A0_2.res_reward = L7_2
  L8_2 = A0_2.res_reward
  if not L8_2 then
    L8_2 = A0_2.throw
    L9_2 = "not available: unknown reward_level"
    L8_2(L9_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.offer_shop
  L8_2 = L8_2.get_fund_reward_type
  L9_2 = L2_2
  L8_2 = L8_2(L9_2)
  A0_2.res_rt = L8_2
  L9_2 = L2_1.extra_reward_type
  L9_2 = L9_2._tostring
  L9_2 = L9_2[L8_2]
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  if L2_2 == "energy" then
    L11_2 = "add_"
    L12_2 = L9_2
    L11_2 = L11_2 .. L12_2
    L11_2 = L10_2[L11_2]
    L12_2 = L10_2
    L13_2 = A0_2.res_reward
    L14_2 = A1_2.exec_time
    L15_2 = A0_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
  else
    L11_2 = "add_"
    L12_2 = L9_2
    L11_2 = L11_2 .. L12_2
    L11_2 = L10_2[L11_2]
    L12_2 = L10_2
    L13_2 = A0_2.res_reward
    L14_2 = A0_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
