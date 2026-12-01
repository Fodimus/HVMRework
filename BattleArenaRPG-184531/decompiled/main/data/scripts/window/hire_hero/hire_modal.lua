local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.mercenary_camp_modal"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "hire_modal"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.filter_data = A1_2
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "_Main"
  L3_2.layout = "ui/mercenary/hire_panel.layout"
  L4_2 = {}
  L4_2.layout = "ui/enchantment_choose_hero/tabs_panel.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.layout_subitems = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.prepare_window
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = 4
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_requirements"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "client_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findSkinWidget
  L7_2 = "tabs_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "filter_tag_name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "bg_w"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.parent
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "choose"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 0
  L11_2 = A0_2.filter_data
  if L11_2 then
    L11_2 = A0_2.use_gui_low_level
    if L11_2 then
      L11_2 = L2_2.bottom
      L12_2 = L4_2.top
      L11_2 = L11_2 - L12_2
      L12_2 = L5_2.size
      L12_2 = L12_2.height
      L11_2 = L11_2 - L12_2
      if L11_2 then
        goto lbl_53
        L10_2 = L11_2 or L10_2
      end
    end
    L11_2 = L2_2.bottom
    L12_2 = L4_2.top
    L10_2 = L11_2 - L12_2
    ::lbl_53::
    L2_2.visible = true
    L11_2 = A0_2.filter_data
    L11_2 = L11_2.message
    L2_2.caption = L11_2
  else
    L11_2 = A0_2.use_gui_low_level
    if L11_2 then
      L11_2 = L5_2.size
      L11_2 = L11_2.height
      L11_2 = -L11_2
      if L11_2 then
        goto lbl_67
        L10_2 = L11_2 or L10_2
      end
    end
    L10_2 = 0
  end
  ::lbl_67::
  L11_2 = L9_2.top
  L12_2 = L3_2.bottom
  L11_2 = L11_2 - L12_2
  L11_2 = L11_2 - L1_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L4_2.width
  L14_2 = L4_2.height
  L14_2 = L14_2 - L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L4_2.size = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L4_2.left
  L14_2 = L4_2.top
  L14_2 = L14_2 + L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L4_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L3_2.width
  L14_2 = L3_2.height
  L14_2 = L14_2 - L10_2
  L14_2 = L14_2 + L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L3_2.size = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L3_2.left
  L14_2 = L3_2.top
  L14_2 = L14_2 + L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L3_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L5_2.left
  L14_2 = L5_2.top
  L14_2 = L14_2 + L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L5_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L7_2.left
  L14_2 = L7_2.top
  L14_2 = L14_2 + L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L7_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L7_2.size
  L13_2 = L13_2.width
  L14_2 = L7_2.height
  L14_2 = L14_2 - L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L7_2.size = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L6_2.left
  L14_2 = L6_2.top
  L14_2 = L14_2 + L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L6_2.position = L12_2
end

L4_1.prepare_window = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.active_filter = A1_2
  A0_2.selected_idx = nil
  L3_2 = A0_2
  L2_2 = A0_2.rebuild_and_update
  L2_2(L3_2)
  L2_2 = A0_2.container
  L2_2.scroll = 0
  L2_2 = 0
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_list"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "filter_tag_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "heroes_info."
  L8_2 = A1_2.name
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L6_2 = A1_2.name
  if L6_2 == "filter_tag_all" then
    L5_2.visible = false
  else
    L5_2.visible = true
    L6_2 = L5_2.size
    L6_2 = L6_2.height
    L2_2 = L6_2 - 6
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L4_2.width
  L8_2 = L3_2.height
  L8_2 = L8_2 - L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L4_2.left
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.position = L6_2
  L6_2 = true
  return L6_2
end

L4_1.on_tab_change = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.use_gui_low_level = true
  L1_2 = pairs
  L2_2 = A0_2.tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "goto_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "filter_tag_name"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
end

