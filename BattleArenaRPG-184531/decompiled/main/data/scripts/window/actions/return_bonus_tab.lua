local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()
L9_1.widgetType = 1
L9_1.size = 58

function L10_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._tab = A1_2
  L3_2 = A2_2.d
  A0_2.day = L3_2
  A0_2.def = A2_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/actions/return_bonus_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2._tab
    L2_3 = L1_3
    L1_3 = L1_3._on_button_click
    L3_3 = A1_2
    L4_3 = A0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "chest"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2._tab
    L2_3 = L1_3
    L1_3 = L1_3.on_chest_click
    L3_3 = A1_2
    L4_3 = A0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "skin"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2._tab
    L2_3 = L1_3
    L1_3 = L1_3.on_skin_click
    L3_3 = A1_2
    L4_3 = A0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
  return L3_2
end

L9_1.createWidget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "return_quest.day_"
  L5_2 = A0_2.day
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "return_quest.day_"
  L5_2 = A0_2.day
  L6_2 = ".descr"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.return_bonus
  L3_2 = A0_2.def
  L4_2 = L3_2.t
  if L4_2 == "skin" then
    L5_2 = L2_2
    L4_2 = L2_2.get_skin
    L6_2 = L3_2.f
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L1_1.skins
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = L6_1.get_skin_name
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L7_2 = TRSTR
    L8_2 = "hero."
    L9_2 = L5_2.hero_id
    L10_2 = ".name"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2 = L7_2[L8_2]
    L8_2 = " - "
    L9_2 = L6_2
    L6_2 = L7_2 .. L8_2 .. L9_2
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "text"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L11_2 = "return_quest.day_"
    L12_2 = A0_2.day
    L13_2 = ".descr"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2 = L10_2[L11_2]
    L9_2.skin_name = L6_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_icon
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_state
  L6_2 = L3_2.d
  L7_2 = L5_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2 == "ready"
  L5_2.visible = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "notification"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2 == "ready"
  L5_2.visible = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "status"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2 ~= "ready"
  L5_2.visible = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "status"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 == "complete" then
    L6_2 = TRSTR
    L6_2 = L6_2["quest.taken"]
    if L6_2 then
      goto lbl_106
    end
  end
  L6_2 = TRSTR
  L6_2 = L6_2["hero_skin.unlock_later"]
  ::lbl_106::
  L5_2.caption = L6_2
  L6_2 = L2_2
  L5_2 = L2_2.is_tomorow_day
  L7_2 = L5_1.instance
  L8_2 = L3_2.d
  L9_2 = L5_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "status"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["return_quest.tomorow_state"]
    L5_2.caption = L6_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 == "complete" then
    L6_2 = "#969696"
    if L6_2 then
      goto lbl_131
    end
  end
  L6_2 = "#ffffff"
  ::lbl_131::
  L5_2.colour = L6_2
end

L9_1.updateWidget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.return_bonus
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "skin"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "chest"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.visible = false
  L4_2.visible = false
  L5_2 = A0_2.def
  L6_2 = L5_2.t
  if L6_2 == "skin" then
    L3_2.visible = true
    L7_2 = L2_2
    L6_2 = L2_2.get_skin
    L8_2 = L5_2.f
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L1_1.skins
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L9_2 = L3_2
    L8_2 = L3_2.findSkinWidget
    L10_2 = "hero_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L3_1.get_avatar_image
    L10_2 = L7_2.icon
    L9_2 = L9_2(L10_2)
    L8_2.image = L9_2
    L9_2 = L3_2
    L8_2 = L3_2.findSkinWidget
    L10_2 = "hero_frame"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L6_1.skin_type_to_color
      L10_2 = L7_2.type
      L9_2 = L9_2(L10_2)
      L8_2.colour = L9_2
    end
    L10_2 = L3_2
    L9_2 = L3_2.setUserString
    L11_2 = "drop_to"
    L12_2 = "heroes"
    L9_2(L10_2, L11_2, L12_2)
  else
    L6_2 = A0_2.def
    L6_2 = L6_2.t
    if L6_2 == "legend_chest" then
      L4_2.visible = true
      L6_2 = images
      L6_2 = L6_2.icons
      L6_2 = L6_2.icon_chest_legend
      L4_2.image = L6_2
    end
  end
end

L9_1.update_icon = L10_1
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2)
  A0_2.window = A1_2
  A0_2.type = "return_bonus"
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "return_bonus_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.list = L1_2
  L1_2.delegate = A0_2
  L2_2 = A0_2.scroll
  if L2_2 then
    L2_2 = A0_2.scroll
    L1_2.scroll = L2_2
  else
    L1_2.scroll = 0
  end
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.items
  L3_2 = #L3_2
  if L3_2 == 0 then
    L1_2.visible = false
    L3_2 = TRSTR
    L3_2 = L3_2["quests.empty"]
    L2_2.caption = L3_2
    L2_2.visible = true
  else
    L1_2.visible = true
    L2_2.visible = false
  end
end

