local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.guild_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.icon"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.chat_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.base_chat_tab"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.guild.chat.guild_chat_controller"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.guild.events.chest"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.guild.events.boss"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.guild.events.clanwar"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.guild.events.festive_event"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.guild.events.depths_chaos_event"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "client.utils"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.utils"
L21_1 = L21_1(L22_1)
L22_1 = 1
L23_1 = L0_1.class
L24_1 = L12_1
L23_1 = L23_1(L24_1)

function L24_1(A0_2, A1_2, A2_2, ...)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L23_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = "ui/guild/guild_tab_chat.layout"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L13_1
  L4_2 = "guild"
  L3_2 = L3_2(L4_2)
  A0_2.chat_controller = L3_2
  L3_2 = A1_2.guild_info_controller
  A0_2.guild_info_controller = L3_2
  A1_2.need_keyboard = true
  L3_2 = L2_1.instance
  L3_2 = L3_2.duel_controller
  A0_2._duel_controller = L3_2
  L3_2 = {}
  A0_2.visible_events = L3_2
  A0_2.guild_id = A2_2
end

L23_1._init = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.window
  if not L2_2 then
    return
  end
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = Sandbox
  L4_2 = L4_2.LuaDelayedCall
  L5_2 = 0
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = L2_1.instance
    L0_3 = L0_3.chat_translator
    L1_3 = L0_3
    L0_3 = L0_3.toggle
    L2_3 = A1_2.text
    L0_3(L1_3, L2_3)
  end
  
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L23_1.on_message_button_translate_click = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_guild_info_controller
  return L1_2(L2_2)
end

L23_1.get_guild_info_controller = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._is_window_closed = false
  L1_2 = A0_2.update_time
  L1_2 = L1_2 + 1
  A0_2.update_time = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.toggle_request_filter
  L3_2 = A0_2.chat_controller
  L3_2 = L3_2.display_requests_only
  L3_2 = not L3_2
  L3_2 = not L3_2
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "duel_button"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.duel_button = L1_2
  L1_2 = A0_2.duel_button
  L1_2.visible = true
  L2_2 = A0_2
  L1_2 = A0_2.set_duel_button_state
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.duel_button
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonPressed
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_duel_button_MouseButtonClick
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.join_rooms
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.init_ask_item_state
  L1_2(L2_2)
end

L23_1.on_show = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.popups
  if not L1_2 then
    L1_2 = {}
    L2_2 = {}
    L1_2.top_item_request = L2_2
    L2_2 = {}
    L1_2.bottom_item_request = L2_2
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
      L8_2 = L10_1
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
    L2_2 = L11_1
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

L23_1.create_popups = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_chest_ui
  L2_2(L3_2)
end

L23_1.on_guild_chest_souls_changed = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.set_controls_enable
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.duel_button
  L3_2 = A1_2 or L3_2
  if A1_2 then
    L3_2 = A0_2.block_duel
    L3_2 = not L3_2
  end
  L2_2.enabled = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.init_ask_item_state
  L2_2(L3_2)
end

L23_1.set_controls_enable = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L23_1.close_chat = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.scroll_w
  L1_2 = L1_2.firstVisible
  L2_2 = A0_2.scroll_w
  L2_2 = L2_2.lastVisible
  L3_2 = A0_2.chat_controller
  L4_2 = L3_2
  L3_2 = L3_2.get_prev_special_message
  L5_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2.chat_controller
  L6_2 = L5_2
  L5_2 = L5_2.get_next_special_message
  L7_2 = L2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2.chat_controller
  L8_2 = L7_2
  L7_2 = L7_2.get_last_new_messages
  L9_2 = L2_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2.popups
  L9_2 = L9_2.top_item_request
  L9_2.idx = L3_2
  L9_2 = A0_2.popups
  L9_2 = L9_2.bottom_item_request
  L9_2.idx = L5_2
  L9_2 = A0_2.popups
  L9_2 = L9_2.scroll_to_last
  L9_2.idx = L7_2
  if L3_2 then
    L9_2 = A0_2.popups
    L9_2 = L9_2.top_item_request
    L10_2 = L9_2.popup
    L11_2 = L10_2
    L10_2 = L10_2.show
    L12_2 = L9_2.popup
    L13_2 = L12_2
    L12_2 = L12_2.get_baloon_pos_point
    L14_2 = L9_2.pos
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["chat.goto_sphere_special_message_format"]
    L14_2.count = L4_2
    L14_2[1] = L15_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  end
  if L5_2 then
    L9_2 = A0_2.popups
    L9_2 = L9_2.bottom_item_request
    L10_2 = L9_2.popup
    L11_2 = L10_2
    L10_2 = L10_2.show
    L12_2 = L9_2.popup
    L13_2 = L12_2
    L12_2 = L12_2.get_baloon_pos_point
    L14_2 = L9_2.pos
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["chat.goto_sphere_special_message_format"]
    L14_2.count = L6_2
    L14_2[1] = L15_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  end
  if L7_2 then
    L9_2 = A0_2.popups
    L9_2 = L9_2.scroll_to_last
    L10_2 = nil
    if 0 < L8_2 then
      L11_2 = L0_1.format
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2["chat.goto_new_messages_format"]
      L12_2.count = L8_2
      L12_2[1] = L13_2
      L11_2 = L11_2(L12_2)
      L10_2 = L11_2
    else
      L11_2 = TRSTR
      L10_2 = L11_2["chat.goto_last_messages"]
    end
    L11_2 = L9_2.popup
    L12_2 = L11_2
    L11_2 = L11_2.show
    L13_2 = L9_2.popup
    L14_2 = L13_2
    L13_2 = L13_2.get_baloon_pos_point
    L15_2 = L9_2.pos
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L23_1.do_show_pointers = L24_1

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A1_2 == nil then
    L3_2 = A0_2.chat_controller
    L3_2 = L3_2.display_requests_only
  end
  L3_2 = not L3_2 or L3_2
  L4_2 = A0_2.chat_controller
  L4_2.display_requests_only = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "request_filter_checkbox"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "selector"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L3_2
  if not A2_2 then
    L4_2 = A0_2.chat_controller
    L5_2 = L4_2
    L4_2 = L4_2.update_history
    L4_2(L5_2)
    L4_2 = A0_2.scroll_w
    L5_2 = L4_2
    L4_2 = L4_2.scrollToLast
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
end

L23_1.toggle_request_filter = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.chat_controller
  L2_2 = L2_2.display_requests_only
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.toggle_request_filter
    L4_2 = false
    L2_2(L3_2, L4_2)
  end
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.do_send
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.do_send = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._duel_controller
  L2_2 = L1_2
  L1_2 = L1_2.cancel_duel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_duel_button_state
  L3_2 = false
  L1_2(L2_2, L3_2)
end

L23_1.cancel_duel = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.duel_button
  if L2_2 then
    L2_2 = A0_2._duel_button_active
    if L2_2 == A1_2 then
      return
    end
    A0_2._duel_button_active = A1_2
    L2_2 = A0_2.duel_button
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "duel_label"
    L2_2 = L2_2(L3_2, L4_2)
    if A1_2 then
      L3_2 = TRSTR
      L3_2 = L3_2["chat.duel_cancel"]
      L2_2.caption = L3_2
      L3_2 = A0_2.duel_button
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "icon"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.colour = "#ff7777"
      A0_2._duel_button_anim_delay = 0
    else
      L3_2 = TRSTR
      L3_2 = L3_2["chat.duel_open"]
      L2_2.caption = L3_2
      L3_2 = A0_2.duel_button
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "icon"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.colour = "#ffffff"
    end
  end
end

L23_1.set_duel_button_state = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["chat.duel_cancel"]
  L3_2.caption = L4_2
  L4_2 = TRSTR
  L4_2 = L4_2["chat.duel_cancel_text"]
  L3_2.text = L4_2
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2.YES
  L4_2.text = L5_2
  L4_2.red = true
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.cancel_duel
    L0_3(L1_3)
    L0_3 = A1_2
    L0_3()
  end
  
  L4_2.on = L5_2
  L3_2.ok = L4_2
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2.NO
  L4_2.text = L5_2
  L3_2.cancel = L4_2
  L2_2(L3_2)
end

L23_1.ask_cancel_duel = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._duel_controller
  L3_2 = L2_2
  L2_2 = L2_2.is_active_request
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.ask_cancel_duel
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2
    L2_2()
  end
end

L23_1.ask_close = L24_1

