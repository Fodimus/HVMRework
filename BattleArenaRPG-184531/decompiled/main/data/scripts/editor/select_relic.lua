local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L4_1 = "ui.relic_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "editor.select_relic_info_list"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "editor.select_hero"
L6_1 = L6_1(L7_1)
L7_1 = L6_1.cyrillic_lower_wrapper
L8_1 = L0_1.class
L9_1 = L4_1
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "select_relic"
L9_1.layout = "editor/select_relic.layout"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._is_titan = A1_2
  L2_2 = {}
  A0_2.relics = L2_2
  if A1_2 then
    L2_2 = L2_1.titans_relics
    L2_2 = L2_2.by_id_sorted
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = L2_1.relics
  L2_2 = L2_2.by_id_sorted
  ::lbl_16::
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.relics
    L9_2 = L7_2.skill
    L9_2 = L9_2.id
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = A0_2.relics
      L9_2 = L7_2.skill
      L9_2 = L9_2.id
      L10_2 = {}
      L11_2 = L7_2.skill
      L11_2 = L11_2.id
      L10_2.id = L11_2
      L8_2[L9_2] = L10_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.relics
    L10_2 = L7_2.skill
    L10_2 = L10_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = {}
    L10_2.relic = L7_2
    L8_2(L9_2, L10_2)
  end
end