L10_1.activate = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.list
  L1_2 = L1_2.scroll
  A0_2.scroll = L1_2
  L1_2 = A0_2.list
  L1_2.visible = false
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L10_1.deactivate = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.list
  L2_2 = L1_2
  L1_2 = L1_2.redrawAllItems
  L1_2(L2_2)
end

L10_1.update_content = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.list
  L4_2 = L3_2
  L3_2 = L3_2.getIndexByWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.items
  L5_2 = L3_2 + 1
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.on_take_click
    L7_2 = A2_2
    L8_2 = L4_2
    L9_2 = A1_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L10_1._on_button_click = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.list
  L4_2 = L3_2
  L3_2 = L3_2.getIndexByWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.items
  L5_2 = L3_2 + 1
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A2_2
    L8_2 = TRSTR
    L8_2 = L8_2["chest.legend.name"]
    L5_2(L6_2, L7_2, L8_2)
  end
end

L10_1.on_chest_click = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.list
  L4_2 = L3_2
  L3_2 = L3_2.getIndexByWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.items
  L5_2 = L3_2 + 1
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = L5_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.actions
    L5_2 = L5_2.return_bonus
    L7_2 = L5_2
    L6_2 = L5_2.get_skin
    L8_2 = L4_2.def
    L8_2 = L8_2.f
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = {}
    L7_2.reward_id = L6_2
    L8_2 = L2_1.reward_type
    L8_2 = L8_2.skin
    L7_2.reward_type = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.show_reward_popup
    L10_2 = A2_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L10_1.on_skin_click = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.return_bonus
  L3_2 = L1_2
  L2_2 = L1_2.get_bonus_data
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.element_class
    L9_2 = A0_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.items
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L10_1.fill_data = L11_1

function L11_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L5_1.instance
  L1_2 = L0_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.return_bonus
  L2_2 = L1_2
  L1_2 = L1_2.has_complete
  L4_2 = L0_2
  L3_2 = L0_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L10_1.get_notification = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophy"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L1_2.visible = false
end

L10_1.on_show = L11_1
L10_1.element_class = L9_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L10_1.on_close = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L4_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.show_popup = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.sb_popup
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = A0_2.window
    L4_2 = L4_2.root
    L5_2 = "return_bonus"
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.sb_popup = L3_2
  end
  L3_2 = L8_1.get_reward_info
  L4_2 = A2_2
  L5_2 = nil
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.sb_popup
  L5_2 = L4_2
  L4_2 = L4_2.update_info
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.sb_popup
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L10_1.show_reward_popup = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2._lock_update
  if L4_2 then
    return
  end
  A0_2._lock_update = true
  L4_2 = L5_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.return_bonus
  L6_2 = A2_2.def
  L8_2 = L5_2
  L7_2 = L5_2.get_state
  L9_2 = L6_2.d
  L11_2 = L4_2
  L10_2 = L4_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2 = L5_2
  L8_2 = L5_2.is_active
  L8_2 = L8_2(L9_2)
  if not L8_2 or L7_2 ~= "ready" then
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["quantum_converter_heroes.unavailable"]
    L8_2(L9_2, L10_2, L11_2)
    A0_2._lock_update = nil
    return
  end
  L8_2 = L7_1.accept_action
  L9_2 = {}
  L9_2.action = "return_bonus"
  L8_2 = L8_2(L9_2)
  L10_2 = L4_2
  L9_2 = L4_2.execute_drop
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  A0_2._lock_update = nil
  if L9_2 then
    L11_2 = A0_2
    L10_2 = A0_2.update_content
    L10_2(L11_2)
    L10_2 = {}
    L11_2 = "return_bonus"
    L12_2 = L6_2.d
    L10_2.k1 = L12_2
    L10_2[1] = L11_2
    L11_2 = L6_1.stat_rewards
    L12_2 = L8_2.rewards
    L13_2 = L10_2
    L14_2 = {}
    L14_2.mechanics = "return_bonus"
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = L8_2.chests
    L11_2 = L11_2[1]
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.take_chest_reward
      L13_2 = A1_2
      L14_2 = L8_2
      L15_2 = L9_2
      L11_2(L12_2, L13_2, L14_2, L15_2)
    else
      L11_2 = L3_1.drop_rewards_widget
      L13_2 = A3_2
      L12_2 = A3_2.findWidget
      L14_2 = "skin"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
    end
  end
end

L10_1.on_take_click = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  L5_2 = A1_2.absolutePosition
  L5_2 = L5_2.left
  L6_2 = A1_2.absolutePosition
  L6_2 = L6_2.top
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A2_2.chests
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.scale = 0.5
  L6_2.chest_pos = L4_2
  L7_2 = L5_2.type
  L6_2.type = L7_2
  L6_2.resource_name = ""
  L7_2 = L5_2.level
  L6_2.league = L7_2
  L7_2 = L5_2.rewards
  L8_2 = require
  L9_2 = "window.season_battle.battle_pass_chest_opening_modal"
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2
  L10_2 = L6_2
  L11_2 = {}
  L12_2 = L7_2
  L11_2[1] = L12_2
  L12_2 = A3_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.show
  L10_2(L11_2)
end

L10_1.take_chest_reward = L11_1
return L10_1
