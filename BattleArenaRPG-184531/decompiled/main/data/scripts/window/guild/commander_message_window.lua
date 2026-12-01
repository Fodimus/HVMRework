local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "commander_message"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.guild_icon = A1_2
  A0_2.layout = "ui/guild/commander_message_window.layout"
end

L5_1._init = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "send_btn"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._btn_send = L1_2
  L1_2 = A0_2._btn_send
  L1_2.enabled = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "message_title"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._edit_title = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "message_text"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._edit_text = L1_2
  L1_2 = A0_2._edit_title
  L2_2 = L1_2
  L1_2 = L1_2.eventEditTextChange
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_button
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._edit_text
  L2_2 = L1_2
  L1_2 = L1_2.eventEditTextChange
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_button
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = {}
  L2_2.is_chosen = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "recipient_commander"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.widget = L3_2
  L1_2.commander = L2_2
  L2_2 = {}
  L2_2.is_chosen = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "recipient_coleader"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.widget = L3_2
  L1_2.coleader = L2_2
  L2_2 = {}
  L2_2.is_chosen = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "recipient_sergeant"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.widget = L3_2
  L1_2.sergeant = L2_2
  L2_2 = {}
  L2_2.is_chosen = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "recipient_recruit"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.widget = L3_2
  L1_2.recruit = L2_2
  L2_2 = {}
  L2_2.is_chosen = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "recipient_all"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.widget = L3_2
  L1_2.all = L2_2
  A0_2._recipients = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_recipients
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  L1_2 = L1_2.info
  L1_2 = L1_2.role
  L2_2 = L3_1.guild_member_role
  L2_2 = L2_2.coleader
  L1_2 = L1_2 == L2_2
  A0_2.is_coleader = L1_2
  L1_2 = A0_2.is_coleader
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "coleader_label"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = TRSTR
    L2_2 = L2_2["commander_message.recipient.coleader"]
    L1_2.caption = L2_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "recipient_coleader"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "status"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.enabled = false
  end
end

L5_1.on_show = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "status"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "selector"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = A1_2
end

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = true
  L2_2 = A0_2._edit_title
  L2_2 = L2_2.caption
  L2_2 = #L2_2
  if L2_2 == 0 then
    L1_2 = false
  end
  L2_2 = A0_2._edit_text
  L2_2 = L2_2.caption
  L2_2 = #L2_2
  if L2_2 == 0 then
    L1_2 = false
  end
  L2_2 = A0_2._btn_send
  L2_2.enabled = L1_2
end

L5_1.update_button = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._recipients
  L1_2 = L1_2.all
  L2_2 = A0_2._recipients
  L2_2 = L2_2.coleader
  L2_2 = L2_2.is_chosen
  if L2_2 then
    L2_2 = A0_2._recipients
    L2_2 = L2_2.sergeant
    L2_2 = L2_2.is_chosen
    if L2_2 then
      L2_2 = A0_2._recipients
      L2_2 = L2_2.recruit
      L2_2 = L2_2.is_chosen
    end
  end
  L1_2.is_chosen = L2_2
  L1_2 = pairs
  L2_2 = A0_2._recipients
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L6_1
    L7_2 = L5_2.widget
    L8_2 = L5_2.is_chosen
    L6_2(L7_2, L8_2)
  end
end

L5_1.update_recipients = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.resetKeyFocusWidget
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_button
  L2_2(L3_2)
end

L5_1.on_message_text_EditSelectAccept = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.resetKeyFocusWidget
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_button
  L2_2(L3_2)
end

L5_1.on_message_title_EditSelectAccept = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_button
  L1_2(L2_2)
end

L5_1.on_show_modal = L7_1

function L7_1(A0_2, ...)
  local L1_2
end

L5_1.on_recipient_commander_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._recipients
  L1_2 = L1_2.sergeant
  L2_2 = A0_2._recipients
  L2_2 = L2_2.sergeant
  L2_2 = L2_2.is_chosen
  L2_2 = not L2_2
  L1_2.is_chosen = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_recipients
  L1_2(L2_2)
end

L5_1.on_recipient_sergeant_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.is_coleader
  if L1_2 then
    return
  end
  L1_2 = A0_2._recipients
  L1_2 = L1_2.coleader
  L2_2 = A0_2._recipients
  L2_2 = L2_2.coleader
  L2_2 = L2_2.is_chosen
  L2_2 = not L2_2
  L1_2.is_chosen = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_recipients
  L1_2(L2_2)
end

L5_1.on_recipient_coleader_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._recipients
  L1_2 = L1_2.recruit
  L2_2 = A0_2._recipients
  L2_2 = L2_2.recruit
  L2_2 = L2_2.is_chosen
  L2_2 = not L2_2
  L1_2.is_chosen = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_recipients
  L1_2(L2_2)
end

