local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.base_chat_tab"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.mail.global_chat_controller"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.mail.select_chat_region_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L5_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/mail_events/chat_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L6_1
  L3_2 = "global"
  L2_2 = L2_2(L3_2)
  A0_2.chat_controller = L2_2
  A1_2.need_keyboard = true
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.join_rooms
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_post_btn
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.is_china_build
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.hide_language_panel
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.setup_language
    L1_2(L2_2)
  end
  L1_2 = A0_2.scroll_w
  if L1_2 then
    L1_2 = A0_2.scroll_w
    L2_2 = L1_2
    L1_2 = L1_2.scrollToLast
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.create_popups
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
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
  L1_2 = L1_2(L2_2)
  A0_2.common_popup = L1_2
end

L10_1.create_popups = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.common_popup
  if L1_2 then
    L1_2 = A0_2.common_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L8_1.get_regions
  L1_2 = L1_2()
  L2_2 = L1_1.instance
  L2_2 = L2_2.global_chat
  L2_2 = L2_2.language
  L3_2 = nil
  L4_2 = 1
  L5_2 = #L1_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L1_2[L7_2]
    L8_2 = L8_2.loc
    if L8_2 == L2_2 then
      L3_2 = L1_2[L7_2]
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "language_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.name
  L4_2.caption = L5_2
end

L10_1.setup_language = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "language_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L10_1.hide_language_panel = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_post_btn
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.global_chat_banned
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = L1_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.chat
    L2_2 = L1_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L4_2 = L1_2
    L3_2 = L1_2.can_post
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "post_button"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_controls_enabled
    L5_2 = L5_2(L6_2)
    L4_2.enabled = L5_2
    if L3_2 then
      L5_2 = TRSTR
      L5_2 = L5_2["chat.post_button"]
      L4_2.caption = L5_2
    else
      L5_2 = TRSTR
      L5_2 = L5_2["chat.buy"]
      L4_2.caption = L5_2
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "messages_left"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["chat.messages_left"]
    L10_2 = L1_2
    L9_2 = L1_2.messages_left
    L11_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.count = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "post_button"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.enabled = false
    L2_2 = TRSTR
    L2_2 = L2_2["chat.post_button"]
    L1_2.caption = L2_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "messages_left"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.caption = ""
  end
end

L10_1.setup_post_btn = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.set_controls_enable
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_post_btn
  L2_2(L3_2)
end

