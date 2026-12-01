local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tap_helper"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.animation_period = 0.5

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L4_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.window = A3_2
  L4_2 = L0_1.nil_if_empty
  L6_2 = A1_2
  L5_2 = A1_2.getUserString
  L7_2 = "ClickAddSound"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.click_add_sound = L4_2
  L4_2 = L0_1.nil_if_empty
  L6_2 = A1_2
  L5_2 = A1_2.getUserString
  L7_2 = "ClickRemoveSound"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.click_remove_sound = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.reset
  L4_2(L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.exp_to_add_full = 0
  A0_2.exp_to_add_current = 0
  A0_2.exp_to_add_wait = 0
  A0_2.current_item = nil
  A0_2.exp_to_add_speed = nil
  A0_2._exp_to_add_save_dt = nil
  L1_2 = {}
  A0_2.items_stack = L1_2
end

L4_1.reset = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.reset
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.chosen_count = 0
  end
  L1_2 = A0_2.list_w
  L2_2 = L1_2
  L1_2 = L1_2.redrawAllItems
  L1_2(L2_2)
end

L4_1.clear_selections = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.reset
  L2_2(L3_2)
  A0_2.items = A1_2
  L2_2 = A0_2.list_w
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
end

L4_1.update_data = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.exp_to_add_current
  return L1_2
end

L4_1.get_current_exp = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/enchantment/item_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "minus_button"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.eventMouseButtonPressed
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.get_item
    L6_3 = A1_2
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.is_minus = true
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_pressed
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.eventMouseButtonReleased
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_released
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L5_2(L6_2, L7_2)
  return L3_2
end

L4_1.create_list_widget = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A3_2.update
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = L2_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L7_2 = A2_2.def
  L6_2.def = L7_2
  L7_2 = A2_2.chosen_count
  L8_2 = A2_2.count
  L7_2 = L7_2 == L8_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "minus"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.chosen_count
  if L5_2 == 0 then
    L6_2 = A1_2
    L5_2 = A1_2.findSkinWidget
    L7_2 = "x_value"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = "x"
    L7_2 = L3_1.int_to_string
    L8_2 = A2_2.count
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  else
    L6_2 = A1_2
    L5_2 = A1_2.findSkinWidget
    L7_2 = "x_value"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = "#43d1ffx"
    L7_2 = L3_1.int_to_string
    L8_2 = A2_2.count
    L9_2 = A2_2.chosen_count
    L8_2 = L8_2 - L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = "#ffffff"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.caption = L6_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "add_value"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.int_to_string_plus
  L7_2 = A2_2.def
  L7_2 = L7_2.enhance_value
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A2_2
  L5_2 = A2_2.minus_visible
  L5_2 = L5_2(L6_2)
  L7_2 = A2_2
  L6_2 = A2_2.minus_enable
  L6_2 = L6_2(L7_2)
  L4_2.visible = L5_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "minus_button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = not L6_2
  L7_2.inheritsPick = L8_2
end

L4_1.updateWidget = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.onBeginScroll
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L4_1.onBeginScroll = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = false
  L3_2 = A0_2.current_item
  if L3_2 then
    L3_2 = A0_2.using
    if not L3_2 then
      L3_2 = A0_2.current_item
      L4_2 = L3_2
      L3_2 = L3_2.update
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = A0_2.list_w
        L4_2 = L3_2
        L3_2 = L3_2.redrawItemAt
        L5_2 = A0_2.current_item
        L5_2 = L5_2.idx
        L5_2 = L5_2 - 1
        L3_2(L4_2, L5_2)
        A0_2.current_item = nil
      end
    end
  end
  L3_2 = A0_2.exp_to_add_speed
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_add_exp_anim
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  return L2_2
end

L4_1.update = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.current_item
  if L4_2 then
    L4_2 = A0_2.current_item
    if L4_2 ~= A2_2 then
      L4_2 = A0_2.current_item
      L5_2 = L4_2
      L4_2 = L4_2.time_update_item
      L4_2(L5_2)
      L4_2 = A0_2.list_w
      L5_2 = L4_2
      L4_2 = L4_2.redrawItemAt
      L6_2 = A0_2.current_item
      L6_2 = L6_2.idx
      L6_2 = L6_2 - 1
      L4_2(L5_2, L6_2)
      A0_2.current_item = nil
    end
  end
  L4_2 = A2_2.is_minus
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.use_item_minus
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.use_item_plus
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L4_1.use_item = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.current_item = A2_2
  L4_2 = A0_2.current_item
  L5_2 = L4_2
  L4_2 = L4_2.start_wait_update
  L4_2(L5_2)
  L4_2 = A0_2.list_w
  L5_2 = L4_2
  L4_2 = L4_2.redrawItemAt
  L6_2 = A2_2.idx
  L6_2 = L6_2 - 1
  L4_2(L5_2, L6_2)
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = A2_2.chosen_count
  L6_2 = A2_2.wait_count
  L5_2 = L5_2 - L6_2
  L6_2 = A3_2 or L6_2
  if not A3_2 then
    L6_2 = 1
  end
  L4_2 = L4_2(L5_2, L6_2)
  A3_2 = L4_2
  A2_2.step = A3_2
  if 0 < A3_2 then
    L4_2 = ui_event_sound
    L5_2 = A0_2.click_remove_sound
    L4_2(L5_2)
    L4_2 = A2_2.def
    L5_2 = A0_2.exp_to_add_full
    L6_2 = L4_2.enhance_value
    L6_2 = L6_2 * A3_2
    L5_2 = L5_2 - L6_2
    A0_2.exp_to_add_full = L5_2
    L5_2 = table
    L5_2 = L5_2.remove
    L6_2 = A0_2.items_stack
    L7_2 = L0_1.last_indexof
    L8_2 = A0_2.items_stack
    L9_2 = A2_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = A0_2.was_use
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.stop_add_exp_animation
      L5_2(L6_2)
      L5_2 = A0_2.window
      L6_2 = L5_2
      L5_2 = L5_2.update_progress
      L5_2(L6_2)
    else
      L6_2 = A0_2
      L5_2 = A0_2.start_add_exp_animation
      L5_2(L6_2)
    end
    L5_2 = A2_2.wait_count
    L5_2 = L5_2 + A3_2
    A2_2.wait_count = L5_2
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.start_fly_item_from_progress
    L7_2 = {}
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "item_container"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.layout = L8_2
    L7_2.item_info = A2_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A2_2.wait_count
      L1_3 = A3_2
      L0_3 = L0_3 - L1_3
      A2_2.wait_count = L0_3
      L0_3 = A2_2.chosen_count
      L1_3 = A3_2
      L0_3 = L0_3 - L1_3
      A2_2.chosen_count = L0_3
      L0_3 = A0_2.window
      L0_3 = L0_3.update_buy_button
      if L0_3 then
        L0_3 = A0_2.window
        L1_3 = L0_3
        L0_3 = L0_3.update_buy_button
        L0_3(L1_3)
      end
      L0_3 = A0_2.list_w
      L1_3 = L0_3
      L0_3 = L0_3.redrawItemAt
      L2_3 = A2_2.idx
      L2_3 = L2_3 - 1
      L0_3(L1_3, L2_3)
    end
    
    L7_2.on_end = L8_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A2_2.wait_count
      L1_3 = A3_2
      L0_3 = L0_3 - L1_3
      A2_2.wait_count = L0_3
      L0_3 = A2_2.chosen_count
      L1_3 = A3_2
      L0_3 = L0_3 - L1_3
      A2_2.chosen_count = L0_3
      L0_3 = A0_2.list_w
      L1_3 = L0_3
      L0_3 = L0_3.redrawItemAt
      L2_3 = A2_2.idx
      L2_3 = L2_3 - 1
      L0_3(L1_3, L2_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.stop_add_exp_animation
      L0_3(L1_3)
      L0_3 = A0_2.window
      L1_3 = L0_3
      L0_3 = L0_3.update_progress
      L0_3(L1_3)
    end
    
    L7_2.force_end = L8_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.stop_using
    L4_2(L5_2)
    return
  end
end

L4_1.use_item_minus = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.items_stack
  L2_2 = #L2_2
  if L2_2 == 0 then
    return
  end
  L2_2 = table
  L2_2 = L2_2.remove
  L3_2 = A0_2.items_stack
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.step
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L2_2.def
  L5_2 = A0_2.exp_to_add_full
  L6_2 = L4_2.enhance_value
  L6_2 = L6_2 * L3_2
  L5_2 = L5_2 - L6_2
  A0_2.exp_to_add_full = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.start_add_exp_animation
  L5_2(L6_2)
  L5_2 = L2_2.wait_count
  L5_2 = L5_2 + L3_2
  L2_2.wait_count = L5_2
  L5_2 = A0_2.list_w
  L6_2 = L5_2
  L5_2 = L5_2.getWidgetByIndex
  L7_2 = L2_2.idx
  L7_2 = L7_2 - 1
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.list_w
  L7_2 = L6_2
  L6_2 = L6_2.findSkinWidget
  L8_2 = "Client"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 0.5
  if L5_2 then
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "item_container"
    L8_2 = L8_2(L9_2, L10_2)
    L5_2 = L8_2
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = L5_2.height
    L9_2 = L7_2 * L9_2
    L8_2 = L8_2(L9_2)
    L9_2 = L5_2.absoluteTop
    L10_2 = L5_2.height
    L9_2 = L9_2 + L10_2
    L10_2 = L6_2.absoluteTop
    L10_2 = L10_2 + L8_2
    if not (L9_2 < L10_2) then
      L9_2 = L5_2.absoluteTop
      L10_2 = L6_2.absoluteTop
      L11_2 = L6_2.height
      L10_2 = L10_2 + L11_2
      L10_2 = L10_2 - L8_2
      if not (L9_2 > L10_2) then
        goto lbl_61
      end
    end
    L5_2 = nil
  end
  ::lbl_61::
  L8_2 = ui_event_sound
  L9_2 = A0_2.click_remove_sound
  L8_2(L9_2)
  L8_2 = A0_2.window
  L9_2 = L8_2
  L8_2 = L8_2.start_fly_item_from_progress
  L10_2 = {}
  L10_2.layout = L5_2
  L10_2.item_info = L2_2
  L10_2.start = A1_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = L2_2.wait_count
    L1_3 = L3_2
    L0_3 = L0_3 - L1_3
    L2_2.wait_count = L0_3
    L0_3 = L2_2.chosen_count
    L1_3 = L3_2
    L0_3 = L0_3 - L1_3
    L2_2.chosen_count = L0_3
    L0_3 = A0_2.list_w
    L1_3 = L0_3
    L0_3 = L0_3.redrawItemAt
    L2_3 = L2_2.idx
    L2_3 = L2_3 - 1
    L0_3(L1_3, L2_3)
  end
  
  L10_2.on_end = L11_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = L2_2.wait_count
    L1_3 = L3_2
    L0_3 = L0_3 - L1_3
    L2_2.wait_count = L0_3
    L0_3 = L2_2.chosen_count
    L1_3 = L3_2
    L0_3 = L0_3 - L1_3
    L2_2.chosen_count = L0_3
    L0_3 = A0_2.list_w
    L1_3 = L0_3
    L0_3 = L0_3.redrawItemAt
    L2_3 = L2_2.idx
    L2_3 = L2_3 - 1
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.stop_add_exp_animation
    L0_3(L1_3)
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.update_progress
    L0_3(L1_3)
  end
  
  L10_2.force_end = L11_2
  L8_2(L9_2, L10_2)
end

L4_1.remove_last_item = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2.equipment
  L2_2 = A0_2.window
  L2_2 = L2_2.selected_position
  L1_2 = L1_2[L2_2]
  return L1_2
end

L4_1.get_equip_data = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.window
  L2_2 = L2_2.selected_position
  if L2_2 == -1 then
    L3_2 = A0_2
    L2_2 = A0_2.stop_using
    L2_2(L3_2)
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.show_msg_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["ENCHANTING.SELECT_ITEM_TO_ENCHANT"]
    L6_2 = A0_2.list_w
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_data
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.is_target_max
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.stop_using
    L3_2(L4_2)
    L3_2 = A0_2.window
    L4_2 = L3_2
    L3_2 = L3_2.show_msg_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["ENCHANTING.ENCHANTED_TO_MAXIMUM"]
    L7_2 = A0_2.list_w
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = false
    return L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.is_target_max
  L5_2 = A0_2.exp_to_add_full
  L6_2 = A0_2.exp_to_add_wait
  L5_2 = L5_2 + L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.stop_using
    L3_2(L4_2)
    L3_2 = A0_2.window
    L4_2 = L3_2
    L3_2 = L3_2.show_msg_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["ENCHANTING.CAN_BE_ENCHANTED_TO_MAXIMUM"]
    L7_2 = A0_2.list_w
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = false
    return L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.is_target_max
  L5_2 = A0_2.exp_to_add_full
  L6_2 = A0_2.exp_to_add_wait
  L5_2 = L5_2 + L6_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = true
  L6_2 = L4_2
  return L5_2, L6_2
end

L4_1.check_add_item = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2.was_use
  if not L4_2 then
    L4_2 = A2_2.chosen_count
    L5_2 = A2_2.count
    if not (L4_2 < L5_2) then
      goto lbl_18
    end
  end
  A0_2.current_item = A2_2
  L4_2 = A0_2.current_item
  L5_2 = L4_2
  L4_2 = L4_2.start_wait_update
  L4_2(L5_2)
  L4_2 = A0_2.list_w
  L5_2 = L4_2
  L4_2 = L4_2.redrawItemAt
  L6_2 = A2_2.idx
  L6_2 = L6_2 - 1
  L4_2(L5_2, L6_2)
  goto lbl_21
  ::lbl_18::
  L5_2 = A0_2
  L4_2 = A0_2.stop_using
  L4_2(L5_2)
  do return end
  ::lbl_21::
  L5_2 = A0_2
  L4_2 = A0_2.check_add_item
  L6_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L6_2 = A2_2.def
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = L6_2.enhance_value
  L9_2 = L5_2 / L9_2
  L8_2 = L8_2(L9_2)
  L9_2 = A2_2.count
  L10_2 = A2_2.chosen_count
  L9_2 = L9_2 - L10_2
  L10_2 = A3_2 or L10_2
  if not A3_2 then
    L10_2 = 1
  end
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  A3_2 = L7_2
  A2_2.step = A3_2
  if 0 < A3_2 then
    L7_2 = ui_event_sound
    L8_2 = A0_2.click_add_sound
    L7_2(L8_2)
    L7_2 = A2_2.chosen_count
    L7_2 = L7_2 + A3_2
    A2_2.chosen_count = L7_2
    L7_2 = A0_2.window
    L7_2 = L7_2.update_buy_button
    if L7_2 then
      L7_2 = A0_2.window
      L8_2 = L7_2
      L7_2 = L7_2.update_buy_button
      L7_2(L8_2)
    end
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.items_stack
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.list_w
    L8_2 = L7_2
    L7_2 = L7_2.redrawItemAt
    L9_2 = A2_2.idx
    L9_2 = L9_2 - 1
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.was_use
    L8_2 = L6_2.enhance_value
    L8_2 = L8_2 * A3_2
    L9_2 = A0_2.exp_to_add_wait
    L9_2 = L9_2 + L8_2
    A0_2.exp_to_add_wait = L9_2
    L9_2 = A0_2.window
    L10_2 = L9_2
    L9_2 = L9_2.start_fly_to_progress
    L11_2 = {}
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "item_container"
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.layout = L12_2
    L11_2.item_info = A2_2
    
    function L12_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2.exp_to_add_full
      L1_3 = L8_2
      L0_3 = L0_3 + L1_3
      A0_2.exp_to_add_full = L0_3
      L0_3 = A0_2.exp_to_add_wait
      L1_3 = L8_2
      L0_3 = L0_3 - L1_3
      A0_2.exp_to_add_wait = L0_3
      L0_3 = L7_2
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.stop_add_exp_animation
        L0_3(L1_3)
        L0_3 = A0_2.window
        L1_3 = L0_3
        L0_3 = L0_3.update_progress
        L0_3(L1_3)
      else
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.start_add_exp_animation
        L0_3(L1_3)
      end
      L0_3 = A0_2.window
      L1_3 = L0_3
      L0_3 = L0_3.show_added_points
      L2_3 = L8_2
      L0_3(L1_3, L2_3)
    end
    
    L11_2.on_end = L12_2
    
    function L12_2()
      local L0_3, L1_3
      L0_3 = A0_2.exp_to_add_full
      L1_3 = L8_2
      L0_3 = L0_3 + L1_3
      A0_2.exp_to_add_full = L0_3
      L0_3 = A0_2.exp_to_add_wait
      L1_3 = L8_2
      L0_3 = L0_3 - L1_3
      A0_2.exp_to_add_wait = L0_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.stop_add_exp_animation
      L0_3(L1_3)
      L0_3 = A0_2.window
      L1_3 = L0_3
      L0_3 = L0_3.update_progress
      L0_3(L1_3)
    end
    
    L11_2.force_end = L12_2
    L9_2(L10_2, L11_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.stop_using
    L7_2(L8_2)
    return
  end
end

L4_1.use_item_plus = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_equip_data
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.exp_to_add_full
  L3_2 = A0_2.exp_to_add_current
  if L2_2 < L3_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_target_max
    L4_2 = A0_2.exp_to_add_current
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.is_target_max
      L4_2 = A0_2.exp_to_add_full
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2 = A0_2.exp_to_add_full
        A0_2.exp_to_add_current = L2_2
        return
      else
        L2_2 = L1_2.item_max_exp
        L3_2 = L1_2.item_exp
        L2_2 = L2_2 - L3_2
        A0_2.exp_to_add_current = L2_2
      end
    end
  end
  L2_2 = A0_2.exp_to_add_full
  L3_2 = A0_2.exp_to_add_current
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.animation_period
  L2_2 = L2_2 / L3_2
  A0_2.exp_to_add_speed = L2_2
end

L4_1.start_add_exp_animation = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.exp_to_add_speed = nil
  L1_2 = A0_2.exp_to_add_full
  A0_2.exp_to_add_current = L1_2
  A0_2._exp_to_add_save_dt = nil
end

L4_1.stop_add_exp_animation = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._exp_to_add_save_dt
  if L2_2 then
    L2_2 = A0_2._exp_to_add_save_dt
    A1_2 = A1_2 + L2_2
    A0_2._exp_to_add_save_dt = nil
  end
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.exp_to_add_current
  L4_2 = A0_2.exp_to_add_speed
  L4_2 = L4_2 * A1_2
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 + 0.5
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.exp_to_add_current
  if L2_2 == L3_2 then
    A0_2._exp_to_add_save_dt = A1_2
    L3_2 = false
    return L3_2
  end
  A0_2.exp_to_add_current = L2_2
  L3_2 = nil
  L4_2 = A0_2.exp_to_add_speed
  if 0 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_equip_data
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.exp_to_add_current
    L6_2 = A0_2.exp_to_add_full
    L6_2 = L4_2
    L5_2 = L4_2.is_target_max
    L7_2 = A0_2.exp_to_add_current
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2 >= L6_2 or L3_2
  else
    L4_2 = A0_2.exp_to_add_current
    L5_2 = A0_2.exp_to_add_full
    L3_2 = L4_2 <= L5_2
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.stop_add_exp_animation
    L4_2(L5_2)
  end
  L4_2 = true
  return L4_2
end

L4_1.update_add_exp_anim = L5_1
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = 0.5

function L7_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.id = A1_2
  A0_2.def = A2_2
  A0_2.chosen_count = 0
  A0_2.wait_count = 0
  A0_2.count = A3_2
  A0_2.lock_time = nil
  A0_2.is_minus = nil
end

L5_1._init = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.lock_time
  if L1_2 then
    L1_2 = A0_2.is_minus
    if not L1_2 then
      goto lbl_10
    end
  end
  L1_2 = true
  ::lbl_10::
  if not L1_2 then
    L1_2 = false
  end
  return L1_2
end

L5_1.minus_enable = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_minus
  if L1_2 then
    L1_2 = A0_2.lock_time
    if L1_2 then
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = A0_2.chosen_count
  L1_2 = 0 < L1_2
  return L1_2
end

L5_1.minus_visible = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L6_1
  A0_2.lock_time = L1_2
end

L5_1.start_wait_update = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.lock_time
  L2_2 = L2_2 - A1_2
  A0_2.lock_time = L2_2
  L2_2 = A0_2.lock_time
  if L2_2 <= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.time_update_item
    L2_2(L3_2)
    L2_2 = true
    return L2_2
  end
end

L5_1.update = L7_1

function L7_1(A0_2)
  local L1_2
  A0_2.lock_time = nil
  A0_2.is_minus = nil
end

L5_1.time_update_item = L7_1
L4_1.countable_item = L5_1
return L4_1
