local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1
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
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.battle_pass.skin_rnd_reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.commands"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.resource_drop_label"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.money_get"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "vip_tree_modal"
L15_1 = {}
L16_1 = {}
L16_1.name = "reward_1_1"
L16_1.id = 1
L16_1.line = "line_1_1"
L17_1 = {}
L17_1.name = "reward_1_2"
L17_1.id = 2
L17_1.line = "line_0_0"
L18_1 = {}
L18_1.name = "reward_1_3"
L18_1.id = 3
L18_1.line = "line_1_5"
L19_1 = {}
L19_1.name = "reward_2_1"
L19_1.id = 4
L19_1.line = "line_1_2"
L20_1 = {}
L20_1.name = "reward_2_2"
L20_1.id = 5
L20_1.line = "line_1_3"
L21_1 = {}
L21_1.name = "reward_2_3"
L21_1.id = 6
L21_1.line = "line_1_4"
L22_1 = {}
L22_1.name = "reward_3_1"
L22_1.id = 7
L22_1.line = "line_2_4"
L23_1 = {}
L23_1.name = "reward_3_2"
L23_1.id = 8
L23_1.line = "line_2_2"
L24_1 = {}
L24_1.name = "reward_3_3"
L24_1.id = 9
L24_1.line = "line_2_5"
L25_1 = {}
L25_1.name = "reward_4_1"
L25_1.id = 10
L25_1.line = "line_3_1"
L26_1 = {}
L26_1.name = "reward_4_2"
L26_1.id = 11
L26_1.line = "line_3_2"
L27_1 = {}
L27_1.name = "reward_4_3"
L27_1.id = 12
L27_1.line = "line_3_3"
L28_1 = {}
L28_1.name = "reward_5_1"
L28_1.id = 13
L28_1.line = "line_4_1"
L29_1 = {}
L29_1.name = "reward_5_2"
L29_1.id = 14
L29_1.line = "line_4_2"
L30_1 = {}
L30_1.name = "reward_5_3"
L30_1.id = 15
L30_1.line = "line_4_3"
L31_1 = {}
L31_1.name = "reward_5_4"
L31_1.id = 16
L31_1.line = "line_5_4"
L32_1 = {}
L32_1.name = "reward_5_5"
L32_1.id = 18
L32_1.line = "line_5_5"
L33_1 = {}
L33_1.name = "reward_6_1"
L33_1.id = 17
L34_1 = {}
L35_1 = {}
L35_1.id = 13
L35_1.line = "line_5_1"
L36_1 = {}
L36_1.id = 14
L36_1.line = "line_5_2"
L37_1 = {}
L37_1.id = 15
L37_1.line = "line_5_3"
L34_1[1] = L35_1
L34_1[2] = L36_1
L34_1[3] = L37_1
L33_1.lines = L34_1
L34_1 = {}
L34_1.id = 2
L34_1.line = "line_0_1"
L33_1.next = L34_1
L15_1[1] = L16_1
L15_1[2] = L17_1
L15_1[3] = L18_1
L15_1[4] = L19_1
L15_1[5] = L20_1
L15_1[6] = L21_1
L15_1[7] = L22_1
L15_1[8] = L23_1
L15_1[9] = L24_1
L15_1[10] = L25_1
L15_1[11] = L26_1
L15_1[12] = L27_1
L15_1[13] = L28_1
L15_1[14] = L29_1
L15_1[15] = L30_1
L15_1[16] = L31_1
L15_1[17] = L32_1
L15_1[18] = L33_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/vip_tree/vip_tree_window.layout"
  A0_2._time = 0
  A0_2.tree_level = 1
end

