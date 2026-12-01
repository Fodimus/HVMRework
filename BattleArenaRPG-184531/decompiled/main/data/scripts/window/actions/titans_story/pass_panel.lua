local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.actions.story_event.pass_panel"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_info_popup"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L9_1
L11_1 = L11_1(L12_1)
L12_1 = {}
L13_1 = L3_1.titans_story_settings
L13_1 = L13_1.pass_donate_id
L14_1 = {}
L15_1 = {}
L15_1.x = 0
L15_1.y = 0
L14_1.skin = L15_1
L15_1 = {}
L15_1.x = 0
L15_1.y = 34
L14_1.titan_soul_stone_rnd = L15_1
L15_1 = {}
L15_1.x = 33
L15_1.y = 34
L14_1.legend_titan_soul_stone_rnd = L15_1
L15_1 = {}
L15_1.x = 66
L15_1.y = 34
L14_1.synergy = L15_1
L15_1 = {}
L15_1.x = 99
L15_1.y = 34
L14_1.legend = L15_1
L15_1 = {}
L15_1.x = 127
L15_1.y = 0
L14_1.titan_attack = L15_1
L15_1 = {}
L15_1.x = 132
L15_1.y = 35
L14_1.endless_bank = L15_1
L12_1[L13_1] = L14_1
L13_1 = L3_1.titans_story_settings
L13_1 = L13_1.advanced_pass_donate_id
L14_1 = {}
L15_1 = {}
L15_1.x = 0
L15_1.y = 0
L14_1.item = L15_1
L15_1 = {}
L15_1.x = 0
L15_1.y = 34
L14_1.legend_titan_soul_stone_rnd = L15_1
L15_1 = {}
L15_1.x = 33
L15_1.y = 34
L14_1.legend_soul_stone_rnd = L15_1
L15_1 = {}
L15_1.x = 66
L15_1.y = 34
L14_1.synergy = L15_1
L15_1 = {}
L15_1.x = 99
L15_1.y = 34
L14_1.legend = L15_1
L15_1 = {}
L15_1.x = 127
L15_1.y = 0
L14_1.titan_attack = L15_1
L15_1 = {}
L15_1.x = 129
L15_1.y = 35
L14_1.endless_bank = L15_1
L12_1[L13_1] = L14_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  L5_2 = L3_2
  L4_2 = L3_2.has_donate_pass
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.has_advance_donate_pass
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.hide
    L6_2(L7_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.show
  L6_2(L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_action_rewards
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L9_2 = L3_2
  L8_2 = L3_2.get_pass_donate_id
  L8_2 = L8_2(L9_2)
  L9_2 = nil
  L10_2 = nil
  if L4_2 then
    L12_2 = L3_2
    L11_2 = L3_2.get_advanced_pass_donate_id
    L11_2 = L11_2(L12_2)
    L8_2 = L11_2
  end
  L11_2 = A0_2.pass
  if L11_2 then
    L11_2 = A0_2.pass
    if L11_2 == L8_2 then
      return
    end
  end
  A0_2.pass = L8_2
  L11_2 = ipairs
  L12_2 = L6_2.donate
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.need_donate
    if L16_2 == L8_2 then
      L16_2 = L2_1.extra_reward_type
      L16_2 = L16_2._tostring
      L17_2 = L15_2.type
      L16_2 = L16_2[L17_2]
      if L16_2 == "none" then
        L16_2 = L15_2.tag
      end
      L17_2 = L7_2[L16_2]
      if L17_2 then
        L17_2 = L7_2[L16_2]
        L18_2 = L17_2.reward_amount
        L19_2 = L15_2.amount
        L18_2 = L18_2 + L19_2
        L17_2.reward_amount = L18_2
      else
        L17_2 = {}
        L18_2 = L15_2.type
        L17_2.reward_type = L18_2
        L18_2 = L15_2.amount
        L17_2.reward_amount = L18_2
        L18_2 = L15_2.id
        L17_2.reward_id = L18_2
        L18_2 = L15_2.tag
        L17_2.reward_tag = L18_2
        L18_2 = L2_1.extra_reward_type
        L18_2 = L18_2._tostring
        L19_2 = L15_2.type
        L18_2 = L18_2[L19_2]
        L17_2.string_type = L18_2
        L7_2[L16_2] = L17_2
      end
      L17_2 = L15_2.type
      L18_2 = L2_1.extra_reward_type
      L18_2 = L18_2.item
      if L17_2 == L18_2 then
        L17_2 = L3_1.items
        L17_2 = L17_2.by_id
        L18_2 = L15_2.id
        L17_2 = L17_2[L18_2]
        L18_2 = L17_2.category
        L19_2 = L2_1.item_category_types
        L19_2 = L19_2.titan_soul_stone
        if L18_2 == L19_2 then
          L18_2 = L3_1
          L19_2 = L18_2
          L18_2 = L18_2.get_titan_with_stone
          L20_2 = L17_2.id
          L18_2 = L18_2(L19_2, L20_2)
          L9_2 = L18_2
        end
      end
      L17_2 = L15_2.type
      L18_2 = L2_1.extra_reward_type
      L18_2 = L18_2.skin
      if L17_2 == L18_2 then
        L10_2 = L15_2
      end
    end
  end
  if L4_2 then
    L11_2 = "advanced_pass_icon"
    if L11_2 then
      goto lbl_111
    end
  end
  L11_2 = "pass_icon"
  ::lbl_111::
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "pass_icon"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = application
  L13_2 = L13_2.resources
  L14_2 = L13_2
  L13_2 = L13_2.GetDelayedImage
  L15_2 = "gamedata/art/titans_story/"
  L16_2 = L11_2
  L17_2 = ".nxi"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.image = L13_2
  if L9_2 then
    L13_2 = L3_1.titans_story_settings
    L13_2 = L13_2.titan_scale
    L13_2 = L13_2 * 0.01
    L15_2 = A0_2
    L14_2 = A0_2.show_hero
    L16_2 = L9_2
    L17_2 = {}
    L18_2 = 0.45 * L13_2
    L17_2.scale = L18_2
    L17_2.y = 32
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = A0_2.root
    L16_2 = L15_2
    L15_2 = L15_2.findWidget
    L17_2 = "tap_hero"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L15_2
    L15_2 = L15_2.eventMouseButtonClick
    
    function L17_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_hero_click
      L2_3 = L14_2
      L3_3 = L9_2.id
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L15_2(L16_2, L17_2)
  end
  if L10_2 then
    L13_2 = L3_1.skins
    L13_2 = L13_2.by_id
    L14_2 = L10_2.id
    L13_2 = L13_2[L14_2]
    L15_2 = A0_2
    L14_2 = A0_2.show_hero
    L16_2 = L13_2
    L17_2 = {}
    L17_2.scale = 0.42
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = A0_2.root
    L16_2 = L15_2
    L15_2 = L15_2.findWidget
    L17_2 = "tap_hero"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L15_2
    L15_2 = L15_2.eventMouseButtonClick
    
    function L17_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_hero_click
      L2_3 = L14_2
      L3_3 = L13_2.hero_id
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L15_2(L16_2, L17_2)
  end
  L13_2 = L3_1.donate
  L13_2 = L13_2.by_id
  L13_2 = L13_2[L8_2]
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "activate"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L5_1
  L16_2 = L15_2
  L15_2 = L15_2.get_localized_price
  L17_2 = L13_2
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.caption = L15_2
  L15_2 = L6_1.setup_button_click
  L16_2 = L14_2
  
  function L17_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A0_2.root
    L3_3 = L8_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L15_2(L16_2, L17_2)
  L15_2 = L13_2.gems
  if L15_2 then
    L15_2 = L13_2.gems
    if 0 < L15_2 then
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "gems_descr"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = TRSTR
      L16_2 = L16_2["vip_tree_pass.moment_reward"]
      L15_2.caption = L16_2
      L16_2 = A0_2.root
      L17_2 = L16_2
      L16_2 = L16_2.findWidget
      L18_2 = "vip_text"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L0_1.format
      L18_2 = {}
      L19_2 = TRSTR
      L19_2 = L19_2["vip_shop.base_gems_format"]
      L20_2 = L8_1.int_to_string
      L21_2 = L13_2.vip_points
      L20_2 = L20_2(L21_2)
      L18_2.points = L20_2
      L18_2[1] = L19_2
      L17_2 = L17_2(L18_2)
      L16_2.caption = L17_2
      L17_2 = A0_2.root
      L18_2 = L17_2
      L17_2 = L17_2.findWidget
      L19_2 = "gems_lb"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L1_2.model
      L18_2 = L18_2.donate
      L19_2 = L13_2.id
      L18_2 = L18_2[L19_2]
      L19_2 = L18_2
      L18_2 = L18_2.gems_all
      L20_2 = L2_2
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = TRSTR
      L19_2 = L19_2.icon_gems
      L20_2 = L19_2
      L21_2 = "x"
      L22_2 = L8_1.int_to_string
      L23_2 = L18_2
      L22_2 = L22_2(L23_2)
      L20_2 = L20_2 .. L21_2 .. L22_2
      L17_2.caption = L20_2
      L21_2 = L17_2
      L20_2 = L17_2.setUserString
      L22_2 = "create_fireworks"
      L23_2 = "gems"
      L20_2(L21_2, L22_2, L23_2)
      L21_2 = L17_2
      L20_2 = L17_2.setUserString
      L22_2 = "item_amount"
      L23_2 = L18_2
      L20_2(L21_2, L22_2, L23_2)
    end
  end
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "rewards_container"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L15_2
  L16_2 = L15_2.destroyAllChilds
  L16_2(L17_2)
  if L4_2 then
    L16_2 = {}
    L16_2.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
    L16_2.text = "military_missions.endless_bank_multi_descr"
    L17_2 = L3_1.hike_event_settings
    L17_2 = L17_2.advanced_pass_endless_bank_multiplier
    L16_2.value = L17_2
    L16_2.sign = "x"
    L7_2.endless_bank = L16_2
  else
    L16_2 = {}
    L16_2.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
    L16_2.text = "military_missions.endless_bank_reward_descr"
    L7_2.endless_bank = L16_2
  end
  L16_2 = pairs
  L17_2 = L7_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = L12_1[L8_2]
    L21_2 = L21_2[L19_2]
    if L21_2 then
      L22_2 = MyGUI
      L22_2 = L22_2.LayoutManager
      L22_2 = L22_2.getInstancePtr
      L22_2 = L22_2()
      L23_2 = L22_2
      L22_2 = L22_2.loadLayout
      L24_2 = "ui/treasure/reward_empty.layout"
      L25_2 = ""
      L26_2 = L15_2
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
      L22_2 = L22_2[1]
      L23_2 = MyGUI
      L23_2 = L23_2.IntPoint
      L24_2 = L21_2.x
      L25_2 = L21_2.y
      L23_2 = L23_2(L24_2, L25_2)
      L22_2.position = L23_2
      L23_2 = L7_1.prepear_reward_data
      L24_2 = L20_2
      L23_2 = L23_2(L24_2)
      L24_2 = L20_2.icon
      if L24_2 then
        L24_2 = L7_1.create_image_widget
        L25_2 = L22_2
        L26_2 = {}
        L26_2.w = 24
        L26_2.h = 24
        L24_2 = L24_2(L25_2, L26_2)
        L25_2 = application
        L25_2 = L25_2.resources
        L26_2 = L25_2
        L25_2 = L25_2.GetDelayedImage
        L27_2 = L20_2.icon
        L25_2 = L25_2(L26_2, L27_2)
        L24_2.image = L25_2
        L25_2 = MyGUI
        L25_2 = L25_2.IntPoint
        L26_2 = 2
        L27_2 = 4
        L25_2 = L25_2(L26_2, L27_2)
        L24_2.position = L25_2
        L26_2 = L22_2
        L25_2 = L22_2.createWidget
        L27_2 = "TextWidget"
        L28_2 = "nx_label_h3"
        L29_2 = MyGUI
        L29_2 = L29_2.IntCoord
        L30_2 = 20
        L31_2 = 10
        L32_2 = 20
        L33_2 = 20
        L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
        L30_2 = MyGUI
        L30_2 = L30_2.Align
        L30_2 = L30_2()
        L31_2 = ""
        L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
        L27_2 = L25_2
        L26_2 = L25_2.setProperty
        L28_2 = "TextAlign"
        L29_2 = "Left VCenter"
        L26_2(L27_2, L28_2, L29_2)
        L26_2 = L20_2.value
        if L26_2 then
          L26_2 = L20_2.sign
          L27_2 = L20_2.value
          L26_2 = L26_2 .. L27_2
          L25_2.caption = L26_2
        end
        L26_2 = L20_2.text
        L23_2.name_key = L26_2
        L26_2 = L20_2.value
        if L26_2 then
          L26_2 = {}
          L27_2 = L20_2.value
          L26_2.count = L27_2
          L23_2.text_params = L26_2
        end
      else
        L24_2 = L7_1.fill_event_reward
        L25_2 = L22_2
        L26_2 = L23_2
        L27_2 = {}
        L27_2.is_mini_30 = true
        L24_2(L25_2, L26_2, L27_2)
      end
      L25_2 = L22_2
      L24_2 = L22_2.eventMouseButtonClick
      
      function L26_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_reward_click
        L2_3 = L22_2
        L3_3 = L23_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L24_2(L25_2, L26_2)
    end
  end
end

L11_1.fill = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.get_reward_info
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

L11_1.on_reward_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skin_animation"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.get_animations_info
  L7_2 = A1_2.skelet
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.load_skeleton_animation
  L7_2 = {}
  L8_2 = A1_2.skelet
  L7_2.skelet = L8_2
  L7_2.shared = true
  L8_2 = L5_2.scale
  L8_2 = L8_2 * 2
  L7_2.scale = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._window
  L7_2 = L7_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = L6_2.controller
  L7_2(L8_2, L9_2)
  L7_2 = L6_2.controller
  L8_2 = L7_2
  L7_2 = L7_2.StartAnimation
  L9_2 = "Idle"
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2
  L7_2 = L4_2.AddObject
  L9_2 = L6_2.container
  L7_2(L8_2, L9_2)
  L7_2 = Sandbox
  L7_2 = L7_2.ContainerBlend
  L7_2 = L7_2()
  L9_2 = L7_2
  L8_2 = L7_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = L3_2.width
  L10_2 = L3_2.height
  L11_2 = A2_2.x
  if not L11_2 then
    L11_2 = 0
  end
  L12_2 = A2_2.y
  if not L12_2 then
    L12_2 = 0
  end
  L13_2 = Sandbox
  L13_2 = L13_2.Vector2f
  L14_2 = L9_2 * 0.5
  L14_2 = L14_2 + L11_2
  L15_2 = L10_2 + L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L8_2.Translate = L13_2
  L13_2 = L4_1.load_skeleton_animation
  L14_2 = {}
  L14_2.skelet = "/images/animations/pedestal.nxa"
  L15_2 = A2_2.scale
  if not L15_2 then
    L15_2 = 1
  end
  L14_2.scale = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2._window
  L14_2 = L14_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  L14_2 = L13_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "animation"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L3_2.object = L7_2
  L15_2 = L7_2
  L14_2 = L7_2.AddObject
  L16_2 = L13_2.container
  L14_2(L15_2, L16_2)
  L14_2 = L13_2.object
  L15_2 = L14_2
  L14_2 = L14_2.SetAttachement
  L16_2 = "pers"
  L17_2 = L4_2
  L14_2(L15_2, L16_2, L17_2)
  return L6_2
end

L11_1.show_hero = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  if A1_2 and L3_2 then
    L4_2 = L3_2.tap_preview_anim
    if L4_2 == "" then
      L4_2 = "Cheer"
      if L4_2 then
        goto lbl_15
      end
    end
    L4_2 = L3_2.tap_preview_anim
    ::lbl_15::
    L5_2 = A1_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = L4_2
    L8_2 = 1
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A1_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.AddAnimation
    L7_2 = "Idle"
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  end
end

L11_1.on_hero_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_story
  L5_2 = L3_2.active
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.has_advance_donate_pass
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
end

L11_1.is_buy_available = L13_1
return L11_1
