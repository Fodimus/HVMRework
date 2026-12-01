local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.tab_bar"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tab_page_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.player_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.context"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.constants"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L2_1
L14_1 = L14_1(L15_1)
L14_1.name = "historty_modal"
L15_1 = {}
L15_1.level = 0
L15_1.vip_level = 0
L16_1 = L0_1.class
L17_1 = L4_1
L16_1 = L16_1(L17_1)

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  A0_2.root = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.scroll = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L16_1.getItemsCount = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L16_1.getItemData = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/islands/history_cell.layout"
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

L16_1.createWidget = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "player"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "win-left"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "win-right"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "action-btn"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "text"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "loot-container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "text_save"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A2_2.type
  L12_2 = L13_1.islands_record
  L12_2 = L12_2.save
  L11_2 = L11_2 == L12_2
  L10_2.visible = L11_2
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "loot-caption"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A2_2.type
  L12_2 = L13_1.islands_record
  L12_2 = L12_2.save
  L11_2 = L11_2 ~= L12_2
  L10_2.visible = L11_2
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = A2_2.rewards
  if L10_2 then
    L10_2 = next
    L11_2 = A2_2.rewards
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = A2_2.type
      L11_2 = L13_1.islands_record
      L11_2 = L11_2.save
      if L10_2 ~= L11_2 then
        L10_2 = L6_1.fill_loot
        L11_2 = L9_2
        L12_2 = A2_2.rewards
        L10_2(L11_2, L12_2)
      end
    end
  end
  L10_2 = A2_2.type
  L11_2 = L13_1.islands_record
  L11_2 = L11_2.resource
  if L10_2 == L11_2 then
    L10_2 = TRSTR
    L10_2 = L10_2["islands.history.loot"]
    L3_2.caption = L10_2
    L4_2.visible = false
    L5_2.visible = false
    L6_2.visible = false
    L7_2.visible = false
    L10_2 = TRSTR
    L10_2 = L10_2["islands.history.text_loot"]
    L8_2.caption = L10_2
    L10_2 = A0_2.window
    L11_2 = L10_2
    L10_2 = L10_2.setup_icon
    L12_2 = A1_2
    L10_2(L11_2, L12_2)
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "tower_img"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = true
  else
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "tower_img"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
    L10_2 = A2_2.user
    if L10_2 then
      L10_2 = A2_2.user
      L10_2 = L10_2.name
      if L10_2 then
        goto lbl_100
      end
    end
    L10_2 = TRSTR
    L10_2 = L10_2.default_user_name
    ::lbl_100::
    L11_2 = L12_1.get_name_or_banned_name
    L12_2 = L10_2
    L13_2 = false
    L11_2 = L11_2(L12_2, L13_2)
    L10_2 = L11_2
    L11_2 = A2_2.user
    if L11_2 then
      L11_2 = A2_2.user
      L12_2 = A2_2.uid
      L11_2.uid = L12_2
    end
    L3_2.caption = L10_2
    L11_2 = L5_1.fill_player_cell
    L12_2 = L4_2
    L13_2 = A2_2.user
    if not L13_2 then
      L13_2 = L15_1
    end
    L11_2(L12_2, L13_2)
    L4_2.visible = true
    L11_2 = A2_2.type
    L12_2 = L13_1.islands_record
    L12_2 = L12_2.attack
    if L11_2 == L12_2 then
      L7_2.visible = false
      L5_2.visible = false
      L6_2.visible = true
      L11_2 = "#ffff00"
      L12_2 = TRSTR
      L12_2 = L12_2.VICTORY
      L11_2 = L11_2 .. L12_2
      L6_2.caption = L11_2
      L11_2 = L0_1.format
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2["islands.history.text_attack"]
      L12_2.user_name = L10_2
      L12_2[1] = L13_2
      L11_2 = L11_2(L12_2)
      L8_2.caption = L11_2
    else
      L11_2 = A2_2.type
      L12_2 = L13_1.islands_record
      L12_2 = L12_2.revenge
      if L11_2 == L12_2 then
        L5_2.visible = false
        L7_2.visible = false
        L6_2.visible = true
        L11_2 = "#ffff00"
        L12_2 = TRSTR
        L12_2 = L12_2.VICTORY
        L11_2 = L11_2 .. L12_2
        L6_2.caption = L11_2
        L11_2 = L0_1.format
        L12_2 = {}
        L13_2 = TRSTR
        L13_2 = L13_2["islands.history.text_revenge"]
        L12_2.user_name = L10_2
        L12_2[1] = L13_2
        L11_2 = L11_2(L12_2)
        L8_2.caption = L11_2
      else
        L11_2 = A2_2.type
        L12_2 = L13_1.islands_record
        L12_2 = L12_2.save
        if L11_2 == L12_2 then
          L7_2.visible = true
          L11_2 = A2_2.answered
          L11_2 = not L11_2 and L11_2
          L7_2.stateSelected = L11_2
          L5_2.visible = true
          L6_2.visible = false
          L11_2 = "#ffff00"
          L12_2 = TRSTR
          L12_2 = L12_2.VICTORY
          L11_2 = L11_2 .. L12_2
          L5_2.caption = L11_2
          L8_2.caption = ""
        else
          L11_2 = A2_2.type
          L12_2 = L13_1.islands_record
          L12_2 = L12_2.looted
          if L11_2 == L12_2 then
            L7_2.visible = true
            L11_2 = A2_2.answered
            L11_2 = not L11_2 and L11_2
            L7_2.stateSelected = L11_2
            L5_2.visible = true
            L6_2.visible = false
            L11_2 = "#aaaaaa"
            L12_2 = TRSTR
            L12_2 = L12_2.FAILED
            L11_2 = L11_2 .. L12_2
            L5_2.caption = L11_2
            L11_2 = L0_1.format
            L12_2 = {}
            L13_2 = TRSTR
            L13_2 = L13_2["islands.history.text_looted"]
            L12_2.user_name = L10_2
            L12_2[1] = L13_2
            L11_2 = L11_2(L12_2)
            L8_2.caption = L11_2
          else
            L11_2 = A2_2.type
            L12_2 = L13_1.islands_record
            L12_2 = L12_2.revenge_looted
            if L11_2 == L12_2 then
              L7_2.visible = false
              L5_2.visible = false
              L6_2.visible = true
              L11_2 = "#aaaaaa"
              L12_2 = TRSTR
              L12_2 = L12_2.FAILED
              L11_2 = L11_2 .. L12_2
              L6_2.caption = L11_2
              L11_2 = L0_1.format
              L12_2 = {}
              L13_2 = TRSTR
              L13_2 = L13_2["islands.history.text_revenge_looted"]
              L12_2.user_name = L10_2
              L12_2[1] = L13_2
              L11_2 = L11_2(L12_2)
              L8_2.caption = L11_2
            end
          end
        end
      end
    end
  end
  L10_2 = L11_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.server_time
  L10_2 = L10_2(L11_2)
  L11_2 = A2_2.at
  L10_2 = L10_2 - L11_2
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "time"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["mail.time_ago_format"]
  L15_2 = L1_1.timediff_tostring
  L16_2 = L10_2
  L17_2 = true
  L15_2 = L15_2(L16_2, L17_2)
  L13_2.time = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L12_2 = L7_2
  L11_2 = L7_2.eventMouseButtonClick
  
  function L13_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.on_revenge_click
    L3_3 = A2_2
    L4_3 = A0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L11_2(L12_2, L13_2)
