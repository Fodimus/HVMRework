local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.resource_label"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.perk_item"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.fake_perk_item"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "ui.tab_page_base"
L10_1, L11_1, L12_1, L13_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
L10_1 = {}
L11_1 = "gold"
L12_1 = "relic_coins"
L13_1 = "elixir"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/season_battle/tab_perks.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.tab_name = "perks"
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.bank_need_notification = false
  L1_2 = {}
  L2_2 = L2_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.get_need_notification
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_2.model
    L3_2 = L3_2.season_battle
    L4_2 = L3_2
    L3_2 = L3_2.get_new_perks_id
    L6_2 = L2_2
    L5_2 = L2_2.get_user_profile_data
    L7_2 = "last_perks_view_at"
    L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L1_2 = L3_2
    L3_2 = ipairs
    L4_2 = L1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L2_2.model
      L8_2 = L8_2.perks
      L8_2 = L8_2.bank_capacity
      L8_2 = L8_2.def
      L8_2 = L8_2.id
      if L7_2 == L8_2 then
        A0_2.bank_need_notification = true
      end
    end
  end
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L6_1
  L6_2 = L3_2
  L5_2 = L3_2.loadLayout
  L7_2 = "ui/common/notification_popup.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.perk_popup = L4_2
  L4_2 = L6_1
  L6_2 = L3_2
  L5_2 = L3_2.loadLayout
  L7_2 = "ui/season_battle/bank_popup.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.bank_popup = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L6_2 = L1_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.set_user_profile_data
  L6_2 = "last_perks_view_at"
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_ui
  L6_2 = A0_2.root
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_content
  L4_2(L5_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.perks
  L3_2 = L2_2
  L2_2 = L2_2.get_visible_perks
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  A0_2.items = L3_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_1
    L9_2 = A0_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = ipairs
    L10_2 = A1_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L7_2.def
      L14_2 = L14_2.id
      if L14_2 == L13_2 then
        L8_2.need_notification = true
      end
    end
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.items
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_additional_features
  L3_2(L4_2)
end

L9_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.additional_features
    if not L8_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L8_1
      L13_2 = A0_2
      L14_2 = L11_2
      L15_2 = L6_2.level
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.items
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
end

L9_1.fill_additional_features = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.list
  L1_2 = L1_2.scroll
  A0_2.scroll = L1_2
end

L9_1.on_hide = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.season_battle
  L3_2 = L3_2.bank
  L4_2 = {}
  A0_2.labels = L4_2
  L4_2 = ipairs
  L5_2 = L10_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L5_1
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A0_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_counter
    L10_2 = L10_2(L11_2)
    
    function L11_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = L3_2
      L3_3 = L2_3
      L2_3 = L2_3.get_capacity
      L4_3 = L8_2
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = L3_1.int_to_string
      L4_3 = A0_3
      L3_3 = L3_3(L4_3)
      L4_3 = "/"
      L5_3 = L3_1.int_to_string
      L6_3 = L2_3
      L5_3 = L5_3(L6_3)
      L3_3 = L3_3 .. L4_3 .. L5_3
      return L3_3
    end
    
    L10_2.format = L11_2
    L10_2 = A0_2.labels
    L10_2[L8_2] = L9_2
  end
  L4_2 = L0_1.class
  L5_2 = L4_1.scroll_list_with_popup_delegate
  L4_2 = L4_2(L5_2)
  L4_2.window = A0_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L4_2.baseclass
    L2_3 = L2_3._init
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L4_2._init = L5_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L4_2.getItemsCount = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L4_2.getItemData = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A2_3 + 1
    L3_3 = L3_3[L4_3]
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    return L4_3(L5_3, L6_3, L7_3)
  end
  
  L4_2.createWidget = L5_2
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L5_3 = A2_3
    L4_3 = A2_3.updateWidget
    L6_3 = A1_3
    L4_3(L5_3, L6_3)
  end
  
  L4_2.updateWidget = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "list"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.list = L5_2
  L6_2 = A0_2.list
  L7_2 = L4_2
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.delegate = L7_2
  L6_2 = A0_2.scroll
  if L6_2 then
    L6_2 = A0_2.list
    L7_2 = A0_2.scroll
    L6_2.scroll = L7_2
  else
    L6_2 = A0_2.list
    L6_2.scroll = 0
  end
  L6_2 = A0_2.list
  L7_2 = A0_2.items
  L7_2 = #L7_2
  L7_2 = 0 < L7_2
  L6_2.visible = L7_2
  L6_2 = A0_2.list
  L7_2 = A0_2.items
  L7_2 = #L7_2
  L7_2 = L7_2 <= 4
  L6_2.inheritsPick = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bank_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_bank_popup
    L2_3 = L6_2
    L0_3(L1_3, L2_3)
  end
  
  L7_2(L8_2, L9_2)
end

L9_1.setup_ui = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.bank
  L3_2 = ipairs
  L4_2 = L10_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.labels
    L8_2 = L8_2[L7_2]
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "progress"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L2_2
    L10_2 = L2_2.get_resource
    L12_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L2_2
    L11_2 = L2_2.get_capacity
    L13_2 = L7_2
    L11_2 = L11_2(L12_2, L13_2)
    L9_2.progressRange = 100
    if 0 < L11_2 then
      L12_2 = 100 * L10_2
      L12_2 = L12_2 / L11_2
      if L12_2 then
        goto lbl_28
      end
    end
    L12_2 = 0
    ::lbl_28::
    L9_2.progressPosition = L12_2
    L13_2 = L8_2
    L12_2 = L8_2.set_value
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L3_2(L4_2)
  L3_2 = A0_2.list
  L4_2 = L3_2
  L3_2 = L3_2.redrawAllItems
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_bank_popup_text
  L3_2(L4_2)
end

L9_1.update_content = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.perks
  L2_2 = L1_2
  L1_2 = L1_2.get_visible_perks
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.ifind
    L8_2 = A0_2.items
    
    function L9_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.name
      L2_3 = L6_2.def
      L2_3 = L2_3.name
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.items
      L10_2 = L7_1
      L11_2 = A0_2
      L12_2 = L6_2
      L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L9_1.update_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.has_new_perks
  L5_2 = L1_2
  L4_2 = L1_2.get_user_profile_data
  L6_2 = "last_perks_view_at"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L9_1.get_need_notification = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L2_1.instance
  L3_2 = A0_2.list
  L4_2 = L3_2
  L3_2 = L3_2.redrawAllItems
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_user_profile_data
  L5_2 = "last_perks_view_at"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.bank_need_notification
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.server_time
    L4_2 = L4_2(L5_2)
    L5_2 = L3_2 + 3
    L4_2 = L4_2 < L5_2
  end
  A0_2.bank_need_notification = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bank_notification"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.bank_need_notification
  L4_2.visible = L5_2
end

L9_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2.bank_popup
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "description"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.bank_popup
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "capacities_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.bank_popup
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "details"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.bank_popup
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.width
  L7_2 = L4_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.size = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.width
  L7_2 = L4_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.size = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.width
  L7_2 = L4_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.size = L5_2
  L5_2 = {}
  L6_2 = L2_1.instance
  L7_2 = L6_2.model
  L7_2 = L7_2.season_battle
  L8_2 = "bank_capacity"
  L9_2 = L2_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.perks
  L11_2 = L9_2
  L10_2 = L9_2.get
  L12_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2.level
  L13_2 = L9_2
  L12_2 = L9_2.get_max_level
  L14_2 = L8_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = nil
  if L11_2 < L12_2 then
    L14_2 = TRSTR
    L14_2 = L14_2["season_battle.next_upgrade"]
    L2_2.caption = L14_2
    L14_2 = nil
    L15_2 = L6_2.model
    L15_2 = L15_2.season_battle
    L16_2 = L15_2
    L15_2 = L15_2.find_perk_level_progress_target
    L17_2 = L10_2.def
    L17_2 = L17_2.id
    L18_2 = L11_2 + 1
    L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
    L13_2 = L16_2
    L14_2 = L15_2
    L15_2 = "#ffffff"
    L16_2 = TRSTR
    L16_2 = L16_2.icon_season_progress
    L17_2 = L3_1.int_to_string
    L18_2 = L14_2
    L17_2 = L17_2(L18_2)
    L15_2 = L15_2 .. L16_2 .. L17_2
    L16_2 = L0_1.format
    L17_2 = {}
    L18_2 = TRSTR
    L18_2 = L18_2["season_battle.upgrade_price"]
    L17_2.price = L15_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L3_2.caption = L16_2
  else
    L14_2 = TRSTR
    L14_2 = L14_2["season_battle.current_capacity"]
    L2_2.caption = L14_2
    L14_2 = TRSTR
    L14_2 = L14_2["season_battle.max_perk_level"]
    L3_2.caption = L14_2
  end
  L14_2 = L6_2.model
  L14_2 = L14_2.season_battle
  L15_2 = L14_2
  L14_2 = L14_2.has_battle_pass
  L16_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2)
  if not L14_2 then
    L14_2 = "#f2db22"
    L15_2 = L0_1.format
    L16_2 = {}
    L17_2 = TRSTR
    L17_2 = L17_2["season_battle.unlocks_perks"]
    L18_2 = TRSTR
    L19_2 = "season_battle."
    L20_2 = L13_2
    L19_2 = L19_2 .. L20_2
    L18_2 = L18_2[L19_2]
    L16_2.pass = L18_2
    L16_2[1] = L17_2
    L15_2 = L15_2(L16_2)
    L14_2 = L14_2 .. L15_2
    L3_2.caption = L14_2
  end
  L14_2 = 6
  L15_2 = TRSTR
  L15_2 = L15_2["season_battle.bank_description"]
  L1_2.caption = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = 0
  L17_2 = 0
  L15_2 = L15_2(L16_2, L17_2)
  L1_2.position = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntSize
  L16_2 = L4_2.width
  L17_2 = L1_2.textSize
  L17_2 = L17_2.height
  L15_2 = L15_2(L16_2, L17_2)
  L1_2.size = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = 0
  L17_2 = L1_2.top
  L18_2 = L1_2.height
  L17_2 = L17_2 + L18_2
  L17_2 = L17_2 + L14_2
  L15_2 = L15_2(L16_2, L17_2)
  L2_2.position = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntSize
  L16_2 = L4_2.width
  L17_2 = L2_2.textSize
  L17_2 = L17_2.height
  L15_2 = L15_2(L16_2, L17_2)
  L2_2.size = L15_2
  L15_2 = L2_2.top
  L16_2 = L2_2.height
  L15_2 = L15_2 + L16_2
  L15_2 = L15_2 + L14_2
  L16_2 = ipairs
  L17_2 = L10_1
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = A0_2.bank_popup
    L22_2 = L21_2
    L21_2 = L21_2.findWidget
    L23_2 = L20_2
    L24_2 = "_capacity"
    L23_2 = L23_2 .. L24_2
    L21_2 = L21_2(L22_2, L23_2)
    L22_2 = MyGUI
    L22_2 = L22_2.IntSize
    L23_2 = L4_2.width
    L24_2 = L4_2.height
    L22_2 = L22_2(L23_2, L24_2)
    L21_2.size = L22_2
    if L11_2 < L12_2 then
      L22_2 = TRSTR
      L23_2 = "icon_"
      L24_2 = L20_2
      L23_2 = L23_2 .. L24_2
      L22_2 = L22_2[L23_2]
      L23_2 = L3_1.int_to_string
      L24_2 = L7_2.bank
      L25_2 = L24_2
      L24_2 = L24_2.get_capacity
      L26_2 = L20_2
      L27_2 = L11_2 + 1
      L24_2, L25_2, L26_2, L27_2 = L24_2(L25_2, L26_2, L27_2)
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L22_2 = L22_2 .. L23_2
      L21_2.caption = L22_2
    else
      L22_2 = TRSTR
      L23_2 = "icon_"
      L24_2 = L20_2
      L23_2 = L23_2 .. L24_2
      L22_2 = L22_2[L23_2]
      L23_2 = L3_1.int_to_string
      L24_2 = L7_2.bank
      L25_2 = L24_2
      L24_2 = L24_2.get_capacity
      L26_2 = L20_2
      L27_2 = L11_2
      L24_2, L25_2, L26_2, L27_2 = L24_2(L25_2, L26_2, L27_2)
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L22_2 = L22_2 .. L23_2
      L21_2.caption = L22_2
    end
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = 0
    L24_2 = L15_2
    L22_2 = L22_2(L23_2, L24_2)
    L21_2.position = L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntSize
    L23_2 = L4_2.width
    L24_2 = 14
    L22_2 = L22_2(L23_2, L24_2)
    L21_2.size = L22_2
    L15_2 = L15_2 + 18
  end
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = 0
  L18_2 = L15_2 + 4
  L16_2 = L16_2(L17_2, L18_2)
  L3_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L4_2.width
  L18_2 = L3_2.textSize
  L18_2 = L18_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L3_2.size = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L4_2.width
  L18_2 = L3_2.top
  L19_2 = L3_2.height
  L18_2 = L18_2 + L19_2
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.size = L16_2
  L16_2 = A0_2.bank_popup
  L16_2 = L16_2.widget
  L17_2 = MyGUI
  L17_2 = L17_2.IntSize
  L18_2 = L4_2.width
  L18_2 = L18_2 + 24
  L19_2 = L4_2.height
  L19_2 = L19_2 + 24
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.size = L17_2
end

