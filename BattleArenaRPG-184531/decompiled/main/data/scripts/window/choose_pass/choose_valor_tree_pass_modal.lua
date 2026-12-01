local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L12_1 = require
L13_1 = "client.iap"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.item_cell"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "valor_tree_pass_modal"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/valor_tree_pass_window.layout"
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.valor_tree
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._action_info = L2_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L10_1
  L3_2 = A0_2.root
  L2_2 = L2_2(L3_2)
  A0_2.sb_popup = L2_2
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.valor_tree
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

L14_1.set_action_time = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.valor_tree
  L3_2 = L2_2
  L2_2 = L2_2.get_pass_to_buy
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.donate_id
  end
  return L3_2
end

L14_1.pass_donate_id = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  return L2_2
end

L14_1.pass_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.valor_tree
  L3_2 = L2_2
  L2_2 = L2_2.get_pass_to_buy
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/valor_tree/pass_icon_"
  L6_2 = L2_2.unlocks_level
  L7_2 = "_"
  L8_2 = L1_2
  L9_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = true
  return L3_2, L4_2
end

L14_1.pass_icon = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.valor_tree
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.valor_tree
  L4_2 = L2_2.active
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.has_all_passes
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

L14_1.is_buy_available = L15_1

function L15_1(A0_2)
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

L14_1.fill_data = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  if not A2_2 then
    return
  end
  L4_2 = L14_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.valor_tree
  L8_2 = L6_2
  L7_2 = L6_2.get_pass_to_buy
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "title"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = TRSTR
  L10_2 = L10_2["valor_tree_pass.common_name"]
  L11_2 = {}
  L12_2 = L7_2.unlocks_level
  L11_2.level = L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.caption = L9_2
  L9_2 = {}
  L10_2 = L8_2.position
  L10_2 = L10_2.left
  L11_2 = 2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "pass_back"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = L9_2.position
  L11_2 = L11_2.left
  L12_2 = -33
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.position = L10_2
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "pass_icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = {}
  L12_2 = L10_2.position
  L12_2 = L12_2.left
  L13_2 = 27
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.position = L11_2
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "delayed_pass_icon"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = {}
  L13_2 = L11_2.position
  L13_2 = L13_2.left
  L14_2 = 27
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.position = L12_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "descr"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = {}
  L14_2 = L12_2.position
  L14_2 = L14_2.left
  L15_2 = 84
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.position = L13_2
  L13_2 = TRSTR
  L13_2 = L13_2["vip_tree_pass.moment_reward"]
  L12_2.caption = L13_2
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "rewards_text"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = {}
  L15_2 = L13_2.size
  L15_2 = L15_2.width
  L16_2 = 12
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.size = L14_2
  L14_2 = {}
  L15_2 = L13_2.position
  L15_2 = L15_2.left
  L16_2 = 142
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.position = L14_2
  L15_2 = L6_2
  L14_2 = L6_2.get_main_rewards
  L16_2 = L5_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = #L14_2
  L16_2 = L0_1.format
  L17_2 = TRSTR
  L17_2 = L17_2["valor_tree.pass.level_acces"]
  L18_2 = {}
  L19_2 = math
  L19_2 = L19_2.min
  L20_2 = L7_2 or L20_2
  if L7_2 then
    L20_2 = L7_2.unlocks_level
    L20_2 = L20_2 + 1
  end
  L21_2 = L15_2
  L19_2 = L19_2(L20_2, L21_2)
  L18_2.level = L19_2
  L16_2 = L16_2(L17_2, L18_2)
  L13_2.caption = L16_2
  L16_2 = L7_2.unlocks_level
  L16_2 = L16_2 + 1
  if L15_2 >= L16_2 then
    L16_2 = true
    if L16_2 then
      goto lbl_118
    end
  end
  L16_2 = false
  ::lbl_118::
  L13_2.visible = L16_2
  L17_2 = A0_2
  L16_2 = A0_2.fill_donate_rewards
  L19_2 = A1_2
  L18_2 = A1_2.findWidget
  L20_2 = "rewards_container"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = A2_2
  L16_2(L17_2, L18_2, L19_2)
  L17_2 = A0_2
  L16_2 = A0_2.fill_pass_rewards
  L18_2 = A2_2
  L16_2(L17_2, L18_2)
