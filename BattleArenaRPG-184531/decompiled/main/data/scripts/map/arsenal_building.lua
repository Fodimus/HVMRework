local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.game_building"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.have_free_item = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.change_state = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L1_1.dock_chests
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.disabled
    if not L8_2 then
      L8_2 = L4_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.dock_chests
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2
      L8_2 = L8_2.free_available
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L9_2 = true
        return L9_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L6_1.have_free_chest = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.have_free_chest
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L6_1.update_visual = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.have_free_chest
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.have_free_item
  if L2_2 ~= L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.change_state
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L6_1.check_update_state = L7_1
return L6_1
