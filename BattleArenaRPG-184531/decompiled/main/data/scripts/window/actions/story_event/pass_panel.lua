local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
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
L11_1 = "ui.rewards_info_popup"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L11_1 = L11_1()
L12_1 = {}
L13_1 = {}
L13_1.x = 0
L13_1.y = 0
L12_1.gems = L13_1
L13_1 = {}
L13_1.x = 0
L13_1.y = 0
L12_1.gems_1 = L13_1
L13_1 = {}
L13_1.x = 15
L13_1.y = 34
L12_1.money_gold = L13_1
L13_1 = {}
L13_1.x = 15
L13_1.y = 34
L12_1.royal = L13_1
L13_1 = {}
L13_1.x = 48
L13_1.y = 34
L12_1.skin_coins = L13_1
L13_1 = {}
L13_1.x = 127
L13_1.y = 0
L12_1.gems_2 = L13_1
L13_1 = {}
L13_1.x = 127
L13_1.y = 0
L12_1.legend = L13_1
L13_1 = {}
L13_1.x = 114
L13_1.y = 34
L12_1.item = L13_1
L13_1 = {}
L13_1.x = 81
L13_1.y = 34
L12_1.skin = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.layout = "ui/story_event/pass_info_panel.layout"
  A0_2._window = A1_2
  A0_2.pass = nil
  L3_2 = A0_2
  L2_2 = A0_2.load
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.hide
  L2_2(L3_2)
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.layout
  L5_2 = ""
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.root = L2_2
  L2_2 = A0_2.root
  L3_2 = {}
  L4_2 = 50
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pass_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2._window
    L1_3 = L0_3
    L0_3 = L0_3.show_pass_modal
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "gems_lb"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.eventMouseButtonClick
    
    function L6_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2._window
      L2_3 = L1_3
      L1_3 = L1_3.show_notification_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["vip_tree_pass.moment_reward"]
      L5_3 = " "
      L6_3 = TRSTR
      L6_3 = L6_3.gems
      L4_3 = L4_3 .. L5_3 .. L6_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.hide
  L4_2(L5_2)
end

L11_1.load = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2.visible = false
end

L11_1.hide = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2.visible = true
end

L11_1.show = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.visible
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.width
    return L1_2
  end
  L1_2 = 0
  return L1_2
end

