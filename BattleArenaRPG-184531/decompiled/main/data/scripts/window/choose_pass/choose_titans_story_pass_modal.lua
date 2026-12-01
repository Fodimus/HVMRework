local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "ui.rewards_info_popup"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.choose_pass.choose_pass_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.iap"
L11_1 = L11_1(L12_1)
L12_1 = L1_1.class
L13_1 = L2_1
L12_1 = L12_1(L13_1)
L12_1.name = "titans_story_pass_modal"
L13_1 = {}
L13_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L13_1.text = "military_missions.endless_bank_reward_descr"
L13_1.text_ad = "military_missions.endless_bank_multi_descr"
L13_1.sign = "x"
L13_1.string_type = "endless_bank"

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/story_event_pass_window.layout"
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_story
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._action_info = L2_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L10_1
  L3_2 = A0_2.root
  L4_2 = "titans_story"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
end

L12_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_story
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  A0_2._action_end_time = L3_2
end

L12_1.set_action_time = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_story
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.has_advance_donate_pass
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = nil
    return L5_2
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_pass_donate_id
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.has_donate_pass
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_2 or L8_2
  if not L7_2 or not L6_2 then
    L8_2 = L5_2
  end
  return L8_2
end

L12_1.pass_donate_id = L14_1

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  return L2_2
end

L12_1.pass_rewards = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.pass_donate_id
  L1_2 = L1_2(L2_2)
  L2_2 = "pass_icon.nxi"
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  if L1_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_advanced_pass_donate_id
    L4_2 = L4_2(L5_2)
    if L1_2 == L4_2 then
      L2_2 = "advanced_pass_icon.nxi"
    end
  end
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/titans_story/"
  L7_2 = L2_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = true
  return L4_2, L5_2
end

L12_1.pass_icon = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_story
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  L4_2 = L2_2.active
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.has_advance_donate_pass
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

L12_1.is_buy_available = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffffff"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_pass"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward_header"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = {}
  L4_2 = 285
  L5_2 = L1_2.position
  L5_2 = L5_2.top
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L1_2.position = L3_2
  L3_2 = {}
  L4_2 = 255
  L5_2 = L2_2.size
  L5_2 = L5_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
  L3_2 = {}
  L4_2 = 220
  L5_2 = 20
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
end

L12_1.fill_data = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A2_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.pass_icon
  L4_2, L5_2 = L4_2(L5_2)
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "delayed_pass_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.image = L4_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "title"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.titans_story
  L9_2 = L7_2
  L8_2 = L7_2.get_advanced_pass_donate_id
  L8_2 = L8_2(L9_2)
  L8_2 = A2_2 == L8_2
  if L8_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["titans_story_pass.advanced_common_name"]
    if L9_2 then
      goto lbl_33
    end
  end
  L9_2 = TRSTR
  L9_2 = L9_2["titans_story_pass.common_name"]
  ::lbl_33::
  L6_2.caption = L9_2
  L9_2 = {}
  L10_2 = L6_2.position
  L10_2 = L10_2.left
  L11_2 = 2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L6_2.position = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.fill_donate_rewards
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "rewards_text"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A2_2
  L13_2 = A1_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = A0_2
  L9_2 = A0_2.fill_pass_rewards
  L11_2 = A2_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.setup_buy_button
  L11_2 = A1_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
end

