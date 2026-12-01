local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_vip_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1
L4_1 = {}
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_rewards_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "chest not ready"
    L2_2(L3_2)
  end
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_chest
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.chest = L2_2
  L2_2 = L2_1.generate
  L3_2 = A1_2
  L4_2 = A0_2.chest
  L5_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = L7_2
    L12_2 = {}
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.rewards
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.vip_chest_opened
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
end

L3_1.execute_impl = L4_1
return L3_1