function L24_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, ...)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = table
    L1_3 = L1_3.pack
    L2_3, L3_3, L4_3, L5_3 = ...
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    L2_3 = A0_3._duel_controller
    L3_3 = L2_3
    L2_3 = L2_3.is_active_request
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L3_3 = A0_3
      L2_3 = A0_3.ask_cancel_duel
      
      function L4_3()
        local L0_4, L1_4, L2_4, L3_4
        L0_4 = A0_2
        L1_4 = A0_3
        L2_4 = table
        L2_4 = L2_4.unpack
        L3_4 = L1_3
        L2_4, L3_4 = L2_4(L3_4)
        L0_4(L1_4, L2_4, L3_4)
      end
      
      L2_3(L3_3, L4_3)
    else
      L2_3 = A0_2
      L3_3 = A0_3
      L4_3 = table
      L4_3 = L4_3.unpack
      L5_3 = L1_3
      L4_3, L5_3 = L4_3(L5_3)
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  return L1_2
end

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.duel_button
  L1_2.enabled = false
  A0_2.block_duel = true
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2._duel_controller
    L1_3 = L0_3
    L0_3 = L0_3.is_active_request
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.cancel_duel
      L0_3(L1_3)
    else
      L0_3 = A0_2._duel_controller
      L1_3 = L0_3
      L0_3 = L0_3.open_duel
      L2_3 = {}
      L0_3, L1_3 = L0_3(L1_3, L2_3)
      if L0_3 == "opened" then
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.set_duel_button_state
        L4_3 = true
        L2_3(L3_3, L4_3)
        L2_3 = A0_2.scroll_w
        L3_3 = L2_3
        L2_3 = L2_3.scrollToLast
        L2_3(L3_3)
      else
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.set_duel_button_state
        L4_3 = false
        L2_3(L3_3, L4_3)
        if L0_3 == "error" then
          L2_3 = L5_1.show
          L3_3 = {}
          L4_3 = TRSTR
          L4_3 = L4_3.ERROR
          L3_3.caption = L4_3
          L4_3 = TRSTR
          L4_3 = L4_3["chat.duel_open_failed"]
          L3_3.text = L4_3
          L2_3(L3_3)
          L2_3 = application
          L2_3 = L2_3.stat
          L3_3 = L2_3
          L2_3 = L2_3.report_error
          L4_3 = "pvp_duel_failed"
          L5_3 = L1_3
          L6_3 = application
          L6_3 = L6_3.parse_backtrace
          L7_3 = debug
          L7_3 = L7_3.traceback
          L8_3 = nil
          L9_3 = 2
          L7_3, L8_3, L9_3 = L7_3(L8_3, L9_3)
          L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3, L8_3, L9_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
        end
      end
    end
    L0_3 = A0_2._is_window_closed
    if not L0_3 then
      L0_3 = A0_2.duel_button
      L0_3.enabled = true
    end
    A0_2.block_duel = false
  end
  
  L1_2(L2_2, L3_2)
end

L23_1.on_duel_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.item_requests
  L2_2 = L1_2
  L1_2 = L1_2.check_request_allow
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  if not L1_2 then
    L3_2 = L5_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2.ERROR
    L4_2.title = L5_2
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["chat.item_ask_time_limit"]
    L6_2.timeout = L2_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.text = L5_2
    L3_2(L4_2)
    return
  end
  L3_2 = require
  L4_2 = "window.guild.item_request"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
  L5_2 = A0_2.window
  L5_2 = L5_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.init_ask_item_state
    L0_3(L1_3)
    L0_3 = A0_2.scroll_w
    L1_3 = L0_3
    L0_3 = L0_3.scrollToLast
    L0_3(L1_3)
  end
  
  L5_2(L6_2, L7_2)
end

L23_1.on_ask_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.toggle_request_filter
  L1_2(L2_2)
end