L9_1.update_bank_popup_text = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.bank_popup
  L3_2 = L2_2
  L2_2 = L2_2.get_baloon_pos_vert
  L4_2 = A1_2.absoluteRect
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.center = false
  L4_2 = A0_2
  L3_2 = A0_2.update_bank_popup_text
  L3_2(L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = A0_2.bank_popup
  L4_2 = L4_2.widget
  L4_2 = L4_2.width
  L5_2 = A0_2.bank_popup
  L5_2 = L5_2.widget
  L5_2 = L5_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.bank_popup
  L5_2 = L4_2
  L4_2 = L4_2.show
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.bank_popup
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2.left
  L7_2 = 12
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2.width
  L6_2 = L6_2 - 24
  L7_2 = L3_2.height
  L7_2 = L7_2 - 24
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L5_2 = A0_2.bank_popup
  L5_2 = L5_2.widget
  L5_2 = L5_2.size
  L6_2 = A0_2.bank_popup
  L7_2 = L6_2
  L6_2 = L6_2.resize
  L8_2 = L3_2.width
  L9_2 = L5_2.width
  L8_2 = L8_2 - L9_2
  L9_2 = L3_2.height
  L10_2 = L5_2.height
  L9_2 = L9_2 - L10_2
  L6_2(L7_2, L8_2, L9_2)
end

L9_1.show_bank_popup = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if not A2_2 or not A1_2 then
    return
  end
  L3_2 = A0_2.perk_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_perk_popup = L11_1
return L9_1