L14_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = A0_2.root
  L3_2 = "vip_tree"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sb_popup = L1_2
  L1_2 = L9_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L4_2 = "vip_tree"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.skin_rnd_reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L1_2, L2_2 = L1_2(L2_2)
  A0_2._rewards = L2_2
  A0_2._action_info = L1_2
  L1_2 = A0_2._action_info
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.set_user_profile_data
    L3_2 = "last_vip_tree_action"
    L4_2 = A0_2._action_info
    L4_2 = L4_2.def
    L4_2 = L4_2.id
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.resource_label
    if not L1_2 then
      L1_2 = L11_1
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "points_label"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = A0_2
      L1_2 = L1_2(L2_2, L3_2)
      A0_2.resource_label = L1_2
    end
    L2_2 = A0_2
    L1_2 = A0_2.update_content
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.draw_rewards
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.set_buttons
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L14_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L1_2, L2_2 = L1_2(L2_2)
  A0_2._rewards = L2_2
  A0_2._action_info = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.set_buttons
  L1_2(L2_2)
  L1_2 = A0_2._action_info
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_content
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.update_rewards
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L14_1.on_show_modal = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.get_action_info
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L14_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.vip_tree
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.def
    if L4_2 then
      L4_2 = L3_2.end_at
      if L2_2 < L4_2 then
        L4_2 = L3_2
        L5_2 = L1_2.model
        L5_2 = L5_2.actions
        L5_2 = L5_2.vip_tree
        L6_2 = L5_2
        L5_2 = L5_2.get_main_rewards
        L7_2 = L2_2
        L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
        return L4_2, L5_2, L6_2, L7_2
    end
  end
  else
    L4_2 = nil
    return L4_2
  end
end

L14_1.get_action_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.vip_tree
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pass_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/vip_tree/pass_icon_"
  L7_2 = A0_2._action_info
  L7_2 = L7_2.def
  L7_2 = L7_2.skin
  L8_2 = ".nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "point_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["vip_tree.points_description"]
  L7_2 = L4_1.vip_tree_settings
  L7_2 = L7_2.points_vip_price
  L5_2.point = L7_2
  L7_2 = TRSTR
  L8_2 = "icon_excellence_points_"
  L9_2 = A0_2._action_info
  L9_2 = L9_2.def
  L9_2 = L9_2.skin
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L5_2.point_icon = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "activate"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pass_active"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.has_pass
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if L5_2 then
    L3_2.visible = false
    L4_2.visible = true
    L5_2 = TRSTR
    L5_2 = L5_2["vip_tree_pass.active"]
    L4_2.caption = L5_2
  else
    L4_2.visible = false
    L3_2.visible = true
    L5_2 = L5_1.setup_button_click
    L6_2 = L3_2
    
    function L7_2()
      local L0_3, L1_3, L2_3
      L0_3 = require
      L1_3 = "window.choose_pass.choose_vip_tree_pass_modal"
      L0_3 = L0_3(L1_3)
      L0_3 = L0_3()
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.set_pointer
  L5_2(L6_2)
end