end

L14_1.fill_pass = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = L3_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.valor_tree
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
  L8_2 = L2_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L10_2 = L4_2
  L9_2 = L4_2.get_points_by_vip_points
  L11_2 = L3_2.vip_points
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = ipairs
  L11_2 = L5_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.type
    L16_2 = L4_1.reward_type
    L16_2 = L16_2.valor_points
    if L15_2 == L16_2 then
      L15_2 = L14_2.amount
      L9_2 = L9_2 + L15_2
    else
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L7_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = L7_2
  L12_2 = 1
  L13_2 = {}
  L14_2 = L4_1.reward_type
  L14_2 = L14_2.valor_points
  L13_2.type = L14_2
  L13_2.amount = L9_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2._action_info
  L10_2 = L10_2.def
  if L10_2 then
    L10_2 = A0_2._action_info
    L10_2 = L10_2.def
    L10_2 = L10_2.skin
    if L10_2 then
      goto lbl_63
    end
  end
  L10_2 = ""
  ::lbl_63::
  L11_2 = A1_2.size
  L11_2 = L11_2.width
  L12_2 = #L7_2
  L12_2 = L12_2 * L6_2
  L11_2 = L11_2 - L12_2
  L12_2 = #L7_2
  L12_2 = L12_2 - 1
  L12_2 = L12_2 * 3
  L11_2 = L11_2 - L12_2
  L11_2 = L11_2 / 2
  L12_2 = ipairs
  L13_2 = L7_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = nil
    L18_2 = L4_1.reward_type
    L18_2 = L18_2._tostring
    L19_2 = L16_2.type
    L18_2 = L18_2[L19_2]
    L19_2 = MyGUI
    L19_2 = L19_2.LayoutManager
    L19_2 = L19_2.getInstancePtr
    L19_2 = L19_2()
    L20_2 = L19_2
    L19_2 = L19_2.loadLayout
    L21_2 = "ui/items/item_image_pico.layout"
    L22_2 = ""
    L23_2 = A1_2
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
    L17_2 = L19_2[1]
    L20_2 = L17_2
    L19_2 = L17_2.findWidget
    L21_2 = "icon"
    L19_2 = L19_2(L20_2, L21_2)
    L20_2 = images
    L20_2 = L20_2.icons
    L20_2 = L20_2.currency
    L21_2 = L18_2
    L22_2 = "_"
    L23_2 = L10_2
    L21_2 = L21_2 .. L22_2 .. L23_2
    L20_2 = L20_2[L21_2]
    L19_2.image = L20_2
    L20_2 = L17_2
    L19_2 = L17_2.findWidget
    L21_2 = "x_value"
    L19_2 = L19_2(L20_2, L21_2)
    L20_2 = {}
    L21_2 = 35
    L22_2 = 12
    L20_2[1] = L21_2
    L20_2[2] = L22_2
    L19_2.position = L20_2
    L21_2 = L19_2
    L20_2 = L19_2.setProperty
    L22_2 = "TextAlign"
    L23_2 = "Left VCenter"
    L20_2(L21_2, L22_2, L23_2)
    L20_2 = "x"
    L21_2 = L9_1.int_to_string
    L22_2 = L16_2.amount
    L21_2 = L21_2(L22_2)
    L20_2 = L20_2 .. L21_2
    L19_2.caption = L20_2
    L21_2 = L17_2
    L20_2 = L17_2.findWidget
    L22_2 = "icon"
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = L20_2
    L20_2 = L20_2.setUserString
    L22_2 = L18_2
    L23_2 = "true"
    L20_2(L21_2, L22_2, L23_2)
    L17_2.inheritsPick = false
    L20_2 = L16_2.type
    L21_2 = L4_1.reward_type
    L21_2 = L21_2.valor_points
    if L20_2 == L21_2 then
      L20_2 = {}
      L21_2 = 28
      L22_2 = 0
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L17_2.position = L20_2
    else
      L20_2 = {}
      L21_2 = L11_2
      L22_2 = L17_2.position
      L22_2 = L22_2.top
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L17_2.position = L20_2
    end
    L20_2 = L11_2 + L6_2
    L11_2 = L20_2 + 3
    L20_2 = L6_1.setup_button_click
    L21_2 = L17_2
    
    function L22_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L17_2
      L3_3 = L16_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L20_2(L21_2, L22_2)
  end
