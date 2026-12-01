local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.chat_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tab_page_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.chat.message_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.mail.global_chat_controller"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.busy_indicator"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L4_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.update_time = 0
  A0_2.tab_name = "chat"
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.busy = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.empty_message = L1_2
  L1_2 = A0_2.empty_message
  L1_2.visible = false
  A0_2._save_time_state = nil
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.scroll_w = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "message_edit"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.enabled = true
  L3_2 = L1_2
  L2_2 = L1_2.setProperty
  L4_2 = "Placeholder"
  L5_2 = TRSTR
  L5_2 = L5_2["chat.write_message"]
  L2_2(L3_2, L4_2, L5_2)
  L1_2.visible = false
  L3_2 = A0_2
  L2_2 = A0_2.create_popups
  L2_2(L3_2)
  L2_2 = A0_2.scroll_w
  L3_2 = L2_2
  L2_2 = L2_2.scrollBegin
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    A0_2._save_time_state = nil
    L2_3 = A0_2.msg_popup
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.hide_pointers
    L2_3(L3_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scroll_w
  L3_2 = L2_2
  L2_2 = L2_2.scrollComplete
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.chat_controller
    L3_3 = L2_3
    L2_3 = L2_3.on_list_scroll_complete
    L4_3 = A0_2._save_time_state
    L2_3(L3_3, L4_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_pointers
    L2_3(L3_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.chat_controller
  L3_2 = L2_2
  L2_2 = L2_2.attach
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.popups
  if not L1_2 then
    L1_2 = {}
    L2_2 = {}
    
    function L3_2()
      local L0_3, L1_3
      A0_2._save_time_state = true
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.hide_pointers
      L0_3(L1_3)
      L0_3 = A0_2.scroll_w
      L1_3 = L0_3
      L0_3 = L0_3.scrollToLast
      L0_3(L1_3)
    end
    
    L2_2.action = L3_2
    L1_2.scroll_to_last = L2_2
    L2_2 = pairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = MyGUI
      L7_2 = L7_2.LayoutManager
      L7_2 = L7_2.getInstancePtr
      L7_2 = L7_2()
      L8_2 = L7_2
      L7_2 = L7_2.loadLayout
      L9_2 = "ui/guild/chat_baloon.layout"
      L10_2 = ""
      L11_2 = A0_2.root
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = L7_2[1]
      L9_2 = L7_2
      L8_2 = L7_2.eventMouseButtonClick
      L10_2 = L6_2.action
      if not L10_2 then
        function L10_2()
          local L0_3, L1_3, L2_3, L3_3
          
          L0_3 = L6_2.idx
          L6_2.idx = nil
          if L0_3 then
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.hide_pointers
            L1_3(L2_3)
            L1_3 = A0_2.scroll_w
            L2_3 = L1_3
            L1_3 = L1_3.scrollTo
            L3_3 = L0_3
            L1_3(L2_3, L3_3)
          end
        end
      end
      L8_2(L9_2, L10_2)
      L8_2 = L2_1
      L9_2 = L7_2
      L10_2 = {}
      L10_2.resizable = true
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.popup = L8_2
      L8_2 = string
      L8_2 = L8_2.match
      L9_2 = A0_2.scroll_w
      L10_2 = L9_2
      L9_2 = L9_2.getUserString
      L11_2 = "HintPosition_"
      L12_2 = L5_2
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = "(%d+) (%d+)"
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      L10_2 = MyGUI
      L10_2 = L10_2.IntPoint
      L11_2 = A0_2.scroll_w
      L11_2 = L11_2.absoluteLeft
      L11_2 = L11_2 + L8_2
      L12_2 = A0_2.scroll_w
      L12_2 = L12_2.absoluteTop
      L12_2 = L12_2 + L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L6_2.pos = L10_2
    end
    A0_2.popups = L1_2
    L2_2 = L3_1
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
    L4_2 = {}
    L4_2.resizable = true
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.msg_popup = L2_2
  end
end

L9_1.create_popups = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._buttons_enabled = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "post_button"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = A1_2
  L2_2 = A0_2.scroll_w
  if L2_2 then
    L2_2 = A0_2.scroll_w
    L2_2.enabled = A1_2
  end
end

L9_1.set_controls_enable = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._buttons_enabled
  return L1_2
end

L9_1.get_controls_enabled = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.join_rooms
  L1_2(L2_2)
end

L9_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.is_connected
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.window
  L1_2 = L1_2._next_modal
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.hide_pointers
    L1_2(L2_2)
    return
  end
  L1_2 = os
  L1_2 = L1_2.timems
  L1_2 = L1_2()
  A0_2._need_show_pointers = L1_2
end

L9_1.show_pointers = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.popups
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.popup
    L7_2 = L6_2
    L6_2 = L6_2.hide
    L6_2(L7_2)
  end
  A0_2._need_show_pointers = nil
end

L9_1.hide_pointers = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._need_show_pointers
  if not L1_2 then
    return
  end
  L1_2 = os
  L1_2 = L1_2.timems
  L1_2 = L1_2()
  L2_2 = A0_2._need_show_pointers
  L1_2 = L1_2 - L2_2
  if L1_2 < 500 then
    return
  end
  A0_2._need_show_pointers = nil
  L3_2 = A0_2
  L2_2 = A0_2.do_show_pointers
  L2_2(L3_2)
end

L9_1.process_show_pointers = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.scroll_w
  L1_2 = L1_2.lastVisible
  L2_2 = A0_2.chat_controller
  L3_2 = L2_2
  L2_2 = L2_2.get_last_new_messages
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2.popups
  L4_2 = L4_2.scroll_to_last
  L4_2.idx = L2_2
  if L2_2 then
    L4_2 = A0_2.popups
    L4_2 = L4_2.scroll_to_last
    L5_2 = nil
    if 0 < L3_2 then
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["chat.goto_new_messages_format"]
      L7_2.count = L3_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2 = L6_2
    else
      L6_2 = TRSTR
      L5_2 = L6_2["chat.goto_last_messages"]
    end
    L6_2 = L4_2.popup
    L7_2 = L6_2
    L6_2 = L6_2.show
    L8_2 = L4_2.popup
    L9_2 = L8_2
    L8_2 = L8_2.get_baloon_pos_point
    L10_2 = L4_2.pos
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L9_1.do_show_pointers = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = A1_2.my_msg
    if not L2_2 then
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
  L2_2 = A1_2.user_id
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.player_info_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.load_and_show
  L3_2 = A1_2.user_id
  L2_2(L3_2)
end

L9_1.on_user_click = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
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
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "chat_tab:on_user_message_click"
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "message_edit"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["chat.user.address_to"]
  L6_2 = A1_2.user_name
  L4_2.user_name = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L4_2 = MyGUI
  L4_2 = L4_2.InputManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.setKeyFocusWidget
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

L9_1.on_message_click = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.store_last_message
  L1_2(L2_2)
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.attach
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.leave_room
  L1_2(L2_2)
  L1_2 = A0_2.msg_popup
  if L1_2 then
    L1_2 = A0_2.msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L9_1.on_close = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.store_last_message
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.hide_pointers
  L1_2(L2_2)
  L1_2 = A0_2.chat_controller
  L1_2.unread = 0
  L2_2 = A0_2
  L1_2 = A0_2.update_counters
  L1_2(L2_2)
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.on_background
  L1_2(L2_2)
  L1_2 = A0_2.msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L9_1.on_hide = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.update_time
  L2_2 = L2_2 + A1_2
  A0_2.update_time = L2_2
  L2_2 = A0_2._connecting_popup
  if L2_2 then
    L2_2 = A0_2.chat_controller
    L3_2 = L2_2
    L2_2 = L2_2.is_connected
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2._connecting_popup
      L3_2 = L2_2
      L2_2 = L2_2.hide
      L2_2(L3_2)
      A0_2._connecting_popup = nil
      L3_2 = A0_2
      L2_2 = A0_2.set_controls_enable
      L4_2 = true
      L2_2(L3_2, L4_2)
      L3_2 = A0_2
      L2_2 = A0_2.update_history
      L2_2(L3_2)
      L2_2 = A0_2.scroll_w
      if L2_2 then
        L2_2 = A0_2.scroll_w
        L3_2 = L2_2
        L2_2 = L2_2.scrollToLast
        L4_2 = true
        L2_2(L3_2, L4_2)
      end
      L2_2 = A0_2.empty_message
      L3_2 = A0_2.chat_controller
      L4_2 = L3_2
      L3_2 = L3_2.is_empty
      L3_2 = L3_2(L4_2)
      L2_2.visible = L3_2
    end
    return
  end
  L2_2 = A0_2.chat_controller
  L3_2 = L2_2
  L2_2 = L2_2.update_unread
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.update_time
  if 1 < L2_2 then
    L2_2 = A0_2.chat_controller
    L3_2 = L2_2
    L2_2 = L2_2.update_times
    L2_2(L3_2)
    L2_2 = A0_2.empty_message
    L3_2 = A0_2.chat_controller
    L4_2 = L3_2
    L3_2 = L3_2.is_empty
    L3_2 = L3_2(L4_2)
    L2_2.visible = L3_2
    A0_2.update_time = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.process_show_pointers
  L2_2(L3_2)
end

L9_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.update_history
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_counters
  L1_2(L2_2)
  A0_2.history_ready = true
end

L9_1.update_history = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.chat_controller
  if L1_2 then
    L1_2 = A0_2.chat_controller
    L1_2 = L1_2.room
    if not L1_2 then
      L1_2 = A0_2.chat_controller
      L2_2 = L1_2
      L1_2 = L1_2.join_room
      L1_2(L2_2)
    end
  end
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.is_connected
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.history_ready
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.update_history
      L1_2(L2_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.update_counters
      L1_2(L2_2)
    end
  end
end

L9_1.inactive_chat_update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.is_connected
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.chat_controller
    L2_2 = L1_2
    L1_2 = L1_2.update_messages_data
    L1_2(L2_2)
  end
end

L9_1.process_events = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.join_room
  L1_2(L2_2)
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.is_connected
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.busy
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.set_controls_enable
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.busy
    A0_2._connecting_popup = L1_2
  else
    L2_2 = A0_2
    L1_2 = A0_2.set_controls_enable
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.history_ready
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.update_history
      L1_2(L2_2)
    end
  end
end

L9_1.join_rooms = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.leave_room
  L1_2(L2_2)
  L1_2 = A0_2.scroll_w
  if L1_2 then
    L1_2 = A0_2.scroll_w
    L2_2 = L1_2
    L1_2 = L1_2.scrollToLast
    L1_2(L2_2)
  end
end

L9_1.leave_room = L10_1

function L10_1(A0_2, ...)
  local L1_2
end

L9_1.setup_duel_icon = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[chat_tab]"
  L3_2 = "on_connection_lost"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.busy
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_controls_enable
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.busy
  A0_2._connecting_popup = L1_2
end

L9_1.on_connection_lost = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L5_1.create_message
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L9_1.create_message = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.setup_cell
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.setup_message = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.update_time_label
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2.msg_type
  if L3_2 then
    L3_2 = A2_2.msg_type
    if L3_2 == "red_envelope" then
      L3_2 = L5_1.update_second_timer
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L9_1.update_time_label = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.chat_controller
  L1_2 = L1_2.unread
  L1_2 = 0 < L1_2
  return L1_2
end

L9_1.get_need_notification = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "notification_chat"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.chat_controller
  L2_2 = L2_2.unread
  L3_2 = 0 < L2_2
  L1_2.visible = L3_2
  if 99 < L2_2 then
    L4_2 = "99+"
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = L2_2
  ::lbl_19::
  L1_2.caption = L4_2
end

L9_1.update_counters = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.update_time = 1
  L2_2 = A0_2.chat_controller
  L3_2 = L2_2
  L2_2 = L2_2.send_message
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_counters
  L2_2(L3_2)
end

L9_1.do_send = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.resetKeyFocusWidget
  L2_2(L3_2)
  L2_2 = A1_2.caption
  L3_2 = L8_1.normalize_chat_message
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "try_send"
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  if L2_2 == "" then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.do_send
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A1_2.caption = ""
end

L9_1.try_send = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "accepted message: "
  L4_2 = A1_2.caption
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.try_send
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_message_edit_EditAccept = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "chat_tab:on_message_MouseButtonClick"
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "message_edit"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.caption = ""
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.setKeyFocusWidget
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_post_button_MouseButtonClick = L10_1
return L9_1
