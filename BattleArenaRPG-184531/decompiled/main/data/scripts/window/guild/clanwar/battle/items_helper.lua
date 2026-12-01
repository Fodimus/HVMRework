local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.item_cell"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A0_2.using = false
  A0_2.list_w = A1_2
  A0_2.items = A2_2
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
  L4_2 = L2_1.setup_scroll_list_as_static_container
  L5_2 = A1_2
  L4_2(L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L3_1.getItemsCount = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L3_1.getItemData = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/guild/clanwar/apply_perk_item_bottom.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "item"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.start_using
    L3_3 = A1_2
    L1_3(L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "minus_button"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.eventMouseButtonClick
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.stop_using
    L3_3 = A1_2
    L1_3(L2_3, L3_3)
  end
  
  L6_2(L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.setUserString
  L8_2 = "dnt_destroy"
  L9_2 = "true"
  L6_2(L7_2, L8_2, L9_2)
  return L3_2
end

L3_1.createWidget = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A3_2.update
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "item"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "minus"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.used
  if L6_2 then
    L6_2 = A2_2.used
  end
  L6_2 = 0 < L6_2 or L6_2
  L5_2.visible = L6_2
  L5_2 = A2_2.amount
  L5_2 = L5_2 <= 0
  L6_2 = L1_1.fill_clanwar_perk
  L7_2 = L4_2
  L8_2 = A2_2
  L9_2 = {}
  L9_2.disabled = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = ""
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "used_value"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = ""
  L8_2 = A2_2.used
  if L8_2 then
    L8_2 = A2_2.used
    if 0 < L8_2 then
      L6_2 = "#0fe7ff"
      L8_2 = "#ffe21dx"
      L9_2 = A2_2.used
      L8_2 = L8_2 .. L9_2
      L7_2.caption = L8_2
  end
  elseif L5_2 then
    L6_2 = "#969696"
  end
  L9_2 = L4_2
  L8_2 = L4_2.findSkinWidget
  L10_2 = "x_value"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = MyGUI
  L9_2 = L9_2.LanguageManager
  L9_2 = L9_2.getOnlyText
  L10_2 = L8_2.caption
  L9_2 = L9_2(L10_2)
  L10_2 = L6_2
  L11_2 = L9_2
  L10_2 = L10_2 .. L11_2
  L8_2.caption = L10_2
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "descr"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A2_2.def
  L11_2 = L11_2.skill
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L15_2 = L11_2
  L16_2 = ".desc_short"
  L15_2 = L15_2 .. L16_2
  L14_2 = L14_2[L15_2]
  L15_2 = A2_2.def
  L15_2 = L15_2.arg
  L13_2.arg = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L13_2 = MyGUI
  L13_2 = L13_2.LanguageManager
  L13_2 = L13_2.getOnlyText
  L14_2 = L12_2
  L13_2 = L13_2(L14_2)
  L9_2 = L13_2
  L10_2.caption = L9_2
end

L3_1.updateWidget = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.list_w
  L3_2 = L2_2
  L2_2 = L2_2.getIndexByWidget
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.get_item_idx = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.getItemData
  L5_2 = A0_2
  L4_2 = A0_2.get_item_idx
  L6_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L3_1.get_item = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_item_idx
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.getItemData
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.amount
  L4_2 = L4_2 - 1
  if L4_2 < 0 then
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.show_popup
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "item"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["clanwar.perks_ended"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.start_using_item
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.show_popup
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "item"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["clanwar.perks_max_used"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = L3_2.used
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 + 1
  L3_2.used = L5_2
  L5_2 = L3_2.amount
  L5_2 = L5_2 - 1
  L3_2.amount = L5_2
  L5_2 = A0_2.list_w
  L6_2 = L5_2
  L5_2 = L5_2.redrawItemAt
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.do_perk_add
  L7_2 = A1_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
end

L3_1.start_using = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_item_idx
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.getItemData
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.used
  if L4_2 then
    L4_2 = L3_2.used
    if not (L4_2 <= 0) then
      goto lbl_18
    end
  end
  L4_2 = A0_2.list_w
  L5_2 = L4_2
  L4_2 = L4_2.redrawItemAt
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  do return end
  ::lbl_18::
  L4_2 = L3_2.used
  L4_2 = L4_2 - 1
  L3_2.used = L4_2
  L4_2 = L3_2.amount
  L4_2 = L4_2 + 1
  L3_2.amount = L4_2
  L4_2 = A0_2.window
  L5_2 = L4_2
  L4_2 = L4_2.do_perk_delete
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L3_1.stop_using = L4_1
return L3_1
