local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.parent_visible = true
L7_1.name = "moderator_modal"

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/player_info/moderator_window.layout"
  A0_2.uid = A1_2
  A0_2.room = A3_2
  A0_2._reason = 0
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  A0_2.last_messages = L4_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["chat.moderate"]
  L1_2.caption = L2_2
  L1_2 = L3_1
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
  A0_2.item_popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "long_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "short_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "notice_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["chat.short_ban_text"]
  L5_2.length = 60
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L2_2.caption = L4_2
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["chat.long_ban_text"]
  L5_2.length = 72
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L1_2.caption = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.create_reasons
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_reasons
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_buttons
  L4_2(L5_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reasons"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = {}
  A0_2._reasons = L2_2
  L2_2 = 1
  L3_2 = 5
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/player_info/reason_cell.layout"
    L9_2 = ""
    L10_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "name"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L9_2 = "chat.ban_reason_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L7_2.caption = L8_2
    L7_2 = {}
    L8_2 = 0
    L9_2 = L5_2 - 1
    L9_2 = L9_2 * 34
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.position = L7_2
    L7_2 = L6_1.setup_button_click
    L8_2 = L6_2
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_reason_click
      L2_3 = L6_2
      L3_3 = L5_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2._reasons
    L9_2 = {}
    L9_2.reason = L5_2
    L9_2.widget = L6_2
    L7_2(L8_2, L9_2)
  end
end

L7_1.create_reasons = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2._reasons
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.widget
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "frame"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_2.reason
    L8_2 = A0_2._reason
    L7_2 = L7_2 == L8_2
    L6_2.selected = L7_2
    L6_2 = L5_2.widget
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "status"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2
    L6_2 = L6_2.findSkinWidget
    L8_2 = "selector"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_2.reason
    L8_2 = A0_2._reason
    L7_2 = L7_2 == L8_2
    L6_2.visible = L7_2
  end
end

L7_1.update_reasons = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "long_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._reason
  L2_2 = 0 < L2_2
  L1_2.stateSelected = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "short_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._reason
  L2_2 = 0 < L2_2
  L1_2.stateSelected = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "notice_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._reason
  L2_2 = 0 < L2_2
  L1_2.stateSelected = L2_2
end

L7_1.update_buttons = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = 0
  end
  A0_2._reason = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_reasons
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_buttons
  L3_2(L4_2)
end

L7_1.on_reason_click = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.moderate_user
  L4_2 = A1_2
  L5_2 = "long"
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_long_btn_MouseButtonPressed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.moderate_user
  L4_2 = A1_2
  L5_2 = "short"
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_short_btn_MouseButtonPressed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.moderate_user
  L4_2 = A1_2
  L5_2 = "notice"
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_notice_btn_MouseButtonPressed = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._locked
  if L3_2 then
    return
  end
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.is_me_moderator
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  A0_2._locked = true
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.moderator
  L5_2 = L4_2
  L4_2 = L4_2.is_action_available
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2, L7_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A0_2.item_popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["chat.moderator_limit_text"]
    L4_2(L5_2, L6_2, L7_2)
    A0_2._locked = false
    return
  end
  L4_2 = A0_2._reason
  if L4_2 == 0 then
    L4_2 = A0_2.item_popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["chat.moderator_select_reason"]
    L4_2(L5_2, L6_2, L7_2)
    A0_2._locked = false
    return
  end
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L4_1.moderate_user_chat
    L1_3 = {}
    L2_3 = A2_2
    L1_3.type = L2_3
    L2_3 = A0_2.uid
    L1_3.uid = L2_3
    L2_3 = A0_2.last_messages
    L1_3.messages = L2_3
    L2_3 = A0_2.room
    L1_3.room = L2_3
    L2_3 = A0_2._reason
    L1_3.reason = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L2_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.exec_sync_command
    L3_3 = L0_3
    L4_3 = true
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    if L1_3 then
      A0_2.accepted = true
      L2_3 = A2_2
      if L2_3 == "notice" then
        L2_3 = TRSTR
        L2_3 = L2_3["chat.moderator.success_notice"]
        if L2_3 then
          goto lbl_31
        end
      end
      L2_3 = TRSTR
      L2_3 = L2_3["chat.moderator.success_ban"]
      ::lbl_31::
      L3_3 = L5_1.show
      L4_3 = {}
      L4_3.text = L2_3
      L5_3 = {}
      
      function L6_3()
        local L0_4, L1_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.close
        L0_4(L1_4)
      end
      
      L5_3.on = L6_3
      L4_3.ok = L5_3
      L3_3(L4_3)
    else
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.close
      L2_3(L3_3)
    end
    A0_2._locked = false
  end
  
  L4_2(L5_2, L6_2)
end

L7_1.moderate_user = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L7_1.on_close = L8_1
return L7_1
