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
  L4_2 = "festive_take_video_ad_elements"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.festive_event
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "action not active"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.video_elements_ready
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "video chips not ready"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.generate_festive_items_drop
  L5_2 = A1_2.exec_time
  L6_2 = A1_2.rand
  L7_2 = 1
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.rewards = L3_2
  L3_2 = A0_2.rewards
  L3_2 = #L3_2
  if 0 < L3_2 then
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
  end
  L4_2 = L2_2
  L3_2 = L2_2.substrate_video_views_count
  L3_2(L4_2)
end

L2_1.execute_impl = L3_1
return L2_1
