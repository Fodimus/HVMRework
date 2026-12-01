local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.enchantment.list_helper"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/rune/spark_cell.layout"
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

L2_1.create_list_widget = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.items = A1_2
  L2_2 = A0_2.list_w
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
end

L2_1.update_data = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.items_progress
  return L1_2
end

L2_1.get_equip_data = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
    L6_2 = L6_2["rune.update_lv.is_max"]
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
    L6_2 = L6_2["rune.craft_full"]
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

L2_1.check_add_item = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.window
  L2_2 = L2_2._rune_data
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_item_idx
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.getItemData
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.available
    if L4_2 then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L5_2 = A0_2
  L4_2 = A0_2.start_using
  L6_2 = A1_2
  L7_2 = L3_2
  L8_2 = L2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L2_1.on_mouse_pressed = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.window
  L2_2 = L2_2._rune_data
  if not L2_2 then
    return
  else
    L2_2 = A0_2.window
    L2_2 = L2_2._rune_data
    L2_2 = L2_2.level
    L3_2 = A0_2.window
    L3_2 = L3_2._rune_data
    L3_2 = L3_2.max_level
    if L2_2 == L3_2 then
      L2_2 = A0_2.window
      L3_2 = L2_2
      L2_2 = L2_2.show_msg_popup
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["rune.craft_full"]
      L2_2(L3_2, L4_2, L5_2)
      return
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_item_idx
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.getItemData
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.available
    if L4_2 then
      goto lbl_34
    end
  end
  do return end
  ::lbl_34::
  L5_2 = A0_2
  L4_2 = A0_2.stop_using
  L6_2 = true
  L4_2(L5_2, L6_2)
end

L2_1.on_mouse_released = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = 0
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2.items_stack
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.ifind
    L11_2 = A0_2.items
    
    function L12_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.id
      L2_3 = L9_2.id
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if L11_2 then
      L12_2 = L11_2.id
      L12_2 = L4_2[L12_2]
      if not L12_2 then
        L12_2 = L11_2.id
        L4_2[L12_2] = true
        L12_2 = math
        L12_2 = L12_2.min
        L13_2 = L9_2.chosen_count
        L14_2 = L11_2.count
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.chosen_count = L12_2
        L12_2 = L11_2.chosen_count
        L13_2 = L9_2.chosen_count
        L12_2 = L12_2 - L13_2
        if L12_2 < 0 then
          L13_2 = L11_2.def
          L13_2 = L13_2.enhance_value
          L13_2 = L13_2 * L12_2
          L2_2 = L2_2 + L13_2
        end
        L13_2 = A0_2.list_w
        L14_2 = L13_2
        L13_2 = L13_2.redrawItemAt
        L15_2 = L10_2 - 1
        L13_2(L14_2, L15_2)
        L13_2 = 1
        L14_2 = L11_2.chosen_count
        L15_2 = 1
        for L16_2 = L13_2, L14_2, L15_2 do
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L3_2
          L19_2 = L11_2
          L17_2(L18_2, L19_2)
        end
      end
    end
  end
  A0_2.items_stack = L3_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = A0_2.exp_to_add_full
  L6_2 = L6_2 + L2_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.exp_to_add_full = L5_2
  L5_2 = A0_2.exp_to_add_full
  A0_2.exp_to_add_current = L5_2
end

L2_1.apply_old_data = L3_1
L3_1 = {}
L4_1 = {}
L5_1 = 0
L6_1 = 2
L4_1[1] = L5_1
L4_1[2] = L6_1
L5_1 = {}
L6_1 = 47
L7_1 = 2
L5_1[1] = L6_1
L5_1[2] = L7_1
L6_1 = {}
L7_1 = 94
L8_1 = 2
L6_1[1] = L7_1
L6_1[2] = L8_1
L7_1 = {}
L8_1 = 141
L9_1 = 2
L7_1[1] = L8_1
L7_1[2] = L9_1
L8_1 = {}
L9_1 = 0
L10_1 = 50
L8_1[1] = L9_1
L8_1[2] = L10_1
L9_1 = {}
L10_1 = 47
L11_1 = 50
L9_1[1] = L10_1
L9_1[2] = L11_1
L10_1 = {}
L11_1 = 94
L12_1 = 50
L10_1[1] = L11_1
L10_1[2] = L12_1
L11_1 = {}
L12_1 = 141
L13_1 = 50
L11_1[1] = L12_1
L11_1[2] = L13_1
L3_1[1] = L4_1
L3_1[2] = L5_1
L3_1[3] = L6_1
L3_1[4] = L7_1
L3_1[5] = L8_1
L3_1[6] = L9_1
L3_1[7] = L10_1
L3_1[8] = L11_1
L4_1 = {}
L5_1 = {}
L6_1 = 24
L7_1 = 2
L5_1[1] = L6_1
L5_1[2] = L7_1
L6_1 = {}
L7_1 = 71
L8_1 = 2
L6_1[1] = L7_1
L6_1[2] = L8_1
L7_1 = {}
L8_1 = 118
L9_1 = 2
L7_1[1] = L8_1
L7_1[2] = L9_1
L8_1 = {}
L9_1 = 24
L10_1 = 50
L8_1[1] = L9_1
L8_1[2] = L10_1
L9_1 = {}
L10_1 = 71
L11_1 = 50
L9_1[1] = L10_1
L9_1[2] = L11_1
L10_1 = {}
L11_1 = 118
L12_1 = 50
L10_1[1] = L11_1
L10_1[2] = L12_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L4_1[3] = L7_1
L4_1[4] = L8_1
L4_1[5] = L9_1
L4_1[6] = L10_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A3_2.update
  if not L4_2 then
    return
  end
  L4_2 = L2_1.baseclass
  L4_2 = L4_2.updateWidget
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = nil
  L5_2 = A0_2.window
  L5_2 = L5_2.is_titan
  if L5_2 then
    L5_2 = A2_2.idx
    L4_2 = L4_1[L5_2]
  else
    L5_2 = A2_2.idx
    L4_2 = L3_1[L5_2]
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2[1]
  L7_2 = L4_2[2]
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.position = L5_2
end

L2_1.updateWidget = L5_1
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = 0.5

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  A0_2.id = A1_2
  A0_2.def = A2_2
  A0_2.chosen_count = 0
  A0_2.wait_count = 0
  A0_2.count = A3_2
  A0_2.lock_time = nil
  A0_2.is_minus = nil
  L4_2 = A0_2.count
  L4_2 = 0 < L4_2
  A0_2.available = L4_2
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
L2_1.countable_item = L5_1
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.item_max_exp
  L3_2 = A0_2.item_exp
  L3_2 = L3_2 + A1_2
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.item_exp
  L3_2 = L3_2 + A1_2
  L4_2 = A0_2.item_max_exp
  L3_2 = L3_2 >= L4_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L7_1.is_max = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.target_exp
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_max
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.item_max_exp
  L3_2 = A0_2.target_exp
  L3_2 = L3_2 + A1_2
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.target_exp
  L3_2 = L3_2 + A1_2
  L4_2 = A0_2.item_max_exp
  L3_2 = L3_2 >= L4_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L7_1.is_target_max = L8_1

function L8_1(A0_2, A1_2, A2_2)
  A0_2.item_exp = A2_2
  A0_2.item_max_exp = A1_2
end

L7_1.setup_progress = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.item_max_exp
  return L1_2
end

L7_1.get_max = L8_1
L2_1.rune_spark_class = L7_1
return L2_1