end

L16_1.updateWidget = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.items = L1_2
end

L16_1.fill_data = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.on_hide = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_notification
  L1_2(L2_2)
  L1_2 = A0_2.scroll
  if L1_2 then
    L1_2 = A0_2.scroll
    L1_2.delegate = A0_2
  end
end

L16_1.update_data = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = next
  L4_2 = A0_2.items
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2
  L2_2.visible = L3_2
  L3_2 = TRSTR
  L4_2 = "islands.history.empty_list_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
end

L16_1.fill_empty_label = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.setup_notification = L17_1
L17_1 = L0_1.class
L18_1 = L16_1
L17_1 = L17_1(L18_1)

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands_history
  L2_2 = L1_2
  L1_2 = L1_2.get_loot_events
  L1_2 = L1_2(L2_2)
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_empty_label
  L3_2 = "loot"
  L1_2(L2_2, L3_2)
end

L17_1.fill_data = L18_1
L18_1 = L0_1.class
L19_1 = L16_1
L18_1 = L18_1(L19_1)

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "view_islands_history"
  L4_2 = L11_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands_history
  L2_2 = L1_2
  L1_2 = L1_2.get_defend_events
  L1_2 = L1_2(L2_2)
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_empty_label
  L3_2 = "defense"
  L1_2(L2_2, L3_2)