L5_1.on_recipient_recruit_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._recipients
  L1_2 = L1_2.all
  L2_2 = A0_2._recipients
  L2_2 = L2_2.all
  L2_2 = L2_2.is_chosen
  L2_2 = not L2_2
  L1_2.is_chosen = L2_2
  L1_2 = A0_2._recipients
  L1_2 = L1_2.coleader
  L2_2 = A0_2.is_coleader
  if L2_2 then
    L2_2 = true
    if L2_2 then
      goto lbl_19
    end
  end
  L2_2 = A0_2._recipients
  L2_2 = L2_2.all
  L2_2 = L2_2.is_chosen
  ::lbl_19::
  L1_2.is_chosen = L2_2
  L1_2 = A0_2._recipients
  L1_2 = L1_2.sergeant
  L2_2 = A0_2._recipients
  L2_2 = L2_2.all
  L2_2 = L2_2.is_chosen
  L1_2.is_chosen = L2_2
  L1_2 = A0_2._recipients
  L1_2 = L1_2.recruit
  L2_2 = A0_2._recipients
  L2_2 = L2_2.all
  L2_2 = L2_2.is_chosen
  L1_2.is_chosen = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_recipients
  L1_2(L2_2)
end

L5_1.on_recipient_all_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.get_members
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.role
    L10_2 = L3_1.guild_member_role
    L10_2 = L10_2.commander
    if L9_2 == L10_2 then
      L9_2 = A0_2._recipients
      L9_2 = L9_2.commander
      L9_2 = L9_2.is_chosen
      if L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = L8_2.uid
        L9_2(L10_2, L11_2)
      end
    else
      L9_2 = L8_2.role
      L10_2 = L3_1.guild_member_role
      L10_2 = L10_2.coleader
      if L9_2 == L10_2 then
        L9_2 = A0_2._recipients
        L9_2 = L9_2.coleader
        L9_2 = L9_2.is_chosen
        if L9_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L3_2
          L11_2 = L8_2.uid
          L9_2(L10_2, L11_2)
        end
      else
        L9_2 = L8_2.role
        L10_2 = L3_1.guild_member_role
        L10_2 = L10_2.sergeant
        if L9_2 == L10_2 then
          L9_2 = A0_2._recipients
          L9_2 = L9_2.sergeant
          L9_2 = L9_2.is_chosen
          if L9_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L3_2
            L11_2 = L8_2.uid
            L9_2(L10_2, L11_2)
          end
        else
          L9_2 = L8_2.role
          L10_2 = L3_1.guild_member_role
          L10_2 = L10_2.recruit
          if L9_2 == L10_2 then
            L9_2 = A0_2._recipients
            L9_2 = L9_2.recruit
            L9_2 = L9_2.is_chosen
            if L9_2 then
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L3_2
              L11_2 = L8_2.uid
              L9_2(L10_2, L11_2)
            end
          end
        end
      end
    end
  end
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L4_1.commander_message
    L5_2 = {}
    L5_2.recipients = L3_2
    L6_2 = A0_2._edit_text
    L6_2 = L6_2.caption
    L5_2.text = L6_2
    L6_2 = A0_2._edit_title
    L6_2 = L6_2.caption
    L5_2.title = L6_2
    L6_2 = L2_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.get_user_name
    L6_2 = L6_2(L7_2)
    L5_2.sender = L6_2
    L6_2 = json
    L6_2 = L6_2.encode
    L7_2 = A0_2.guild_icon
    L6_2 = L6_2(L7_2)
    L5_2.icon = L6_2
    L4_2 = L4_2(L5_2)
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.execute
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.force_commit
    L7_2 = false
    L5_2(L6_2, L7_2)
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.send_event
    L7_2 = "alliance"
    L8_2 = {}
    L8_2.k1 = "message_sent"
    L9_2 = tostring
    L10_2 = A0_2._recipients
    L10_2 = L10_2.commander
    L10_2 = L10_2.is_chosen
    L9_2 = L9_2(L10_2)
    L10_2 = "_"
    L11_2 = tostring
    L12_2 = A0_2._recipients
    L12_2 = L12_2.sergeant
    L12_2 = L12_2.is_chosen
    L11_2 = L11_2(L12_2)
    L12_2 = "_"
    L13_2 = tostring
    L14_2 = A0_2._recipients
    L14_2 = L14_2.recruit
    L14_2 = L14_2.is_chosen
    L13_2 = L13_2(L14_2)
    L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
    L8_2.k2 = L9_2
    L9_2 = L3_1.guild_member_role
    L9_2 = L9_2._tostring
    L10_2 = L1_2.info
    L10_2 = L10_2.role
    L9_2 = L9_2[L10_2]
    L8_2.k3 = L9_2
    L9_2 = L1_2.name
    L8_2.type = L9_2
    L9_2 = L1_2.self_guild_info
    L9_2 = L9_2.min_fame
    L8_2.value = L9_2
    L9_2 = L1_2.self_guild_info
    L9_2 = L9_2.members_count
    L8_2.count = L9_2
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
  end
end

L5_1.on_send_btn_MouseButtonClick = L7_1
return L5_1