L12_1.fill_pass = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L5_2 = A3_2
  L4_2 = A3_2.createWidget
  L6_2 = "Widget"
  L7_2 = "PanelEmpty"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = 80
  L10_2 = 136
  L11_2 = 35
  L12_2 = 22
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Align
  L10_2 = "Top Left"
  L9_2 = L9_2(L10_2)
  L10_2 = ""
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.titans_story
  L7_2 = L5_2
  L6_2 = L5_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L6_2 = A2_2 == L6_2
  L7_2 = L4_1.hike_event_settings
  L7_2 = L7_2.advanced_pass_endless_bank_multiplier
  if L6_2 then
    L8_2 = "x"
    L9_2 = TRSTR
    L9_2 = L9_2[L7_2]
    L8_2 = L8_2 .. L9_2
    if L8_2 then
      goto lbl_38
    end
  end
  L8_2 = ""
  ::lbl_38::
  L10_2 = L4_2
  L9_2 = L4_2.createWidget
  L11_2 = "TextWidget"
  L12_2 = "nx_label_h3"
  L13_2 = MyGUI
  L13_2 = L13_2.IntCoord
  L14_2 = 20
  L15_2 = 0
  L16_2 = 10
  L17_2 = 22
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L14_2 = MyGUI
  L14_2 = L14_2.Align
  L15_2 = "Left VCenter"
  L14_2 = L14_2(L15_2)
  L15_2 = ""
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2.caption = L8_2
  L10_2 = L8_1.create_image_widget
  L11_2 = L4_2
  L12_2 = {}
  L12_2.w = 24
  L12_2.h = 24
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = L10_2.size
  L12_2 = L12_2.width
  L12_2 = L12_2 * 0.8
  L13_2 = L10_2.size
  L13_2 = L13_2.height
  L13_2 = L13_2 * 0.8
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.size = L11_2
  L11_2 = application
  L11_2 = L11_2.resources
  L12_2 = L11_2
  L11_2 = L11_2.GetDelayedImage
  L13_2 = L13_1.icon
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.image = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = 0
  L13_2 = 2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.position = L11_2
  L11_2 = L7_1.setup_button_click
  L12_2 = L4_2
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = L4_2
    L3_3 = {}
    L4_3 = L6_2
    if L4_3 then
      L4_3 = L13_1.text_ad
      if L4_3 then
        goto lbl_12
      end
    end
    L4_3 = L13_1.text
    ::lbl_12::
    L3_3.name_key = L4_3
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L11_2(L12_2, L13_2)
  L11_2 = {}
  L12_2 = 70
  L13_2 = A1_2.height
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  A1_2.size = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.get_pass_rewards
  L13_2 = A2_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = ""
  L13_2 = ipairs
  L14_2 = L11_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L19_2 = A0_2
    L18_2 = A0_2.get_reward_icon
    L20_2 = L17_2.type
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = L12_2
    L20_2 = L18_2
    L21_2 = "x"
    L22_2 = L9_1.int_to_string
    L23_2 = L17_2.amount
    L22_2 = L22_2(L23_2)
    L12_2 = L19_2 .. L20_2 .. L21_2 .. L22_2
    L19_2 = L5_1.reward_type
    L19_2 = L19_2._tostring
    L20_2 = L17_2.type
    L19_2 = L19_2[L20_2]
    L20_2 = L7_1.setup_button_click
    L21_2 = A1_2
    
    function L22_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = A1_2
      L3_3 = {}
      L4_3 = L19_2
      L3_3.string_type = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L20_2(L21_2, L22_2)
  end
  A1_2.caption = L12_2
end

L12_1.fill_donate_rewards = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  L5_2 = L3_2
  L4_2 = L3_2.get_action_rewards
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.width
  L10_2 = 255
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.size = L8_2
  L8_2 = {}
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L10_2 = 50
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = ipairs
  L9_2 = L4_2.donate
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.need_donate
    if L13_2 then
      L13_2 = L12_2.need_donate
      if L13_2 == A1_2 then
        L14_2 = A0_2
        L13_2 = A0_2.add_reward
        L15_2 = L6_2
        L16_2 = L5_2
        L17_2 = L12_2
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L5_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "pass_rewards"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.destroyAllChilds
  L9_2(L10_2)
  L9_2 = 2
  L10_2 = 34
  L11_2 = L3_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.actions
  L11_2 = L11_2.titans_story
  L13_2 = L11_2
  L12_2 = L11_2.get_advanced_pass_donate_id
  L12_2 = L12_2(L13_2)
  L12_2 = A1_2 == L12_2
  if L12_2 then
    L13_2 = L4_1.hike_event_settings
    L13_2 = L13_2.advanced_pass_endless_bank_multiplier
    if L13_2 then
      goto lbl_76
    end
  end
  L13_2 = nil
  ::lbl_76::
  L13_1.amount = L13_2
  L14_2 = table
  L14_2 = L14_2.insert
  L15_2 = L5_2
  L16_2 = L13_1
  L14_2(L15_2, L16_2)
  L14_2 = 1
  L15_2 = #L5_2
  L16_2 = 1
  for L17_2 = L14_2, L15_2, L16_2 do
    L18_2 = L5_2[L17_2]
    L19_2 = MyGUI
    L19_2 = L19_2.LayoutManager
    L19_2 = L19_2.getInstancePtr
    L19_2 = L19_2()
    L20_2 = L19_2
    L19_2 = L19_2.loadLayout
    L21_2 = "ui/treasure/reward_empty.layout"
    L22_2 = ""
    L23_2 = L8_2
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
    L19_2 = L19_2[1]
    L20_2 = {}
    L21_2 = L10_2
    L22_2 = L10_2
    L20_2[1] = L21_2
    L20_2[2] = L22_2
    L19_2.size = L20_2
    L20_2 = L8_1.fill_event_reward
    L21_2 = L19_2
    L22_2 = L18_2
    L23_2 = {}
    L23_2.is_mini = true
    L20_2 = L20_2(L21_2, L22_2, L23_2)
    if L20_2 then
      L21_2 = {}
      L22_2 = 0
      L23_2 = L9_2
      L21_2[1] = L22_2
      L21_2[2] = L23_2
      L19_2.position = L21_2
      L19_2.inheritsPick = false
      L19_2.needMouse = true
      L21_2 = L7_1.setup_button_click
      L22_2 = L19_2
      
      function L23_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_popup
        L2_3 = L19_2
        L3_3 = L18_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L21_2(L22_2, L23_2)
      L21_2 = L0_1.get_reward_info
      L22_2 = L18_2
      L21_2 = L21_2(L22_2)
      if L21_2 then
        L23_2 = L8_2
        L22_2 = L8_2.createWidget
        L24_2 = "TextWidget"
        L25_2 = "nx_label_h3"
        L26_2 = MyGUI
        L26_2 = L26_2.IntCoord
        L27_2 = L10_2 + 4
        L28_2 = L9_2
        L29_2 = 210
        L30_2 = L10_2
        L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
        L27_2 = MyGUI
        L27_2 = L27_2.Align
        L27_2 = L27_2()
        L28_2 = ""
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
        L24_2 = L22_2
        L23_2 = L22_2.setProperty
        L25_2 = "TextAlign"
        L26_2 = "Left VCenter"
        L23_2(L24_2, L25_2, L26_2)
        L24_2 = L22_2
        L23_2 = L22_2.setProperty
        L25_2 = "WordWrap"
        L26_2 = "true"
        L23_2(L24_2, L25_2, L26_2)
        L23_2 = L18_2.string_type
        if L23_2 ~= "titan_soul_stone" then
          L23_2 = L18_2.string_type
          if L23_2 ~= "titan_soul_stone_rnd" then
            goto lbl_156
          end
        end
        L21_2.color = "#ffffff"
        ::lbl_156::
        L23_2 = L21_2.color
        L24_2 = L21_2.title
        L23_2 = L23_2 .. L24_2
        L24_2 = L18_2.string_type
        if L24_2 == "skin" then
          L23_2 = L21_2.title
        end
        L24_2 = L18_2.string_type
        if L24_2 == "endless_bank" then
          if L12_2 then
            L24_2 = TRSTR
            L25_2 = L18_2.text_ad
            L24_2 = L24_2[L25_2]
            if L24_2 then
              goto lbl_176
            end
          end
          L24_2 = TRSTR
          L25_2 = L18_2.text
          L24_2 = L24_2[L25_2]
          ::lbl_176::
          L22_2.caption = L24_2
        else
          L22_2.caption = L23_2
        end
      end
    end
    L9_2 = L9_2 + 35
  end
