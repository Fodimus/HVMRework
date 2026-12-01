local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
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
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "choose_vip_tree_pass_modal"

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.vip_tree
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
  L4_2 = "vip_tree"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.vip_tree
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

L12_1.set_action_time = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L3_1.vip_tree_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L12_1.pass_donate_id = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L3_1.vip_tree_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L12_1.advance_pass_donate_id = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  return L2_2
end

L12_1.pass_rewards = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._action_info
  L1_2 = L1_2.def
  if L1_2 then
    L1_2 = A0_2._action_info
    L1_2 = L1_2.def
    L1_2 = L1_2.skin
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = ""
  ::lbl_11::
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/vip_tree/pass_icon_"
  L5_2 = L1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = true
  return L2_2, L3_2
end

L12_1.pass_icon = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.vip_tree
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.vip_tree
  L4_2 = L2_2.active
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.has_pass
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

L12_1.is_buy_available = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_pass"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advance_pass"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vs_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "reward_header"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L5_2 = {}
  L6_2 = 220
  L7_2 = L1_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L1_2.position = L5_2
  L5_2 = {}
  L6_2 = 350
  L7_2 = L2_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L2_2.position = L5_2
  L5_2 = {}
  L6_2 = 317
  L7_2 = 162
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2.position = L5_2
  L5_2 = {}
  L6_2 = 255
  L7_2 = L4_2.size
  L7_2 = L7_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L5_2 = {}
  L6_2 = 220
  L7_2 = 20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.fill_hero
  L5_2(L6_2)
end

L12_1.fill_data = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L12_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = TRSTR
  L4_2 = L4_2["vip_tree_pass.common_name"]
  L6_2 = A0_2
  L5_2 = A0_2.advance_pass_donate_id
  L5_2 = L5_2(L6_2)
  if A2_2 == L5_2 then
    L5_2 = TRSTR
    L4_2 = L5_2["vip_tree_pass.advance_name"]
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = L4_2
  L6_2 = {}
  L7_2 = L5_2.position
  L7_2 = L7_2.left
  L8_2 = 2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "pass_back"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L9_2 = -33
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "pass_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L10_2 = 27
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "delayed_pass_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L8_2.position
  L10_2 = L10_2.left
  L11_2 = 27
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "descr"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = L9_2.position
  L11_2 = L11_2.left
  L12_2 = 84
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.position = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["vip_tree_pass.moment_reward"]
  L9_2.caption = L10_2
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "rewards_text"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.changeWidgetSkin
  L13_2 = "nx_label_h4"
  L11_2(L12_2, L13_2)
  L11_2 = {}
  L12_2 = L10_2.size
  L12_2 = L12_2.width
  L13_2 = 12
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.size = L11_2
  L11_2 = {}
  L12_2 = L10_2.position
  L12_2 = L12_2.left
  L13_2 = 147
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.position = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["vip_tree_pass.quest_reward"]
  L10_2.caption = L11_2
  L11_2 = A0_2._action_info
  if L11_2 then
    L11_2 = A0_2._action_info
    L11_2 = L11_2.def
    if L11_2 then
      L11_2 = TRSTR
      L12_2 = "icon_excellence_points_"
      L13_2 = A0_2._action_info
      L13_2 = L13_2.def
      L13_2 = L13_2.skin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L13_2 = A1_2
      L12_2 = A1_2.findWidget
      L14_2 = "quest_rewards"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.visible = true
      L13_2 = A1_2
      L12_2 = A1_2.findWidget
      L14_2 = "quest_rewards"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L0_1.format
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2["vip_tree_pass.coeff_quest_reward"]
      L16_2 = A0_2._action_info
      L16_2 = L16_2.def
      L16_2 = L16_2.points_pass_coefficient
      L14_2.count = L16_2
      L14_2[1] = L15_2
      L13_2 = L13_2(L14_2)
      L12_2.caption = L13_2
    end
  end
  L12_2 = A0_2
  L11_2 = A0_2.fill_donate_rewards
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "rewards_container"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A2_2
  L11_2(L12_2, L13_2, L14_2)