L11_1.get_offset = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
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
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = nil
  L10_2 = L3_2
  L9_2 = L3_2.get_pass_donate_id
  L9_2 = L9_2(L10_2)
  L10_2 = true
  L11_2 = 1
  if L4_2 then
    L13_2 = L3_2
    L12_2 = L3_2.get_advanced_pass_donate_id
    L12_2 = L12_2(L13_2)
    L9_2 = L12_2
    L10_2 = nil
  end
  L12_2 = A0_2.pass
  if L12_2 then
    L12_2 = A0_2.pass
    if L12_2 == L9_2 then
      return
    end
  end
  A0_2.pass = L9_2
  L12_2 = ipairs
  L13_2 = L6_2.donate
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.need_donate
    if L17_2 == L9_2 then
      L17_2 = L2_1.extra_reward_type
      L17_2 = L17_2._tostring
      L18_2 = L16_2.type
      L17_2 = L17_2[L18_2]
      if L17_2 == "gems" and L10_2 then
        L18_2 = L17_2
        L19_2 = "_"
        L20_2 = L11_2
        L17_2 = L18_2 .. L19_2 .. L20_2
        L11_2 = L11_2 + 1
      elseif L17_2 == "none" then
        L17_2 = L16_2.tag
      end
      L18_2 = L7_2[L17_2]
      if L18_2 then
        L18_2 = L7_2[L17_2]
        L19_2 = L18_2.reward_amount
        L20_2 = L16_2.amount
        L19_2 = L19_2 + L20_2
        L18_2.reward_amount = L19_2
      else
        L18_2 = {}
        L19_2 = L16_2.type
        L18_2.reward_type = L19_2
        L19_2 = L16_2.amount
        L18_2.reward_amount = L19_2
        L19_2 = L16_2.id
        L18_2.reward_id = L19_2
        L19_2 = L16_2.tag
        L18_2.reward_tag = L19_2
        L19_2 = L2_1.extra_reward_type
        L19_2 = L19_2._tostring
        L20_2 = L16_2.type
        L19_2 = L19_2[L20_2]
        L18_2.string_type = L19_2
        L7_2[L17_2] = L18_2
      end
      L18_2 = L16_2.type
      L19_2 = L2_1.extra_reward_type
      L19_2 = L19_2.skin
      if L18_2 == L19_2 then
        L8_2 = L16_2
      end
    end
  end
  if L4_2 then
    L12_2 = "advanced_pass_icon"
    if L12_2 then
      goto lbl_104
    end
  end
  L12_2 = "pass_icon"
  ::lbl_104::
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "pass_icon"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = application
  L14_2 = L14_2.resources
  L15_2 = L14_2
  L14_2 = L14_2.GetDelayedImage
  L16_2 = "gamedata/art/story_event/"
  L17_2 = L12_2
  L18_2 = "_mini.nxi"
  L16_2 = L16_2 .. L17_2 .. L18_2
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.image = L14_2
  if L8_2 then
    L14_2 = L3_1.skins
    L14_2 = L14_2.by_id
    L15_2 = L8_2.id
    L14_2 = L14_2[L15_2]
    L15_2 = A0_2.root
    L16_2 = L15_2
    L15_2 = L15_2.findWidget
    L17_2 = "skin_animation"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = Sandbox
    L16_2 = L16_2.ContainerBlend
    L16_2 = L16_2()
    L17_2 = L3_1
    L18_2 = L17_2
    L17_2 = L17_2.get_animations_info
    L19_2 = L14_2.skelet
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L5_1.load_skeleton_animation
    L19_2 = {}
    L20_2 = L14_2.skelet
    L19_2.skelet = L20_2
    L19_2.shared = true
    L20_2 = L17_2.scale
    L20_2 = L20_2 * 2
    L19_2.scale = L20_2
    L18_2 = L18_2(L19_2)
    L19_2 = A0_2._window
    L19_2 = L19_2.thread
    L20_2 = L19_2
    L19_2 = L19_2.AddThread
    L21_2 = L18_2.controller
    L19_2(L20_2, L21_2)
    L19_2 = L18_2.controller
    L20_2 = L19_2
    L19_2 = L19_2.StartAnimation
    L21_2 = "Idle"
    L22_2 = 0
    L19_2(L20_2, L21_2, L22_2)
    L20_2 = L16_2
    L19_2 = L16_2.AddObject
    L21_2 = L18_2.container
    L19_2(L20_2, L21_2)
    L19_2 = Sandbox
    L19_2 = L19_2.ContainerBlend
    L19_2 = L19_2()
    L21_2 = L19_2
    L20_2 = L19_2.GetTransformModificator
    L20_2 = L20_2(L21_2)
    L21_2 = L15_2.width
    L22_2 = L15_2.height
    L23_2 = Sandbox
    L23_2 = L23_2.Vector2f
    L24_2 = L21_2 * 0.5
    L25_2 = L22_2
    L23_2 = L23_2(L24_2, L25_2)
    L20_2.Translate = L23_2
    L23_2 = L5_1.load_skeleton_animation
    L24_2 = {}
    L24_2.skelet = "/images/animations/pedestal.nxa"
    L24_2.scale = 0.42
    L23_2 = L23_2(L24_2)
    L24_2 = A0_2._window
    L24_2 = L24_2.thread
    L25_2 = L24_2
    L24_2 = L24_2.AddThread
    L26_2 = L23_2.controller
    L24_2(L25_2, L26_2)
    L24_2 = L23_2.controller
    L25_2 = L24_2
    L24_2 = L24_2.StartAnimation
    L26_2 = "animation"
    L27_2 = 0
    L24_2(L25_2, L26_2, L27_2)
    L15_2.object = L19_2
    L25_2 = L19_2
    L24_2 = L19_2.AddObject
    L26_2 = L23_2.container
    L24_2(L25_2, L26_2)
    L24_2 = L23_2.object
    L25_2 = L24_2
    L24_2 = L24_2.SetAttachement
    L26_2 = "pers"
    L27_2 = L16_2
    L24_2(L25_2, L26_2, L27_2)
  end
  L14_2 = L3_1.donate
  L14_2 = L14_2.by_id
  L14_2 = L14_2[L9_2]
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "activate"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L6_1
  L17_2 = L16_2
  L16_2 = L16_2.get_localized_price
  L18_2 = L14_2
  L16_2 = L16_2(L17_2, L18_2)
  L15_2.caption = L16_2
  L16_2 = L7_1.setup_button_click
  L17_2 = L15_2
  
  function L18_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A0_2.root
    L3_3 = L9_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L16_2(L17_2, L18_2)
  L16_2 = L14_2.gems
  if L16_2 then
    L16_2 = L14_2.gems
    if 0 < L16_2 then
      L16_2 = A0_2.root
      L17_2 = L16_2
      L16_2 = L16_2.findWidget
      L18_2 = "gems_descr"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = TRSTR
      L17_2 = L17_2["vip_tree_pass.moment_reward"]
      L16_2.caption = L17_2
      L17_2 = A0_2.root
      L18_2 = L17_2
      L17_2 = L17_2.findWidget
      L19_2 = "vip_text"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L0_1.format
      L19_2 = {}
      L20_2 = TRSTR
      L20_2 = L20_2["vip_shop.base_gems_format"]
      L21_2 = L9_1.int_to_string
      L22_2 = L14_2.vip_points
      L21_2 = L21_2(L22_2)
      L19_2.points = L21_2
      L19_2[1] = L20_2
      L18_2 = L18_2(L19_2)
      L17_2.caption = L18_2
      L18_2 = A0_2.root
      L19_2 = L18_2
      L18_2 = L18_2.findWidget
      L20_2 = "gems_lb"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L1_2.model
      L19_2 = L19_2.donate
      L20_2 = L14_2.id
      L19_2 = L19_2[L20_2]
      L20_2 = L19_2
      L19_2 = L19_2.gems_all
      L21_2 = L2_2
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = TRSTR
      L20_2 = L20_2.icon_gems
      L21_2 = L20_2
      L22_2 = "x"
      L23_2 = L9_1.int_to_string
      L24_2 = L19_2
      L23_2 = L23_2(L24_2)
      L21_2 = L21_2 .. L22_2 .. L23_2
      L18_2.caption = L21_2
      L22_2 = L18_2
      L21_2 = L18_2.setUserString
      L23_2 = "create_fireworks"
      L24_2 = "gems"
      L21_2(L22_2, L23_2, L24_2)
      L22_2 = L18_2
      L21_2 = L18_2.setUserString
      L23_2 = "item_amount"
      L24_2 = L19_2
      L21_2(L22_2, L23_2, L24_2)
    end
  end
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "rewards_container"
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = L16_2
  L17_2 = L16_2.destroyAllChilds
  L17_2(L18_2)
  L17_2 = pairs
  L18_2 = L7_2
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L12_1[L20_2]
    if L22_2 then
      L23_2 = MyGUI
      L23_2 = L23_2.LayoutManager
      L23_2 = L23_2.getInstancePtr
      L23_2 = L23_2()
      L24_2 = L23_2
      L23_2 = L23_2.loadLayout
      L25_2 = "ui/treasure/reward_empty.layout"
      L26_2 = ""
      L27_2 = L16_2
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L23_2 = L23_2[1]
      L24_2 = MyGUI
      L24_2 = L24_2.IntPoint
      L25_2 = L22_2.x
      L26_2 = L22_2.y
      L24_2 = L24_2(L25_2, L26_2)
      L23_2.position = L24_2
      L24_2 = L8_1.prepear_reward_data
      L25_2 = L21_2
      L24_2 = L24_2(L25_2)
      L25_2 = L8_1.fill_event_reward
      L26_2 = L23_2
      L27_2 = L24_2
      L28_2 = {}
      L28_2.is_mini_30 = true
      L25_2(L26_2, L27_2, L28_2)
      L26_2 = L23_2
      L25_2 = L23_2.eventMouseButtonClick
      
      function L27_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_reward_popup
        L2_3 = L23_2
        L3_3 = L21_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L25_2(L26_2, L27_2)
    end
  end
end

L11_1.fill = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L8_1.prepear_reward_data
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L10_1.get_reward_info
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.title
    if L5_2 then
      L5_2 = A0_2._window
      L5_2 = L5_2.reward_popup
      L6_2 = L5_2
      L5_2 = L5_2.update_info
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L5_2 = A0_2._window
      L5_2 = L5_2.reward_popup
      L5_2 = L5_2.root
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
    end
  end
end

L11_1.show_reward_popup = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.is_buy_available
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2._window
    L4_2 = L3_2
    L3_2 = L3_2.buy_pass
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L11_1.buy_pass = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.story_event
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

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "gems_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L7_1.drop_rewards_widget
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L11_1.drop_gems = L13_1
return L11_1
