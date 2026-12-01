local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rune_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "valor_tree_modal"
L7_1.parent_visible = true

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/valor_tree/valor_tree_choose_runes_window.layout"
  A0_2.rune_def = A1_2
  L2_2 = {}
  A0_2.selected_labels = L2_2
  A0_2.chosen_count = 0
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_runes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_ok_button
  L1_2(L2_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_runes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_ok_button
  L1_2(L2_2)
end

L7_1.on_show_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = L2_1._runes_by_type
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_title_caption
  L2_2(L3_2)
  L2_2 = A0_2.labels
  if L2_2 then
    L2_2 = pairs
    L3_2 = A0_2.labels
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = A0_2.selected_labels
      L7_2 = L7_2[L5_2]
      if L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.change_selection
        L9_2 = L6_2
        L10_2 = true
        L7_2(L8_2, L9_2, L10_2)
      else
        L8_2 = A0_2
        L7_2 = A0_2.change_selection
        L9_2 = L6_2
        L10_2 = false
        L7_2(L8_2, L9_2, L10_2)
      end
    end
    return
  end
  L2_2 = {}
  A0_2.labels = L2_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = 85
  L5_2 = 4
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "window"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = ipairs
  L8_2 = L1_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L2_1._runes_by_type_quality
    L12_2 = L12_2[L11_2]
    L13_2 = tonumber
    L14_2 = A0_2.rune_def
    L14_2 = L14_2.tag
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2[L13_2]
    L12_2 = L12_2[1]
    L13_2 = MyGUI
    L13_2 = L13_2.LayoutManager
    L13_2 = L13_2.getInstancePtr
    L13_2 = L13_2()
    L14_2 = L13_2
    L13_2 = L13_2.loadLayout
    L15_2 = "ui/valor_tree/rune_choose_cell.layout"
    L16_2 = ""
    L17_2 = L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L13_2 = L13_2[1]
    L14_2 = {}
    L15_2 = L2_2
    L16_2 = L3_2
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.position = L14_2
    L2_2 = L2_2 + L4_2
    L15_2 = L13_2
    L14_2 = L13_2.findWidget
    L16_2 = "rune_container"
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "rune_name"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L5_1.fill_layout
    L17_2 = L14_2
    L18_2 = L12_2.id
    L16_2(L17_2, L18_2)
    L16_2 = L4_1.get_rune_name
    L17_2 = L12_2.id
    L16_2 = L16_2(L17_2)
    L15_2.caption = L16_2
    L16_2 = A0_2.labels
    L17_2 = L12_2.id
    L16_2[L17_2] = L13_2
    if L10_2 == L5_2 then
      L2_2 = 42
      L3_2 = L3_2 + L4_2
    end
    L17_2 = L13_2
    L16_2 = L13_2.eventMouseButtonClick
    
    function L18_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.choose_label
      L3_3 = A0_3
      L4_3 = L12_2.id
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L16_2(L17_2, L18_2)
  end
end

L7_1.fill_runes = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "select"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.visible
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.change_selection
    L6_2 = A0_2.labels
    L6_2 = L6_2[A2_2]
    L7_2 = false
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.chosen_count
    L4_2 = L4_2 - 1
    A0_2.chosen_count = L4_2
    L4_2 = A0_2.selected_labels
    L4_2[A2_2] = nil
  else
    L4_2 = A0_2.chosen_count
    L5_2 = A0_2.rune_def
    L5_2 = L5_2.amount
    if not L5_2 then
      L5_2 = 1
    end
    if L4_2 < L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.change_selection
      L6_2 = A0_2.labels
      L6_2 = L6_2[A2_2]
      L7_2 = true
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A0_2.chosen_count
      L4_2 = L4_2 + 1
      A0_2.chosen_count = L4_2
      L4_2 = A0_2.selected_labels
      L4_2[A2_2] = A2_2
    end
  end
  L4_2 = pairs
  L5_2 = A0_2.labels
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = true
    L10_2 = A0_2.chosen_count
    L11_2 = A0_2.rune_def
    L11_2 = L11_2.amount
    if not L11_2 then
      L11_2 = 1
    end
    if L10_2 == L11_2 then
      L10_2 = A0_2.selected_labels
      L10_2 = L10_2[L7_2]
      if not L10_2 then
        L9_2 = false
      end
    end
    L11_2 = A0_2
    L10_2 = A0_2.disable_label
    L12_2 = L8_2
    L13_2 = L7_2
    L14_2 = L9_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_title_caption
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.change_ok_button
  L4_2(L5_2)
end

L7_1.choose_label = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_amount_text
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L7_1.update_title_caption = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "select"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = A2_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "tick"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = A2_2
end

L7_1.change_selection = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rune_name"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rune_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2)
  if A3_2 then
    L7_2 = "#544a80"
    if L7_2 then
      goto lbl_16
    end
  end
  L7_2 = "#2C2155"
  ::lbl_16::
  A1_2.colour = L7_2
  L7_2 = L4_1.get_rune_name
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  if A3_2 then
    L8_2 = "#ffffff"
    L9_2 = L7_2
    L8_2 = L8_2 .. L9_2
    if L8_2 then
      goto lbl_30
    end
  end
  L8_2 = "#969696"
  L9_2 = L7_2
  L8_2 = L8_2 .. L9_2
  ::lbl_30::
  L4_2.caption = L8_2
  if A3_2 then
    L8_2 = "#ffffff"
    if L8_2 then
      goto lbl_37
    end
  end
  L8_2 = "#555555"
  ::lbl_37::
  L6_2.colour = L8_2
  if not A3_2 then
    L8_2 = shaders
    L8_2 = L8_2.grayscaled
    if L8_2 then
      goto lbl_45
    end
  end
  L8_2 = nil
  ::lbl_45::
  L6_2.shader = L8_2
end

L7_1.disable_label = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ok_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.chosen_count
  L3_2 = A0_2.rune_def
  L3_2 = L3_2.amount
  if not L3_2 then
    L3_2 = 1
  end
  if L2_2 == L3_2 then
    L3_2 = L1_2
    L2_2 = L1_2.changeWidgetSkin
    L4_2 = "nx_common_green_button"
    L2_2(L3_2, L4_2)
    L2_2 = TRSTR
    L2_2 = L2_2["pair_chest.choose"]
    L1_2.caption = L2_2
  else
    L3_2 = L1_2
    L2_2 = L1_2.changeWidgetSkin
    L4_2 = "nx_common_gray_button"
    L2_2(L3_2, L4_2)
    L2_2 = TRSTR
    L2_2 = L2_2["pair_chest.choose"]
    L1_2.caption = L2_2
  end
end

L7_1.change_ok_button = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ok_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseButtonClick
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = A0_2.chosen_count
    L2_3 = A0_2.rune_def
    L2_3 = L2_3.amount
    if not L2_3 then
      L2_3 = 1
    end
    if L1_3 == L2_3 then
      L1_3 = {}
      A0_2.chosen_runes_id = L1_3
      L1_3 = pairs
      L2_3 = A0_2.selected_labels
      L1_3, L2_3, L3_3 = L1_3(L2_3)
      for L4_3, L5_3 in L1_3, L2_3, L3_3 do
        L6_3 = table
        L6_3 = L6_3.insert
        L7_3 = A0_2.chosen_runes_id
        L8_3 = L5_3
        L6_3(L7_3, L8_3)
      end
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
    else
      L1_3 = A0_2.popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.get_amount_text
      L4_3, L5_3, L6_3, L7_3, L8_3 = L4_3(L5_3)
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L7_1.set_ok_button = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = TRSTR
  L1_2 = L1_2["valor_tree.select_runes"]
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2.rune_def
  L3_2 = L3_2.amount
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = A0_2.chosen_count
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_plural_with_number
  L4_2 = L1_2
  L5_2 = {}
  L5_2.runes = L2_2
  return L3_2(L4_2, L5_2)
end

L7_1.get_amount_text = L8_1
return L7_1