end

L14_1.fill_donate_rewards = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.valor_tree
  L6_2 = L5_2
  L5_2 = L5_2.get_pass_to_buy
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.daily_points_coefficient
  end
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = L2_2
  L9_2 = {}
  L9_2.type = "points"
  L9_2.amount = L6_2
  L9_2.x_value_text = ""
  L10_2 = application
  L10_2 = L10_2.resources
  L11_2 = L10_2
  L10_2 = L10_2.GetDelayedImage
  L12_2 = "gamedata/art/valor_tree/icon_benefit_"
  L13_2 = L6_2
  L14_2 = ".nxi"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.icon = L10_2
  L7_2(L8_2, L9_2)
  L7_2 = L3_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.valor_tree
  L8_2 = L7_2
  L7_2 = L7_2.get_main_rewards
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2.unlocks_level
  L8_2 = L7_2[L8_2]
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = 1
    L15_2 = nil
    L16_2 = nil
    L17_2 = nil
    L18_2 = L13_2.pass_lock
    if L18_2 then
      L18_2 = L13_2.type
      L19_2 = L4_1.extra_reward_type
      L19_2 = L19_2.pair_chest
      if L18_2 == L19_2 then
        L18_2 = L13_2.id
        L19_2 = L3_1.pair_chests
        L19_2 = L19_2.by_id
        L19_2 = L19_2[L18_2]
        L20_2 = L2_1.instance
        L20_2 = L20_2.model
        L20_2 = L20_2.pair_chests
        L21_2 = L13_2.id
        L20_2 = L20_2[L21_2]
        L21_2 = L20_2
        L20_2 = L20_2.get_quantums_configuration
        L20_2, L21_2, L22_2 = L20_2(L21_2)
        L23_2 = L19_2.legend
        if L23_2 then
          L23_2 = TRSTR
          L23_2 = L23_2.icon_legend_stone
          if L23_2 then
            goto lbl_73
            L16_2 = L23_2 or L16_2
          end
        end
        L23_2 = TRSTR
        L16_2 = L23_2.icon_stone
        ::lbl_73::
        L23_2 = L16_2
        L24_2 = "x"
        L25_2 = L9_1.int_to_string
        L26_2 = L20_2 * L21_2
        L25_2 = L25_2(L26_2)
        L15_2 = L23_2 .. L24_2 .. L25_2
        L17_2 = "legend_chest"
        L23_2 = application
        L23_2 = L23_2.resources
        L24_2 = L23_2
        L23_2 = L23_2.GetDelayedImage
        L25_2 = "gamedata/art/valor_tree/pair_chest_reward.nxi"
        L23_2 = L23_2(L24_2, L25_2)
        L16_2 = L23_2
      else
        L18_2 = L13_2.type
        L19_2 = L4_1.reward_type
        L19_2 = L19_2.rune
        if L18_2 == L19_2 then
          L17_2 = "runes"
          L18_2 = L13_2.amount
          L14_2 = L18_2 or L14_2
          if not L18_2 then
            L14_2 = 1
          end
          L18_2 = application
          L18_2 = L18_2.resources
          L19_2 = L18_2
          L18_2 = L18_2.GetDelayedImage
          L20_2 = "gamedata/art/valor_tree/add_rune_0"
          L21_2 = L13_2.tag
          L22_2 = ".nxi"
          L20_2 = L20_2 .. L21_2 .. L22_2
          L18_2 = L18_2(L19_2, L20_2)
          L16_2 = L18_2
        else
          L18_2 = L13_2.type
          L19_2 = L4_1.reward_type
          L19_2 = L19_2.item
          if L18_2 == L19_2 then
            L18_2 = L3_1.items
            L18_2 = L18_2.by_id
            L19_2 = L13_2.id
            L18_2 = L18_2[L19_2]
            L17_2 = "sparks"
            L14_2 = L13_2.amount
            L19_2 = application
            L19_2 = L19_2.resources
            L20_2 = L19_2
            L19_2 = L19_2.GetDelayedImage
            L21_2 = "gamedata/art/valor_tree/"
            L22_2 = L18_2.icon
            L23_2 = "_reward.nxi"
            L21_2 = L21_2 .. L22_2 .. L23_2
            L19_2 = L19_2(L20_2, L21_2)
            L16_2 = L19_2
          end
        end
      end
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L2_2
      L20_2 = {}
      L20_2.type = L17_2
      L20_2.amount = L14_2
      L20_2.x_value_text = L15_2
      L20_2.icon = L16_2
      L20_2.def = L13_2
      L18_2(L19_2, L20_2)
    end
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "pass_rewards"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = 2
  L11_2 = ipairs
  L12_2 = L2_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = L9_2
    L16_2 = L9_2.createWidget
    L18_2 = "Widget"
    L19_2 = "nx_tournament_pass_reward"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = 0
    L22_2 = L10_2
    L23_2 = 230
    L24_2 = 34
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = ""
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L18_2 = L16_2
    L17_2 = L16_2.findSkinWidget
    L19_2 = "text"
    L17_2 = L17_2(L18_2, L19_2)
    L19_2 = L16_2
    L18_2 = L16_2.findSkinWidget
    L20_2 = "container"
    L18_2 = L18_2(L19_2, L20_2)
    L20_2 = A0_2
    L19_2 = A0_2.fill_reward_item
    L21_2 = L18_2
    L22_2 = L15_2
    L19_2(L20_2, L21_2, L22_2)
    L19_2 = L9_1.get_plural_with_number
    L20_2 = TRSTR
    L21_2 = "valor_tree_pass.reward_"
    L22_2 = L15_2.type
    L21_2 = L21_2 .. L22_2
    L20_2 = L20_2[L21_2]
    L21_2 = {}
    L22_2 = L15_2.amount
    L21_2.value = L22_2
    L19_2 = L19_2(L20_2, L21_2)
    L17_2.caption = L19_2
    L10_2 = L10_2 + 45
  end