L23_1.on_request_filter_MouseButtonPressed = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild.accept"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L2_1.instance
    L0_3 = L0_3.guild
    L1_3 = L0_3
    L0_3 = L0_3.accept_invite_request
    L2_3 = A1_2.candidate
    L0_3, L1_3 = L0_3(L1_3, L2_3)
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.close
    L2_3(L3_3)
    if not L0_3 then
      L2_3 = L5_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3.ERROR
      L3_3.title = L4_3
      L4_3 = L2_1.instance
      L4_3 = L4_3.guild
      L4_3 = L4_3.format_error_message
      L5_3 = L1_3
      L6_3 = "guild.error_accept_invite"
      L4_3 = L4_3(L5_3, L6_3)
      L3_3.text = L4_3
      L2_3(L3_3)
    else
      L2_3 = A0_2.chat_controller
      L3_3 = L2_3
      L2_3 = L2_3.update_history
      L2_3(L3_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L23_1.on_message_button_accept_click = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild.reject"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L2_1.instance
    L0_3 = L0_3.guild
    L1_3 = L0_3
    L0_3 = L0_3.reject_invite_request
    L2_3 = A1_2.candidate
    L0_3, L1_3 = L0_3(L1_3, L2_3)
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.close
    L2_3(L3_3)
    if not L0_3 then
      L2_3 = L5_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3.ERROR
      L3_3.title = L4_3
      L4_3 = L2_1.instance
      L4_3 = L4_3.guild
      L4_3 = L4_3.format_error_message
      L5_3 = L1_3
      L6_3 = "guild.error_reject_invite"
      L4_3 = L4_3(L5_3, L6_3)
      L3_3.text = L4_3
      L2_3(L3_3)
    else
      L2_3 = A0_2.chat_controller
      L3_3 = L2_3
      L2_3 = L2_3.update_history
      L2_3(L3_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L23_1.on_message_button_reject_click = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.force_commit
  L3_2(L4_2)
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "alliance"
  L6_2 = {}
  L6_2.k1 = "sent_hero_quantum"
  L7_2 = L3_1.guild_member_role
  L7_2 = L7_2._tostring
  L8_2 = L2_1.instance
  L8_2 = L8_2.guild
  L8_2 = L8_2.info
  L8_2 = L8_2.role
  L7_2 = L7_2[L8_2]
  L6_2.k3 = L7_2
  L7_2 = A0_2.guild_info_controller
  L7_2 = L7_2.guild
  L7_2 = L7_2.name
  L6_2.type = L7_2
  L7_2 = tostring
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L6_2.item = L7_2
  L7_2 = A0_2.guild_info_controller
  L7_2 = L7_2.guild
  L7_2 = L7_2.min_fame
  L6_2.value = L7_2
  L7_2 = A0_2.guild_info_controller
  L7_2 = L7_2.guild
  L7_2 = L7_2.members_count
  L6_2.count = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L23_1.on_item_transfered = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.scroll_w
  L3_2 = L2_2
  L2_2 = L2_2.getWidgetFromMessage
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = {}
    L4_2 = 1
    L5_2 = pairs
    L6_2 = A1_2.drop_reward
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L2_2
      L10_2 = L2_2.findWidget
      L12_2 = "item_container_"
      L13_2 = L8_2
      L12_2 = L12_2 .. L13_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = {}
        L12_2 = L10_2.absolutePosition
        L12_2 = L12_2.left
        L13_2 = L10_2.absolutePosition
        L13_2 = L13_2.top
        L14_2 = L10_2.height
        L14_2 = L14_2 * 0.5
        L13_2 = L13_2 + L14_2
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L3_2[L8_2] = L11_2
      else
        L11_2 = {}
        L12_2 = L2_2.absolutePosition
        L12_2 = L12_2.left
        L13_2 = L2_2.absolutePosition
        L13_2 = L13_2.top
        L14_2 = L2_2.height
        L14_2 = L14_2 * 0.5
        L13_2 = L13_2 + L14_2
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L3_2[L8_2] = L11_2
      end
      L4_2 = L4_2 + 1
    end
    return L3_2
  end
end

L23_1.get_drop_position = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.drop_pos
  if L2_2 then
    L2_2 = A1_2.drop_reward
    if L2_2 then
      L2_2 = L6_1.current_scene
      L3_2 = pairs
      L4_2 = A1_2.drop_reward
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L2_2
        L8_2 = L2_2.drop_resource
        L10_2 = {}
        L10_2.resource = L6_2
        L11_2 = A1_2.drop_pos
        L11_2 = L11_2[L6_2]
        L10_2.start_pos = L11_2
        L10_2.count = L7_2
        L8_2(L9_2, L10_2)
      end
      A1_2.drop_pos = nil
      A1_2.drop_reward = nil
    end
  end
end

L23_1.show_item_send_drop = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.show_item_send_drop
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.chat_controller
  L4_2 = L3_2
  L3_2 = L3_2.begin_send_item
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L23_1.process_begin_local_send_items = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.chat_controller
  L4_2 = L3_2
  L3_2 = L3_2.end_send_item
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L23_1.process_end_local_send_items = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_item_send_drop
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.on_transfer_item_data_changed = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.receiver_uid
  L6_2 = A1_2.transfer_item_data
  L6_2 = L6_2.request_id
  L7_2 = A1_2.transfer_item_data
  L7_2 = L7_2.item_id
  if not (L5_2 and L6_2) or not L7_2 then
    return
  end
  L8_2 = A1_2.my_msg
  if L8_2 then
    if A2_2 then
      L9_2 = A0_2
      L8_2 = A0_2.show_popup
      L10_2 = A2_2
      L11_2 = TRSTR
      L11_2 = L11_2["chat.item_cant_send_self"]
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = false
    return L8_2
  end
  L8_2 = A1_2.state
  if L8_2 == "send_limit" then
    if A2_2 then
      L10_2 = A0_2
      L9_2 = A0_2.show_popup
      L11_2 = A2_2
      L12_2 = TRSTR
      L12_2 = L12_2["chat.item_send_reach_request_limit"]
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = false
    return L9_2
  end
  if L8_2 == "day_limit" then
    if A2_2 then
      L9_2 = L3_2.model
      L9_2 = L9_2.item_sends
      L10_2 = L9_2
      L9_2 = L9_2.get_time_to_reset
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = A0_2
      L10_2 = A0_2.show_popup
      L12_2 = A2_2
      L13_2 = L0_1.format
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2["chat.item_send_time_limit"]
      L14_2.timeout = L9_2
      L14_2[1] = L15_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    end
    L9_2 = false
    return L9_2
  end
  if L8_2 == "closed" then
    if A2_2 then
      L10_2 = A0_2
      L9_2 = A0_2.show_popup
      L11_2 = A2_2
      L12_2 = TRSTR
      L12_2 = L12_2["chat.request_is_complete"]
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = false
    return L9_2
  end
  if L8_2 == "zero_items" then
    if A2_2 then
      L10_2 = A0_2
      L9_2 = A0_2.show_popup
      L11_2 = A2_2
      L12_2 = TRSTR
      L12_2 = L12_2["chat.item_transfer_not_enough"]
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = false
    return L9_2
  end
  if L8_2 == "expired" then
    if A2_2 then
      L10_2 = A0_2
      L9_2 = A0_2.show_popup
      L11_2 = A2_2
      L12_2 = TRSTR
      L12_2 = L12_2["chat.item_transfer_expired"]
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = false
    return L9_2
  end
  L9_2 = true
  return L9_2
end

L23_1._transfer_item_checks = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2._transfer_item_checks
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L23_1.on_message_button_transfer_item_pressed = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2._transfer_item_checks
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A1_2.local_transfer_limit
    if L2_2 ~= 0 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = A1_2.local_transfer_limit
  if not L2_2 then
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L2_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.item_sends
    L4_2 = L3_2
    L3_2 = L3_2.can_answer_request
    L5_2 = A1_2.user_id
    L6_2 = A1_2.receiver_uid
    L7_2 = A1_2.transfer_item_data
    L7_2 = L7_2.item_id
    L8_2 = L2_2
    L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L5_2 = A1_2.transfer_item_data
    L5_2 = L5_2.count
    L6_2 = A1_2.transfer_item_data
    L6_2 = L6_2.received
    L5_2 = L5_2 - L6_2
    if L4_2 > L5_2 then
      L4_2 = L5_2
    end
    L6_2 = L2_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.inventory
    L7_2 = L6_2
    L6_2 = L6_2.get_items_count
    L8_2 = A1_2.transfer_item_data
    L8_2 = L8_2.item_id
    L6_2 = L6_2(L7_2, L8_2)
    if L4_2 > L6_2 then
      L4_2 = L6_2
    end
    A1_2.local_transfer_limit = L4_2
  end
  L2_2 = A1_2.receiver_uid
  L3_2 = A1_2.transfer_item_data
  L3_2 = L3_2.request_id
  L4_2 = A1_2.transfer_item_data
  L4_2 = L4_2.item_id
  L5_2 = 1
  L6_2 = {}
  L6_2.cmd = "try_transfer_item"
  L7_2 = {}
  L7_2.receiver_id = L2_2
  L7_2.request_id = L3_2
  L7_2.count = L5_2
  L6_2.params = L7_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L2_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2.at = L7_2
  L7_2 = L2_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L2_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.pvp_arena
  L9_2 = L8_2
  L8_2 = L8_2.get_current_league
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L4_1.item_requests
  L9_2 = L9_2.by_league
  L9_2 = L9_2[L8_2]
  L10_2 = {}
  A1_2.drop_reward = L10_2
  L10_2 = L20_1.get_exp_amount
  L11_2 = L3_1.transfer_item_team_exp
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 * L5_2
  L11_2 = A1_2.drop_reward
  L11_2.exp = L10_2
  L11_2 = A1_2.drop_reward
  L12_2 = L9_2.transfer_item_gold
  L12_2 = L12_2 * L5_2
  L11_2.gold = L12_2
  L12_2 = A0_2
  L11_2 = A0_2.get_drop_position
  L13_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2)
  A1_2.drop_pos = L11_2
  L11_2 = A0_2.window
  L11_2 = L11_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.process_begin_local_send_items
    L2_3 = A1_2
    L3_3 = L5_2
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L2_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.exec_server_command
    L2_3 = L6_2
    L3_3 = request_params
    L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3)
    if L0_3 then
      L2_3 = L1_3.item_transfer_status
      if L2_3 then
        L2_3 = L1_3.item_transfer_status
        if L2_3 ~= "ok" then
          L2_3 = L1_3.item_transfer_status
          if L2_3 ~= "success" then
            goto lbl_28
          end
        end
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.on_item_transfered
        L4_3 = L2_2
        L5_3 = L4_2
        L2_3(L3_3, L4_3, L5_3)
        goto lbl_82
        ::lbl_28::
        L2_3 = L5_1.show
        L3_3 = {}
        L4_3 = TRSTR
        L4_3 = L4_3.ERROR
        L3_3.title = L4_3
        L4_3 = L0_1.format
        L5_3 = {}
        L6_3 = TRSTR
        L7_3 = "chat.item_transfer_"
        L8_3 = L1_3.item_transfer_status
        L7_3 = L7_3 .. L8_3
        L6_3 = L6_3[L7_3]
        L7_3 = A1_2.user_name
        if not L7_3 then
          L7_3 = TRSTR
          L7_3 = L7_3.default_user_name
        end
        L5_3.receiver_name = L7_3
        L7_3 = TRSTR
        L8_3 = "chat.item_transfer_error."
        L9_3 = L1_3.item_transfer_failure_reason
        if not L9_3 then
          L9_3 = "unknown"
        end
        L8_3 = L8_3 .. L9_3
        L7_3 = L7_3[L8_3]
        L5_3.reason = L7_3
        L5_3[1] = L6_3
        L4_3 = L4_3(L5_3)
        L3_3.text = L4_3
        L2_3(L3_3)
    end
    else
      L2_3 = L5_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3.ERROR
      L3_3.title = L4_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["chat.item_transfer_failed"]
      L7_3 = TRSTR
      L8_3 = "chat.item_transfer_error."
      L9_3 = L1_3.error
      if not L9_3 then
        L9_3 = "unknown"
      end
      L8_3 = L8_3 .. L9_3
      L7_3 = L7_3[L8_3]
      L5_3.reason = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L3_3.text = L4_3
      L2_3(L3_3)
    end
    ::lbl_82::
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.process_end_local_send_items
    L4_3 = A1_2
    L5_3 = L5_2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L11_2(L12_2, L13_2)
  L11_2 = A1_2.local_transfer_limit
  L11_2 = L11_2 - 1
  A1_2.local_transfer_limit = L11_2
end

L23_1.on_message_button_transfer_item_click = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.receiver_uid
  L4_2 = A1_2.reward_item_data
  L4_2 = L4_2.request_id
  L5_2 = A1_2.reward_item_data
  L5_2 = L5_2.item_id
  if not (L3_2 and L4_2) or not L5_2 then
    return
  end
  L6_2 = A1_2.my_msg
  if L6_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = A1_2.state
  if L6_2 == "lock" then
    if A2_2 then
      L8_2 = A0_2
      L7_2 = A0_2.show_popup
      L9_2 = A2_2
      L10_2 = TRSTR
      L10_2 = L10_2["chat.red_envelope.allert"]
      L7_2(L8_2, L9_2, L10_2)
    end
    L7_2 = false
    return L7_2
  end
  if L6_2 == "closed" then
    if A2_2 then
      L8_2 = A0_2
      L7_2 = A0_2.show_popup
      L9_2 = A2_2
      L10_2 = TRSTR
      L10_2 = L10_2["chat.red_envelope_is_complete"]
      L7_2(L8_2, L9_2, L10_2)
    end
    L7_2 = false
    return L7_2
  end
  if L6_2 == "temp_lock" then
    L7_2 = false
    return L7_2
  end
  L7_2 = true
  return L7_2