end

L18_1.fill_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_need_notification
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "notification_defense"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "notification_defense"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
end

L18_1.setup_notification = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L11_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "view_islands_history"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = A0_2.items
  if not L3_2 then
    L3_2 = L11_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.islands_history
    L4_2 = L3_2
    L3_2 = L3_2.get_defend_events
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = {}
    end
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L1_2 then
      if not L1_2 then
        goto lbl_28
      end
      L7_2 = L6_2.at
      if not (L1_2 < L7_2) then
        goto lbl_28
      end
    end
    L7_2 = true
    do return L7_2 end
    ::lbl_28::
  end
  L2_2 = false
  return L2_2
end

L18_1.get_need_notification = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/islands/history_window.layout"
  L1_2 = {}
  L2_2 = L17_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.loot = L2_2
  L2_2 = L18_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.defense = L2_2
  A0_2.tabs = L1_2
end

L14_1._init = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = "loot"
  L2_2 = L3_1
  L3_2 = A0_2
  L4_2 = "tabs_panel"
  L5_2 = A0_2.tabs
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tab_bar = L2_2
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.update_notifications
  L2_2(L3_2)
  L2_2 = L9_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  A0_2.revenge_popup = L2_2
end

L14_1.on_show = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "tower_img"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L10_1.load_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/scenes/islands/map/tower.nxa"
  L5_2.scale = 0.23
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  A0_2.skeleton = L4_2
  L5_2 = A0_2.skeleton
  L5_2 = L5_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "Idle"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = 30
  L7_2 = 60
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L4_2.transform
  L6_2.Translate = L5_2
  L3_2.object = L2_2
  L7_2 = L2_2
  L6_2 = L2_2.AddObject
  L8_2 = L4_2.container
  L6_2(L7_2, L8_2)
end

L14_1.setup_icon = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.update_data
    L2_2(L3_2)
  end
end

L14_1.on_show_modal = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "historty_modal:on_revenge_click"
  L5_2 = A1_2.uid
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.answered
  if L3_2 then
    L3_2 = A0_2.revenge_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["islands.history.revenge_popup"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A1_2.uid
  if not L3_2 then
    return
  end
  L3_2 = L11_1.instance
  L4_2 = L7_1
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["pvp_arena.opponent_searching"]
  L5_2.text = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L3_2.islands
    L1_3 = L0_3
    L0_3 = L0_3.revenge
    L2_3 = A1_2.id
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
    if not L0_3 then
      L1_3 = L8_1.show
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3["islands.find_failed"]
      L2_3.text = L3_3
      L1_3(L2_3)
      return
    end
    L1_3 = require
    L2_3 = "ui.scene_manager"
    L1_3 = L1_3(L2_3)
    L3_3 = L1_3
    L2_3 = L1_3.present
    L4_3 = "IslandsRevengeScene"
    L2_3(L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
end

L14_1.on_revenge_click = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.revenge_popup
  if L1_2 then
    L1_2 = A0_2.revenge_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L19_1
return L14_1
