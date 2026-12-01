local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tap_helper"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rune_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L4_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_1.setup_scroll_list_as_static_container
  L5_2 = A1_2
  L4_2(L5_2)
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
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.current_item
  if L1_2 then
    L1_2 = A0_2.current_item
    L1_2.is_chosen = nil
    L1_2 = A0_2.list_w
    L2_2 = L1_2
    L1_2 = L1_2.redrawItemAt
    L3_2 = A0_2.current_item
    L3_2 = L3_2.idx
    L3_2 = L3_2 - 1
    L1_2(L2_2, L3_2)
    A0_2.current_item = nil
  end
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.rune_choose_cancel
  L1_2(L2_2)
end

L4_1.reset = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/rune/selectable_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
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
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.max_level
  L6_2 = A2_2.level
  L5_2 = L5_2 <= L6_2
  L6_2 = L2_1.fill_layout
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = A2_2.id
  L8_2.id = L9_2
  L9_2 = A2_2.count
  L8_2.amount = L9_2
  L9_2 = A2_2.level
  L8_2.level = L9_2
  L9_2 = {}
  L9_2.selected = true
  L9_2.disabled = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A2_2.is_chosen
  L6_2 = not L6_2
  L6_2 = not L6_2
  L4_2.active = L6_2
end

L4_1.updateWidget = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = tonumber
  L4_2 = A0_2.list_w
  L5_2 = L4_2
  L4_2 = L4_2.getUserString
  L6_2 = "SubItemsCount"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = A0_2.list_w
  L4_2 = L4_2.itemSize
  L6_2 = A0_2
  L5_2 = A0_2.getItemData
  L7_2 = A1_2 - 1
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.current_item = L5_2
  L6_2 = A0_2.list_w
  L7_2 = L6_2
  L6_2 = L6_2.redrawItemAt
  L8_2 = A1_2 - 1
  L6_2(L7_2, L8_2)
  L6_2 = math
  L6_2 = L6_2.modf
  L7_2 = A1_2 / L3_2
  L6_2, L7_2 = L6_2(L7_2)
  if 0 < L7_2 then
    L6_2 = L6_2 + 1
  end
  L8_2 = L6_2 * L4_2
  if A2_2 < L8_2 then
    L9_2 = {}
    L10_2 = 0
    L11_2 = A2_2 - L8_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    return L9_2
  end
end

L4_1.show_used_item = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.is_chosen = nil
  end
  L1_2 = A0_2.list_w
  L2_2 = L1_2
  L1_2 = L1_2.redrawAllItems
  L1_2(L2_2)
  A0_2.current_item = nil
end

L4_1.clear_selections = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.items = A1_2
  L2_2 = A0_2.list_w
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
end

L4_1.update_data = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.try_use_rune
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2.window
  L5_2 = L4_2
  L4_2 = L4_2.check_delegate
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.current_item
  if L4_2 then
    L4_2 = A0_2.current_item
    L4_2 = L4_2.id
    L5_2 = A2_2.id
    if L4_2 == L5_2 then
      L4_2 = A0_2.current_item
      L4_2 = L4_2.level
      L5_2 = A2_2.level
      if L4_2 == L5_2 then
        L4_2 = A0_2.current_item
        L4_2.is_chosen = nil
        L4_2 = A0_2.list_w
        L5_2 = L4_2
        L4_2 = L4_2.redrawItemAt
        L6_2 = A0_2.current_item
        L6_2 = L6_2.idx
        L6_2 = L6_2 - 1
        L4_2(L5_2, L6_2)
        L4_2 = A0_2.window
        L5_2 = L4_2
        L4_2 = L4_2.rune_choose_cancel
        L4_2(L5_2)
        A0_2.current_item = nil
        L4_2 = ui_event_sound
        L5_2 = A0_2.click_remove_sound
        L4_2(L5_2)
        return
    end
    else
      L4_2 = A0_2.current_item
      L4_2.is_chosen = nil
      L4_2 = A0_2.list_w
      L5_2 = L4_2
      L4_2 = L4_2.redrawItemAt
      L6_2 = A0_2.current_item
      L6_2 = L6_2.idx
      L6_2 = L6_2 - 1
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.window
      L5_2 = L4_2
      L4_2 = L4_2.rune_choose_cancel
      L4_2(L5_2)
      A0_2.current_item = nil
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.do_use_item
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L4_1.use_item = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.click_add_sound
  L3_2(L4_2)
  L3_2 = A0_2.was_use
  if not L3_2 then
    L3_2 = A2_2.count
    if not (0 < L3_2) then
      goto lbl_19
    end
  end
  A0_2.current_item = A2_2
  L3_2 = A0_2.current_item
  L3_2.is_chosen = true
  L3_2 = A0_2.list_w
  L4_2 = L3_2
  L3_2 = L3_2.redrawItemAt
  L5_2 = A2_2.idx
  L5_2 = L5_2 - 1
  L3_2(L4_2, L5_2)
  goto lbl_22
  ::lbl_19::
  L4_2 = A0_2
  L3_2 = A0_2.stop_using
  L3_2(L4_2)
  do return end
  ::lbl_22::
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.on_rune_fly_end
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L4_1.do_use_item = L5_1
return L4_1