end

L23_1._take_red_envelope_checks = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2._take_red_envelope_checks
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L23_1.on_message_button_take_red_envelope_pressed = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.chat_controller
  L3_2 = L2_2
  L2_2 = L2_2.begin_take_red_envelope
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.process_begin_take_red_envelope = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.chat_controller
  L3_2 = L2_2
  L2_2 = L2_2.end_take_red_envelope
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.process_end_take_red_envelope = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2._take_red_envelope_checks
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2.reward_item_data
  L2_2 = L2_2.request_id
  L3_2 = A1_2.reward_item_data
  L3_2 = L3_2.item_id
  L4_2 = L8_1.red_envelope_take
  L5_2 = {}
  L5_2.request_id = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.red_envelope
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L6_2 = {}
  A1_2.drop_reward = L6_2
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.reward_type
    L11_2 = L11_2._tostring
    L12_2 = L10_2.type
    L11_2 = L11_2[L12_2]
    L12_2 = A1_2.drop_reward
    L13_2 = L10_2.amount
    L12_2[L11_2] = L13_2
    L13_2 = A0_2
    L12_2 = A0_2.get_drop_position
    L14_2 = A1_2
    L12_2 = L12_2(L13_2, L14_2)
    A1_2.drop_pos = L12_2
  end
  L6_2 = A0_2.window
  L7_2 = L6_2
  L6_2 = L6_2.start_thread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.process_begin_take_red_envelope
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = L2_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.exec_sync_command
    L2_3 = L4_2
    L3_3 = true
    L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3)
    if L0_3 then
      L2_3 = A1_2.drop_reward
      L2_3 = L2_3.rnd_clanwar_perk
      if L2_3 then
      else
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.show_item_send_drop
        L4_3 = A1_2
        L2_3(L3_3, L4_3)
        L2_3 = L2_1.instance
        L3_3 = L2_3
        L2_3 = L2_3.force_checker
        L4_3 = "chest_select"
        L2_3(L3_3, L4_3)
      end
    else
      L2_3 = L5_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3.ERROR
      L3_3.title = L4_3
      L4_3 = TRSTR
      L4_3 = L4_3["chat.item_transfer_failed"]
      L3_3.text = L4_3
      L2_3(L3_3)
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.process_end_take_red_envelope
    L4_3 = A1_2
    L2_3(L3_3, L4_3)
  end
  
  L6_2(L7_2, L8_2)
end

L23_1.on_message_button_take_red_envelope_click = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.get_name
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.msg_type
  L3_2 = L2_2 or L3_2
  if L3_2 ~= "duel_result" or not L2_2 then
    L3_2 = ""
  end
  L4_2 = ""
  L5_2 = ""
  L6_2 = A1_2.replay_data
  L6_2 = L6_2.red_uid
  L7_2 = L2_1.instance
  L7_2 = L7_2.user_id
  if L6_2 == L7_2 then
    L4_2 = "red_"
    L5_2 = "blue_"
  else
    L4_2 = "blue_"
    L5_2 = "red_"
  end
  L6_2 = L21_1.get_name_or_banned_name
  L7_2 = A1_2.replay_data
  L8_2 = L5_2
  L9_2 = "name"
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L8_2 = false
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A1_2.replay_type
  L7_2.type = L8_2
  L8_2 = A1_2.replay_data
  L8_2 = L8_2.replay_id
  L7_2.id = L8_2
  L8_2 = A1_2.replay_data
  L8_2 = L8_2.replay_day
  if not L8_2 then
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = A1_2.time
    L9_2 = L9_2 / 86400
    L8_2 = L8_2(L9_2)
  end
  L7_2.replay_day = L8_2
  L8_2 = A1_2.replay_data
  L8_2 = L8_2.mode
  L7_2.attack_by_us = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L4_2
  L10_2 = "name"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.name = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L4_2
  L10_2 = "avatar"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.avatar = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L4_2
  L10_2 = "level"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.level = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L4_2
  L10_2 = "vip_level"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.vip_level = L8_2
  L7_2.op_name = L6_2
  L8_2 = A1_2.replay_data
  L9_2 = L5_2
  L10_2 = "level"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.op_level = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L5_2
  L10_2 = "vip_level"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.op_vip_level = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L5_2
  L10_2 = "avatar"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.op_avatar = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L4_2
  L10_2 = "squad_name"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  if not L8_2 then
    L8_2 = L2_2
  end
  L7_2.guild_name = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L5_2
  L10_2 = "squad_name"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  if not L8_2 then
    L8_2 = L3_2
  end
  L7_2.op_guild_name = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L4_2
  L10_2 = "uid"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.uid = L8_2
  L8_2 = A1_2.replay_data
  L9_2 = L5_2
  L10_2 = "uid"
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.op_uid = L8_2
  return L7_2
end

