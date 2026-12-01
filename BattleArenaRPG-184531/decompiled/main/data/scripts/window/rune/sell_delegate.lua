local L0_281790 = require, "utils.common"
local L0_281790, L1_281791 = L0_281790("utils.common"), "utils.common"
L1_281791 = require
local L1_281791, L2_281792 = L1_281791("ui.tap_helper"), "ui.tap_helper"
L2_281792 = require
L2_281792 = L2_281792("ui.rune_cell")
local L3_281793 = L0_281790.class, L1_281791
local L3_281793, L4_281794 = L3_281793(L1_281791), L1_281791

function L4_281794(A0_281795, A1_281796, A2_281797, A3_281798)
  L3_281793.baseclass._init(A0_281795, A1_281796, A2_281797)
  A0_281795.window = A3_281798
  A0_281795:reset()
  A0_281795.click_add_sound = L0_281790.nil_if_empty(A1_281796:getUserString("ClickAddSound"))
  local L5_281799, L6_281800 = L0_281790.nil_if_empty, A1_281796.getUserString, A1_281796, "ClickRemoveSound"
  local L6_281800, L7_281801 = L6_281800(A1_281796, "ClickRemoveSound")
  L5_281799 = L5_281799(L6_281800, L7_281801, L6_281800(A1_281796, "ClickRemoveSound"))
  A0_281795.click_remove_sound = L5_281799
end

L3_281793._init = L4_281794

function L4_281794(A0_281802)
  if A0_281802.current_item then
    A0_281802.current_item.is_chosen = nil
    A0_281802.list_w:redrawItemAt(A0_281802.current_item.idx - 1)
    local L3_281805 = A0_281802.list_w.redrawItemAt
    A0_281802.current_item = nil
    L3_281805 = A0_281802.window
    L3_281805 = L3_281805.rune_choose_cancel
    L3_281805(L3_281805)
    local L2_281804 = L3_281805
  end
end

L3_281793.reset = L4_281794

function L4_281794(A0_281806, A1_281807)
  local L2_281808, L3_281809 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/rune/selectable_cell.layout"
  local L4_281810 = "ui/rune/selectable_cell.layout", ""
  local L5_281811 = "", A1_281807
  local L2_281808, L6_281812 = L2_281808(L3_281809, L4_281810, L5_281811, A1_281807), A1_281807
  if not L2_281808 then
    L3_281809 = nil
    return L3_281809
  end
  L3_281809 = L2_281808[1]
  return L3_281809
end

L3_281793.create_list_widget = L4_281794

function L4_281794(A0_281813, A1_281814, A2_281815, A3_281816)
  if not A3_281816.update then
    return
  end
  A1_281814:findWidget("cell").visible = true
  local L4_281817, L5_281818 = A1_281814.findWidget, A1_281814, "item_container"
  L4_281817 = L4_281817(L5_281818, "item_container")
  L5_281818 = L2_281792.fill_layout
  local L6_281819 = L4_281817, {
    id = A2_281815.id,
    amount = A2_281815.count,
    level = A2_281815.level
  }
  local L7_281820 = {
    id = A2_281815.id,
    amount = A2_281815.count,
    level = A2_281815.level
  }, {selected = true}
  L5_281818(L6_281819, L7_281820, {selected = true})
  local L8_281821 = {selected = true}
  L5_281818 = A2_281815.is_chosen
  L5_281818 = not L5_281818
  L5_281818 = not L5_281818
  L4_281817.active = L5_281818
end

L3_281793.updateWidget = L4_281794

function L4_281794(A0_281822, A1_281823)
  A0_281822.items = A1_281823
  A0_281822.list_w:updateData()
  local L2_281824, L3_281825 = A0_281822.list_w.updateData, A0_281822.list_w
end

L3_281793.update_data = L4_281794

function L4_281794(A0_281826, A1_281827, A2_281828)
  if A0_281826.current_item then
    if A0_281826.current_item.id == A2_281828.id and A0_281826.current_item.level == A2_281828.level then
      A0_281826.current_item.is_chosen = nil
      A0_281826.list_w:redrawItemAt(A0_281826.current_item.idx - 1)
      A0_281826.current_item = nil
      A0_281826.window:rune_choose_cancel()
      ui_event_sound(A0_281826.click_remove_sound)
      return
    else
      A0_281826.current_item.is_chosen = nil
      A0_281826.list_w:redrawItemAt(A0_281826.current_item.idx - 1)
      A0_281826.current_item = nil
      A0_281826.window:rune_choose_cancel()
    end
  end
  local L3_281829, L4_281830 = A0_281826.do_use_item, A0_281826, A1_281827
  local L5_281831 = A1_281827, A2_281828
  L3_281829(L4_281830, L5_281831, A2_281828)
  local L6_281832 = A2_281828
end

L3_281793.use_item = L4_281794

function L4_281794(A0_281833, A1_281834, A2_281835)
  ui_event_sound(A0_281833.click_add_sound)
  if A0_281833.was_use or A2_281835.count > 0 then
    A0_281833.current_item = A2_281835
    A0_281833.current_item.is_chosen = true
    A0_281833.list_w:redrawItemAt(A2_281835.idx - 1)
  else
    A0_281833:stop_using()
    return
  end
  local L3_281836, L4_281837 = A0_281833.window.on_rune_fly_end, A0_281833.window, A2_281835
  L3_281836(L4_281837, A2_281835)
  local L5_281838 = A2_281835
end

L3_281793.do_use_item = L4_281794
return L3_281793
