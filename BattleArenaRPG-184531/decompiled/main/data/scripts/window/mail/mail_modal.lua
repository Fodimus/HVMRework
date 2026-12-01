local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.actions.special_actions"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.tab_bar"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.tab_page_base"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "mail_events_base"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/mail_events/window.layout"
  L2_2 = {}
  L3_2 = require
  L4_2 = "window.mail.mail_tab"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.mail = L3_2
  L3_2 = require
  L4_2 = "window.mail.actions_tab"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.actions = L3_2
  A0_2.tabs = L2_2
  L2_2 = A1_2.tab
  if not L2_2 then
    L3_2 = L9_1.check_inbox
    L3_2 = L3_2()
    if L3_2 then
      L2_2 = "mail"
    else
      L3_2 = L9_1.check_actions
      L3_2 = L3_2()
      if L3_2 then
        L2_2 = "actions"
      end
    end
  end
  if L2_2 == "chat" then
    L3_2 = L4_1.settings
    L3_2 = L3_2.global_chat_enabled
    if not L3_2 then
      L2_2 = nil
    end
  end
  L3_2 = assert
  L4_2 = A0_2.tabs
  L5_2 = L2_2 or L5_2
  if not L2_2 then
    L5_2 = "mail"
  end
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  A0_2.active = L3_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

