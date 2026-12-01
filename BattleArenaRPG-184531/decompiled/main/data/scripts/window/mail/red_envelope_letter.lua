local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.mail.letter"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L3_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2["red_envelope.info_reward_title"]
  L3_2 = " "
  L4_2 = L4_1.get_red_envelope_name_text
  L5_2 = A0_2.text_params
  L5_2 = L5_2.red_envelope_type
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 .. L3_2 .. L4_2
  A0_2.header = L2_2
  L2_2 = TRSTR
  L2_2 = L2_2["red_envelope.mail.info"]
  L3_2 = "\n"
  L4_2 = L4_1.get_red_envelope_info_reward_text
  L5_2 = A0_2.text_params
  L5_2 = L5_2.red_envelope_type
  L6_2 = A0_2.text_params
  L6_2 = L6_2.red_envelope_id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "    "
  L6_2 = L4_1.get_red_envelope_info_all_reward_text
  L7_2 = A0_2.text_params
  L7_2 = L7_2.red_envelope_id
  L6_2 = L6_2(L7_2)
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
  A0_2.text = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "red_envelope"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.text_params
  L2_2 = L2_2.red_envelope_id
  L3_2 = L4_1.construct_red_envelope_reward
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = L3_2[1]
  L4_2.reward = L5_2
  L4_2.scale = 1
  L4_2.skin = "nx_item_square"
  L4_2.square = true
  L5_2 = L6_1.create_red_envelope_item
  L6_2 = L1_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L7_1.build_icon = L8_1

function L8_1()
  local L0_2, L1_2
  L0_2 = L2_1.instance
  L0_2 = L0_2.guild
  L1_2 = L0_2
  L0_2 = L0_2.is_joined
  return L0_2(L1_2)
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.findSkinWidget
  L3_2 = "gems_bg_img"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "chest_bg_img"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "perk_bg_img"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.visible
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.findSkinWidget
    L6_2 = "perk_icon_red_envelope"
    return L4_2(L5_2, L6_2)
  else
    L4_2 = L2_2.visible
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.findSkinWidget
      L6_2 = "chest_icon_red_envelope"
      return L4_2(L5_2, L6_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.findSkinWidget
      L6_2 = "gems_icon_red_envelope"
      return L4_2(L5_2, L6_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.text
  if L2_2 then
    L2_2 = A0_2.text
  end
  L2_2 = L2_2 ~= "" or L2_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/mail_events/red_envelope_mail_cell.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.layout = L3_2
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "header"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.header
  L3_2.caption = L4_2
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "content_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.text
  L3_2.caption = L4_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "[mail]"
  L5_2 = A0_2.type
  L6_2 = "text:"
  L7_2 = A0_2.text
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "dot"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.unreaded
  L3_2.visible = L4_2
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "letter_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.unreaded
  L4_2 = not L4_2
  L3_2.selected = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.build_icon
  L3_2(L4_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "get_button"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = true
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = L8_1
    L1_3 = L1_3()
    if L1_3 then
      L1_3 = require
      L2_3 = "ui.scene_manager"
      L1_3 = L1_3(L2_3)
      L2_3 = L9_1
      L3_3 = A0_2.layout
      L2_3 = L2_3(L3_3)
      L3_3 = L1_1.drop_widget
      L4_3 = L2_3
      L5_3 = L1_3.current_scene
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.on_btn_click
      L5_3 = A0_3
      L3_3(L4_3, L5_3)
    else
      L1_3 = A0_2.letter_popup
      if not L1_3 then
        L1_3 = L5_1
        L2_3 = MyGUI
        L2_3 = L2_3.LayoutManager
        L2_3 = L2_3.getInstancePtr
        L2_3 = L2_3()
        L3_3 = L2_3
        L2_3 = L2_3.loadLayout
        L4_3 = "ui/common/notification_popup.layout"
        L5_3 = ""
        L6_3 = A0_2.window
        L6_3 = L6_3.root
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
        L2_3 = L2_3[1]
        L1_3 = L1_3(L2_3)
        A0_2.letter_popup = L1_3
      end
      L1_3 = A0_2.letter_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = L3_2
      L4_3 = TRSTR
      L4_3 = L4_3["red_envelope.mail.allert"]
      L1_3(L2_3, L3_3, L4_3)
    end
  end
  
  L6_2 = A0_2
  L5_2 = A0_2.get_button
  L5_2 = L5_2(L6_2)
  L6_2 = TRSTR
  L5_2 = L6_2[L5_2]
  L6_2 = "nx_common_gold_button"
  L7_2 = L8_1
  L7_2 = L7_2()
  if not L7_2 then
    L6_2 = "nx_common_gray_button"
  end
  L7_2 = L1_1.change_button_skin
  L8_2 = L3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L3_2.caption = L5_2
  L7_2 = L1_1.setup_button_click
  L8_2 = L3_2
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "content_text"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2.size
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "content_text"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.textSize
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "content_text"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.size = L8_2
  L9_2 = L8_2.height
  L10_2 = L7_2.height
  L9_2 = L9_2 - L10_2
  if not L2_2 then
    L10_2 = L8_2.height
    L9_2 = -L10_2
  end
  L10_2 = A0_2.layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "life_period"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2.position
  L12_2 = L11_2.top
  L12_2 = L12_2 + L9_2
  L11_2.top = L12_2
  L10_2.position = L11_2
  L12_2 = A0_2.layout
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "main_hex"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.size
  L13_2 = math
  L13_2 = L13_2.max
  L14_2 = L12_2.height
  L14_2 = L14_2 + L9_2
  L15_2 = tonumber
  L16_2 = A0_2.layout
  L17_2 = L16_2
  L16_2 = L16_2.getUserString
  L18_2 = "MinHeight"
  L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
  L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2, L18_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  L12_2.height = L13_2
  L13_2 = A0_2.layout
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "main_hex"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.size = L12_2
  L12_2 = A0_2.layout
  L12_2 = L12_2.height
  L13_2 = A0_2.border
  L13_2 = L13_2 * 2
  L12_2 = L12_2 + L13_2
  A0_2.height = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.update_content
  L12_2(L13_2)
end

L7_1.setup = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_window_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.letter_popup
  if L1_2 then
    L1_2 = A0_2.letter_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L7_1.on_window_close = L10_1
return L7_1
