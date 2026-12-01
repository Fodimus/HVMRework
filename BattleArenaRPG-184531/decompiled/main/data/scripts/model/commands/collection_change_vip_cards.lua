local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "collection_change_vip_cards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.collection
  L4_2 = L2_2
  L3_2 = L2_2.is_action_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "collection action not active"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.vip_points_change_avail
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "not enough vip points"
    L3_2(L4_2)
  end
  L3_2 = L2_1.collection_settings
  L3_2 = L3_2.vip_points_to_card
  L4_2 = math
  L4_2 = L4_2.floor
  L6_2 = L2_2
  L5_2 = L2_2.get_vip_points_progress
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 / L3_2
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.generate_cards_drop
  L7_2 = A1_2.exec_time
  L8_2 = A1_2.rand
  L9_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.rewards = L5_2
  L5_2 = A0_2.rewards
  L5_2 = #L5_2
  if 0 < L5_2 then
    L5_2 = ipairs
    L6_2 = A0_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A0_2
      L10_2 = A0_2.add_item
      L12_2 = A1_2
      L13_2 = L9_2
      L14_2 = {}
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
  end
  L6_2 = L2_2
  L5_2 = L2_2.update_vip_points
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L3_1.execute_impl = L4_1
return L3_1