L14_1.update_content = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = L15_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.setup_item
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L14_1.draw_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = L15_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.update_item
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L14_1.update_rewards = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = A1_2.name
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._rewards
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = A0_2.tree_level
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    return
  end
  L4_2 = A1_2.id
  L4_2 = L3_2[L4_2]
  L5_2 = L4_2.type
  L6_2 = L3_1.extra_reward_type
  L6_2 = L6_2.item
  if L5_2 == L6_2 then
    L5_2 = L4_1.items
    L5_2 = L5_2.by_id
    L6_2 = L4_2.id
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L6_2 = L5_2.category
      L7_2 = L3_1.item_category_types
      L7_2 = L7_2.soul_stone
      if L6_2 == L7_2 then
        L7_2 = L2_2
        L6_2 = L2_2.changeWidgetSkin
        L8_2 = "nx_poly_reward"
        L6_2(L7_2, L8_2)
    end
    else
      L7_2 = L2_2
      L6_2 = L2_2.changeWidgetSkin
      L8_2 = "nx_circle_reward"
      L6_2(L7_2, L8_2)
    end
  else
    L5_2 = L4_2.type
    L6_2 = L3_1.extra_reward_type
    L6_2 = L6_2.relic
    if L5_2 == L6_2 then
      L6_2 = L2_2
      L5_2 = L2_2.changeWidgetSkin
      L7_2 = "nx_relic_reward"
      L5_2(L6_2, L7_2)
    else
      L5_2 = L4_2.type
      L6_2 = L3_1.extra_reward_type
      L6_2 = L6_2.skin
      if L5_2 ~= L6_2 then
        L5_2 = L4_2.type
        L6_2 = L3_1.extra_reward_type
        L6_2 = L6_2.skin_rnd
        if L5_2 ~= L6_2 then
          goto lbl_63
        end
      end
      L6_2 = L2_2
      L5_2 = L2_2.changeWidgetSkin
      L7_2 = "nx_square_reward"
      L5_2(L6_2, L7_2)
      goto lbl_66
      ::lbl_63::
      L6_2 = L2_2
      L5_2 = L2_2.changeWidgetSkin
      L7_2 = "nx_circle_reward"
      L5_2(L6_2, L7_2)
    end
  end
  ::lbl_66::
  L6_2 = A0_2
  L5_2 = A0_2.update_item
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = L5_1.setup_button_click
  L6_2 = L2_2
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2._rewards
    if not L0_3 then
      L0_3 = {}
    end
    L1_3 = A0_2.tree_level
    L0_3 = L0_3[L1_3]
    L1_3 = A1_2.id
    L1_3 = L0_3[L1_3]
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.click_item
    L4_3 = L2_2
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L5_2(L6_2, L7_2)
end

L14_1.setup_item = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.vip_tree
  L4_2 = A0_2._rewards
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = A0_2.tree_level
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    return
  end
  L5_2 = A1_2.id
  L5_2 = L4_2[L5_2]
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = A1_2.name
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.get_reward_status
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.line
  if L8_2 then
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = A1_2.line
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.get_line_state
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.multistate = L9_2
  end
  L8_2 = A1_2.lines
  if L8_2 then
    L8_2 = ipairs
    L9_2 = A1_2.lines
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = L12_2.line
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L12_2.id
      L14_2 = L4_2[L14_2]
      L15_2 = false
      if L14_2 then
        L16_2 = L2_1.instance
        L16_2 = L16_2.model
        L16_2 = L16_2.actions
        L16_2 = L16_2.vip_tree
        L17_2 = L16_2
        L16_2 = L16_2.has_reward
        L18_2 = L14_2.num
        L16_2 = L16_2(L17_2, L18_2)
        L15_2 = L16_2
      end
      L17_2 = A0_2
      L16_2 = A0_2.get_line_state
      L18_2 = L7_2 or L18_2
      if not L15_2 or not L7_2 then
        L18_2 = "common"
      end
      L16_2 = L16_2(L17_2, L18_2)
      L13_2.multistate = L16_2
    end
  end
  L8_2 = A1_2.next
  if L8_2 then
    L8_2 = A0_2._rewards
    L9_2 = A0_2.tree_level
    L9_2 = L9_2 + 1
    L8_2 = L8_2[L9_2]
    if L8_2 then
      L9_2 = A1_2.next
      L9_2 = L9_2.id
      L9_2 = L8_2[L9_2]
      L11_2 = L3_2
      L10_2 = L3_2.get_reward_status
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = A0_2.root
      L12_2 = L11_2
      L11_2 = L11_2.findWidget
      L13_2 = A1_2.next
      L13_2 = L13_2.line
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = A0_2
      L12_2 = A0_2.get_line_state
      L14_2 = L10_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.multistate = L12_2
    end
  end
  L8_2 = L7_1.fill_vip_tree_reward
  L9_2 = L6_2
  L10_2 = L5_2
  L11_2 = A0_2._action_info
  L11_2 = L11_2.def
  L11_2 = L11_2.skin
  L12_2 = L7_2
  L13_2 = "vip_tree"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
