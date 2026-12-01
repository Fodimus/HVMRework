local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_info_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.actions.story_event.pass_panel"
L10_1, L11_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1)

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._window = A1_2
  A0_2.layout = "ui/actions/depths_chaos/quest_pass_panel.layout"
  L3_2 = A0_2
  L2_2 = A0_2.load
  L2_2(L3_2)
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._window
  L1_2 = L1_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_model
  return L1_2(L2_2)
end

L9_1.get_model = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = L2_1.depths_chaos_quest_pass_rewards
  L3_2 = L3_2.by_donate_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.donate_id
    if L7_2 == A1_2 then
      return L5_2
    end
  end
  L2_2 = 1
  return L2_2
end

L9_1.get_pass_index = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L5_2 = "depths_chaos_quests.pass."
  L7_2 = A0_2
  L6_2 = A0_2.get_pass_index
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2[1] = L4_2
  return L2_2(L3_2)
end

L9_1.get_pass_name = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = "gamedata/art/depths_chaos_quests/pass_"
  L4_2 = A0_2
  L3_2 = A0_2.get_pass_index
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ".nxi"
  L2_2 = L2_2 .. L3_2 .. L4_2
  return L2_2
end

L9_1.get_pass_icon = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_quests_trophy_road
  L2_2 = "default"
  L3_2 = ipairs
  L4_2 = L2_1.depths_chaos_quest_pass_rewards
  L4_2 = L4_2.by_donate_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L1_2
    L8_2 = L1_2.has_pass
    L10_2 = A0_2
    L11_2 = L7_2.donate_id
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L2_2 = L6_2
    end
  end
  return L2_2
end

