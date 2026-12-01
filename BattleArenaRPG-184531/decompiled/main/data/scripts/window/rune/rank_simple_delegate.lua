local L0_281535, L5_281540 = require, "utils.common"
L0_281535 = L0_281535(L5_281540)
L5_281540 = require
local L5_281540, L2_281537 = L5_281540("ui.utils"), "ui.utils"
L2_281537 = require
local L2_281537, L3_281538 = L2_281537("model.defs"), "model.defs"
L3_281538 = require
L3_281538 = L3_281538("ui.rune_cell")
local L4_281539 = L0_281535.class()

function L4_281539._init(A0_281541, A1_281542, A2_281543, A3_281544)
  local L4_281545 = L1_281536.setup_scroll_list_as_static_container, A1_281542
  L4_281545(A1_281542)
  local L5_281546 = A1_281542
  A0_281541.list_w = A1_281542
  A0_281541.items = A2_281543
  A0_281541.window = A3_281544
  L4_281545 = L2_281537.runes_rank_up
  L4_281545 = L4_281545.by_id_sorted
  L4_281545 = #L4_281545
  A0_281541._max_q = L4_281545
end

function L4_281539.getItemsCount(A0_281547)
  local L1_281548
  L1_281548 = A0_281547.items
  L1_281548 = #L1_281548
  return L1_281548
end

function L4_281539.getItemData(A0_281549, A1_281550)
  local L2_281551, L3_281552
  L2_281551 = A0_281549.items
  L3_281552 = A1_281550 + 1
  L2_281551 = L2_281551[L3_281552]
  return L2_281551
end

function L4_281539.get_item_idx(A0_281553, A1_281554)
  local L3_281555 = A0_281553.list_w.getIndexByWidget, A0_281553.list_w, A1_281554
  do return L3_281555(A0_281553.list_w, A1_281554) end
  local L4_281556 = A0_281553.list_w
end

function L4_281539.get_item(A0_281557, A1_281558)
  local L4_281559, L5_281560 = A0_281557.getItemData, A0_281557, A0_281557.get_item_idx, A0_281557, A1_281558
  local L6_281561 = A0_281557:get_item_idx(A1_281558)
  return L4_281559(L5_281560, L6_281561, A0_281557:get_item_idx(A1_281558))
end

function L4_281539.create_list_widget(A0_281562, A1_281563)
  local L2_281564, L3_281565 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/rune/selectable_cell.layout"
  local L4_281566 = "ui/rune/selectable_cell.layout", ""
  local L5_281567 = "", A1_281563
  local L2_281564, L6_281568 = L2_281564(L3_281565, L4_281566, L5_281567, A1_281563), A1_281563
  if not L2_281564 then
    L3_281565 = nil
    return L3_281565
  end
  L3_281565 = L2_281564[1]
  return L3_281565
end

function L4_281539.createWidget(A0_281569, A1_281570)
  local L2_281571, L5_281574 = A0_281569.create_list_widget, A0_281569, A1_281570
  L2_281571 = L2_281571(L5_281574, A1_281570)
  L5_281574 = A1_281570.eventMouseButtonPressed
  local L4_281573 = A1_281570, function(A0_281575, A1_281576, A2_281577, A3_281578)
    local L5_281579 = A0_281569.on_mouse_pressed, A0_281569, A1_281570
    L5_281579(A0_281569, A1_281570)
    local L6_281580 = A0_281569
  end
  L5_281574(L4_281573, function(A0_281575, A1_281576, A2_281577, A3_281578)
    local L5_281579 = A0_281569.on_mouse_pressed, A0_281569, A1_281570
    L5_281579(A0_281569, A1_281570)
    local L6_281580 = A0_281569
  end)
  return L2_281571
end

function L4_281539.updateWidget(A0_281581, A1_281582, A2_281583, A3_281584)
  if not A3_281584.update then
    return
  end
  A1_281582:findWidget("cell").visible = true
  local L4_281585, L5_281586 = A1_281582.findWidget, A1_281582, "item_container"
  local L4_281585, L6_281587 = L4_281585(L5_281586, "item_container"), "item_container"
  L5_281586 = A2_281583.count
  L6_281587 = L3_281538.fill_layout
  local L7_281588 = L4_281585, {
    id = A2_281583.id,
    amount = L5_281586,
    level = A2_281583.level,
    always_show_amount = true
  }
  local L8_281589 = {
    id = A2_281583.id,
    amount = L5_281586,
    level = A2_281583.level,
    always_show_amount = true
  }, {selected = true, disabled = true}
  L6_281587(L7_281588, L8_281589, {selected = true, disabled = true})
  local L9_281590 = {selected = true, disabled = true}
end

function L4_281539.on_mouse_pressed(A0_281591, A1_281592)
  local L2_281593 = A0_281591.get_item_idx, A0_281591, A1_281592
  L2_281593 = L2_281593(A0_281591, A1_281592)
  local L3_281594 = A0_281591.getItemData, A0_281591, L2_281593
  L3_281594 = L3_281594(A0_281591, L2_281593)
  local L4_281595, L5_281596 = A0_281591.window.on_simple_item_click, A0_281591.window, A1_281592
  local L6_281597 = A1_281592, L3_281594
  local L7_281598 = L3_281594, A0_281591._max_q
  L4_281595(L5_281596, L6_281597, L7_281598, A0_281591._max_q)
  local L8_281599 = A0_281591._max_q
end

function L4_281539.update_data(A0_281600, A1_281601)
  A0_281600.items = A1_281601
  A0_281600.list_w:updateData()
  local L2_281602, L3_281603 = A0_281600.list_w.updateData, A0_281600.list_w
end

function L4_281539.onBeginScroll(A0_281604)
  A0_281604.window.error_msg_popup:hide()
  local L2_281605 = A0_281604.window.error_msg_popup.hide
end

return L4_281539