end

L14_1.update_item = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.vip_tree
  L6_2 = L4_2
  L5_2 = L4_2.get_reward_status
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 == "available" then
    L7_2 = A0_2
    L6_2 = A0_2.start_thread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = L10_1.vip_tree_buy_reward
      L1_3 = {}
      L2_3 = A2_2.num
      L1_3.reward_id = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L2_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute_drop
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L2_3 = application
        L2_3 = L2_3.stat
        L3_3 = L2_3
        L2_3 = L2_3.send_event
        L4_3 = "spent"
        L5_3 = {}
        L6_3 = "vip_tree"
        L7_3 = A2_2.num
        L5_3.k1 = L7_3
        L7_3 = A2_2.level
        if not L7_3 then
          L7_3 = 1
        end
        L5_3.k2 = L7_3
        L7_3 = L4_2.points
        L5_3.value = L7_3
        L7_3 = A2_2.points
        L5_3.count = L7_3
        L5_3.type = "excellence_points"
        L5_3[1] = L6_3
        L2_3(L3_3, L4_3, L5_3)
        L2_3 = L0_3.rewards
        if L2_3 then
          L2_3 = L13_1.stat_rewards
          L3_3 = L0_3.rewards
          L4_3 = "vip_tree"
          L5_3 = {}
          L5_3.mechanics = "vip_tree"
          L2_3(L3_3, L4_3, L5_3)
        end
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.show_fly_popup
        L4_3 = "#ffffff-"
        L5_3 = L6_1.int_to_string
        L6_3 = A2_2.points
        L5_3 = L5_3(L6_3)
        L4_3 = L4_3 .. L5_3
        L5_3 = A0_2.root
        L6_3 = L5_3
        L5_3 = L5_3.findWidget
        L7_3 = "points_label"
        L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
        L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.update_rewards
        L2_3(L3_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.drop_rewards
        L4_3 = A1_2
        L5_3 = L1_3
        L6_3 = L0_3
        L2_3(L3_3, L4_3, L5_3, L6_3)
      end
    end
    
    L6_2(L7_2, L8_2)
  else
    L6_2 = A2_2.type
    L7_2 = L3_1.extra_reward_type
    L7_2 = L7_2.skin_rnd
    if L6_2 == L7_2 then
      L6_2 = A0_2.skin_rnd_reward_popup
      L7_2 = L6_2
      L6_2 = L6_2.update_info
      L8_2 = L7_1.get_vip_tree_reward_info
      L9_2 = A2_2
      L10_2 = L5_2
      L11_2 = A0_2._action_info
      L11_2 = L11_2.def
      L11_2 = L11_2.skin
      L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2, L11_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L6_2 = A0_2.skin_rnd_reward_popup
      L6_2 = L6_2.root
      L7_2 = L6_2
      L6_2 = L6_2.show_on_widget
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
    else
      L6_2 = A0_2.sb_popup
      L7_2 = L6_2
      L6_2 = L6_2.update_info
      L8_2 = L7_1.get_vip_tree_reward_info
      L9_2 = A2_2
      L10_2 = L5_2
      L11_2 = A0_2._action_info
      L11_2 = L11_2.def
      L11_2 = L11_2.skin
      L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2, L11_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L6_2 = A0_2.sb_popup
      L6_2 = L6_2.root
      L7_2 = L6_2
      L6_2 = L6_2.show_on_widget
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
    end
  end
end

L14_1.click_item = L16_1

function L16_1(A0_2, A1_2)
  local L2_2
  if A1_2 == "completed" then
    L2_2 = 1
    return L2_2
  elseif A1_2 == "available" or A1_2 == "not_resource" then
    L2_2 = 2
    return L2_2
  else
    L2_2 = 0
    return L2_2
  end
end

L14_1.get_line_state = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = "gems"
  L6_2 = "energy"
  L7_2 = "elixir"
  L8_2 = "relic_coins"
  L9_2 = "pet_coins"
  L10_2 = "pet_fragments"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  if A2_2 then
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A2_2
      L10_2 = A2_2.get_locker
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = {}
        L11_2.locker = L10_2
        L12_2 = L5_1.absolute_center
        L13_2 = A1_2
        L12_2 = L12_2(L13_2)
        L11_2.start_pos = L12_2
        L13_2 = L10_2
        L12_2 = L10_2.get_diff
        L12_2 = L12_2(L13_2)
        L11_2.count = L12_2
        L12_2 = A0_2.scene
        L13_2 = L12_2
        L12_2 = L12_2.drop_resource
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
        L13_2 = A2_2
        L12_2 = A2_2.remove_locker
        L14_2 = L10_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.isUserString
  L7_2 = "drop_to"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = require
    L6_2 = "ui.scene_manager"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2.current_scene
    L7_2 = L5_1.drop_widget
    L8_2 = A1_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L5_2 = A3_2.chests
  if L5_2 then
    L5_2 = A3_2.chests
    L5_2 = #L5_2
    if 0 < L5_2 then
      L5_2 = L2_1.instance
      L5_2 = L5_2.checkers_queue
      L6_2 = L5_2
      L5_2 = L5_2.lock
      L5_2(L6_2)
      L5_2 = {}
      L6_2 = {}
      L7_2 = ipairs
      L8_2 = A3_2.chests
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.rewards
        L13_2 = {}
        L13_2.scale = 0.18
        L14_2 = L5_1.absolute_center
        L15_2 = A1_2
        L14_2 = L14_2(L15_2)
        L13_2.chest_pos = L14_2
        L14_2 = L11_2.type
        L13_2.type = L14_2
        L14_2 = L11_2.level
        L13_2.league = L14_2
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L5_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L6_2
        L16_2 = L12_2
        L14_2(L15_2, L16_2)
      end
      L8_2 = A0_2
      L7_2 = A0_2.multi_animate_open
      L9_2 = L6_2
      L10_2 = A2_2
      L11_2 = L5_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = L2_1.instance
      L7_2 = L7_2.checkers_queue
      L8_2 = L7_2
      L7_2 = L7_2.unlock
      L7_2(L8_2)
    end
  end
  L5_2 = A3_2.drop_rune_rnd
  if L5_2 then
    L5_2 = A3_2.drop_rune_rnd
    L5_2 = #L5_2
    if 0 < L5_2 then
      L5_2 = require
      L6_2 = "window.rune.random_rune_modal"
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L7_2 = A3_2.drop_rune_rnd
      L8_2 = A2_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L6_2
      L7_2 = L6_2.show
      L7_2(L8_2)
    end
  end
  L6_2 = A2_2
  L5_2 = A2_2.free
  L5_2(L6_2)
end

L14_1.drop_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.offers_shop.multy_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L14_1.multi_animate_open = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_effects_scene
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = A2_2.absolutePosition
  L5_2 = L5_2.left
  L6_2 = A2_2.size
  L6_2 = L6_2.width
  L6_2 = L6_2 / 2
  L5_2 = L5_2 + L6_2
  L6_2 = A2_2.absolutePosition
  L6_2 = L6_2.top
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L12_1.number_effect
    L1_3 = A0_2.thread
    L2_3 = L3_2
    L3_3 = nil
    L4_3 = A1_2
    L5_3 = L4_2
    L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
  end
  
  L5_2(L6_2, L7_2)
end

L14_1.show_fly_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.sb_popup
  if L1_2 then
    L1_2 = A0_2.sb_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skin_rnd_reward_popup
  if L1_2 then
    L1_2 = A0_2.skin_rnd_reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._rewards
  if not L1_2 then
    return
  end
  L1_2 = A0_2.tree_level
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    return
  end
  A0_2.tree_level = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.draw_rewards
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_buttons
  L2_2(L3_2)
end

L14_1.on_prev_button_MouseButtonClick = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._rewards
  if not L1_2 then
    return
  end
  L1_2 = A0_2.tree_level
  L1_2 = L1_2 + 1
  L2_2 = A0_2._rewards
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    return
  end
  A0_2.tree_level = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.draw_rewards
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_buttons
  L2_2(L3_2)
end

L14_1.on_nex_button_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pointer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._rewards
  if L2_2 then
    L2_2 = A0_2._rewards
    L2_2 = #L2_2
    if not (L2_2 <= 1) then
      goto lbl_14
    end
  end
  L1_2.visible = false
  do return end
  ::lbl_14::
  L2_2 = A0_2._rewards
  L2_2 = #L2_2
  L3_2 = A0_2._pointers
  if not L3_2 then
    L3_2 = {}
    A0_2._pointers = L3_2
    L3_2 = 0
    L4_2 = 18
    L5_2 = 1
    L6_2 = L2_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L10_2 = L1_2
      L9_2 = L1_2.createWidget
      L11_2 = "MultistateWidget"
      L12_2 = "nx_hero_select_pointers"
      L13_2 = MyGUI
      L13_2 = L13_2.IntCoord
      L14_2 = L8_2 - 1
      L14_2 = L14_2 * L4_2
      L14_2 = L3_2 + L14_2
      L15_2 = 0
      L16_2 = 8
      L17_2 = 8
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L14_2 = MyGUI
      L14_2 = L14_2.Align
      L15_2 = "Center"
      L14_2 = L14_2(L15_2)
      L15_2 = ""
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L10_2 = A0_2.tree_level
      if L8_2 == L10_2 then
        L10_2 = 0
        if L10_2 then
          goto lbl_52
        end
      end
      L10_2 = 1
      ::lbl_52::
      L9_2.multistate = L10_2
      L10_2 = A0_2._pointers
      L10_2[L8_2] = L9_2
    end
    L5_2 = L4_2 * L2_2
    L5_2 = L5_2 - 10
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L5_2
    L8_2 = L1_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.size = L6_2
    L6_2 = 460 - L5_2
    L6_2 = L6_2 / 2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L6_2
    L9_2 = L1_2.top
    L7_2 = L7_2(L8_2, L9_2)
    L1_2.position = L7_2
  else
    L3_2 = 1
    L4_2 = L2_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A0_2._pointers
      L7_2 = L7_2[L6_2]
      L8_2 = A0_2.tree_level
      if L6_2 == L8_2 then
        L8_2 = 0
        if L8_2 then
          goto lbl_86
        end
      end
      L8_2 = 1
      ::lbl_86::
      L7_2.multistate = L8_2
    end
  end
end

L14_1.set_pointer = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "prev_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "nex_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "line_0_0"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "line_0_1"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._rewards
  if L5_2 then
    L5_2 = A0_2._rewards
    L5_2 = #L5_2
    if not (L5_2 <= 1) then
      goto lbl_29
    end
  end
  L1_2.visible = false
  L2_2.visible = false
  L3_2.visible = false
  L4_2.visible = false
  do return end
  ::lbl_29::
  L5_2 = A0_2._rewards
  L5_2 = #L5_2
  L6_2 = A0_2.tree_level
  L6_2 = 1 < L6_2
  L1_2.visible = L6_2
  L6_2 = A0_2.tree_level
  L6_2 = L5_2 > L6_2
  L2_2.visible = L6_2
  L6_2 = A0_2.tree_level
  L6_2 = 1 < L6_2
  L3_2.visible = L6_2
  L6_2 = A0_2.tree_level
  L6_2 = L5_2 > L6_2
  L4_2.visible = L6_2
end

L14_1.set_buttons = L16_1
return L14_1