L4_1.setup_gui_low_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.setup_window
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "choose"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.selected_idx
  L2_2 = L2_2 ~= nil
  L1_2.enabled = L2_2
end

L4_1.setup_window = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_mercenaries
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L4_2 = nil
    L5_2 = L3_2
    return L4_2, L5_2
  end
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.get_begin_of_local_day
  L7_2 = L1_1.settings
  L7_2 = L7_2.day_reset
  if not L7_2 then
    L7_2 = 0
  end
  L9_2 = L4_2
  L8_2 = L4_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L6_2 = L4_2.model
  L6_2 = L6_2.mercenaries
  L6_2 = L6_2.last_used_at
  L7_2 = L4_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.team
  L7_2 = L7_2.level
  L8_2 = A0_2.filter_data
  if L8_2 then
    L8_2 = A0_2.filter_data
    L8_2 = L8_2.available_func
  end
  L9_2 = ipairs
  L10_2 = L2_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.owner
    L14_2 = L14_2.uid
    L14_2 = L6_2[L14_2]
    L14_2 = L5_2 > L14_2
    L15_2 = L8_2
    L16_2 = L13_2
    L15_2 = not L8_2 or L15_2
    L16_2 = not L14_2 or L16_2
    L13_2.locked = L16_2
    L16_2 = L13_2.locked
    if L16_2 then
      if not L14_2 then
        L16_2 = L0_1.format
        L17_2 = {}
        L18_2 = TRSTR
        L18_2 = L18_2["hire.label_already_use_user_hero_format"]
        L19_2 = L13_2.owner
        L19_2 = L19_2.name
        L17_2.user_name = L19_2
        L17_2[1] = L18_2
        L16_2 = L16_2(L17_2)
        L13_2.lock_reason = L16_2
      else
        L16_2 = A0_2.filter_data
        L16_2 = L16_2.locked_hero_label
        L13_2.lock_reason = L16_2
      end
    end
  end
  L9_2 = table
  L9_2 = L9_2.sort
  L10_2 = L2_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.locked
    L3_3 = A1_3.locked
    if L2_3 == L3_3 then
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      if L2_3 == L3_3 then
        L2_3 = A0_3.power
        L3_3 = A1_3.power
        L2_3 = L2_3 > L3_3
        return L2_3
      end
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    L2_3 = A1_3.locked
    return L2_3
  end
  
  L9_2(L10_2, L11_2)
  return L2_2
end

L4_1.get_mercenaries = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.locked
  if L3_2 then
    return
  end
  L3_2 = A0_2.selected_idx
  if L3_2 then
    L3_2 = A0_2.container
    L4_2 = L3_2
    L3_2 = L3_2.getWidgetByIndex
    L5_2 = A0_2.selected_idx
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.findSkinWidget
      L6_2 = "hero_bg"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.selected = false
    end
  end
  A0_2.selected_idx = A2_2
  A0_2.selected_hero = A1_2
  if A2_2 then
    L3_2 = A0_2.container
    L4_2 = L3_2
    L3_2 = L3_2.getWidgetByIndex
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.findSkinWidget
      L6_2 = "hero_bg"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.selected = true
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "choose"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.selected_idx
  L4_2 = L4_2 ~= nil
  L3_2.enabled = L4_2
end

L4_1.on_mercenary_click = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.findSkinWidget
  L6_2 = "hero_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.selected_idx
  L5_2 = A3_2 == L5_2
  L4_2.selected = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reason_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.locked
  if L5_2 then
    L4_2.visible = true
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "reason"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A2_2.lock_reason
    L5_2.caption = L6_2
  else
    L4_2.visible = false
  end
end

L4_1.on_update_hero_widget = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.selected_idx
  if not L1_2 then
    return
  end
  L1_2 = A0_2.mercenaries
  L2_2 = A0_2.selected_idx
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  A0_2.current_hero = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L4_1.on_choose_MouseButtonClick = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.selected_hero
  return L1_2
end

L4_1.get_hero = L5_1
return L4_1
