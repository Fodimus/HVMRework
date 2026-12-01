local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L2_1 = require
L3_1 = "ui.tab_page_base"
L2_1, L3_1 = L2_1(L3_1)
L1_1 = L1_1(L2_1, L3_1)

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L1_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2._category = A2_2
end

L1_1._init = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L1_1.is_unlocked = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2._category
  L1_2 = L1_2.priority
  return L1_2
end

L1_1.get_priority = L2_1

function L2_1(A0_2)
  local L1_2
end

L1_1.on_show = L2_1

function L2_1(A0_2)
  local L1_2
end

L1_1.update_items = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L1_1.has_items = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L1_1.get_selected_item_id = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = nil
  return L2_2
end

L1_1.get_item_widget_with_id = L2_1
return L1_1
