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
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "cyber_complete"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.is_action_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "cyber action not active"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.is_ready
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "cyber is not ready"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.complete
  L3_2(L4_2)
  L3_2 = {}
  A0_2.rewards = L3_2
  L3_2 = {}
  L3_2.type = "cyber_cube"
  A0_2.chest = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.generate_chest_drop
  L5_2 = A1_2
  L6_2 = A0_2.rewards
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = ipairs
  L4_2 = A0_2.rewards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = L7_2
    L12_2 = {}
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  L3_2 = L2_2.state
  L3_2 = L3_2.league
  A0_2.league = L3_2
  L3_2 = L2_2.state
  L3_2 = L3_2.season
  A0_2.season_id = L3_2
end

L2_1.execute_impl = L3_1
return L2_1