L23_1.get_duel_info = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.replays_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3.request_and_show_replay_battle
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_duel_info
    L3_3 = A1_2
    L1_3, L2_3, L3_3 = L1_3(L2_3, L3_3)
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L23_1.__on_message_button_replay_click = L25_1
L25_1 = L24_1
L26_1 = L23_1.__on_message_button_replay_click
L25_1 = L25_1(L26_1)
L23_1.on_message_button_replay_click = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.replays_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3.request_and_show_replay
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_duel_info
    L3_3 = A1_2
    L1_3, L2_3, L3_3 = L1_3(L2_3, L3_3)
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L23_1.on_message_button_replay_info_click = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.cancel_duel
  L2_2(L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "data:"
    L2_3 = L0_1.tostringf
    L3_3 = A1_2.duel
    L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L2_3(L3_3)
    L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L0_3 = A0_2._duel_controller
    L1_3 = L0_3
    L0_3 = L0_3.open_duel
    L2_3 = A1_2.duel
    L0_3, L1_3 = L0_3(L1_3, L2_3)
    if L0_3 == "opened" then
    elseif L0_3 == "error" then
      L2_3 = L5_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3.ERROR
      L3_3.caption = L4_3
      L4_3 = TRSTR
      L4_3 = L4_3["chat.duel_accept_failed"]
      L3_3.text = L4_3
      L2_3(L3_3)
      L2_3 = application
      L2_3 = L2_3.stat
      L3_3 = L2_3
      L2_3 = L2_3.report_error
      L4_3 = "pvp_duel_failed"
      L5_3 = L1_3
      L6_3 = application
      L6_3 = L6_3.parse_backtrace
      L7_3 = debug
      L7_3 = L7_3.traceback
      L8_3 = nil
      L9_3 = 2
      L7_3, L8_3, L9_3 = L7_3(L8_3, L9_3)
      L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3, L8_3, L9_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L23_1.__on_message_button_duel_accept_click = L25_1
L25_1 = L24_1
L26_1 = L23_1.__on_message_button_duel_accept_click
L25_1 = L25_1(L26_1)
L23_1.on_message_button_duel_accept_click = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = pairs
  L5_2 = A1_2.transfer_item_data
  L5_2 = L5_2.send_history
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_1.instance
    L9_2 = L9_2.guild
    L10_2 = L9_2
    L9_2 = L9_2.get_member
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = L9_2.name
      if L10_2 then
        goto lbl_18
      end
    end
    L10_2 = "???"
    ::lbl_18::
    L11_2 = L10_2
    L12_2 = ": "
    L13_2 = L8_2
    L11_2 = L11_2 .. L12_2 .. L13_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A2_2
    L7_2 = table
    L7_2 = L7_2.concat
    L8_2 = L3_2
    L9_2 = "\n"
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L7_2(L8_2, L9_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
end

L23_1.on_message_button_transfer_info_pressed = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    L2_2 = TRSTR
    L2_2 = L2_2["guild.not_joined"]
    return L1_2, L2_2
  end
  L1_2 = true
  return L1_2
end

L23_1.is_available = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2.my_msg
    if not L2_2 then
      L2_2 = A1_2.user_id
      L3_2 = L2_1.instance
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
  L4_2 = {}
  L4_2.edit_guild = true
  L2_2(L3_2, L4_2)
end

L23_1.on_user_click = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.cancel_duel
  L1_2(L2_2)
  L1_2 = A0_2.duel_button
  if L1_2 then
    L1_2 = A0_2.duel_button
    L1_2.visible = false
  end
  L1_2 = A0_2.boss
  if L1_2 then
    L1_2 = A0_2.boss
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  A0_2._is_window_closed = true
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L23_1.on_close = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._battle_room
  if L1_2 then
    L1_2 = A0_2._battle_room
    L2_2 = L1_2
    L1_2 = L1_2.close
    L3_2 = true
    L1_2(L2_2, L3_2)
    A0_2._battle_room = nil
  end
end

L23_1.close_battle_room = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.guild_info_controller
  L1_2 = L1_2.guild
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.guild_info_controller
  L1_2 = L1_2.guild
  L2_2 = false
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._next_chest_update
  if L4_2 then
    L4_2 = A0_2._next_chest_update
    if L3_2 > L4_2 then
      L2_2 = true
      A0_2._next_chest_update = nil
    end
  else
    L2_2 = true
  end
  L4_2 = A0_2.chest
  if L4_2 then
    L4_2 = A0_2.guild_chest_souls
    L5_2 = L1_2.guild_chest_souls
    if L4_2 == L5_2 then
      L4_2 = A0_2.guild_chest_action_id
      L5_2 = L1_2.guild_chest_action_id
      if not (L4_2 ~= L5_2 or L2_2) then
        goto lbl_48
      end
    end
    L4_2 = L1_2.guild_chest_souls
    A0_2.guild_chest_souls = L4_2
    L4_2 = L1_2.guild_chest_action_id
    A0_2.guild_chest_action_id = L4_2
    L4_2 = A0_2.chest
    L5_2 = L4_2
    L4_2 = L4_2.setup
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L4_2.next_at
      A0_2._next_chest_update = L5_2
    end
    ::lbl_48::
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_2.guild_chest_souls
  A0_2.guild_chest_souls = L4_2
  L4_2 = L1_2.guild_chest_action_id
  A0_2.guild_chest_action_id = L4_2
  if not L2_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = false
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_chest
  L6_2 = L5_2
  L5_2 = L5_2.get_chest_info
  L7_2 = L3_2
  L8_2 = A0_2.guild_chest_souls
  L9_2 = true
  L10_2 = A0_2.guild_chest_action_id
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "chest_cell_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.chest
  if L7_2 then
    L7_2 = log
    L7_2 = L7_2.debug
    L8_2 = "guild_chat_tab:on_show"
    L9_2 = "chest is already shown"
    L7_2(L8_2, L9_2)
  else
    if not L4_2 then
      L7_2 = L5_2.state
      L8_2 = L3_1.guild_chest_state
      L8_2 = L8_2.collect_souls
      if L7_2 ~= L8_2 then
        L7_2 = L5_2.state
        L8_2 = L3_1.guild_chest_state
        L8_2 = L8_2.anonce
        if L7_2 ~= L8_2 then
          L7_2 = L5_2.state
          L8_2 = L3_1.guild_chest_state
          L8_2 = L8_2.ready
          if L7_2 ~= L8_2 then
            goto lbl_112
          end
        end
      end
    end
    L7_2 = log
    L7_2 = L7_2.debug
    L8_2 = "guild_chat_tab:on_show"
    L9_2 = "need to show chest info block"
    L7_2(L8_2, L9_2)
    L7_2 = L15_1
    L8_2 = A0_2.window
    L7_2 = L7_2(L8_2)
    A0_2.chest = L7_2
    L7_2 = A0_2.visible_events
    L8_2 = A0_2.chest
    L7_2.chest = L8_2
    goto lbl_124
    ::lbl_112::
    L7_2 = A0_2.visible_events
    L7_2 = L7_2.chest
    if L7_2 then
      L7_2 = log
      L7_2 = L7_2.debug
      L8_2 = "guild_chat_tab:on_show"
      L9_2 = "no need to show chest, state="
      L10_2 = L5_2.state
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = A0_2.visible_events
      L7_2.chest = nil
    end
  end
  ::lbl_124::
  L7_2 = L5_2.next_at
  if not L7_2 then
    L7_2 = L3_2 + 1
  end
  A0_2._next_chest_update = L7_2
  L7_2 = A0_2.chest
  if L7_2 then
    L7_2 = A0_2.chest
    L8_2 = L7_2
    L7_2 = L7_2.load_ui
    L9_2 = L6_2
    L10_2 = L1_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = true
  return L7_2
end

L23_1.update_chest_ui = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.guild_info_controller
  L1_2 = L1_2.guild
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.guild_info_controller
  L1_2 = L1_2.guild
  L2_2 = false
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._next_boss_update
  if L4_2 then
    L4_2 = A0_2._next_boss_update
    if L3_2 > L4_2 then
      L2_2 = true
      A0_2._next_boss_update = nil
    end
  else
    L2_2 = true
  end
  L4_2 = A0_2.boss
  if L4_2 then
    L4_2 = A0_2.guild_boss_souls
    L5_2 = L1_2.guild_boss_souls
    if L4_2 ~= L5_2 or L2_2 then
      L4_2 = L1_2.guild_boss_souls
      A0_2.guild_boss_souls = L4_2
      L4_2 = A0_2.boss
      L5_2 = L4_2
      L4_2 = L4_2.setup
      L6_2 = L1_2
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L5_2 = L4_2.next_at
        A0_2._next_boss_update = L5_2
      end
    end
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_2.guild_boss_souls
  if not L4_2 then
    L4_2 = 0
  end
  A0_2.guild_boss_souls = L4_2
  if not L2_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L2_1.instance
  L4_2 = L4_2.guild_boss
  L5_2 = L4_2
  L4_2 = L4_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.get_active_action_id
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_chest_info
  L8_2 = L3_2
  L9_2 = A0_2.guild_boss_souls
  L10_2 = true
  L11_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "boss_cell_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.is_active
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = L16_1.had_boss
    L9_2 = L1_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      goto lbl_87
    end
  end
  L8_2 = L6_2.state
  L9_2 = L3_1.guild_chest_state
  L9_2 = L9_2.ready
  L8_2 = L8_2 == L9_2
  ::lbl_87::
  L9_2 = A0_2.boss
  if L9_2 then
    L9_2 = log
    L9_2 = L9_2.debug
    L10_2 = "guild_chat_tab:on_show"
    L11_2 = "boss cell is already shown"
    L9_2(L10_2, L11_2)
  elseif L8_2 then
    L9_2 = log
    L9_2 = L9_2.debug
    L10_2 = "guild_chat_tab:on_show"
    L11_2 = "need to show boss cell info block"
    L9_2(L10_2, L11_2)
    L9_2 = L16_1
    L10_2 = A0_2.window
    L9_2 = L9_2(L10_2)
    A0_2.boss = L9_2
    L9_2 = A0_2.visible_events
    L10_2 = A0_2.boss
    L9_2.boss = L10_2
  else
    L9_2 = A0_2.visible_events
    L9_2 = L9_2.boss
    if L9_2 then
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = "guild_chat_tab:on_show"
      L11_2 = "no need to show boss cell, state="
      L12_2 = L6_2.state
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = A0_2.visible_events
      L9_2.boss = nil
    end
  end
  L9_2 = L6_2.next_at
  if not L9_2 then
    L9_2 = L3_2 + 1
  end
  A0_2._next_boss_update = L9_2
  L9_2 = A0_2.boss
  if L9_2 then
    L9_2 = A0_2.boss
    L10_2 = L9_2
    L9_2 = L9_2.load_ui
    L11_2 = L7_2
    L12_2 = L1_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = true
  return L9_2
end

L23_1.update_boss_ui = L25_1
L25_1 = require
L26_1 = "window.guild.events.expedition"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "window.guild.events.challenge"
L26_1 = L26_1(L27_1)

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.guild_info_processed
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.expedition_cell
  if L1_2 then
    L1_2 = A0_2.visible_events
    L2_2 = A0_2.expedition_cell
    L1_2.raid = L2_2
  else
    L1_2 = A0_2.visible_events
    L1_2.raid = nil
  end
  A0_2.guild_info_processed = true
  L1_2 = true
  return L1_2
end

L23_1.update_raid_ui = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.guild_info_controller
  L2_2 = L2_2.guild
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = false
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.model
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "clanwar"
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2.clanwar_cell
  if L7_2 then
    L7_2 = L6_2.active
    if L7_2 then
      L7_2 = L17_1.is_approved
      L8_2 = L2_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        goto lbl_36
      end
    end
    L7_2 = A0_2.clanwar_cell
    L8_2 = L7_2
    L7_2 = L7_2.destroy_ui
    L7_2(L8_2)
    A0_2.clanwar_cell = nil
    L7_2 = A0_2.visible_events
    L7_2.clanwar = nil
    L3_2 = true
    goto lbl_70
    ::lbl_36::
    L7_2 = A0_2.clanwar_cell
    L8_2 = L7_2
    L7_2 = L7_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  else
    L7_2 = L6_2.active
    if L7_2 then
      L7_2 = L17_1.had_wars
      L8_2 = L2_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = L17_1.is_approved
        L8_2 = L2_2
        L7_2 = L7_2(L8_2)
      end
      if L7_2 then
        L8_2 = L17_1
        L9_2 = A0_2.window
        L8_2 = L8_2(L9_2)
        A0_2.clanwar_cell = L8_2
        L8_2 = A0_2.clanwar_cell
        L9_2 = L8_2
        L8_2 = L8_2.load_ui
        L10_2 = A0_2.root
        L11_2 = L10_2
        L10_2 = L10_2.findWidget
        L12_2 = "clanwar_cell_container"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L2_2
        L8_2(L9_2, L10_2, L11_2)
        L8_2 = A0_2.visible_events
        L9_2 = A0_2.clanwar_cell
        L8_2.clanwar = L9_2
        L3_2 = true
      end
    end
  end
  ::lbl_70::
  return L3_2
end

L23_1.update_clanwar_ui = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.guild_info_controller
  L2_2 = L2_2.guild
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = false
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.model
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "festive_event"
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_2.state
  L8_2 = L3_1.challenge_action_state
  L8_2 = L8_2.finished
  L7_2 = L4_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.festive_event
  L8_2 = L7_2
  L7_2 = L7_2.can_take_savings
  L9_2 = L5_2
  L7_2 = L7_2 == L8_2 and L7_2
  L8_2 = A0_2.festive_cell
  if L8_2 then
    L8_2 = L6_2.active
    if not L8_2 and not L7_2 then
      L8_2 = A0_2.festive_cell
      L9_2 = L8_2
      L8_2 = L8_2.destroy_ui
      L8_2(L9_2)
      A0_2.festive_cell = nil
      L8_2 = A0_2.visible_events
      L8_2.festive = nil
      L3_2 = true
    else
      L8_2 = A0_2.festive_cell
      L9_2 = L8_2
      L8_2 = L8_2.update
      L10_2 = A1_2
      L8_2(L9_2, L10_2)
    end
  else
    L8_2 = L6_2.active
    if L8_2 or L7_2 then
      L8_2 = L18_1.had_event
      L9_2 = L2_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L18_1
        L10_2 = A0_2.window
        L9_2 = L9_2(L10_2)
        A0_2.festive_cell = L9_2
        L9_2 = A0_2.festive_cell
        L10_2 = L9_2
        L9_2 = L9_2.load_ui
        L11_2 = A0_2.root
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "festive_cell_container"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L2_2
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = A0_2.visible_events
        L10_2 = A0_2.festive_cell
        L9_2.festive = L10_2
        L3_2 = true
      end
    end
  end
  return L3_2
end

L23_1.update_festive_ui = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.guild_info_controller
  L2_2 = L2_2.guild
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = false
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.model
  L6_2 = L6_2.depths_chaos_event
  L7_2 = L6_2
  L6_2 = L6_2.get_info
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.active
  if not L7_2 then
    L7_2 = L6_2.prev_def
  end
  L8_2 = A0_2.depths_chaos_event_cell
  if L8_2 then
    if not L7_2 then
      L8_2 = A0_2.depths_chaos_event_cell
      L9_2 = L8_2
      L8_2 = L8_2.destroy_ui
      L8_2(L9_2)
      A0_2.depths_chaos_event_cell = nil
      L8_2 = A0_2.visible_events
      L8_2.depths_chaos_event = nil
      L3_2 = true
    else
      L8_2 = A0_2.depths_chaos_event_cell
      L9_2 = L8_2
      L8_2 = L8_2.update
      L10_2 = A1_2
      L8_2(L9_2, L10_2)
    end
  elseif L7_2 then
    L8_2 = L19_1.had_event
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L19_1
      L9_2 = A0_2.window
      L8_2 = L8_2(L9_2)
      A0_2.depths_chaos_event_cell = L8_2
      L8_2 = A0_2.depths_chaos_event_cell
      L9_2 = L8_2
      L8_2 = L8_2.load_ui
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "depths_chaos_event_cell_container"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L2_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A0_2.visible_events
      L9_2 = A0_2.depths_chaos_event_cell
      L8_2.depths_chaos_event = L9_2
      L3_2 = true
    end
  end
  return L3_2
end

L23_1.update_depths_chaos_event_ui = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = false
  L2_2 = A0_2.challenge_cell
  if L2_2 then
    L2_2 = A0_2.challenge_cell
    L2_2 = L2_2._layout
    L2_2 = L2_2.visible
    if L2_2 then
      L2_2 = A0_2.visible_events
      L2_2 = L2_2.challenge
      L1_2 = not L2_2
      L2_2 = A0_2.visible_events
      L3_2 = A0_2.challenge_cell
      L2_2.challenge = L3_2
  end
  else
    L2_2 = A0_2.visible_events
    L2_2 = L2_2.challenge
    L2_2 = not L2_2
    L1_2 = not L2_2
    L2_2 = A0_2.visible_events
    L2_2.challenge = nil
  end
  return L1_2
end

L23_1.update_challenge_ui = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.guild
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.expedition
  L5_2 = L4_2
  L4_2 = L4_2.is_active
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = L2_2.model
    L4_2 = L4_2.expedition
    L5_2 = L4_2
    L4_2 = L4_2.chest_available_for_user
    L6_2 = L3_2
    L7_2 = L2_1.instance
    L7_2 = L7_2.user_id
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if not L4_2 then
      goto lbl_40
    end
  end
  L4_2 = A0_2.expedition_cell
  if not L4_2 then
    L4_2 = L25_1
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    A0_2.expedition_cell = L4_2
    L4_2 = A0_2.expedition_cell
    L5_2 = L4_2
    L4_2 = L4_2.load_ui
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "raid_cell_container"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2.expedition_cell
  L5_2 = L4_2
  L4_2 = L4_2.update_data
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  goto lbl_47
  ::lbl_40::
  L4_2 = A0_2.expedition_cell
  if L4_2 then
    L4_2 = A0_2.expedition_cell
    L5_2 = L4_2
    L4_2 = L4_2.destroy_ui
    L4_2(L5_2)
  end
  A0_2.expedition_cell = nil
  ::lbl_47::
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "challenge"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.state
  L6_2 = L3_1.challenge_action_state
  L6_2 = L6_2.disabled
  if L5_2 ~= L6_2 then
    L5_2 = L4_2.type
    L6_2 = L3_1.challenge_type
    L6_2 = L6_2.guild
    if L5_2 == L6_2 then
      L5_2 = A0_2.challenge_cell
      if not L5_2 then
        L5_2 = L26_1
        L6_2 = A0_2.window
        L5_2 = L5_2(L6_2)
        A0_2.challenge_cell = L5_2
        L5_2 = A0_2.challenge_cell
        L6_2 = L5_2
        L5_2 = L5_2.load_ui
        L7_2 = A0_2.root
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = "challenge_cell_container"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L2_2
        L5_2(L6_2, L7_2, L8_2)
        L5_2 = A0_2.challenge_cell
        L6_2 = L5_2
        L5_2 = L5_2.update_data
        L7_2 = L2_2
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2.challenge_cell
        L6_2 = L5_2
        L5_2 = L5_2.update_data
        L7_2 = L2_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  A0_2.guild_info_processed = nil
  L5_2 = A0_2.chest
  if L5_2 then
    L5_2 = A0_2.chest
    L6_2 = L5_2
    L5_2 = L5_2.update_data
    L5_2(L6_2)
  end
  L5_2 = A0_2.boss
  if L5_2 then
    L5_2 = A0_2.boss
    L6_2 = L5_2
    L5_2 = L5_2.update_data
    L5_2(L6_2)
  end
end

L23_1.fill_guild_info = L27_1
L27_1 = {}
L27_1.raid = 5
L27_1.chest = 4
L27_1.boss = 3
L27_1.challenge = 2
L27_1.clanwar = 1
L27_1.festive = 0
L27_1.depths_chaos_event = 0

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  if 2 < A1_2 then
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.visible_events
    L4_2 = L4_2.festive
    if L4_2 then
      L4_2 = 0
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L2_2
      L7_2 = {}
      L8_2 = A0_2.visible_events
      L8_2 = L8_2.festive
      L7_2.festive = L8_2
      L7_2.priority = L4_2
      L8_2 = L27_1.festive
      L7_2.show_priority = L8_2
      L5_2(L6_2, L7_2)
    end
    L4_2 = A0_2.visible_events
    L4_2 = L4_2.depths_chaos_event
    if L4_2 then
      L4_2 = 0
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L2_2
      L7_2 = {}
      L8_2 = A0_2.visible_events
      L8_2 = L8_2.depths_chaos_event
      L7_2.depths_chaos_event = L8_2
      L7_2.priority = L4_2
      L8_2 = L27_1.depths_chaos_event
      L7_2.show_priority = L8_2
      L5_2(L6_2, L7_2)
    end
    L4_2 = A0_2.visible_events
    L4_2 = L4_2.clanwar
    if L4_2 then
      L4_2 = 1
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L2_2
      L7_2 = {}
      L8_2 = A0_2.visible_events
      L8_2 = L8_2.clanwar
      L7_2.clanwar = L8_2
      L7_2.priority = L4_2
      L8_2 = L27_1.clanwar
      L7_2.show_priority = L8_2
      L5_2(L6_2, L7_2)
    end
    L4_2 = A0_2.visible_events
    L4_2 = L4_2.chest
    if L4_2 then
      L4_2 = nil
      L5_2 = L2_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.actions
      L5_2 = L5_2.guild_chest
      L5_2 = L5_2.action_state
      L6_2 = L3_1.guild_chest_action_state
      L6_2 = L6_2.complete
      if L5_2 == L6_2 then
        L4_2 = 2
      else
        L6_2 = L3_1.guild_chest_action_state
        L6_2 = L6_2.active
        if L5_2 == L6_2 then
          L4_2 = 3
        else
          L4_2 = 4
        end
      end
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L2_2
      L8_2 = {}
      L9_2 = A0_2.visible_events
      L9_2 = L9_2.chest
      L8_2.chest = L9_2
      L8_2.priority = L4_2
      L9_2 = L27_1.chest
      L8_2.show_priority = L9_2
      L6_2(L7_2, L8_2)
    end
    L4_2 = A0_2.visible_events
    L4_2 = L4_2.raid
    if L4_2 then
      L4_2 = nil
      L5_2 = L2_1.instance
      L5_2 = L5_2.guild
      L5_2 = L5_2.model
      L5_2 = L5_2.expedition
      L6_2 = L5_2
      L5_2 = L5_2.is_active
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L2_1.instance
      L6_2 = L6_2.guild
      L6_2 = L6_2.model
      L6_2 = L6_2.expedition
      L7_2 = L6_2
      L6_2 = L6_2.get_user_chest_state
      L8_2 = L2_1.instance
      L8_2 = L8_2.user_id
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L3_1.expedition_bonus_chest_state
      L7_2 = L7_2.available
      if L6_2 == L7_2 then
        L4_2 = 2
      elseif L5_2 then
        L4_2 = 3
      else
        L4_2 = 4
      end
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L2_2
      L9_2 = {}
      L10_2 = A0_2.visible_events
      L10_2 = L10_2.raid
      L9_2.raid = L10_2
      L9_2.priority = L4_2
      L10_2 = L27_1.raid
      L9_2.show_priority = L10_2
      L7_2(L8_2, L9_2)
    end
    L4_2 = A0_2.visible_events
    L4_2 = L4_2.challenge
    if L4_2 then
      L4_2 = nil
      L5_2 = L2_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.actions
      L6_2 = L5_2
      L5_2 = L5_2.get
      L7_2 = "challenge"
      L8_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = L5_2.state
      L7_2 = L3_1.challenge_action_state
      L7_2 = L7_2.active
      L6_2 = L6_2 == L7_2
      if L6_2 then
        L4_2 = 3
      else
        L4_2 = 4
      end
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L2_2
      L9_2 = {}
      L10_2 = A0_2.visible_events
      L10_2 = L10_2.challenge
      L9_2.challenge = L10_2
      L9_2.priority = L4_2
      L10_2 = L27_1.challenge
      L9_2.show_priority = L10_2
      L7_2(L8_2, L9_2)
    end
    L4_2 = A0_2.visible_events
    L4_2 = L4_2.boss
    if L4_2 then
      L4_2 = nil
      L5_2 = L2_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.actions
      L5_2 = L5_2.guild_boss
      L5_2 = L5_2.action_state
      L6_2 = L3_1.guild_chest_action_state
      L6_2 = L6_2.complete
      if L5_2 == L6_2 then
        L4_2 = 2
      else
        L6_2 = L3_1.guild_chest_action_state
        L6_2 = L6_2.active
        if L5_2 == L6_2 then
          L4_2 = 3
        else
          L4_2 = 4
        end
      end
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L2_2
      L8_2 = {}
      L9_2 = A0_2.visible_events
      L9_2 = L9_2.boss
      L8_2.boss = L9_2
      L8_2.priority = L4_2
      L9_2 = L27_1.boss
      L8_2.show_priority = L9_2
      L6_2(L7_2, L8_2)
    end
    L4_2 = table
    L4_2 = L4_2.sort
    L5_2 = L2_2
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      if L2_3 == L3_3 then
        L2_3 = A0_3.show_priority
        if not L2_3 then
          L2_3 = 0
        end
        L3_3 = A1_3.show_priority
        if not L3_3 then
          L3_3 = 0
        end
        L4_3 = L2_3 < L3_3
        return L4_3
      end
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L4_2(L5_2, L6_2)
    L4_2 = ipairs
    L5_2 = L2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L8_2.priority = nil
    end
  else
    L3_2 = pairs
    L4_2 = A0_2.visible_events
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = {}
      L8_2[L6_2] = L7_2
      L9_2 = L27_1[L6_2]
      L8_2.show_priority = L9_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = L2_2
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3.show_priority
      if not L2_3 then
        L2_3 = 0
      end
      L3_3 = A1_3.show_priority
      if not L3_3 then
        L3_3 = 0
      end
      L4_3 = L2_3 < L3_3
      return L4_3
    end
    
    L3_2(L4_2, L5_2)
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L7_2.show_priority = nil
  end
  return L2_2
end

L23_1.select_events = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "events_placeholder"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = next
  L3_2 = A0_2.visible_events
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 ~= nil
  L1_2.visible = L2_2
  if L2_2 then
    L3_2 = A0_2.scroll_w
    L3_2 = L3_2.position
    L4_2 = A0_2.scroll_w
    L4_2 = L4_2.size
    L5_2 = L3_2.top
    L6_2 = L4_2.height
    L5_2 = L5_2 + L6_2
    L6_2 = L1_2.position
    L6_2 = L6_2.top
    L7_2 = L1_2.size
    L7_2 = L7_2.height
    L6_2 = L6_2 + L7_2
    L6_2 = L6_2 + 2
    L3_2.top = L6_2
    L6_2 = L3_2.top
    L6_2 = L5_2 - L6_2
    L4_2.height = L6_2
    L6_2 = A0_2.scroll_w
    L6_2.position = L3_2
    L6_2 = A0_2.scroll_w
    L6_2.size = L4_2
    L6_2 = 0
    L7_2 = pairs
    L8_2 = A0_2.visible_events
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L6_2 = L6_2 + 1
    end
    L7_2 = 1 < L6_2
    L9_2 = A0_2
    L8_2 = A0_2.select_events
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.iif
    L10_2 = L6_2 == 1
    L11_2 = 1
    L12_2 = 2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L1_2.size
    L10_2 = L10_2.width
    L10_2 = L10_2 / L9_2
    L11_2 = 0
    L12_2 = ipairs
    L13_2 = L8_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = next
      L18_2 = L16_2
      L17_2, L18_2 = L17_2(L18_2)
      L20_2 = L1_2
      L19_2 = L1_2.findWidget
      L21_2 = L17_2
      L22_2 = "_cell_container"
      L21_2 = L21_2 .. L22_2
      L19_2 = L19_2(L20_2, L21_2)
      if L15_2 <= L9_2 then
        if L16_2 then
          L19_2.visible = true
          L20_2 = L19_2.position
          L20_2.left = L11_2
          L19_2.position = L20_2
          L21_2 = L19_2.size
          L21_2.width = L10_2
          L19_2.size = L21_2
          L23_2 = L18_2
          L22_2 = L18_2.resize
          L24_2 = L21_2
          L25_2 = L7_2
          L22_2(L23_2, L24_2, L25_2)
          L22_2 = L21_2.width
          L11_2 = L11_2 + L22_2
        else
          L19_2.visible = false
        end
      else
        L19_2.visible = false
      end
    end
  else
    L3_2 = {}
    L4_2 = "chest_cell_container"
    L5_2 = "raid_cell_container"
    L6_2 = "challenge_cell_container"
    L7_2 = "clanwar_cell_container"
    L8_2 = "festive_cell_container"
    L9_2 = "depths_chaos_event_cell_container"
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L3_2[3] = L6_2
    L3_2[4] = L7_2
    L3_2[5] = L8_2
    L3_2[6] = L9_2
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L1_2
      L9_2 = L1_2.findWidget
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
    end
    L4_2 = A0_2.scroll_w
    L4_2 = L4_2.position
    L5_2 = A0_2.scroll_w
    L5_2 = L5_2.size
    L6_2 = L4_2.top
    L7_2 = L5_2.height
    L6_2 = L6_2 + L7_2
    L7_2 = L1_2.position
    L7_2 = L7_2.top
    L4_2.top = L7_2
    L7_2 = L4_2.top
    L7_2 = L6_2 - L7_2
    L5_2.height = L7_2
    L7_2 = A0_2.scroll_w
    L7_2.position = L4_2
    L7_2 = A0_2.scroll_w
    L7_2.size = L5_2
  end
end

L23_1.update_chat_layout = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.update_time
  L2_2 = L2_2 + A1_2
  A0_2.update_time = L2_2
  L2_2 = false
  L4_2 = A0_2
  L3_2 = A0_2.update_festive_ui
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_depths_chaos_event_ui
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_clanwar_ui
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_chest_ui
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_raid_ui
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_challenge_ui
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_boss_ui
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_chat_layout
    L3_2(L4_2)
  end
  L3_2 = A0_2._connecting_popup
  if L3_2 then
    L3_2 = A0_2.chat_controller
    L4_2 = L3_2
    L3_2 = L3_2.is_connected
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A0_2._connecting_popup
      L4_2 = L3_2
      L3_2 = L3_2.hide
      L3_2(L4_2)
      A0_2._connecting_popup = nil
      L4_2 = A0_2
      L3_2 = A0_2.set_controls_enable
      L5_2 = true
      L3_2(L4_2, L5_2)
      L3_2 = A0_2.chat_controller
      L4_2 = L3_2
      L3_2 = L3_2.update_history
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.update_counters
      L3_2(L4_2)
      L3_2 = A0_2.empty_message
      L4_2 = A0_2.chat_controller
      L5_2 = L4_2
      L4_2 = L4_2.is_empty
      L4_2 = L4_2(L5_2)
      L3_2.visible = L4_2
    end
    return
  end
  L3_2 = A0_2.chat_controller
  L4_2 = L3_2
  L3_2 = L3_2.update_unread
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.update_time
  if 1 < L3_2 then
    L3_2 = A0_2.chat_controller
    L4_2 = L3_2
    L3_2 = L3_2.update_times
    L3_2(L4_2)
    L3_2 = A0_2.chat_controller
    L4_2 = L3_2
    L3_2 = L3_2.update_red_envelope
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_events
    L5_2 = A0_2.update_time
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_ask_item
    L5_2 = A0_2.update_time
    L3_2(L4_2, L5_2)
    A0_2.update_time = 0
  end
  L3_2 = A0_2._duel_controller
  L4_2 = L3_2
  L3_2 = L3_2.update
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2._duel_button_active
    if L3_2 then
      L3_2 = A0_2._duel_button_anim_delay
      if not L3_2 then
        L3_2 = 0
      end
      L3_2 = L3_2 - A1_2
      A0_2._duel_button_anim_delay = L3_2
      L3_2 = A0_2._duel_button_anim_delay
      if L3_2 < 0 then
        L3_2 = A0_2.duel_button
        L4_2 = L3_2
        L3_2 = L3_2.findWidget
        L5_2 = "icon"
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = 0.7
        L5_2 = L9_1.animate_widget
        L6_2 = L3_2
        L7_2 = nil
        L8_2 = L4_2
        L5_2(L6_2, L7_2, L8_2)
        L5_2 = L22_1
        A0_2._duel_button_anim_delay = L5_2
      end
    end
  else
    L4_2 = A0_2
    L3_2 = A0_2.set_duel_button_state
    L5_2 = false
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.process_show_pointers
  L3_2(L4_2)
end

L23_1.update = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.inactive_chat_update
  L2_2 = A0_2
  L1_2(L2_2)
end

L23_1.inactive_chat_update = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.chest
  if L2_2 then
    L2_2 = A0_2.chest
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.challenge_cell
  if L2_2 then
    L2_2 = A0_2.challenge_cell
    L2_2 = L2_2._layout
    L2_2 = L2_2.visible
    if L2_2 then
      L2_2 = A0_2.visible_events
      L3_2 = A0_2.challenge_cell
      L2_2.challenge = L3_2
      L2_2 = A0_2.challenge_cell
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
  end
  else
    L2_2 = A0_2.visible_events
    L2_2.challenge = nil
  end
  L2_2 = A0_2.expedition_cell
  if L2_2 then
    L2_2 = A0_2.expedition_cell
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.boss
  if L2_2 then
    L2_2 = A0_2.boss
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L23_1.update_events = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.chat_controller
  L2_2 = L1_2
  L1_2 = L1_2.join_room
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.chat_controller
  L3_2 = L2_2
  L2_2 = L2_2.is_connected
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.busy
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.set_controls_enable
    L4_2 = false
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.busy
    A0_2._connecting_popup = L2_2
  else
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "guild_chat_tab:join_rooms"
    L4_2 = "connected"
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.set_controls_enable
    L4_2 = true
    L2_2(L3_2, L4_2)
    if L1_2 then
      L2_2 = A0_2.chat_controller
      L3_2 = L2_2
      L2_2 = L2_2.update_history
      L2_2(L3_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.update_counters
    L2_2(L3_2)
  end
end

L23_1.join_rooms = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.item_requests
  L2_2 = L1_2
  L1_2 = L1_2.check_request_allow
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L3_2 = not L1_2
  A0_2.ask_item_update_timer = L3_2
  A0_2.ask_item_timer = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_ask_item
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L23_1.init_ask_item_state = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "ask_button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2 or L4_2
  if A1_2 then
    L4_2 = A0_2._buttons_enabled
  end
  L3_2.enabled = L4_2
  if not A1_2 then
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["chat.ask_button_wait_format"]
    L7_2 = L1_1.timediff_tostring
    L8_2 = A2_2
    L7_2 = L7_2(L8_2)
    L5_2.time = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L4_2 = TRSTR
    L4_2 = L4_2["chat.ask_button"]
    L3_2.caption = L4_2
  end
end

L23_1.setup_ask_item = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.ask_item_update_timer
  if L2_2 then
    L2_2 = A0_2.ask_item_timer
    L2_2 = L2_2 - A1_2
    A0_2.ask_item_timer = L2_2
    L2_2 = A0_2.ask_item_timer
    if L2_2 <= 0 then
      L2_2 = L2_1.instance
      L2_2 = L2_2.model
      L2_2 = L2_2.item_requests
      L3_2 = L2_2
      L2_2 = L2_2.check_request_allow
      L4_2 = L2_1.instance
      L5_2 = L4_2
      L4_2 = L4_2.server_time
      L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
      L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L4_2 = not L2_2
      A0_2.ask_item_update_timer = L4_2
      A0_2.ask_item_timer = L3_2
      L5_2 = A0_2
      L4_2 = A0_2.setup_ask_item
      L6_2 = L2_2
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
    else
      L3_2 = A0_2
      L2_2 = A0_2.setup_ask_item
      L4_2 = false
      L5_2 = A0_2.ask_item_timer
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L23_1.update_ask_item = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.guild_info_controller
  L2_2 = L2_2.guild
  if L2_2 then
    L2_2 = L7_1.setup_guild_icon
    L3_2 = A1_2
    L4_2 = A0_2.guild_info_controller
    L4_2 = L4_2.guild
    L4_2 = L4_2.badge
    L5_2 = false
    L6_2 = A0_2.guild_id
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L23_1.setup_duel_icon = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.boss
  if L1_2 then
    L1_2 = A0_2.boss
    L2_2 = L1_2
    L1_2 = L1_2.on_hide
    L1_2(L2_2)
  end
end

L23_1.on_hide = L28_1
return L23_1