L9_1._init = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L9_1.on_back_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.accepted = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "choose"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.delegate = A0_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.eventClickOutside
  
  function L3_2()
    local L0_3, L1_3
    A0_2.accepted = false
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name_input"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventEditTextChange
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.filter_relics
    L2_3 = L1_2.caption
    L0_3(L1_3, L2_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reverse_filter_label"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = "Old to new"
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.relics
  L1_2 = #L1_2
  return L1_2
end

L9_1.getItemsCount = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.relics
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L9_1.getItemData = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "editor/select_relic_cell.layout"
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

L9_1.createWidget = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    return
  end
  L4_2 = A2_2[1]
  L4_2 = L4_2.relic
  L5_2 = L3_1.fill_layout
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "relic"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L4_2.id
  L7_2.id = L8_2
  L8_2 = false
  L9_2 = A0_2._is_titan
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "id"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = tostring
  L7_2 = L4_2.skill
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2._is_titan
  if L5_2 then
    L5_2 = L2_1.titans_relics
    L5_2 = L5_2.by_id
    L6_2 = L4_2.id
    L5_2 = L5_2[L6_2]
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "name"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_1.get_titans_relic_name
    L8_2 = L4_2.skill
    L8_2 = L8_2.id
    L7_2 = L7_2(L8_2)
    L8_2 = [[

(]]
    L9_2 = L5_2.skill
    L9_2 = L9_2.name
    L10_2 = ")"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2.caption = L7_2
  else
    L5_2 = L2_1.relics
    L5_2 = L5_2.by_id
    L6_2 = L4_2.id
    L5_2 = L5_2[L6_2]
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "name"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_1.get_relic_name
    L8_2 = L4_2.skill
    L8_2 = L8_2.id
    L7_2 = L7_2(L8_2)
    L8_2 = [[

(]]
    L9_2 = L5_2.skill
    L9_2 = L9_2.name
    L10_2 = ")"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2.caption = L7_2
  end
end

L9_1.updateWidget = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.clear_name_input
  L3_2(L4_2)
  A0_2.filter = nil
  L3_2 = A0_2.relics_info_list
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    A0_2.relics_info_list = L3_2
    L3_2 = A0_2.relics_info_list
    L4_2 = L3_2
    L3_2 = L3_2.set_relics_list
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.relics_info_list
    L4_2 = L3_2
    L3_2 = L3_2.create_relic_list
    L3_2(L4_2)
  end
  L3_2 = A0_2.relics_info_list
  L4_2 = L3_2
  L3_2 = L3_2.set_relics_list
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "relics"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.updateData
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.moveToPage
  L6_2 = 0
  L4_2(L5_2, L6_2)
end

L9_1.onItemClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.toggle_reverse_filter
  L1_2(L2_2)
end

L9_1.on_reverse_filter_checkbox_MouseButtonPressed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reverse_filter_checkbox"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "selector"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.visible
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reverse_filter_checkbox"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "selector"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not L1_2
  L2_2.visible = L3_2
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.relics
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = L1_2
    if L2_3 then
      L2_3 = A0_3.id
      L3_3 = A1_3.id
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "choose"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.updateData
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.moveToPage
  L5_2 = 0
  L3_2(L4_2, L5_2)
end

L9_1.toggle_reverse_filter = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.relic = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L9_1.select_relic = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name_input"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.setKeyFocusWidget
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_name_input_text_input_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  A0_2.relics_list = L1_2
  L1_2 = pairs
  L2_2 = A0_2.relics
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.filter
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.filter
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        goto lbl_36
      end
    end
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A0_2.filter
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.filter
        L13_2 = {}
        L14_2 = L10_2
        L13_2[1] = L14_2
        L11_2 = L11_2(L12_2, L13_2)
        if not L11_2 then
          goto lbl_34
        end
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.relics_list
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      ::lbl_34::
    end
    ::lbl_36::
  end
  L1_2 = A0_2.relics_info_list
  if not L1_2 then
    L1_2 = L8_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2.relics_info_list = L1_2
    L1_2 = A0_2.relics_info_list
    L2_2 = L1_2
    L1_2 = L1_2.set_relics_list
    L3_2 = A0_2.relics_list
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.relics_info_list
    L2_2 = L1_2
    L1_2 = L1_2.create_relic_list
    L1_2(L2_2)
  end
  L1_2 = A0_2.relics_info_list
  L2_2 = L1_2
  L1_2 = L1_2.set_relics_list
  L3_2 = A0_2.relics_list
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "relics"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.updateData
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.moveToPage
  L4_2 = 0
  L2_2(L3_2, L4_2)
end

L9_1.fill_relics = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.id
  A0_2.relic_id = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L9_1.on_relic_list_click = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.filter = nil
  if A1_2 then
    L2_2 = string
    L2_2 = L2_2.len
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 ~= 0 then
      goto lbl_13
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_relics
  L2_2(L3_2)
  do return end
  ::lbl_13::
  L2_2 = string
  L2_2 = L2_2.lower
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A1_2 = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.match
  L4_2 = "%l+"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = tostring
  L5_2 = A1_2
  L4_2 = A1_2.match
  L6_2 = "%d+"
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = string
  L4_2 = L4_2.sub
  L5_2 = A1_2
  L6_2 = 1
  L7_2 = string
  L7_2 = L7_2.len
  L8_2 = L3_2
  L7_2, L8_2 = L7_2(L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if L4_2 == L3_2 then
    function L4_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      
      L2_3 = nil
      L3_3 = ipairs
      L4_3 = A1_3
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L8_3 = L7_3.relic
        L2_3 = L8_3.id
        L8_3 = string
        L8_3 = L8_3.sub
        L9_3 = L2_3
        L10_3 = 1
        L11_3 = string
        L11_3 = L11_3.len
        L12_3 = L3_2
        L11_3, L12_3 = L11_3(L12_3)
        L8_3 = L8_3(L9_3, L10_3, L11_3, L12_3)
        L9_3 = L3_2
        if L8_3 == L9_3 then
          L8_3 = true
          return L8_3
        end
      end
    end
    
    A0_2.filter = L4_2
  else
    function L4_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
      
      L2_3 = ipairs
      L3_3 = A1_3
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = string
        L7_3 = L7_3.lower
        L8_3 = A1_3[1]
        L8_3 = L8_3.relic
        L8_3 = L8_3.skill
        L8_3 = L8_3.name
        L7_3 = L7_3(L8_3)
        L8_3 = L5_1.get_relic_name
        L9_3 = A1_3[1]
        L9_3 = L9_3.relic
        L9_3 = L9_3.skill
        L9_3 = L9_3.id
        L8_3 = L8_3(L9_3)
        L9_3 = L7_1
        L10_3 = L0_1.utf8_list
        L11_3 = A1_2
        L10_3, L11_3, L12_3, L13_3 = L10_3(L11_3)
        L9_3 = L9_3(L10_3, L11_3, L12_3, L13_3)
        L10_3 = L7_1
        L11_3 = L0_1.utf8_list
        L12_3 = L8_3
        L11_3, L12_3, L13_3 = L11_3(L12_3)
        L10_3 = L10_3(L11_3, L12_3, L13_3)
        L11_3 = #L9_3
        if 0 < L11_3 then
          L12_3 = L10_3
          L11_3 = L10_3.find
          L13_3 = L9_3
          return L11_3(L12_3, L13_3)
        else
          L11_3 = string
          L11_3 = L11_3.find
          L12_3 = L7_3
          L13_3 = L2_2
          return L11_3(L12_3, L13_3)
        end
      end
    end
    
    A0_2.filter = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_relics
  L4_2(L5_2)
end

L9_1.filter_relics = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name_input"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = ""
  L1_2.placeholder = "Filter by name or id"
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.resetKeyFocusWidget
  L2_2(L3_2)
end

L9_1.clear_name_input = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.clear_name_input
  L1_2(L2_2)
  A0_2.filter = nil
  L1_2 = A0_2.relics_info_list
  L2_2 = L1_2
  L1_2 = L1_2.set_relics_list
  L3_2 = {}
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.relics_info_list
  L2_2 = L1_2
  L1_2 = L1_2.create_relic_list
  L1_2(L2_2)
end

L9_1.on_clear_input_MouseButtonClick = L10_1
return L9_1