end

L14_1.fill_pass_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = A2_2.icon
  if L4_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/treasure/reward_item_medium.layout"
    L7_2 = ""
    L8_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L3_2 = L4_2[1]
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "reward_icon"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.size
    L6_2 = {}
    L7_2 = 0
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.position = L6_2
    L6_2 = {}
    L7_2 = L5_2.width
    L7_2 = L7_2 * 0.65
    L8_2 = L5_2.height
    L8_2 = L8_2 * 0.65
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.size = L6_2
    L6_2 = A2_2.icon
    L4_2.image = L6_2
    L4_2.visible = true
    L7_2 = L3_2
    L6_2 = L3_2.findWidget
    L8_2 = "x_value"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L7_2 = {}
    L8_2 = 0
    L9_2 = 20
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.position = L7_2
    L7_2 = {}
    L8_2 = 35
    L9_2 = 14
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.size = L7_2
    L8_2 = L6_2
    L7_2 = L6_2.setProperty
    L9_2 = "FontName"
    L10_2 = "ng_main_10_ol"
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A2_2.amount
    if L7_2 then
      L7_2 = A2_2.x_value_text
      if L7_2 then
        L7_2 = A2_2.x_value_text
        if L7_2 then
          goto lbl_66
        end
      end
      L7_2 = "x"
      L8_2 = L9_1.int_to_string
      L9_2 = A2_2.amount
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 .. L8_2
      ::lbl_66::
      L6_2.caption = L7_2
    end
  end
  if L3_2 then
    L3_2.inheritsPick = false
    L5_2 = L3_2
    L4_2 = L3_2.eventMouseButtonClick
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = A1_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L4_2(L5_2, L6_2)
  end
