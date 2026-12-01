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
L3_1 = {}
L4_1 = {}
L4_1.type = "number"
L3_1.offer_id = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "get_energy_fund_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.exec_time
  L3_2 = A1_2.ds
  L3_2 = L3_2.offer_shop
  L4_2 = A0_2.args
  L4_2 = L4_2.offer_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_curr_taken
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 < 1 then
    L5_2 = A0_2.throw
    L6_2 = "not available: need purchase"
    L5_2(L6_2)
  end
  L5_2 = L3_2.def
  L5_2 = L5_2.action_name
  if L5_2 ~= "offer_shop_energy_fund" then
    L5_2 = A0_2.throw
    L6_2 = "invalid offer_id"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.offer_shop
  L6_2 = L5_2
  L5_2 = L5_2.get_res_fund_data
  L7_2 = "energy"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.offer_def
  if L6_2 then
    L6_2 = L5_2.rewards
    L6_2 = L6_2.available_rewards
    if L6_2 then
      goto lbl_39
    end
  end
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = "[get_energy_fund_reward] dont have rewards now"
  L6_2(L7_2)
  do return end
  ::lbl_39::
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = L5_2.rewards
  L8_2 = L8_2.available_rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L6_2 or L12_2
    if not L6_2 then
      L12_2 = 0
    end
    L13_2 = L11_2.amount
    L6_2 = L12_2 + L13_2
    L12_2 = A1_2.ds
    L12_2 = L12_2.offer_shop
    L13_2 = L12_2
    L12_2 = L12_2.set_res_fund_reward_got
    L14_2 = "energy"
    L15_2 = L11_2.level
    L16_2 = A1_2.exec_time
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  A0_2.energy = L6_2
  L7_2 = A0_2.energy
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "not available: unknown reward_level"
    L7_2(L8_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.add_energy
  L9_2 = A0_2.energy
  L10_2 = A1_2.exec_time
  L7_2(L8_2, L9_2, L10_2)
end

L2_1.execute_impl = L3_1
return L2_1
