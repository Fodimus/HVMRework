local L0_1, L1_1, L2_1, L3_1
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
L3_1.id = "number"
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_campaign_bp_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.campaign_battle_pass
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "action not active"
    L3_2(L4_2)
  end
  L3_2 = A0_2.args
  L3_2 = L3_2.id
  L3_2 = L2_2[L3_2]
  L5_2 = L2_2
  L4_2 = L2_2.calc_all_stars
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.can_be_taken
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "can be taken"
    L5_2(L6_2)
  end
  L5_2 = {}
  A0_2.rewards = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.take
  L7_2 = A0_2
  L8_2 = A1_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = ipairs
  L6_2 = A0_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