end

L14_1.fill_reward_item = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L14_1.get_drop_resources = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L6_2 = A5_2.hide_valor_points
  L7_2 = A2_2 or L7_2
  if A2_2 then
    L8_2 = A2_2
    L7_2 = A2_2.get_locker
    L9_2 = "valor_points"
    L7_2 = L7_2(L8_2, L9_2)
  end
  if L6_2 and L7_2 then
    L9_2 = A2_2
    L8_2 = A2_2.remove_locker
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    A0_2.drop_resources = L7_2
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "rewards_container"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.getChildCount
  L9_2 = L9_2(L10_2)
  L10_2 = 1
  L11_2 = L9_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L15_2 = L8_2
    L14_2 = L8_2.getChildAt
    L16_2 = L13_2 - 1
    L14_2 = L14_2(L15_2, L16_2)
    if L14_2 then
      L16_2 = L14_2
      L15_2 = L14_2.isUserString
      L17_2 = "drop_enabled"
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L15_2 = L6_1.drop_rewards_widget
        L16_2 = L14_2
        L17_2 = A2_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  L11_2 = A2_2
  L10_2 = A2_2.free
  L10_2(L11_2)
end

L14_1.drop_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_popup_reward_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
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

L14_1.show_popup = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L2_2.color = "#ffffff"
  L3_2 = A1_2.type
  if L3_2 == "legend_chest" then
    L3_2 = TRSTR
    L3_2 = L3_2["collection.reward_legend_soul_stone"]
    L2_2.title = L3_2
    L3_2 = L5_1.get_legend_hero_color
    L3_2 = L3_2()
    L2_2.color = L3_2
  else
    L3_2 = A1_2.type
    if L3_2 == "runes" then
      L3_2 = TRSTR
      L3_2 = L3_2["valor_tree_pass.reward_runes"]
      L2_2.title = L3_2
      L3_2 = TRSTR
      L3_2 = L3_2["rune.descr"]
      L2_2.description = L3_2
    else
      L3_2 = A1_2.type
      if L3_2 == "sparks" then
        L3_2 = L3_1.items
        L3_2 = L3_2.by_id
        L4_2 = A1_2.def
        L4_2 = L4_2.id
        L3_2 = L3_2[L4_2]
        L4_2 = L5_1.quality_to_color
        L5_2 = L3_2.quality
        L4_2 = L4_2(L5_2)
        L5_2 = L5_1.quality_to_name
        L6_2 = L3_2.quality
        L5_2 = L5_2(L6_2)
        L6_2 = "#ffffff"
        L4_2 = L4_2 .. L5_2 .. L6_2
        L5_2 = L0_1.format
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2.rune_spark_quality
        L6_2.quality = L4_2
        L6_2[1] = L7_2
        L5_2 = L5_2(L6_2)
        L2_2.title = L5_2
        L5_2 = TRSTR
        L5_2 = L5_2["rune_spark.descr"]
        L2_2.description = L5_2
      end
    end
  end
  return L2_2
end

L14_1.get_popup_reward_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  return L2_2
end

L14_1.get_pass_rewards = L15_1
return L14_1