L9_1.get_owned_pass_index = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_pass_to_buy
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.hide
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.show
  L5_2(L6_2)
  L5_2 = L4_2.donate_id
  A0_2.pass = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_pass_index
  L7_2 = A0_2.pass
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 == 1
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "common_back"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = L6_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "common_light"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = L6_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "advance_back"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = not L6_2
  L7_2.visible = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "advance_light"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2 == 2
  L7_2.visible = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "third_light"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2 == 3
  L7_2.visible = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "title"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_pass_name
  L10_2 = A0_2.pass
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L11_2 = A0_2
  L10_2 = A0_2.get_pass_icon
  L12_2 = A0_2.pass
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L10_2(L11_2, L12_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L7_2.image = L8_2
  L7_2 = L2_1.donate
  L7_2 = L7_2.by_id
  L8_2 = A0_2.pass
  L7_2 = L7_2[L8_2]
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "activate"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L5_1
  L10_2 = L9_2
  L9_2 = L9_2.get_localized_price
  L11_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.caption = L9_2
  L9_2 = L3_1.setup_button_click
  L10_2 = L8_2
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A0_2.root
    L3_3 = A0_2.pass
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "vip_text"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["vip_shop.base_gems_format"]
  L13_2 = L7_1.int_to_string
  L14_2 = L7_2.vip_points
  L13_2 = L13_2(L14_2)
  L11_2.points = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = L1_2.model
  L10_2 = L10_2.donate
  L11_2 = A0_2.pass
  L10_2 = L10_2[L11_2]
  L11_2 = L10_2
  L10_2 = L10_2.gems_all
  L12_2 = L2_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = 0
  L12_2 = ipairs
  L13_2 = L4_2.rewards
  if not L13_2 then
    L13_2 = {}
  end
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.type
    L18_2 = L6_1.extra_reward_type
    L18_2 = L18_2.gems
    if L17_2 == L18_2 then
      L17_2 = L16_2.amount
      if 0 < L17_2 then
        L17_2 = L1_2.model
        L17_2 = L17_2.user
        L18_2 = L17_2
        L17_2 = L17_2.get_vip_bonus_gems
        L19_2 = L16_2.amount
        L17_2 = L17_2(L18_2, L19_2)
        L10_2 = L10_2 + L17_2
    end
    else
      L17_2 = L16_2.type
      L18_2 = L6_1.extra_reward_type
      L18_2 = L18_2.depths_chaos_souls
      if L17_2 == L18_2 then
        L17_2 = L16_2.amount
        L11_2 = L11_2 + L17_2
      end
    end
  end
  if 0 < L10_2 then
    L13_2 = L9_2
    L12_2 = L9_2.createWidget
    L14_2 = "TextWidget"
    L15_2 = "nx_label_h3"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = 0
    L18_2 = 0
    L19_2 = 105
    L20_2 = 20
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L17_2 = L17_2()
    L18_2 = "gems_lb"
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L12_2.inheritsPick = false
    L12_2.needMouse = true
    L14_2 = L12_2
    L13_2 = L12_2.setProperty
    L15_2 = "TextAlign"
    L16_2 = "Center VCenter"
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = TRSTR
    L13_2 = L13_2.icon_gems
    L14_2 = "x"
    L15_2 = L7_1.int_to_string
    L16_2 = L10_2
    L15_2 = L15_2(L16_2)
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2.caption = L13_2
    L14_2 = L12_2
    L13_2 = L12_2.setUserString
    L15_2 = "create_fireworks"
    L16_2 = "gems"
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L12_2
    L13_2 = L12_2.setUserString
    L15_2 = "item_amount"
    L16_2 = L10_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = L3_1.setup_button_click
    L14_2 = L12_2
    
    function L15_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L6_1.extra_reward_type
      L5_3 = L5_3.gems
      L4_3.type = L5_3
      L4_3.string_type = "gems"
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L13_2(L14_2, L15_2)
  end
  L12_2 = {}
  L13_2 = "gamedata/art/valor_tree/icon_benefit_"
  L14_2 = L4_2.multiplier
  L15_2 = ".nxi"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.icon = L13_2
  L12_2.name_key = "depths_chaos_quests.pass_multiplier"
  L13_2 = {}
  L14_2 = L4_2.multiplier
  L13_2.count = L14_2
  L12_2.key_params = L13_2
  L14_2 = L9_2
  L13_2 = L9_2.createWidget
  L15_2 = "Widget"
  L16_2 = "PanelEmpty"
  L17_2 = MyGUI
  L17_2 = L17_2.IntCoord
  L18_2 = 0
  L19_2 = 24
  L20_2 = 24
  L21_2 = 24
  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
  L18_2 = MyGUI
  L18_2 = L18_2.Align
  L18_2 = L18_2()
  L19_2 = ""
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L13_2.inheritsPick = false
  L13_2.needMouse = true
  L14_2 = L4_1.create_image_widget
  L15_2 = L13_2
  L16_2 = {}
  L16_2.w = 24
  L16_2.h = 24
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = application
  L15_2 = L15_2.resources
  L16_2 = L15_2
  L15_2 = L15_2.GetDelayedImage
  L17_2 = L12_2.icon
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.image = L15_2
  L15_2 = L3_1.setup_button_click
  L16_2 = L13_2
  
  function L17_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_reward_click
    L3_3 = A0_3
    L4_3 = L12_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L15_2(L16_2, L17_2)
  L15_2 = {}
  L16_2 = L13_2
  L15_2[1] = L16_2
  if 0 < L11_2 then
    L17_2 = L9_2
    L16_2 = L9_2.createWidget
    L18_2 = "ImageWidget"
    L19_2 = "ng_common_image_keep_aspect"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = 0
    L22_2 = 27
    L23_2 = 18
    L24_2 = 18
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = ""
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L17_2 = images
    L17_2 = L17_2.icons
    L17_2 = L17_2.currency
    L17_2 = L17_2.depths_chaos_souls
    L16_2.image = L17_2
    L16_2.inheritsPick = false
    L16_2.needMouse = true
    L18_2 = L16_2
    L17_2 = L16_2.setUserString
    L19_2 = "create_fireworks"
    L20_2 = "depths_chaos_souls"
    L17_2(L18_2, L19_2, L20_2)
    L18_2 = L16_2
    L17_2 = L16_2.setUserString
    L19_2 = "item_amount"
    L20_2 = L11_2
    L17_2(L18_2, L19_2, L20_2)
    L18_2 = L9_2
    L17_2 = L9_2.createWidget
    L19_2 = "TextWidget"
    L20_2 = "nx_label_h3"
    L21_2 = MyGUI
    L21_2 = L21_2.IntCoord
    L22_2 = 0
    L23_2 = 26
    L24_2 = 57
    L25_2 = 20
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
    L22_2 = MyGUI
    L22_2 = L22_2.Align
    L22_2 = L22_2()
    L23_2 = ""
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L19_2 = L17_2
    L18_2 = L17_2.setProperty
    L20_2 = "TextAlign"
    L21_2 = "Left VCenter"
    L18_2(L19_2, L20_2, L21_2)
    L18_2 = "x"
    L19_2 = L7_1.int_to_string
    L20_2 = L11_2
    L19_2 = L19_2(L20_2)
    L18_2 = L18_2 .. L19_2
    L17_2.caption = L18_2
    L17_2.inheritsPick = false
    L17_2.needMouse = true
    L18_2 = {}
    L18_2.name_key = "depths_chaos_quests.souls"
    
    function L19_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = L18_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L20_2 = L3_1.setup_button_click
    L21_2 = L16_2
    L22_2 = L19_2
    L20_2(L21_2, L22_2)
    L20_2 = L3_1.setup_button_click
    L21_2 = L17_2
    L22_2 = L19_2
    L20_2(L21_2, L22_2)
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L15_2
    L22_2 = L16_2
    L20_2(L21_2, L22_2)
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L15_2
    L22_2 = L17_2
    L20_2(L21_2, L22_2)
  end
  L16_2 = L3_1.center_widgets_in_container_h
  L17_2 = L9_2
  L18_2 = L15_2
  L19_2 = 6
  L20_2 = {}
  L20_2[3] = true
  L16_2(L17_2, L18_2, L19_2, L20_2)
end

L9_1.fill = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2._window
      L4_2 = L4_2.reward_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2._window
      L4_2 = L4_2.reward_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L9_1.on_reward_click = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_pass_to_buy
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.donate_id
    L3_2 = A0_2.pass
    L2_2 = L2_2 == L3_2
  end
  return L2_2
end

L9_1.is_buy_available = L10_1
return L9_1
