local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.enchantment.list_helper"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.item_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = 0.5

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2
  A0_2.id = A1_2
  A0_2.def = A2_2
  A0_2.type = A4_2
  A0_2.chosen_count = 0
  A0_2.wait_count = 0
  A0_2.count = A3_2
  A0_2.lock_time = nil
  A0_2.is_minus = nil
  L5_2 = A0_2.def
  if L5_2 then
    L5_2 = A2_2.enhance_value
    if L5_2 then
      goto lbl_17
    end
  end
  L5_2 = L1_1.pets_settings
  L5_2 = L5_2.pet_fragments_enhance_value
  ::lbl_17::
  A0_2.enhance_value = L5_2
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
L7_1 = L0_1.class
L8_1 = L2_1
L7_1 = L7_1(L8_1)
L7_1.countable_item = L5_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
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
  L4_2 = A2_2.def
  if L4_2 then
    L4_2 = L3_1.fill_layout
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
    L6_2 = "add_value"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_1.int_to_string_plus
    L6_2 = A2_2.enhance_value
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L4_2 = L3_1.resource_cell
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "item_container"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = {}
    L6_2.resource_name = "pet_fragments"
    L7_2 = A2_2.chosen_count
    L8_2 = A2_2.count
    L7_2 = L7_2 == L8_2
    L6_2.disabled = L7_2
    L4_2(L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "add_value"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_1.int_to_string_plus
    L6_2 = A2_2.enhance_value
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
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
    L7_2 = L4_1.int_to_string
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
    L7_2 = L4_1.int_to_string
    L8_2 = A2_2.count
    L9_2 = A2_2.chosen_count
    L8_2 = L8_2 - L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = "#ffffff"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.caption = L6_2
  end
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

L7_1.updateWidget = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
    L4_2 = A0_2.exp_to_add_full
    L5_2 = A2_2.enhance_value
    L5_2 = L5_2 * A3_2
    L4_2 = L4_2 - L5_2
    A0_2.exp_to_add_full = L4_2
    L4_2 = table
    L4_2 = L4_2.remove
    L5_2 = A0_2.items_stack
    L6_2 = L0_1.last_indexof
    L7_2 = A0_2.items_stack
    L8_2 = A2_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L4_2 = A0_2.was_use
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.stop_add_exp_animation
      L4_2(L5_2)
      L4_2 = A0_2.window
      L5_2 = L4_2
      L4_2 = L4_2.update_progress
      L4_2(L5_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.start_add_exp_animation
      L4_2(L5_2)
    end
    L4_2 = A2_2.wait_count
    L4_2 = L4_2 + A3_2
    A2_2.wait_count = L4_2
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.start_fly_item_from_progress
    L6_2 = {}
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "item_container"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.layout = L7_2
    L6_2.item_info = A2_2
    
    function L7_2()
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
    end
    
    L6_2.on_end = L7_2
    
    function L7_2()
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
    
    L6_2.force_end = L7_2
    L4_2(L5_2, L6_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.stop_using
    L4_2(L5_2)
    return
  end
end

L7_1.use_item_minus = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L4_2 = A0_2.exp_to_add_full
  L5_2 = L2_2.enhance_value
  L5_2 = L5_2 * L3_2
  L4_2 = L4_2 - L5_2
  A0_2.exp_to_add_full = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.start_add_exp_animation
  L4_2(L5_2)
  L4_2 = L2_2.wait_count
  L4_2 = L4_2 + L3_2
  L2_2.wait_count = L4_2
  L4_2 = A0_2.list_w
  L5_2 = L4_2
  L4_2 = L4_2.getWidgetByIndex
  L6_2 = L2_2.idx
  L6_2 = L6_2 - 1
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.list_w
  L6_2 = L5_2
  L5_2 = L5_2.findSkinWidget
  L7_2 = "Client"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 0.5
  if L4_2 then
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "item_container"
    L7_2 = L7_2(L8_2, L9_2)
    L4_2 = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L4_2.height
    L8_2 = L6_2 * L8_2
    L7_2 = L7_2(L8_2)
    L8_2 = L4_2.absoluteTop
    L9_2 = L4_2.height
    L8_2 = L8_2 + L9_2
    L9_2 = L5_2.absoluteTop
    L9_2 = L9_2 + L7_2
    if not (L8_2 < L9_2) then
      L8_2 = L4_2.absoluteTop
      L9_2 = L5_2.absoluteTop
      L10_2 = L5_2.height
      L9_2 = L9_2 + L10_2
      L9_2 = L9_2 - L7_2
      if not (L8_2 > L9_2) then
        goto lbl_60
      end
    end
    L4_2 = nil
  end
  ::lbl_60::
  L7_2 = ui_event_sound
  L8_2 = A0_2.click_remove_sound
  L7_2(L8_2)
  L7_2 = A0_2.window
  L8_2 = L7_2
  L7_2 = L7_2.start_fly_item_from_progress
  L9_2 = {}
  L9_2.layout = L4_2
  L9_2.item_info = L2_2
  L9_2.start = A1_2
  
  function L10_2()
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
  
  L9_2.on_end = L10_2
  
  function L10_2()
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
  
  L9_2.force_end = L10_2
  L7_2(L8_2, L9_2)
end

L7_1.remove_last_item = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = A2_2.enhance_value
  L8_2 = L5_2 / L8_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2.count
  L9_2 = A2_2.chosen_count
  L8_2 = L8_2 - L9_2
  L9_2 = A3_2 or L9_2
  if not A3_2 then
    L9_2 = 1
  end
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  A3_2 = L6_2
  A2_2.step = A3_2
  if 0 < A3_2 then
    L6_2 = ui_event_sound
    L7_2 = A0_2.click_add_sound
    L6_2(L7_2)
    L6_2 = A2_2.chosen_count
    L6_2 = L6_2 + A3_2
    A2_2.chosen_count = L6_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items_stack
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.list_w
    L7_2 = L6_2
    L6_2 = L6_2.redrawItemAt
    L8_2 = A2_2.idx
    L8_2 = L8_2 - 1
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.was_use
    L7_2 = A2_2.enhance_value
    L7_2 = L7_2 * A3_2
    L8_2 = A0_2.exp_to_add_wait
    L8_2 = L8_2 + L7_2
    A0_2.exp_to_add_wait = L8_2
    L8_2 = A0_2.window
    L9_2 = L8_2
    L8_2 = L8_2.start_fly_to_progress
    L10_2 = {}
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "item_container"
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.layout = L11_2
    L10_2.item_info = A2_2
    
    function L11_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2.exp_to_add_full
      L1_3 = L7_2
      L0_3 = L0_3 + L1_3
      A0_2.exp_to_add_full = L0_3
      L0_3 = A0_2.exp_to_add_wait
      L1_3 = L7_2
      L0_3 = L0_3 - L1_3
      A0_2.exp_to_add_wait = L0_3
      L0_3 = L6_2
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
      L2_3 = L7_2
      L0_3(L1_3, L2_3)
    end
    
    L10_2.on_end = L11_2
    
    function L11_2()
      local L0_3, L1_3
      L0_3 = A0_2.exp_to_add_full
      L1_3 = L7_2
      L0_3 = L0_3 + L1_3
      A0_2.exp_to_add_full = L0_3
      L0_3 = A0_2.exp_to_add_wait
      L1_3 = L7_2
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
    
    L10_2.force_end = L11_2
    L8_2(L9_2, L10_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.stop_using
    L6_2(L7_2)
    return
  end
end

L7_1.use_item_plus = L8_1

function L8_1(A0_2)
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
        L2_2 = L1_2.max_exp
        L3_2 = L1_2.exp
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

L7_1.start_add_exp_animation = L8_1
return L7_1