end

L12_1.fill_pass = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = L3_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.vip_tree
  L6_2 = L4_2
  L5_2 = L4_2.get_pass_rewards
  L7_2 = L2_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L5_2 = L5_2.rewards
  L6_2 = 36
  L7_2 = {}
  L9_2 = L4_2
  L8_2 = L4_2.get_points_by_vip_points
  L10_2 = L3_2.vip_points
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L4_2
  L9_2 = L4_2.get_compensation_points
  L11_2 = L2_1.instance
  L12_2 = L11_2
  L11_2 = L11_2.server_time
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L11_2(L12_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L8_2 = L8_2 + L9_2
  L9_2 = ipairs
  L10_2 = L5_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.type
    L15_2 = L4_1.extra_reward_type
    L15_2 = L15_2.excellence_points
    if L14_2 == L15_2 then
      L14_2 = L13_2.amount
      L8_2 = L8_2 + L14_2
    else
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = L7_2
  L11_2 = 1
  L12_2 = {}
  L13_2 = L4_1.extra_reward_type
  L13_2 = L13_2.excellence_points
  L12_2.type = L13_2
  L12_2.amount = L8_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2._action_info
  L9_2 = L9_2.def
  if L9_2 then
    L9_2 = A0_2._action_info
    L9_2 = L9_2.def
    L9_2 = L9_2.skin
    if L9_2 then
      goto lbl_65
    end
  end
  L9_2 = ""
  ::lbl_65::
  L10_2 = A1_2.size
  L10_2 = L10_2.width
  L11_2 = #L7_2
  L11_2 = L11_2 * L6_2
  L10_2 = L10_2 - L11_2
  L11_2 = #L7_2
  L11_2 = L11_2 - 1
  L11_2 = L11_2 * 3
  L10_2 = L10_2 - L11_2
  L10_2 = L10_2 / 2
  L11_2 = ipairs
  L12_2 = L7_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = nil
    L17_2 = L15_2.type
    L18_2 = L4_1.extra_reward_type
    L18_2 = L18_2.skin
    if L17_2 == L18_2 then
      L17_2 = L8_1.create_skin_item
      L18_2 = A1_2
      L19_2 = L15_2.id
      L20_2 = "ui/actions/fortune/skin_reward.layout"
      L17_2 = L17_2(L18_2, L19_2, L20_2)
      L16_2 = L17_2
      L18_2 = L16_2
      L17_2 = L16_2.setUserString
      L19_2 = "drop_enabled"
      L20_2 = "true"
      L17_2(L18_2, L19_2, L20_2)
    else
      L17_2 = L4_1.extra_reward_type
      L17_2 = L17_2._tostring
      L18_2 = L4_1.extra_reward_type
      L18_2 = L18_2.excellence_points
      L17_2 = L17_2[L18_2]
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/items/item_image_pico.layout"
      L21_2 = ""
      L22_2 = A1_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L16_2 = L18_2[1]
      L19_2 = L16_2
      L18_2 = L16_2.findWidget
      L20_2 = "icon"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = images
      L19_2 = L19_2.icons
      L19_2 = L19_2.currency
      L20_2 = L17_2
      L21_2 = "_"
      L22_2 = L9_2
      L20_2 = L20_2 .. L21_2 .. L22_2
      L19_2 = L19_2[L20_2]
      L18_2.image = L19_2
      L19_2 = L16_2
      L18_2 = L16_2.findWidget
      L20_2 = "x_value"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = "x"
      L20_2 = L9_1.int_to_string
      L21_2 = L15_2.amount
      L20_2 = L20_2(L21_2)
      L19_2 = L19_2 .. L20_2
      L18_2.caption = L19_2
      L19_2 = L16_2
      L18_2 = L16_2.findWidget
      L20_2 = "icon"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L18_2
      L18_2 = L18_2.setUserString
      L20_2 = L17_2
      L21_2 = "true"
      L18_2(L19_2, L20_2, L21_2)
    end
    L16_2.inheritsPick = false
    L17_2 = {}
    L18_2 = L10_2
    L19_2 = L16_2.position
    L19_2 = L19_2.top
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L16_2.position = L17_2
    L17_2 = L10_2 + L6_2
    L10_2 = L17_2 + 3
    L17_2 = L6_1.setup_button_click
    L18_2 = L16_2
    
    function L19_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L16_2
      L3_3 = L15_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L17_2(L18_2, L19_2)
  end
end

L12_1.fill_donate_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.getChildCount
  L7_2 = L7_2(L8_2)
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L6_2
    L12_2 = L6_2.getChildAt
    L14_2 = L11_2 - 1
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L14_2 = L12_2
      L13_2 = L12_2.isUserString
      L15_2 = "drop_enabled"
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L13_2 = L6_1.drop_rewards_widget
        L14_2 = L12_2
        L15_2 = A2_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L9_2 = A2_2
  L8_2 = A2_2.free
  L8_2(L9_2)
end

L12_1.drop_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = {}
  L3_2.color = "#ffffff"
  L4_2 = A2_2.type
  L5_2 = L4_1.extra_reward_type
  L5_2 = L5_2.skin
  if L4_2 == L5_2 then
    L4_2 = L3_1.skins
    L4_2 = L4_2.by_id
    L5_2 = A2_2.id
    L4_2 = L4_2[L5_2]
    L5_2 = L5_1.get_hero_with_skin_name
    L6_2 = L4_2.id
    L5_2 = L5_2(L6_2)
    L3_2.title = L5_2
    L5_2 = L5_1.get_skin_descr
    L6_2 = A2_2.id
    L5_2 = L5_2(L6_2)
    L3_2.description = L5_2
    L5_2 = A2_2.id
    L3_2.skin_id = L5_2
  else
    L4_2 = A2_2.type
    L5_2 = L4_1.extra_reward_type
    L5_2 = L5_2.excellence_points
    if L4_2 == L5_2 then
      L4_2 = TRSTR
      L4_2 = L4_2["vip_tree.points"]
      L3_2.title = L4_2
    end
  end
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

L12_1.show_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = nil
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.vip_tree
  L4_2 = L2_2
  L3_2 = L2_2.get_pass_rewards
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.advance_pass_donate_id
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L3_2 = L3_2.rewards
  L4_2 = ipairs
  L5_2 = L3_2 or L5_2
  if not L3_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L4_1.extra_reward_type
    L10_2 = L10_2.skin
    if L9_2 == L10_2 then
      L1_2 = L8_2.id
    end
  end
  if not L1_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "hero_container"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    return
  end
  L4_2 = L3_1.skins
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L1_2]
  L5_2 = L5_1.skin_type_to_color
  L6_2 = L4_2.type
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "skin_type"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L8_2 = L5_1.get_skin_name
  L9_2 = L4_2.id
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L8_2 = "hero."
  L9_2 = L4_2.hero_id
  L10_2 = ".name"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_scene"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "anim_scene_w"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.type
  L9_2 = L4_1.skin_types
  L9_2 = L9_2.epic
  if L8_2 == L9_2 then
    L8_2 = "purple_glow.nxa"
    if L8_2 then
      goto lbl_85
    end
  end
  L8_2 = "green_glow.nxa"
  ::lbl_85::
  L9_2 = L4_2.skelet
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "tap_hero"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2
  L10_2 = L10_2.eventMouseButtonClick
  
  function L12_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = L4_2
    L0_3(L1_3, L2_3)
  end
  
  L10_2(L11_2, L12_2)
  L10_2 = Sandbox
  L10_2 = L10_2.ContainerBlend
  L10_2 = L10_2()
  L12_2 = L10_2
  L11_2 = L10_2.GetTransformModificator
  L11_2 = L11_2(L12_2)
  L12_2 = L5_1.get_skelet_fly_tr
  L13_2 = L9_2
  L12_2 = L12_2(L13_2)
  L13_2 = L6_2.height
  L13_2 = L12_2 * L13_2
  L14_2 = Sandbox
  L14_2 = L14_2.Vector2f
  L15_2 = L6_2.width
  L15_2 = L15_2 * 0.5
  L16_2 = L6_2.height
  L16_2 = L16_2 * 0.85
  L16_2 = L16_2 + L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L11_2.Translate = L14_2
  L14_2 = L7_1.load_skeleton_animation
  L15_2 = {}
  L15_2.skelet = L9_2
  L16_2 = L3_1
  L17_2 = L16_2
  L16_2 = L16_2.get_animations_info
  L18_2 = L9_2
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.scale
  L16_2 = L16_2 * 1.35
  L15_2.scale = L16_2
  L15_2.shared = true
  L14_2 = L14_2(L15_2)
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  L17_2 = L14_2.controller
  L15_2(L16_2, L17_2)
  L15_2 = Sandbox
  L15_2 = L15_2.Container
  L15_2 = L15_2()
  L17_2 = L15_2
  L16_2 = L15_2.GetTransformModificator
  L16_2 = L16_2(L17_2)
  L17_2 = Sandbox
  L17_2 = L17_2.Vector2f
  L18_2 = L6_2.width
  L18_2 = L18_2 * 0.5
  L19_2 = L6_2.height
  L19_2 = L19_2 * 0.5
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.Translate = L17_2
  L17_2 = L7_1.load_skeleton_animation
  L18_2 = {}
  L18_2.scale = 0.2
  L19_2 = "/images/animations/"
  L20_2 = L8_2
  L19_2 = L19_2 .. L20_2
  L18_2.skelet = L19_2
  L18_2.shared = true
  L17_2 = L17_2(L18_2)
  L18_2 = A0_2.thread
  L19_2 = L18_2
  L18_2 = L18_2.AddThread
  L20_2 = L17_2.controller
  L18_2(L19_2, L20_2)
  L18_2 = L14_2.controller
  L19_2 = L18_2
  L18_2 = L18_2.StartAnimation
  L20_2 = "Idle"
  L21_2 = 0
  L18_2(L19_2, L20_2, L21_2)
  L18_2 = L17_2.controller
  L19_2 = L18_2
  L18_2 = L18_2.StartAnimation
  L20_2 = "Start"
  L21_2 = 0
  L18_2(L19_2, L20_2, L21_2)
  A0_2.animation = L14_2
  L7_2.object = L15_2
  L19_2 = L15_2
  L18_2 = L15_2.AddObject
  L20_2 = L17_2.container
  L18_2(L19_2, L20_2)
  L6_2.object = L10_2
  L18_2 = L6_1.create_delayed_container
  L19_2 = {}
  L20_2 = {}
  L21_2 = 0
  L22_2 = -50
  L20_2[1] = L21_2
  L20_2[2] = L22_2
  L19_2.pos = L20_2
  L18_2 = L18_2(L19_2)
  L20_2 = L18_2
  L19_2 = L18_2.AddObject
  L21_2 = L14_2.container
  L19_2(L20_2, L21_2)
  L20_2 = L10_2
  L19_2 = L10_2.AddObject
  L21_2 = L18_2
  L19_2(L20_2, L21_2)
end

L12_1.fill_hero = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L3_2 = L3_1.units
    L3_2 = L3_2.by_id
    L4_2 = A1_2.hero_id
    L3_2 = L3_2[L4_2]
    if L2_2 and L3_2 then
      L4_2 = L3_2.tap_preview_anim
      if L4_2 == "" then
        L4_2 = "Cheer"
        if L4_2 then
          goto lbl_20
        end
      end
      L4_2 = L3_2.tap_preview_anim
      ::lbl_20::
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.StartAnimation
      L7_2 = L4_2
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.AddAnimation
      L7_2 = "Idle"
      L8_2 = 0
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L12_1.on_hero_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  return L2_2
end

L12_1.get_pass_rewards = L13_1
return L12_1
