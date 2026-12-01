local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_sale_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "choose_fortune_pass_modal"
L8_1 = {}
L9_1 = {}
L9_1.icon = "gamedata/art/actions/fortune_tickets_double.nxi"
L9_1.text = "fortune.pass.reward_1"
L10_1 = {}
L10_1.icon = "gamedata/art/actions/double_badge.nxi"
L10_1.text = "fortune.pass.reward_2"
L11_1 = {}
L11_1.icon = "gamedata/art/actions/fortune_tickets_triple.nxi"
L11_1.text = "fortune.pass.reward_3"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "fortune_action"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  A0_2._action_end_time = L3_2
end

L7_1.set_action_time = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L3_1.fortune_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L7_1.pass_donate_id = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L3_1.fortune_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L7_1.advance_pass_donate_id = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = {}
  L5_2 = L3_1.fortune_pass_rewards
  L5_2 = L5_2.by_donate_id
  L5_2 = L5_2[A1_2]
  L6_2 = {}
  A0_2.reward_gems = L6_2
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L5_1.extra_reward_type
    L12_2 = L12_2.gems
    if L11_2 == L12_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.reward_gems
      L13_2 = {}
      L14_2 = L5_1.extra_reward_type
      L14_2 = L14_2.gems
      L13_2.type = L14_2
      L14_2 = L3_2.model
      L14_2 = L14_2.user
      L15_2 = L14_2
      L14_2 = L14_2.get_vip_bonus_gems
      L16_2 = L10_2.amount
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.amount = L14_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L2_2.rewards = L4_2
  return L2_2
end

L7_1.pass_rewards = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/actions/fortune_pass.nxi"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = true
  return L1_2, L2_2
end

L7_1.pass_icon = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.fortune
  L4_2 = L2_2
  L3_2 = L2_2.get_action_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.have_pass
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L7_1.is_buy_available = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.fortune
  L4_2 = L2_2
  L3_2 = L2_2.sale_available
  L5_2 = L1_2
  return L3_2(L4_2, L5_2)
end

L7_1.is_sale_available = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.fortune
  L3_2 = L2_2
  L2_2 = L2_2.buyed_pass_id
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L7_1.buyed_pass_id = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L3_1.fortune_settings
  L1_2 = L1_2.sale_pass_benefit
  return L1_2
end

L7_1.sale_benefit = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = TRSTR
  L1_2 = L1_2["fortune.pass.rewards_text_1"]
  L2_2 = " "
  L3_2 = TRSTR
  L3_2 = L3_2["fortune.pass.rewards_text_2"]
  L1_2 = L1_2 .. L2_2 .. L3_2
  return L1_2
end

L7_1.reward_header_text = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.fortune
  L5_2 = L3_2
  L4_2 = L3_2.get_action_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L6_2 = L1_2
    L5_2 = L1_2.destroyAllChilds
    L5_2(L6_2)
    L5_2 = 11
    L6_2 = 30
    L7_2 = 1
    L8_2 = 3
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L1_2
      L11_2 = L1_2.createWidget
      L13_2 = "Widget"
      L14_2 = "PanelEmpty"
      L15_2 = MyGUI
      L15_2 = L15_2.IntCoord
      L16_2 = 0
      L17_2 = L5_2
      L18_2 = 230
      L19_2 = L6_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L16_2 = MyGUI
      L16_2 = L16_2.Align
      L16_2 = L16_2()
      L17_2 = ""
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L12_2 = L4_1.create_image_widget
      L13_2 = L11_2
      L14_2 = {}
      L14_2.w = 35
      L14_2.h = 30
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = L11_2
      L13_2 = L11_2.createWidget
      L15_2 = "TextWidget"
      L16_2 = "ng_label_autosize"
      L17_2 = MyGUI
      L17_2 = L17_2.IntCoord
      L18_2 = 40
      L19_2 = 0
      L20_2 = 170
      L21_2 = 30
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L18_2 = MyGUI
      L18_2 = L18_2.Align
      L18_2 = L18_2()
      L19_2 = ""
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      L13_2.wordWrap = true
      L13_2.textAlign = "Left VCenter"
      L13_2.fontName = "ng_main_11"
      L14_2 = L0_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L17_2 = L8_1[L10_2]
      L17_2 = L17_2.text
      L16_2 = L16_2[L17_2]
      L17_2 = L3_1.fortune_settings
      L17_2 = L17_2.pass_daily_mail_reward_count
      L15_2.amount = L17_2
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
      L13_2.caption = L14_2
      L14_2 = application
      L14_2 = L14_2.resources
      L15_2 = L14_2
      L14_2 = L14_2.GetDelayedImage
      L16_2 = L8_1[L10_2]
      L16_2 = L16_2.icon
      L14_2 = L14_2(L15_2, L16_2)
      L12_2.image = L14_2
      L14_2 = L5_2 + L6_2
      L5_2 = L14_2 + 14
    end
  end
end

L7_1.fill_pass_rewards = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rewards_text_gems"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L5_2 = ""
  L6_2 = ipairs
  L7_2 = A0_2.reward_gems
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.amount
    if L11_2 then
      L11_2 = L10_2.type
      L12_2 = L5_1.extra_reward_type
      L12_2 = L12_2.gems
      if L11_2 == L12_2 then
        L11_2 = L5_2
        L12_2 = A3_2
        L13_2 = "  +"
        L14_2 = L6_1.int_to_string
        L15_2 = L10_2.amount
        L14_2 = L14_2(L15_2)
        L15_2 = "#ffffff"
        L17_2 = A0_2
        L16_2 = A0_2.get_reward_icon
        L18_2 = L10_2.type
        L16_2 = L16_2(L17_2, L18_2)
        L5_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
      end
    end
  end
  L4_2.caption = L5_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "pass_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L9_2 = 48
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "pass_back"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L10_2 = -10
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "sale_ribbon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L8_2.position
  L10_2 = L10_2.left
  L11_2 = 150
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.position = L9_2
end

L7_1.fill_pass = L9_1
return L7_1
