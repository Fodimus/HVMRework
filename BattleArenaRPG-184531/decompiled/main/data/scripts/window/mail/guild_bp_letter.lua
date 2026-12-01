local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.mail.letter"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L2_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.is_action
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.resources
    L2_2 = L1_2
    L1_2 = L1_2.GetImage
    L3_2 = "gamedata/art/actions/icon_guild_bp_golden_action.nxi"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L2_2 = A0_2.layout
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "action_icon"
      L2_2 = L2_2(L3_2, L4_2)
      L2_2.visible = true
      L2_2 = A0_2.layout
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "action_icon"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L2_2
      L2_2 = L2_2.findSkinWidget
      L4_2 = "icon"
      L2_2 = L2_2(L3_2, L4_2)
      L2_2.image = L1_2
    end
  else
    L1_2 = A0_2.layout
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "letter_icon"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  end
end

L7_1.build_icon = L8_1

function L8_1()
  local L0_2, L1_2
  L0_2 = L3_1.instance
  L0_2 = L0_2.guild
  L1_2 = L0_2
  L0_2 = L0_2.is_joined
  return L0_2(L1_2)
end

function L9_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = L3_1.instance
  L1_2 = L0_2.model
  L1_2 = L1_2.guild_battle_pass
  L3_2 = L1_2
  L2_2 = L1_2.is_active
  L5_2 = L0_2
  L4_2 = L0_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.get_rewards
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.guild_battle_pass
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L1_2 or L6_2
  if not L1_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.type
    L10_2.type = L11_2
    L11_2 = L4_1.reward_type
    L11_2 = L11_2._tostring
    L12_2 = L9_2.type
    L11_2 = L11_2[L12_2]
    L12_2 = tonumber
    L13_2 = A0_2.text_params
    L13_2 = L13_2.modifier
    L12_2 = L12_2(L13_2)
    if not L12_2 then
      L13_2 = L3_2
      L12_2 = L3_2.get_modifier
      L14_2 = L11_2
      L16_2 = L2_2
      L15_2 = L2_2.server_time
      L15_2, L16_2 = L15_2(L16_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    end
    if L12_2 then
      L14_2 = L3_2
      L13_2 = L3_2.apply_modifier
      L15_2 = L9_2.amount
      L16_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L10_2.amount = L13_2
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L4_2
    L15_2 = L10_2
    L13_2(L14_2, L15_2)
  end
  return L4_2
end

L7_1.get_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = #L2_2
    if L3_2 ~= 0 then
      L3_2 = A0_2.text_params
      L3_2 = A0_2.text_params
      L3_2 = L3_2.always_hide_reward
    end
  end
  L3_2 = not L3_2 or L3_2
  L4_2 = A0_2.text
  if L4_2 then
    L4_2 = A0_2.text
  end
  L4_2 = L4_2 ~= "" or L4_2
  L6_2 = A0_2
  L5_2 = A0_2.get_show_button
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_remove_at
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2 or L7_2
  L7_2 = L6_2 and L6_2 ~= 0
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = "ui/mail_events/"
  L11_2 = A0_2._layout_name
  L10_2 = L10_2 .. L11_2
  L11_2 = ""
  L12_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L8_2[1]
  A0_2.layout = L8_2
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "header"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.header
  L8_2.caption = L9_2
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "content_text"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.text
  L8_2.caption = L9_2
  L8_2 = log
  L8_2 = L8_2.debug
  L9_2 = "[mail]"
  L10_2 = A0_2.type
  L11_2 = "text:"
  L12_2 = A0_2.text
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "dot"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.unreaded
  L8_2.visible = L9_2
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "letter_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.unreaded
  L9_2 = not L9_2
  L8_2.selected = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.build_icon
  L8_2(L9_2)
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "get_button"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = L5_2
  L8_2.enabled = true
  if L5_2 then
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      
      L1_3 = L8_1
      L1_3 = L1_3()
      if L1_3 then
        L1_3 = L9_1
        L1_3 = L1_3()
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.on_btn_click
          L3_3 = A0_3
          L1_3(L2_3, L3_3)
        else
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_popup
          L3_3 = L8_2
          L4_3 = TRSTR
          L4_3 = L4_3["guild_bp.mail.alert"]
          L1_3(L2_3, L3_3, L4_3)
        end
      else
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_popup
        L3_3 = L8_2
        L4_3 = TRSTR
        L4_3 = L4_3["guild_challenge.top.not_in_squad"]
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    
    L11_2 = A0_2
    L10_2 = A0_2.get_button
    L10_2 = L10_2(L11_2)
    L11_2 = TRSTR
    L10_2 = L11_2[L10_2]
    L11_2 = "nx_common_gold_button"
    L12_2 = L8_1
    L12_2 = L12_2()
    if L12_2 then
      L12_2 = L9_1
      L12_2 = L12_2()
      if L12_2 then
        goto lbl_109
      end
    end
    L11_2 = "nx_common_gray_button"
    ::lbl_109::
    L12_2 = L1_1.change_button_skin
    L13_2 = L8_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L8_2.caption = L10_2
    L12_2 = L1_1.setup_button_click
    L13_2 = L8_2
    L14_2 = L9_2
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.layout
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "second_button"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = false
  end
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "content_text"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2.size
  L10_2 = A0_2.layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "content_text"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2 = L10_2.textSize
  L11_2 = A0_2.layout
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "content_text"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.size = L10_2
  L11_2 = L10_2.height
  L12_2 = L9_2.height
  L11_2 = L11_2 - L12_2
  if not L4_2 then
    L12_2 = L10_2.height
    L11_2 = -L12_2
  end
  L12_2 = A0_2.layout
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "life_period"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2.position
  L14_2 = L13_2.top
  L14_2 = L14_2 + L11_2
  L13_2.top = L14_2
  L14_2 = A0_2.layout
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "rewards"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.visible = L3_2
  if L3_2 then
    L14_2 = L5_1.fill_loot
    L15_2 = A0_2.layout
    L16_2 = L15_2
    L15_2 = L15_2.findWidget
    L17_2 = "rewards_label"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L2_2
    L14_2(L15_2, L16_2)
  end
  if L5_2 or L3_2 then
    if not L3_2 or not L7_2 then
      L14_2 = L12_2.height
      L14_2 = L11_2 + L14_2
      L15_2 = L8_2.height
      L11_2 = L14_2 - L15_2
    end
  elseif not L7_2 then
    L14_2 = L12_2.top
    L14_2 = L11_2 + L14_2
    L15_2 = L8_2.bottom
    L11_2 = L14_2 - L15_2
  else
    L14_2 = L8_2.height
    L11_2 = L11_2 - L14_2
  end
  L12_2.position = L13_2
  L14_2 = A0_2.layout
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "main_hex"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2.size
  L15_2 = math
  L15_2 = L15_2.max
  L16_2 = L14_2.height
  L16_2 = L16_2 + L11_2
  L17_2 = tonumber
  L18_2 = A0_2.layout
  L19_2 = L18_2
  L18_2 = L18_2.getUserString
  L20_2 = "MinHeight"
  L18_2, L19_2, L20_2 = L18_2(L19_2, L20_2)
  L17_2, L18_2, L19_2, L20_2 = L17_2(L18_2, L19_2, L20_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
  L14_2.height = L15_2
  L15_2 = A0_2.layout
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "main_hex"
  L15_2 = L15_2(L16_2, L17_2)
  L15_2.size = L14_2
  L14_2 = A0_2.layout
  L14_2 = L14_2.height
  L15_2 = A0_2.border
  L15_2 = L15_2 * 2
  L14_2 = L14_2 + L15_2
  A0_2.height = L14_2
  L15_2 = A0_2
  L14_2 = A0_2.update_content
  L14_2(L15_2)
end

L7_1.setup = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.letter_popup
  if not L3_2 then
    L3_2 = L6_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.window
    L8_2 = L8_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.letter_popup = L3_2
  end
  L3_2 = A0_2.letter_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.show_popup = L10_1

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
