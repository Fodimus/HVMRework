local L0_280555 = require, "utils.common"
local L0_280555, L1_280556 = L0_280555("utils.common"), "utils.common"
L1_280556 = require
L1_280556 = L1_280556("window.enchantment.list_helper")
local L2_280557 = L0_280555.class()

function L2_280557.is_max(A0_280560, A1_280561)
  local L2_280562, L3_280563, L4_280564
  A1_280561 = A1_280561 or 0
  L2_280562 = A0_280560.item_max_exp
  L3_280563 = A0_280560.item_exp
  L3_280563 = L3_280563 + A1_280561
  L2_280562 = L2_280562 - L3_280563
  L3_280563 = A0_280560.item_exp
  L3_280563 = L3_280563 + A1_280561
  L4_280564 = A0_280560.item_max_exp
  L3_280563 = L3_280563 >= L4_280564
  L4_280564 = L2_280562
  return L3_280563, L4_280564
end

function L2_280557.is_target_max(A0_280565, A1_280566)
  A1_280566 = A1_280566 or 0
  if not A0_280565.target_exp then
    local L2_280567, L3_280568 = A0_280565.is_max, A0_280565, A1_280566
    do return L2_280567(L3_280568, A1_280566) end
    local L4_280569 = A1_280566
  end
  L2_280567 = A0_280565.item_max_exp
  L3_280568 = A0_280565.target_exp
  L3_280568 = L3_280568 + A1_280566
  L2_280567 = L2_280567 - L3_280568
  L3_280568 = A0_280565.target_exp
  L3_280568 = L3_280568 + A1_280566
  L4_280569 = A0_280565.item_max_exp
  L3_280568 = L3_280568 >= L4_280569
  L4_280569 = L2_280567
  return L3_280568, L4_280569
end

function L2_280557.setup_progress(A0_280570, A1_280571, A2_280572)
  A0_280570.item_exp = A2_280572
  A0_280570.item_max_exp = A1_280571
end

function L2_280557.get_max(A0_280573)
  return A0_280573.item_max_exp
end

local L3_280558 = L0_280555.class, L1_280556
local L3_280558, L4_280559 = L3_280558(L1_280556), L1_280556
L3_280558.equipment_class = L2_280557

function L4_280559(A0_280574, ...)
  local L1_280575, L2_280576, L3_280577
  L1_280575 = L3_280558.baseclass
  L1_280575 = L1_280575._init
  L2_280576 = A0_280574
  L3_280577 = ...
  L1_280575(L2_280576, L3_280577)
end

L3_280558._init = L4_280559

function L4_280559(A0_280578, A1_280579)
  A0_280578.items = A1_280579
  A0_280578.list_w:updateData()
  local L2_280580, L3_280581 = A0_280578.list_w.updateData, A0_280578.list_w
end

L3_280558.update_data = L4_280559

function L4_280559(A0_280582)
  local L1_280583
  L1_280583 = A0_280582.window
  L1_280583 = L1_280583.items_progress
  return L1_280583
end

L3_280558.get_equip_data = L4_280559

function L4_280559(A0_280584, A1_280585)
  local L2_280586 = A0_280584:get_equip_data()
  if L2_280586:is_target_max() then
    A0_280584:stop_using()
    A0_280584.window:show_msg_popup(A1_280585, TRSTR["ENCHANTING.ENCHANTED_TO_MAXIMUM"], A0_280584.list_w)
    return false
  end
  if L2_280586:is_target_max(A0_280584.exp_to_add_full + A0_280584.exp_to_add_wait) then
    A0_280584:stop_using()
    A0_280584.window:show_msg_popup(A1_280585, TRSTR["ENCHANTING.CAN_BE_ENCHANTED_TO_MAXIMUM"], A0_280584.list_w)
    local L7_280591 = A0_280584.window.show_msg_popup
    L7_280591 = false
    return L7_280591
  end
  L7_280591 = L2_280586.is_target_max
  local L4_280588 = L2_280586, A0_280584.exp_to_add_full
  local L6_280590 = A0_280584.exp_to_add_full + A0_280584.exp_to_add_wait
  L7_280591, L4_280588 = L7_280591(L4_280588, L6_280590)
  L6_280590 = true
  return L6_280590, L4_280588
end

L3_280558.check_add_item = L4_280559
return L3_280558