end

L12_1.fill_pass_rewards = L14_1
L14_1 = {}
L14_1.skin = 9
L14_1.item = 8
L14_1.none = 7
L14_1.titan_soul_stone_rnd = 5
L14_1.legend_titan_soul_stone_rnd = 6
L14_1.soul_stone_rnd = 3
L14_1.legend_soul_stone_rnd = 4
L14_1.titan_attack = 2
L14_1.synergy = 1
L14_1.endless_bank = 0

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A3_2.type
  L5_2 = L5_1.reward_type
  L5_2 = L5_2.synergy
  if L4_2 == L5_2 then
    return
  end
  L4_2 = L5_1.extra_reward_type
  L4_2 = L4_2._tostring
  L5_2 = A3_2.type
  L4_2 = L4_2[L5_2]
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A2_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.string_type
      L7_3 = L4_2
      if L6_3 == L7_3 then
        L6_3 = L5_3.id
        if L6_3 then
          L6_3 = L5_3.id
          L7_3 = A0_3.id
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        L6_3 = L5_3.tag
        if L6_3 then
          L6_3 = L5_3.tag
          L7_3 = A0_3.tag
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        return L5_3
      end
      ::lbl_24::
    end
    L1_3 = false
    return L1_3
  end
  
  L6_2 = L5_2
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2[L4_2]
  if L7_2 and L6_2 then
    L7_2 = L6_2.amount
    L8_2 = A3_2.amount
    L7_2 = L7_2 + L8_2
    L6_2.amount = L7_2
  else
    L7_2 = {}
    L7_2.string_type = L4_2
    L8_2 = A3_2.type
    L7_2.type = L8_2
    L8_2 = A3_2.id
    L7_2.id = L8_2
    L8_2 = A3_2.amount
    L7_2.amount = L8_2
    L8_2 = A3_2.tag
    L7_2.tag = L8_2
    L8_2 = L1_1.nil_if_empty
    L9_2 = A3_2.tag
    L8_2 = L8_2(L9_2)
    L7_2.chest_type = L8_2
    A1_2[L4_2] = 1
    L8_2 = L14_1[L4_2]
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.priority = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L12_1.add_reward = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.sb_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.sb_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L12_1.show_popup = L15_1
return L12_1
