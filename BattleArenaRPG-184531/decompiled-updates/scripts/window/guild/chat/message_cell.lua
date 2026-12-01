local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.guild_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.utils"
L11_1 = L11_1(L12_1)
L12_1 = {}
L13_1 = {}
L13_1.util_message = "ui/guild/chat_util_message_cell.layout"
L13_1.new_msg_header = "ui/guild/chat_new_msg_header_cell.layout"
L13_1.item_request = "ui/guild/chat_item_request_cell.layout"
L13_1.simple_message = "ui/guild/chat_simple_message_cell.layout"
L13_1.duel_result = "ui/guild/chat_duel_result_cell.layout"
L13_1.join_request = "ui/guild/chat_join_request_cell.layout"
L13_1.duel_request = "ui/guild/chat_duel_request_cell.layout"
L13_1.shared_replay = "ui/guild/chat_shared_replay_cell.layout"
L13_1.red_envelope = "ui/guild/chat_red_envelope_cell.layout"
L13_1.raid_message = "ui/guild/chat_raid_message_cell.layout"
L13_1.moderator_message = "ui/guild/chat_moderator_message_cell.layout"
L12_1._layouts = L13_1
L13_1 = 60

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  if not A0_2 then
    L1_2 = ""
    return L1_2
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 - A0_2
  L3_2 = L13_1
  if L2_2 < L3_2 then
    L3_2 = ""
    return L3_2
  end
  L3_2 = L1_1.timediff_tostring
  L4_2 = L2_2
  L5_2 = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["chat.time_ago_format"]
  L5_2.time = L3_2
  L5_2[1] = L6_2
  return L4_2(L5_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = "setup_"
  L4_2 = assert
  L5_2 = A1_2.msg_type
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 .. L4_2
  L3_2 = L12_1[L3_2]
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.setup_cell = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L12_1._layouts
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L3_2 = error
    L4_2 = "not found message layout for "
    L5_2 = tostring
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = L2_2
  L6_2 = ""
  L7_2 = A0_2
  return L3_2(L4_2, L5_2, L6_2, L7_2)
end

L12_1.create_message = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "time_label"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L14_1
  L4_2 = A1_2.time
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.msg_type
  if L4_2 == "simple_message" then
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "translate"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L4_2.stateSelected
      if L5_2 then
        if L3_2 ~= "" then
          L5_2 = L3_2
          L6_2 = " \194\183 "
          L5_2 = L5_2 .. L6_2
          if L5_2 then
            goto lbl_29
          end
        end
        L5_2 = ""
        ::lbl_29::
        L6_2 = TRSTR
        L6_2 = L6_2["chat.translated"]
        L3_2 = L5_2 .. L6_2
      end
    end
  end
  L2_2.caption = L3_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "content"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L15_1
    L4_2 = L2_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L12_1.update_time_label = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "second_timer_lable"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_1.instance
    L5_2 = L3_2
    L4_2 = L3_2.server_time
    L4_2 = L4_2(L5_2)
    L5_2 = L4_1.settings
    L5_2 = L5_2.red_envelope_chat_lifetime
    L6_2 = A1_2.reward_item_data
    L6_2 = L6_2.expire_at
    if L6_2 then
      L6_2 = A1_2.reward_item_data
      L6_2 = L6_2.expire_at
      L7_2 = A1_2.time
      L5_2 = L6_2 - L7_2
    end
    L6_2 = math
    L6_2 = L6_2.max
    L7_2 = A1_2.time
    L7_2 = L4_2 - L7_2
    L7_2 = L5_2 - L7_2
    L8_2 = 0
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["chat.red_envelope_avalible"]
    L10_2 = L1_1.timediff_tostring
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L8_2.time = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L2_2.caption = L7_2
  end
end

L12_1.update_second_timer = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.type
  if L1_2 == "global" then
    L1_2 = A0_2.data
    L1_2 = L1_2.sender
    if L1_2 then
      L2_2 = L1_2.squad_name
      if L2_2 then
        L2_2 = L1_2.squad_name
        if L2_2 ~= "" then
          L2_2 = " #0fe7ff"
          L3_2 = L1_2.squad_name
          L2_2 = L2_2 .. L3_2
          return L2_2
      end
    end
    else
      L2_2 = " #BBBBBB"
      L3_2 = TRSTR
      L3_2 = L3_2.Without_guild
      L2_2 = L2_2 .. L3_2
      return L2_2
    end
  end
  L1_2 = ""
  return L1_2
end

L12_1.set_guild_name = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "content"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = A0_2.width
  L4_2 = L1_2.width
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 / 2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "bg_left"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "bg_right"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.textSize
  L6_2 = L6_2.width
  L7_2 = tonumber
  L9_2 = L4_2
  L8_2 = L4_2.getUserString
  L10_2 = "AdditionWidth"
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2 = L6_2 + L7_2
  L7_2 = L4_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L5_2 = L1_2.width
  L6_2 = L4_2.width
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L5_2 - L6_2
  L8_2 = L8_2 / 2
  L7_2 = L7_2(L8_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L7_2
  L10_2 = L2_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L2_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = math
  L9_2 = L9_2.ceil
  L10_2 = L5_2 - L6_2
  L10_2 = L10_2 / 2
  L9_2 = L9_2(L10_2)
  L10_2 = L4_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.position = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L5_2 - L7_2
  L10_2 = L3_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L3_2.position = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L7_2
  L10_2 = L3_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L3_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = A0_2.width
  L10_2 = L1_2.height
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.size = L8_2
end

L12_1.setup_new_msg_header = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "content"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = 44
  end
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = 455
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.size = L7_2
  L7_2 = nil
  L8_2 = nil
  L9_2 = A1_2.my_msg
  if L9_2 then
    L9_2 = MyGUI
    L9_2 = L9_2.IntCoord
    L10_2 = 13
    L11_2 = 0
    L12_2 = 442
    L13_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L7_2 = L9_2
    L8_2 = "#467c97"
  else
    L9_2 = MyGUI
    L9_2 = L9_2.IntCoord
    L10_2 = 0
    L11_2 = 0
    L12_2 = 435
    L13_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L7_2 = L9_2
    L8_2 = "#143d5d"
  end
  L5_2.coord = L7_2
  L10_2 = L5_2
  L9_2 = L5_2.findWidget
  L11_2 = "bg"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.colour = L8_2
  L10_2 = L5_2
  L9_2 = L5_2.findWidget
  L11_2 = "message_text"
  L9_2 = L9_2(L10_2, L11_2)
  if A4_2 then
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = L5_2.width
    L12_2 = L9_2.left
    L11_2 = L11_2 - L12_2
    L11_2 = L11_2 - A4_2
    L12_2 = L9_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
  end
  L10_2 = A3_2 or L10_2
  if not A3_2 then
    L10_2 = A1_2.text
  end
  L9_2.caption = L10_2
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = L9_2.textSize
  L12_2 = L12_2.height
  L13_2 = L9_2.height
  L12_2 = L12_2 - L13_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = A0_2.width
  L13_2 = L6_2 + L10_2
  L11_2 = L11_2(L12_2, L13_2)
  A0_2.size = L11_2
  L11_2 = A1_2.my_msg
  if L11_2 then
    L11_2 = TRSTR
    L11_2 = L11_2.YOU
    if L11_2 then
      goto lbl_85
    end
  end
  L11_2 = A1_2.user_name
  if not L11_2 then
    L11_2 = TRSTR
    L11_2 = L11_2.default_user_name
  end
  ::lbl_85::
  L12_2 = L12_1.set_guild_name
  L13_2 = A1_2
  L12_2 = L12_2(L13_2)
  L14_2 = L5_2
  L13_2 = L5_2.findWidget
  L15_2 = "user_icon"
  L13_2 = L13_2(L14_2, L15_2)
  if L13_2 then
    L14_2 = L6_1.fill_player_cell
    L15_2 = L13_2
    L16_2 = A1_2
    L14_2(L15_2, L16_2)
  end
  L14_2 = L15_1
  L15_2 = L5_2
  L16_2 = A1_2
  L14_2(L15_2, L16_2)
  L15_2 = L5_2
  L14_2 = L5_2.findWidget
  L16_2 = "name_role_container"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L14_2
  L15_2 = L14_2.findWidget
  L17_2 = "user_name_label"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L5_2
  L16_2 = L5_2.findWidget
  L18_2 = "role_label"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L14_2.width
  L18_2 = L15_2.width
  L17_2 = L17_2 - L18_2
  L18_2 = L11_2
  L19_2 = L12_2
  L18_2 = L18_2 .. L19_2
  L15_2.caption = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntSize
  L19_2 = math
  L19_2 = L19_2.min
  L20_2 = L15_2.textSize
  L20_2 = L20_2.width
  L21_2 = tonumber
  L23_2 = L15_2
  L22_2 = L15_2.getUserString
  L24_2 = "MaxWidth"
  L22_2, L23_2, L24_2 = L22_2(L23_2, L24_2)
  L21_2, L22_2, L23_2, L24_2 = L21_2(L22_2, L23_2, L24_2)
  L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2)
  L20_2 = L15_2.height
  L18_2 = L18_2(L19_2, L20_2)
  L15_2.size = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntSize
  L19_2 = L15_2.width
  L19_2 = L17_2 + L19_2
  L20_2 = L14_2.height
  L18_2 = L18_2(L19_2, L20_2)
  L14_2.size = L18_2
  L18_2 = L8_1.get_member_role
  L19_2 = A1_2.role
  L18_2 = L18_2(L19_2)
  L16_2.caption = L18_2
end

L12_1._setup_common_message = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2
  if not A0_2 then
    return
  end
  L1_2 = table
  L1_2 = L1_2.pack
  L2_2 = ...
  L1_2 = L1_2(L2_2)
  
  function L2_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = table
    L1_3 = L1_3.unpack
    L2_3 = L1_2
    L1_3, L2_3 = L1_3(L2_3)
    L0_3(L1_3, L2_3)
  end
  
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  if A4_2 then
    L7_2.enabled = A5_2
    if A6_2 then
      L8_2 = L10_1.change_button_skin
      L9_2 = L7_2
      L10_2 = "nx_common_gray_button"
      L8_2(L9_2, L10_2)
    else
      L9_2 = L7_2
      L8_2 = L7_2.isUserString
      L10_2 = "OriginSkin"
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = L10_1.change_button_skin
        L9_2 = L7_2
        L11_2 = L7_2
        L10_2 = L7_2.getUserString
        L12_2 = "OriginSkin"
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2, L12_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      end
    end
    L8_2 = "on_message_button_"
    L9_2 = A1_2
    L10_2 = "_click"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L8_2 = A3_2[L8_2]
    L9_2 = "on_message_button_"
    L10_2 = A1_2
    L11_2 = "_pressed"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L9_2 = A3_2[L9_2]
    if L8_2 or L9_2 then
      L10_2 = L10_1.setup_button_click
      L11_2 = L7_2
      L12_2 = L16_1
      L13_2 = L8_2
      L14_2 = A3_2
      L15_2 = A2_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L16_1
      L14_2 = L9_2
      L15_2 = A3_2
      L16_2 = A2_2
      L17_2 = L7_2
      L13_2, L14_2, L15_2, L16_2, L17_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    end
  else
    L7_2.visible = false
  end
end

L12_1._setup_message_button = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "translate"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.type
  L5_2 = A2_2.on_message_button_translate_click
  if L5_2 then
    L5_2 = L2_1.instance
    L5_2 = L5_2 == "guild" and L5_2
  end
  L6_2 = A1_2.my_msg
  L6_2 = A1_2.is_bot
  L7_2 = L5_2
  L6_2 = L5_2.is_enabled
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.can_translate
  L8_2 = A1_2.text
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = not L6_2
  L6_2 = L5_2 and L6_2
  L7_2 = false
  L8_2 = false
  L9_2 = A1_2.text
  L10_2 = L6_2 or L10_2
  if L6_2 then
    L11_2 = L5_2
    L10_2 = L5_2.get_entry
    L12_2 = A1_2.text
    L10_2 = L10_2(L11_2, L12_2)
  end
  if L10_2 then
    L11_2 = L10_2.state
    L7_2 = L11_2 == "loading"
    L11_2 = L10_2.state
    L11_2 = L11_2 == "done"
    L6_2 = L7_2 or L6_2
    if not L7_2 then
      L12_2 = L10_2.retryable
      L6_2 = L12_2 or L6_2
      L6_2 = L11_2 or L6_2
      if not L12_2 and L11_2 then
        L12_2 = L10_2.same_text
        L6_2 = not L12_2
      end
    end
    L8_2 = L6_2 or L8_2
    L8_2 = L11_2 or L8_2
    if L6_2 and L11_2 then
      L8_2 = L10_2.show_translation
    end
    if L8_2 then
      L12_2 = L9_1.escape_color
      L13_2 = L10_2.translation
      L12_2 = L12_2(L13_2)
      L9_2 = L12_2
    end
  end
  L4_2.stateSelected = L8_2
  L11_2 = L12_1._setup_common_message
  L12_2 = A0_2
  L13_2 = A1_2
  L14_2 = nil
  L15_2 = L9_2
  if L6_2 then
    L16_2 = 30
    if L16_2 then
      goto lbl_90
    end
  end
  L16_2 = 25
  ::lbl_90::
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = L12_1._setup_message_button
  L12_2 = L3_2
  L13_2 = "translate"
  L14_2 = A1_2
  L15_2 = A2_2
  L16_2 = L6_2
  L17_2 = not L7_2
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L4_2.visible = L6_2
  L11_2 = not L7_2
  L4_2.enabled = L11_2
end

L12_1.setup_simple_message = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L12_1._setup_common_message
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "role_label"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = ""
  L4_2 = L2_1.instance
  L4_2 = L4_2.guild
  L5_2 = L4_2
  L4_2 = L4_2.allow_accept_invite
  L4_2 = L4_2(L5_2)
  L5_2 = L12_1._setup_message_button
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "buttons"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "reject"
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = L4_2
  L11_2 = true
  L12_2 = false
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = L12_1._setup_message_button
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "buttons"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "accept"
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = L4_2
  L11_2 = true
  L12_2 = false
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L12_1.setup_join_request = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L12_1._setup_common_message
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = 54
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "item_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.fill_layout
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.transfer_item_data
  L7_2 = L7_2.item_id
  L8_2 = A1_2.state
  L8_2 = L8_2 ~= "ok"
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A1_2.transfer_item_data
  L5_2 = L5_2.locked_received
  if not L5_2 then
    L5_2 = A1_2.transfer_item_data
    L5_2 = L5_2.received
  end
  L6_2 = A1_2.transfer_item_data
  L6_2 = L6_2.unconfirmed_received
  L5_2 = L5_2 + L6_2
  L6_2 = A1_2.transfer_item_data
  L6_2 = L6_2.count
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "items_progress"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.progressPosition = L5_2
  L7_2.progressRange = L6_2
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "progress_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["chat.items_progress_label"]
  L12_2 = L9_1.int_to_string
  L13_2 = L5_2
  L12_2 = L12_2(L13_2)
  L10_2.received = L12_2
  L12_2 = L9_1.int_to_string
  L13_2 = L6_2
  L12_2 = L12_2(L13_2)
  L10_2.count = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "available_label"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "reason_label"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L4_2
  L11_2 = L4_2.findWidget
  L13_2 = "donat_info_panel"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L2_1.instance
  L14_2 = L12_2
  L13_2 = L12_2.server_time
  L13_2 = L13_2(L14_2)
  L14_2 = L12_2.model
  L14_2 = L14_2.user
  L14_2 = L14_2.pvp_arena
  L15_2 = L14_2
  L14_2 = L14_2.get_current_league
  L16_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L4_1.item_requests
  L15_2 = L15_2.by_league
  L15_2 = L15_2[L14_2]
  L17_2 = L11_2
  L16_2 = L11_2.findWidget
  L18_2 = "gold_label"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L9_1.int_to_string
  L18_2 = L15_2.transfer_item_gold
  L17_2 = L17_2(L18_2)
  L16_2.caption = L17_2
  L16_2 = L10_1.setup_exp_color
  L18_2 = L11_2
  L17_2 = L11_2.findWidget
  L19_2 = "exp_label"
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L17_2(L18_2, L19_2)
  L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L17_2 = L11_2
  L16_2 = L11_2.findWidget
  L18_2 = "exp_label"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = tostring
  L18_2 = L11_1.get_exp_amount
  L19_2 = L3_1.transfer_item_team_exp
  L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L18_2(L19_2)
  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L16_2.caption = L17_2
  L17_2 = L4_2
  L16_2 = L4_2.findWidget
  L18_2 = "transfer_item"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A1_2.state
  if L17_2 == "ok" then
    L17_2 = A1_2.available
    L18_2 = A1_2.need
    L9_2.visible = true
    L10_2.visible = false
    L11_2.visible = true
    L19_2 = {}
    L20_2 = L16_2.position
    L20_2 = L20_2.left
    L21_2 = 23
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L16_2.position = L19_2
    if L18_2 then
      L19_2 = L0_1.format
      L20_2 = {}
      L21_2 = TRSTR
      L21_2 = L21_2["chat.has_items_full_format"]
      L20_2.amount = L17_2
      L20_2.required = L18_2
      L20_2[1] = L21_2
      L19_2 = L19_2(L20_2)
      L9_2.caption = L19_2
    else
      L19_2 = L0_1.format
      L20_2 = {}
      L21_2 = TRSTR
      L21_2 = L21_2["chat.has_items_short_format"]
      L20_2.amount = L17_2
      L20_2[1] = L21_2
      L19_2 = L19_2(L20_2)
      L9_2.caption = L19_2
    end
    L20_2 = L7_2
    L19_2 = L7_2.getUserString
    L21_2 = "NormalColour"
    L19_2 = L19_2(L20_2, L21_2)
    L7_2.colour = L19_2
    A1_2.btn_transfer_item_gray = false
  else
    A1_2.btn_transfer_item_gray = true
    L9_2.visible = false
    L10_2.visible = true
    L11_2.visible = false
    L17_2 = A1_2.state
    if L17_2 == "day_limit" then
      L17_2 = L0_1.format
      L18_2 = {}
      L19_2 = TRSTR
      L19_2 = L19_2["chat.item_request_day_limit_format"]
      L20_2 = L1_1.timediff_tostring
      L21_2 = L12_2.model
      L21_2 = L21_2.item_sends
      L22_2 = L21_2
      L21_2 = L21_2.get_time_to_reset
      L24_2 = L12_2
      L23_2 = L12_2.server_time
      L23_2, L24_2 = L23_2(L24_2)
      L21_2, L22_2, L23_2, L24_2 = L21_2(L22_2, L23_2, L24_2)
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
      L18_2.time = L20_2
      L18_2[1] = L19_2
      L17_2 = L17_2(L18_2)
      L10_2.caption = L17_2
    else
      L17_2 = TRSTR
      L18_2 = "chat.item_request_"
      L19_2 = A1_2.state
      L18_2 = L18_2 .. L19_2
      L17_2 = L17_2[L18_2]
      L10_2.caption = L17_2
    end
    L18_2 = L7_2
    L17_2 = L7_2.getUserString
    L19_2 = "DisabledColour"
    L17_2 = L17_2(L18_2, L19_2)
    L7_2.colour = L17_2
  end
  L17_2 = L12_1._setup_message_button
  L18_2 = L4_2
  L19_2 = "transfer_item"
  L20_2 = A1_2
  L21_2 = A2_2
  L22_2 = A1_2.my_msg
  L22_2 = not L22_2
  L23_2 = true
  L24_2 = A1_2.state
  L24_2 = L24_2 ~= "ok"
  L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L17_2 = L12_1._setup_message_button
  L18_2 = L4_2
  L19_2 = "transfer_info"
  L20_2 = A1_2
  L21_2 = A2_2
  L22_2 = A1_2.my_msg
  L22_2 = L22_2 and L5_2 ~= 0
  L23_2 = true
  L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  L17_2 = A1_2.my_msg
  if L17_2 then
    L17_2 = L2_1.instance
    L17_2 = L17_2.chat_popup
    L18_2 = L17_2.mark_item_transfer
    L19_2 = L12_2
    L20_2 = A1_2.update_time
    L18_2(L19_2, L20_2)
    L11_2.visible = false
  end
end

L12_1.setup_item_request = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L12_1._setup_common_message
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "duel_request"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "status_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.state_text
  L5_2.caption = L6_2
  L6_2 = A1_2.duel
  L7_2 = false
  L9_2 = L6_2
  L8_2 = L6_2.is_started
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = L6_2.blue_user
    if L8_2 then
      L8_2 = L6_2.blue_user
      L8_2 = L8_2.name
      if L8_2 then
        goto lbl_31
      end
    end
    L8_2 = TRSTR
    L8_2 = L8_2.default_user_name
    ::lbl_31::
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["chat.duel.duel_active_message"]
    L10_2.name = L8_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L5_2.caption = L9_2
  else
    L9_2 = L6_2
    L8_2 = L6_2.is_preparing
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = TRSTR
      L8_2 = L8_2["chat.duel_state_preparing"]
      L5_2.caption = L8_2
    else
      L9_2 = L6_2
      L8_2 = L6_2.is_active
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L7_2 = true
        L8_2 = TRSTR
        L8_2 = L8_2["chat.duel_state_wait"]
        L5_2.caption = L8_2
      else
        L8_2 = TRSTR
        L8_2 = L8_2["chat.duel_state_finished"]
        L5_2.caption = L8_2
      end
    end
  end
  L8_2 = L12_1._setup_message_button
  L9_2 = L4_2
  L10_2 = "duel_accept"
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = A1_2.my_msg
  L13_2 = not L13_2
  L14_2 = L7_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
end

L12_1.setup_duel_request = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A2_2
  L4_2 = A2_2.setup_duel_icon
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "icon"
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "user_name_label_1"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.replay_data
  L5_2 = L5_2.red_name
  L4_2.caption = L5_2
  L4_2 = L6_1.fill_player_cell
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "user_icon_1"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.red_uid
  L6_2.uid = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.red_name
  L6_2.name = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.red_level
  L6_2.level = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.red_avatar
  L6_2.avatar = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.red_vip_level
  L6_2.vip_level = L7_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "user_name_label_2"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.replay_data
  L5_2 = L5_2.blue_name
  L4_2.caption = L5_2
  L4_2 = L6_1.fill_player_cell
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "user_icon_2"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.blue_uid
  L6_2.uid = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.blue_name
  L6_2.name = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.blue_level
  L6_2.level = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.blue_avatar
  L6_2.avatar = L7_2
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.blue_vip_level
  L6_2.vip_level = L7_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "time_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L14_1
  L6_2 = A1_2.time
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L12_1._setup_message_button
  L5_2 = L3_2
  L6_2 = "replay"
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.result_code
  L10_2 = L3_1.battle_result_code
  L10_2 = L10_2.cancel
  L9_2 = L9_2 ~= L10_2
  L10_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L12_1._setup_message_button
  L5_2 = L3_2
  L6_2 = "replay_info"
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = true
  L10_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = A0_2.width
  L6_2 = L3_2.height
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.size = L4_2
end

L12_1.setup_duel_result = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "setup_shared_replay:"
  L6_2 = L0_1.tostringf
  L7_2 = A1_2.replay_data
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L4_2 = L10_1.get_name_or_banned_name
  L5_2 = A1_2.replay_data
  L5_2 = L5_2.red_name
  L6_2 = A1_2.replay_data
  L6_2 = L6_2.mode
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L10_1.get_name_or_banned_name
  L6_2 = A1_2.replay_data
  L6_2 = L6_2.blue_name
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.mode
  L7_2 = not L7_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "message_comment"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.replay_data
  L7_2 = L7_2.comment
  L6_2.caption = L7_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "user_name_label_1"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L4_2
  L6_2 = L6_1.setup_guild_name
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "user_guild_label_1"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.replay_data
  L8_2 = L8_2.red_squad_name
  L6_2(L7_2, L8_2)
  L6_2 = L6_1.fill_player_cell
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "user_icon_1"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.red_uid
  L8_2.uid = L9_2
  L8_2.name = L4_2
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.red_level
  L8_2.level = L9_2
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.red_avatar
  L8_2.avatar = L9_2
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.red_vip_level
  L8_2.vip_level = L9_2
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "user_name_label_2"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L5_2
  L6_2 = L6_1.setup_guild_name
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "user_guild_label_2"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.replay_data
  L8_2 = L8_2.blue_squad_name
  L6_2(L7_2, L8_2)
  L6_2 = L6_1.fill_player_cell
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "user_icon_2"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.blue_uid
  L8_2.uid = L9_2
  L8_2.name = L5_2
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.blue_level
  L8_2.level = L9_2
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.blue_avatar
  L8_2.avatar = L9_2
  L9_2 = A1_2.replay_data
  L9_2 = L9_2.blue_vip_level
  L8_2.vip_level = L9_2
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "time_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L14_1
  L8_2 = A1_2.time
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = L12_1._setup_message_button
  L7_2 = L3_2
  L8_2 = "replay"
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A1_2.replay_data
  L11_2 = L11_2.result_code
  L12_2 = L3_1.battle_result_code
  L12_2 = L12_2.cancel
  L11_2 = L11_2 ~= L12_2
  L12_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L12_1._setup_message_button
  L7_2 = L3_2
  L8_2 = "replay_info"
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = true
  L12_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A0_2.width
  L8_2 = L3_2.height
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.size = L6_2
end

L12_1.setup_shared_replay = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "message_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.text
  L4_2.caption = L5_2
  L5_2 = A1_2.is_negative
  if L5_2 then
    L5_2 = "Negative"
    if L5_2 then
      goto lbl_16
    end
  end
  L5_2 = "Positive"
  ::lbl_16::
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "bg"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.getUserString
  L9_2 = L5_2
  L10_2 = "Colour"
  L9_2 = L9_2 .. L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.colour = L7_2
  L7_2 = L3_2
  L6_2 = L3_2.getUserString
  L8_2 = L5_2
  L9_2 = "TextColour"
  L8_2 = L8_2 .. L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.textColour = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A0_2.width
  L8_2 = L3_2.height
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.size = L6_2
end

L12_1.setup_util_message = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "message_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.text
  L4_2.caption = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = A0_2.width
  L7_2 = L3_2.height
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.size = L5_2
end

L12_1.setup_raid_message = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 24
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "message_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "#ff2400"
  L8_2 = A1_2.text
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = 0
  L9_2 = L6_2.textSize
  L9_2 = L9_2.height
  L10_2 = L6_2.height
  L9_2 = L9_2 - L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L4_2.width
  L10_2 = L3_2 + L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L6_2.width
  L10_2 = L4_2.height
  L10_2 = L10_2 - 8
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L5_2.width
  L10_2 = L4_2.height
  L10_2 = L10_2 - 2
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = A0_2.width
  L10_2 = L4_2.height
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.size = L8_2
end

L12_1.setup_moderator_message = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = L12_1._setup_common_message
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = 54
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "item_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.time
  L7_2 = L6_2 - L7_2
  L8_2 = 1.25
  L10_2 = L4_2
  L9_2 = L4_2.createWidget
  L11_2 = "ImageWidget"
  L12_2 = "nx_offer_shop_reward_red_envelope"
  L13_2 = MyGUI
  L13_2 = L13_2.IntCoord
  L14_2 = 0
  L15_2 = -2
  L16_2 = 30 * L8_2
  L17_2 = 30 * L8_2
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L14_2 = MyGUI
  L14_2 = L14_2.Align
  L14_2 = L14_2()
  L15_2 = ""
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = {}
  L11_2 = A1_2.reward_item_data
  L11_2 = L11_2.reward
  L11_2 = L11_2[1]
  L10_2.reward = L11_2
  L10_2.scale = L8_2
  L10_2.skin = "nx_item_29x27_text"
  L11_2 = L7_1.create_red_envelope_item
  L12_2 = L9_2
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L11_2 = A1_2.reward_item_data
  L11_2 = L11_2.max_count
  L12_2 = A1_2.reward_item_data
  L12_2 = L12_2.taken
  L14_2 = L3_2
  L13_2 = L3_2.findWidget
  L15_2 = "items_progress"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.progressPosition = L12_2
  L13_2.progressRange = L11_2
  L15_2 = L3_2
  L14_2 = L3_2.findWidget
  L16_2 = "progress_label"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L0_1.format
  L16_2 = {}
  L17_2 = TRSTR
  L17_2 = L17_2["chat.red_envelope_progress_label"]
  L18_2 = L9_1.int_to_string
  L19_2 = L12_2
  L18_2 = L18_2(L19_2)
  L16_2.received = L18_2
  L18_2 = L9_1.int_to_string
  L19_2 = L11_2
  L18_2 = L18_2(L19_2)
  L16_2.count = L18_2
  L16_2[1] = L17_2
  L15_2 = L15_2(L16_2)
  L14_2.caption = L15_2
  L16_2 = L3_2
  L15_2 = L3_2.findWidget
  L17_2 = "second_timer_lable"
  L15_2 = L15_2(L16_2, L17_2)
  L15_2.visible = true
  L16_2 = L4_1.settings
  L16_2 = L16_2.red_envelope_chat_lifetime
  L17_2 = A1_2.reward_item_data
  L17_2 = L17_2.expire_at
  if L17_2 then
    L17_2 = A1_2.reward_item_data
    L17_2 = L17_2.expire_at
    L18_2 = A1_2.time
    L16_2 = L17_2 - L18_2
  end
  L17_2 = L0_1.format
  L18_2 = {}
  L19_2 = TRSTR
  L19_2 = L19_2["chat.red_envelope_avalible"]
  L20_2 = L1_1.timediff_tostring
  L21_2 = L16_2 - L7_2
  L20_2 = L20_2(L21_2)
  L18_2.time = L20_2
  L18_2[1] = L19_2
  L17_2 = L17_2(L18_2)
  L15_2.caption = L17_2
  L18_2 = L3_2
  L17_2 = L3_2.findWidget
  L19_2 = "take_red_envelope"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = A1_2.state
  if L18_2 == "ok" then
    L19_2 = L13_2
    L18_2 = L13_2.getUserString
    L20_2 = "NormalColour"
    L18_2 = L18_2(L19_2, L20_2)
    L13_2.colour = L18_2
  else
    L18_2 = A1_2.state
    if L18_2 == "closed" then
      L15_2.visible = false
      L18_2 = L10_1.change_button_skin
      L19_2 = L17_2
      L20_2 = "nx_common_gray_button"
      L18_2(L19_2, L20_2)
      L19_2 = L13_2
      L18_2 = L13_2.getUserString
      L20_2 = "DisabledColour"
      L18_2 = L18_2(L19_2, L20_2)
      L13_2.colour = L18_2
    end
  end
  L18_2 = L12_1._setup_message_button
  L19_2 = L3_2
  L20_2 = "take_red_envelope"
  L21_2 = A1_2
  L22_2 = A2_2
  L23_2 = A1_2.my_msg
  L23_2 = not L23_2
  L24_2 = true
  L25_2 = A1_2.state
  L25_2 = L25_2 ~= "ok"
  L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
end

L12_1.setup_red_envelope = L17_1
return L12_1