L9_1.on_tab_click = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "page"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.page_container = L1_2
  L1_2 = L6_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.active
  L5_2 = L5_2.tab_name
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
  L1_2 = A0_2.popup
  if not L1_2 then
    L1_2 = L5_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/notification_popup.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L3_2 = {}
    L3_2.resizable = true
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.popup = L1_2
  end
  L1_2 = A0_2.tabs
  L1_2 = L1_2.chat
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "goto_chat"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_rules_button
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L3_1.instance
  L1_2 = L0_2
  L0_2 = L0_2.get_user_profile_data
  L2_2 = "unreaded_mails"
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    L0_2 = {}
  end
  L1_2 = L0_1.filter
  L2_2 = L0_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L3_1.instance
    L1_3 = L1_3.data_storage
    L2_3 = L1_3
    L1_3 = L1_3.exists_key
    L3_3 = "inbox"
    L4_3 = A0_3
    return L1_3(L2_3, L3_3, L4_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = #L0_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_daily
  L2_2 = L1_2
  L1_2 = L1_2.has_complete
  L3_2 = "inbox"
  L1_2 = 0 < L1_2 or L1_2
  return L1_2
end

L9_1.check_inbox = L10_1

function L10_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = L3_1.instance
  L1_2 = L0_2
  L0_2 = L0_2.get_user_profile_data
  L2_2 = "view_action_at"
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    L0_2 = {}
  end
  L1_2 = L2_1.get_all
  L1_2 = L1_2()
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    L7_2 = L0_2[L7_2]
    L8_2 = L6_2.active
    if L8_2 then
      if L7_2 then
        L8_2 = L6_2.start_at
        if not (L7_2 < L8_2) then
          goto lbl_30
        end
      end
      L8_2 = L6_2.def
      L8_2 = L8_2.window
      if L8_2 == "actions" then
        L8_2 = true
        return L8_2
      end
    end
    ::lbl_30::
  end
  L2_2 = L2_1.collection_vip
  L3_2 = L2_2
  L2_2 = L2_2.get
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L3_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.collection
    L4_2 = L3_2
    L3_2 = L3_2.vip_points_change_avail
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = L2_1.cyber_vip
  L4_2 = L3_2
  L3_2 = L3_2.get
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.cyber
    L5_2 = L4_2
    L4_2 = L4_2.vip_points_change_avail
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L9_1.check_actions = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.page_container
  A1_2.container = L2_2
  A0_2.active = A1_2
  L3_2 = A1_2
  L2_2 = A1_2.on_show
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_rules_button
  L2_2(L3_2)
  L2_2 = true
  return L2_2
end

L9_1.on_tab_change = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rules_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L9_1.update_rules_button = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.check_need_move = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
  L1_2 = A0_2.active
  L1_2 = L1_2.on_show_modal
  if L1_2 then
    L1_2 = A0_2.active
    L2_2 = L1_2
    L1_2 = L1_2.on_show_modal
    L3_2 = ...
    L1_2(L2_2, L3_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_rules_button
  L1_2(L2_2)
end

L9_1.on_show_modal = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.active
  L2_2 = L2_2.update
  if L2_2 then
    L2_2 = A0_2.active
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.update = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.tab_bar
  if L2_2 then
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.update_notifications
    L2_2(L3_2)
  end
end

L9_1.process_events = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = require
  L7_2 = "window.vip.vip_shop_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.drop_rewards
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = A4_2
  L13_2 = A5_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end

L9_1.drop_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.rules_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = TRSTR
  L3_2 = L3_2["islands.rules"]
  L4_2 = TRSTR
  L4_2 = L4_2["global_chat.rules"]
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L9_1.on_rules_btn_MouseButtonClick = L10_1
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.unreaded = false
  L2_2 = pairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    A0_2[L5_2] = L6_2
  end
  A0_2.height = 56
  A0_2.border = 3
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.on_click = L11_1

function L11_1(A0_2, A1_2)
end

L10_1.update_position = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unreaded
  if L1_2 then
    L1_2 = A0_2.layout
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "dot"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    A0_2.unreaded = false
    L1_2 = A0_2.window
    L1_2 = L1_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L10_1.mark_readed = L11_1
L9_1.element_class = L10_1
L11_1 = L0_1.class
L12_1 = L10_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2)
  local L1_2
  A0_2.height = 8
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.mark_readed = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.setup = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.update_content = L12_1
L9_1.space_class = L11_1
L12_1 = L0_1.class
L13_1 = L8_1
L12_1 = L12_1(L13_1)
L9_1.base_tab = L12_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = {}
  A0_2.animated_elements = L1_2
end

L12_1._init = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_elements
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.elements
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.layout = nil
  end
  L1_2 = {}
  A0_2.elements = L1_2
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.time = 0
  A0_2._inactive_time = 0
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = A0_2.elements
  L2_2 = #L2_2
  L2_2 = L2_2 == 0
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "empty_message"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L3_2 = not L2_2
  L1_2.visible = L3_2
  if L2_2 then
    return
  end
  L3_2 = 2
  L4_2 = ipairs
  L5_2 = A0_2.elements
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.window
    L8_2.window = L9_2
    L10_2 = L8_2
    L9_2 = L8_2.setup
    L11_2 = L1_2
    L9_2(L10_2, L11_2)
    L9_2 = L8_2.layout
    if L9_2 then
      L9_2 = L8_2.layout
      L10_2 = L9_2
      L9_2 = L9_2.eventMouseButtonClick
      
      function L11_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = L1_2
        L2_3 = L1_3
        L1_3 = L1_3.scrollToWidget
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
        L1_3 = L8_2
        L2_3 = L1_3
        L1_3 = L1_3.on_click
        L3_3 = A0_3
        L4_3 = L8_2.window
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L9_2(L10_2, L11_2)
    end
    L10_2 = L8_2
    L9_2 = L8_2.update_position
    L11_2 = L3_2
    L9_2(L10_2, L11_2)
    L9_2 = L8_2.height
    L3_2 = L3_2 + L9_2
  end
  L3_2 = L3_2 + 2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 454
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = L3_2
  L8_2 = L1_2.height
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L1_2.canvasSize = L4_2
  A0_2.scroll_widget = L1_2
end

L12_1.fill_elements = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.scroll_widget
  if L2_2 then
    L2_2 = A0_2.scroll_widget
    L2_2 = L2_2.scrollActive
    if L2_2 then
      A0_2._inactive_time = 0
    else
      L2_2 = A0_2._inactive_time
      if not L2_2 then
        L2_2 = 0
      end
      L2_2 = L2_2 + A1_2
      A0_2._inactive_time = L2_2
      L2_2 = A0_2._inactive_time
      if 0.5 < L2_2 then
        A0_2._inactive_time = 0
        L3_2 = A0_2
        L2_2 = A0_2.mark_visible_readed
        L2_2(L3_2)
      end
    end
  end
  L2_2 = A0_2.update_content
  if L2_2 then
    L2_2 = A0_2.time
    if not L2_2 then
      L2_2 = 0
    end
    L2_2 = L2_2 + A1_2
    A0_2.time = L2_2
    L2_2 = A0_2.time
    if 1 < L2_2 then
      L2_2 = A0_2.time
      L2_2 = L2_2 - 1
      A0_2.time = L2_2
      L3_2 = A0_2
      L2_2 = A0_2.update_elements
      L2_2(L3_2)
    end
  end
end

L12_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.scroll_widget
  L1_2 = L1_2.absoluteRect
  L2_2 = ipairs
  L3_2 = A0_2.elements
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.unreaded
    if L7_2 then
      L7_2 = L6_2.layout
      L7_2 = L7_2.absoluteRect
      L8_2 = L7_2.top
      L9_2 = L1_2.top
      if L8_2 >= L9_2 then
        L8_2 = L7_2.top
        L9_2 = L1_2.bottom
        L10_2 = L7_2.height
        L9_2 = L9_2 - L10_2
        if L8_2 < L9_2 then
          L9_2 = L6_2
          L8_2 = L6_2.mark_readed
          L8_2(L9_2)
          L8_2 = L7_1.current_scene
          L9_2 = L8_2
          L8_2 = L8_2.process_events
          L10_2 = {}
          L8_2(L9_2, L10_2)
          return
        end
      end
    end
  end
end

L12_1.mark_visible_readed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.elements
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update_content
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = #L1_2
  if 0 < L2_2 then
    L2_2 = ipairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L0_1.remove
      L8_2 = A0_2.elements
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.fill_elements
    L2_2(L3_2)
  end
end

L12_1.update_elements = L13_1
return L9_1