L10_1.set_controls_enable = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L3_1.chat_message
  L3_2 = {}
  L3_2.type = "global"
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    A0_2.update_time = 1
    L3_2 = A0_2.chat_controller
    L4_2 = L3_2
    L3_2 = L3_2.send_message
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.setup_post_btn
    L3_2(L4_2)
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = "global_chat"
    L6_2 = {}
    L7_2 = "send_message"
    L8_2 = tostring
    L9_2 = L1_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.get_vip_level_settings
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2.level
    L8_2 = L8_2(L9_2)
    L6_2.k3 = L8_2
    L8_2 = L1_1.instance
    L8_2 = L8_2.global_chat
    L8_2 = L8_2.language
    L6_2.type = L8_2
    L6_2[1] = L7_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L10_1.do_send = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_post_btn
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "post_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.enabled
  if L3_2 then
    L3_2 = L1_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.chat
    L4_2 = L3_2
    L3_2 = L3_2.can_post
    L5_2 = L1_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L3_2 = L10_1.baseclass
      L3_2 = L3_2.on_post_button_MouseButtonClick
      L4_2 = A0_2
      L3_2(L4_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.buy_messages_mb
      L3_2(L4_2)
    end
  else
    L4_2 = A0_2
    L3_2 = A0_2.on_post_button_bg_MouseButtonClick
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L10_1.on_post_button_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.chat_messages_cost
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  if L1_2 > L2_2 then
    L3_2 = L4_1.need_more_gems
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["chat.need_gems"]
    L4_2.text_format = L5_2
    L4_2.cost = L1_2
    L3_2(L4_2)
    return
  end
  L3_2 = L7_1.show
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["chat.buy_messages"]
  L4_2.caption = L5_2
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["chat.buy_messages_text"]
  L8_2 = L1_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.chat
  L9_2 = L8_2
  L8_2 = L8_2.get_limit
  L8_2 = L8_2(L9_2)
  L6_2.count = L8_2
  L6_2.cost = L1_2
  L8_2 = TRSTR
  L8_2 = L8_2.icon_gems
  L6_2.resource = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.text = L5_2
  L5_2 = {}
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L3_1.chat_buy_message
    L1_3 = {}
    L0_3 = L0_3(L1_3)
    L1_3 = L1_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.setup_post_btn
      L1_3(L2_3)
      L1_3 = application
      L1_3 = L1_3.stat
      L2_3 = L1_3
      L1_3 = L1_3.spent
      L3_3 = {}
      L3_3.currency = "gems"
      L4_3 = L1_2
      L3_3.amount = L4_3
      L4_3 = {}
      L5_3 = "global_chat"
      L4_3.k1 = "messages_purchase"
      L6_3 = L1_1.instance
      L6_3 = L6_3.global_chat
      L6_3 = L6_3.language
      L4_3.k2 = L6_3
      L6_3 = tostring
      L7_3 = L1_1.instance
      L7_3 = L7_3.model
      L7_3 = L7_3.user
      L8_3 = L7_3
      L7_3 = L7_3.get_vip_level_settings
      L7_3 = L7_3(L8_3)
      L7_3 = L7_3.level
      L6_3 = L6_3(L7_3)
      L4_3.k3 = L6_3
      L4_3[1] = L5_3
      L3_3.mechanics = L4_3
      L4_3 = L1_1.instance
      L4_3 = L4_3.model
      L4_3 = L4_3.user
      L4_3 = L4_3.resources
      L4_3 = L4_3.gems
      L3_3.value = L4_3
      L1_3(L2_3, L3_3)
    end
  end
  
  L5_2.on = L6_2
  L4_2.ok = L5_2
  L5_2 = {}
  L5_2.red = true
  L4_2.cancel = L5_2
  L3_2(L4_2)
end

L10_1.buy_messages_mb = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L4_2 = A1_2.my_msg
    if not L4_2 then
      L4_2 = A1_2.user_id
      L5_2 = L1_1.instance
      L5_2 = L5_2.user_id
      if L4_2 ~= L5_2 then
        goto lbl_12
      end
    end
  end
  do return end
  ::lbl_12::
  L4_2 = A1_2.user_id
  if not L4_2 then
    return
  end
  L4_2 = require
  L5_2 = "window.player_info_modal"
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.load_and_show
  L5_2 = A1_2.user_id
  L6_2 = {}
  L6_2.from_global_chat = true
  L7_2 = A1_2.text
  L6_2.message_global_chat = L7_2
  L6_2.messages = A2_2
  L6_2.room = A3_2
  L4_2(L5_2, L6_2)
end

L10_1.on_user_click = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = A1_2.user_id
    if L2_2 then
      L2_2 = A1_2.user_id
      L3_2 = L1_1.instance
      L3_2 = L3_2.user_id
      if L2_2 ~= L3_2 then
        goto lbl_12
      end
    end
  end
  do return end
  ::lbl_12::
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.global_chat_banned
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L1_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.chat
    L3_2 = L2_2
    L2_2 = L2_2.can_post
    L4_2 = L1_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    if L2_2 then
      L2_2 = L10_1.baseclass
      L2_2 = L2_2.on_message_click
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    else
      L3_2 = A0_2
      L2_2 = A0_2.buy_messages_mb
      L2_2(L3_2)
    end
  end
end

L10_1.on_message_click = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.hide_pointers
  L1_2(L2_2)
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = L1_1.instance
    L0_3 = L0_3.global_chat
    L0_3 = L0_3.language
    L1_3 = L8_1
    L1_3 = L1_3()
    L2_3 = A0_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "language_hex"
    L2_3 = L2_3(L3_3, L4_3)
    
    function L3_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4
      L1_4 = A0_4.root
      L2_4 = MyGUI
      L2_4 = L2_4.IntPoint
      L3_4 = L2_3.absolutePosition
      L3_4 = L3_4.left
      L4_4 = L2_3.absolutePosition
      L4_4 = L4_4.top
      L5_4 = A0_4.root
      L5_4 = L5_4.size
      L5_4 = L5_4.height
      L4_4 = L4_4 - L5_4
      L2_4 = L2_4(L3_4, L4_4)
      L1_4.position = L2_4
    end
    
    L1_3.center_root = L3_3
    L4_3 = L1_3
    L3_3 = L1_3.show
    L3_3(L4_3)
    L4_3 = L1_3
    L3_3 = L1_3.wait_close
    L3_3(L4_3)
    L3_3 = L1_3.localization
    L4_3 = L3_3.loc
    if L0_3 ~= L4_3 then
      L5_3 = L1_1.instance
      L5_3 = L5_3.global_chat
      L6_3 = L5_3
      L5_3 = L5_3.change_language
      L7_3 = L4_3
      L5_3(L6_3, L7_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.leave_room
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.setup_language
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.join_rooms
      L5_3(L6_3)
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.send_event
      L7_3 = "global_chat"
      L8_3 = {}
      L9_3 = "region_change"
      L10_3 = tostring
      L11_3 = L1_1.instance
      L11_3 = L11_3.model
      L11_3 = L11_3.user
      L12_3 = L11_3
      L11_3 = L11_3.get_vip_level_settings
      L11_3 = L11_3(L12_3)
      L11_3 = L11_3.level
      L10_3 = L10_3(L11_3)
      L8_3.k3 = L10_3
      L8_3.type = L0_3
      L8_3.sub_type = L4_3
      L8_3[1] = L9_3
      L5_3(L6_3, L7_3, L8_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L10_1.on_change_language_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.global_chat_banned
  L2_2, L3_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = true
    L5_2 = L1_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L5_2 = L2_2 - L5_2
    if L5_2 < 0 then
      L5_2 = 0
    elseif 31536000 < L5_2 then
      L4_2 = false
    end
    if L3_2 and L3_2 ~= "" then
      L6_2 = TRSTR
      L7_2 = "chat.you_are_banned.by_"
      L8_2 = string
      L8_2 = L8_2.lower
      L9_2 = L3_2
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 .. L8_2
      L6_2 = L6_2[L7_2]
      if L6_2 then
        goto lbl_34
      end
    end
    L6_2 = TRSTR
    L6_2 = L6_2["chat.you_are_banned"]
    ::lbl_34::
    if L4_2 then
      L7_2 = require
      L8_2 = "utils.time"
      L7_2 = L7_2(L8_2)
      L8_2 = L6_2
      L9_2 = [[

#5cc6ff]]
      L10_2 = L7_2.timediff_tostring
      L11_2 = L5_2
      L12_2 = true
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = "#ffffff"
      L6_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    end
    L7_2 = A0_2.common_popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A1_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L10_1.on_post_button_bg_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.update_counters = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.update = L11_1
return L10_1
