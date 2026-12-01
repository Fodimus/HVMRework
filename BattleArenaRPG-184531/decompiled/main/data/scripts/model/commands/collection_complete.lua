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
L5_1.collection_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "collection_complete"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.args
  L2_2 = L2_2.collection_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.collection
  L5_2 = L3_2
  L4_2 = L3_2.is_action_active
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "collection action not active"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.is_ready
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "collection is not ready"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.complete
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = {}
  L4_2.type = "collection"
  A0_2.chest = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.generate_chest_drop
  L6_2 = A1_2
  L7_2 = A0_2.rewards
  L4_2(L5_2, L6_2, L7_2)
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
  L4_2 = A1_2.ds
  L4_2 = L4_2.collection
  L4_2 = L4_2.state
  L4_2 = L4_2.league
  A0_2.league = L4_2
  L4_2 = L2_1
  L5_2 = L4_2
  L4_2 = L4_2.get_collection_season
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.season_id = L4_2
end

L4_1.execute_impl = L5_1
return L4_1
