local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.effects"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_shop_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.item_cell"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "chip_opening_modal"
L14_1.show_sound = "tinkle_click_06"
L15_1 = 0.4
L16_1 = 21
L17_1 = 7

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L14_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/cyber/chip_opening_window.layout"
  A0_2.full_rewards = A1_2
  A0_2.drop = A2_2
  A0_2.current_chest = 1
  L5_2 = A0_2
  L4_2 = A0_2.prepare_chests
  L4_2(L5_2)
  L4_2 = L6_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.cyber
  L6_2 = L5_2
  L5_2 = L5_2.get_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2.current_season
  A0_2.season = L5_2
  L5_2 = A0_2.season
  if not L5_2 then
    L5_2 = {}
  end
  L5_2 = L5_2.card_reskin
  if not L5_2 then
    L5_2 = ""
  end
  A0_2.reskin = L5_2
  A0_2.text_reskin = ""
  L5_2 = A0_2.reskin
  if L5_2 ~= "" then
    L5_2 = "_"
    L6_2 = A0_2.reskin
    L5_2 = L5_2 .. L6_2
    A0_2.text_reskin = L5_2
  end
  A0_2._is_shop = A3_2
end

L14_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  A0_2.chests = L1_2
  L1_2 = A0_2.full_rewards
  L2_2 = 0
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L2_2 = L2_2 + 1
    L9_2 = #L3_2
    L9_2 = L9_2 + 1
    L10_2 = {}
    L11_2 = L8_2
    L10_2[1] = L11_2
    L3_2[L9_2] = L10_2
    L9_2 = L16_1
    if L2_2 ~= L9_2 then
      L9_2 = #L1_2
      if L7_2 ~= L9_2 then
        goto lbl_31
      end
    end
    L9_2 = A0_2.chests
    L10_2 = A0_2.chests
    L10_2 = #L10_2
    L10_2 = L10_2 + 1
    L9_2[L10_2] = L3_2
    L9_2 = {}
    L3_2 = L9_2
    L2_2 = 0
    ::lbl_31::
  end
  L4_2 = A0_2.chests
  L4_2 = L4_2[1]
  A0_2.rewards = L4_2
end

L14_1.prepare_chests = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.init_gui
  L1_2(L2_2)
end

L14_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.item_popup
  if not L1_2 then
    L1_2 = L5_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/baloon_title.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.item_popup = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.prepare_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_scene
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_shop
  L1_2(L2_2)
  A0_2.state = "prepare"
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2(...)
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_items
    L0_3(L1_3)
  end
  
  L1_2 = L1_2(L2_2)
  A0_2.fill_items_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.fill_items_thread
  L1_2(L2_2, L3_2)
end

L14_1.init_gui = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "chest_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "chest_info.label_cyber"
  L5_2 = A0_2.text_reskin
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = L4_1.absolute_center
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.start_position = L3_2
end

L14_1.prepare_gui = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "Window"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.ControllerManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.createItem
  L4_2 = "ControllerFadeAlpha"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.alpha = 0
  L2_2.alpha = 1
  L2_2.coef = 0.5
  L3_2 = MyGUI
  L3_2 = L3_2.ControllerManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.addItem
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_effects_scene
  L3_2 = L3_2(L4_2)
  A0_2.animation_scene = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2.stars_container = L3_2
  L3_2 = A0_2.animation_scene
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.stars_container
  L3_2(L4_2, L5_2)
  L3_2 = L3_1.show_reward
  L4_2 = {}
  L5_2 = A0_2.stars_container
  L4_2.container = L5_2
  L5_2 = A0_2.thread
  L4_2.thread = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.show_reward_effect = L3_2
end

L14_1.prepare_scene = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  A0_2.curr_chest = 0
  A0_2.curr_in_chest = 0
  L1_2 = {}
  A0_2.current_items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.build_positions
  L1_2(L2_2)
end

L14_1.prepare_data = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_baloon_popup = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.show_reward_effect
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.fire_particles = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A2_2
  L6_2 = "ui/chests/medium_item_cell.layout"
  L5_2 = L5_2(L6_2)
  L6_2 = L13_1.fill_cyber_item
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = A1_2.id
  L8_2.id = L9_2
  L9_2 = A0_2.reskin
  L8_2.reskin = L9_2
  L9_2 = A1_2.amount
  L8_2.amount = L9_2
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "notification"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.cyber
  L8_2 = L7_2
  L7_2 = L7_2.get_chip_state
  L9_2 = L6_1.instance
  L10_2 = A1_2.id
  L11_2 = A1_2.amount
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  if L6_2 and L7_2 then
    L6_2.visible = true
    L9_2 = L6_2
    L8_2 = L6_2.changeWidgetSkin
    L10_2 = "nx_common_"
    L11_2 = L7_2
    L12_2 = "_dot"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2(L9_2, L10_2)
  end
  if A3_2 then
    L9_2 = L5_2
    L8_2 = L5_2.eventMouseButtonPressed
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = TRSTR
      L2_3 = "cyber_item"
      L3_3 = A0_2.text_reskin
      L2_3 = L2_3 .. L3_3
      L1_3 = L1_3[L2_3]
      L2_3 = "\n"
      L3_3 = TRSTR
      L4_3 = "cyber_item.descr"
      L5_3 = A0_2.text_reskin
      L4_3 = L4_3 .. L5_3
      L3_3 = L3_3[L4_3]
      L1_3 = L1_3 .. L2_3 .. L3_3
      L2_3 = A3_2
      L3_3 = L2_3
      L2_3 = L2_3.show_baloon_popup
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L8_2(L9_2, L10_2)
  end
  return L5_2
end

L14_1.create_item_widget = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.rewards
  L4_2 = A0_2
  L3_2 = A0_2.get_reward_position
  L5_2 = #L2_2
  L3_2(L4_2, L5_2)
end

L14_1.build_positions = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = 70
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L2_2.height
  L6_2 = L6_2 / 3
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = {}
  A0_2.items_positions = L7_2
  L7_2 = L17_1
  L7_2 = 2 * L7_2
  if A1_2 > L7_2 then
    L7_2 = math
    L7_2 = L7_2.ceil
    L8_2 = A1_2 / 3
    L7_2 = L7_2(L8_2)
    L6_2[1] = L7_2
    L7_2 = L6_2[1]
    L6_2[2] = L7_2
    L7_2 = L6_2[1]
    L7_2 = 2 * L7_2
    L7_2 = A1_2 - L7_2
    L6_2[3] = L7_2
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = L2_2.width
    L9_2 = L9_2 - 18
    L10_2 = L6_2[1]
    L9_2 = L9_2 / L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = 70
    L7_2 = L7_2(L8_2, L9_2)
    L4_2 = L7_2
    L3_2[1] = 0
    L3_2[2] = L5_2
    L7_2 = 2 * L5_2
    L3_2[3] = L7_2
  else
    L7_2 = L17_1
    if A1_2 > L7_2 then
      L7_2 = math
      L7_2 = L7_2.ceil
      L8_2 = A1_2 / 2
      L7_2 = L7_2(L8_2)
      L6_2[1] = L7_2
      L7_2 = L6_2[1]
      L7_2 = A1_2 - L7_2
      L6_2[2] = L7_2
      L7_2 = math
      L7_2 = L7_2.min
      L8_2 = math
      L8_2 = L8_2.floor
      L9_2 = L2_2.width
      L9_2 = L9_2 - 18
      L10_2 = L6_2[1]
      L9_2 = L9_2 / L10_2
      L8_2 = L8_2(L9_2)
      L9_2 = 70
      L7_2 = L7_2(L8_2, L9_2)
      L4_2 = L7_2
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = L2_2.height
      L9_2 = 2 * L5_2
      L8_2 = L8_2 - L9_2
      L8_2 = L8_2 / 2
      L7_2 = L7_2(L8_2)
      L3_2[1] = L7_2
      L7_2 = L3_2[1]
      L7_2 = L7_2 + L5_2
      L3_2[2] = L7_2
    else
      L6_2[1] = A1_2
      L7_2 = math
      L7_2 = L7_2.min
      L8_2 = math
      L8_2 = L8_2.floor
      L9_2 = L2_2.width
      L9_2 = L9_2 - 18
      L10_2 = L6_2[1]
      L9_2 = L9_2 / L10_2
      L8_2 = L8_2(L9_2)
      L9_2 = 70
      L7_2 = L7_2(L8_2, L9_2)
      L4_2 = L7_2
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = L2_2.height
      L8_2 = L8_2 - L5_2
      L8_2 = L8_2 / 2
      L7_2 = L7_2(L8_2)
      L3_2[1] = L7_2
    end
  end
  L7_2 = 0
  L8_2 = 0
  L9_2 = 0
  L10_2 = 1
  L11_2 = A1_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L6_2[L7_2]
    if L14_2 then
      L14_2 = L6_2[L7_2]
      if not (L14_2 < 1) then
        goto lbl_130
      end
    end
    L7_2 = L7_2 + 1
    L14_2 = L6_2[L7_2]
    L14_2 = L14_2 * L4_2
    L15_2 = math
    L15_2 = L15_2.max
    L16_2 = math
    L16_2 = L16_2.floor
    L17_2 = L2_2.width
    L17_2 = L17_2 - L14_2
    L17_2 = L17_2 / 2
    L16_2 = L16_2(L17_2)
    L17_2 = 0
    L15_2 = L15_2(L16_2, L17_2)
    L8_2 = L15_2
    L9_2 = L3_2[L7_2]
    ::lbl_130::
    L14_2 = A0_2.items_positions
    L15_2 = {}
    L16_2 = math
    L16_2 = L16_2.floor
    L17_2 = L4_2 / 2
    L17_2 = L8_2 + L17_2
    L16_2 = L16_2(L17_2)
    L17_2 = math
    L17_2 = L17_2.floor
    L18_2 = L5_2 / 2
    L18_2 = L9_2 + L18_2
    L17_2, L18_2 = L17_2(L18_2)
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L15_2[3] = L18_2
    L14_2[L13_2] = L15_2
    L8_2 = L8_2 + L4_2
    L14_2 = L6_2[L7_2]
    L14_2 = L14_2 - 1
    L6_2[L7_2] = L14_2
  end
end

L14_1.get_reward_position = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = assert
  L3_2 = A0_2.items_positions
  L3_2 = L3_2[A1_2]
  return L2_2(L3_2)
end

L14_1.get_item_layout_position = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.items_positions
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L2_2[1]
  L6_2 = L3_2.absolutePosition
  L6_2 = L6_2.left
  L5_2 = L5_2 + L6_2
  L6_2 = L2_2[2]
  L7_2 = L3_2.absolutePosition
  L7_2 = L7_2.top
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

L14_1.get_item_effect_position = L18_1

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  L2_2.scale = 0.5
  return L2_2
end

L14_1.get_fire_animation_param = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_item_widget
  L6_2 = A1_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = MyGUI
    L1_3 = L1_3.LayoutManager
    L1_3 = L1_3.getInstancePtr
    L1_3 = L1_3()
    L2_3 = L1_3
    L1_3 = L1_3.loadLayout
    L3_3 = A0_3
    L4_3 = ""
    L5_3 = L3_2
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = L1_3[1]
    return L1_3
  end
  
  L8_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_item_layout_position
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2[1]
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L4_2.width
  L9_2 = L9_2 / 2
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 - L8_2
  L8_2 = L5_2[2]
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L4_2.height
  L10_2 = L10_2 / 2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 - L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.position = L6_2
  L6_2 = A0_2.current_items
  L6_2[A2_2] = L4_2
  L8_2 = A0_2
  L7_2 = A0_2.fire_particles
  L10_2 = A0_2
  L9_2 = A0_2.get_item_effect_position
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.get_fire_animation_param
  L12_2 = L4_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A1_2.is_new
  if L7_2 then
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "new"
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.visible = true
    end
  end
  return L4_2
end

L14_1.create_and_show_item_layout = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  A0_2.state = "items_fly"
  A0_2.can_stop = true
  L1_2 = A0_2.rewards
  L2_2 = A0_2.start_position
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    if L8_2 then
      L8_2 = nil
      L9_2 = 0
      L10_2 = ipairs
      L11_2 = L7_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L9_2 = L9_2 + 1
        L15_2 = A0_2.current_items
        L15_2 = #L15_2
        L15_2 = L15_2 + L9_2
        L17_2 = A0_2
        L16_2 = A0_2.create_move
        L18_2 = L2_2
        L19_2 = L15_2
        L20_2 = L14_2
        L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
        L8_2 = L16_2
      end
      L10_2 = L9_2
      L11_2 = ui_event_sound
      L12_2 = "get_item"
      L11_2(L12_2)
      L11_2 = L0_1.pause
      L12_2 = L8_2
      L11_2(L12_2)
      L11_2 = 1
      while true do
        L12_2 = #L7_2
        if not (L11_2 <= L12_2) then
          break
        end
        L12_2 = L7_2[L11_2]
        L13_2 = A0_2.current_items
        L13_2 = #L13_2
        L13_2 = L13_2 + 1
        L15_2 = A0_2
        L14_2 = A0_2.create_and_show_item_layout
        L16_2 = L12_2
        L17_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        A0_2.curr_in_chest = L11_2
        L11_2 = L11_2 + 1
      end
    end
    A0_2.curr_chest = L6_2
    A0_2.curr_in_chest = 0
  end
  A0_2.fill_items_thread = nil
  A0_2.state = "finished"
end

L14_1.fill_items = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.create_item_widget
  L6_2 = A3_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = Sandbox
    L1_3 = L1_3.mygui
    L1_3 = L1_3.RenderManager
    L1_3 = L1_3.getInstancePtr
    L1_3 = L1_3()
    L2_3 = L1_3
    L1_3 = L1_3.renderLayout
    L3_3 = {}
    L4_3 = 51
    L5_3 = 51
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L4_3 = A0_3
    return L1_3(L2_3, L3_3, L4_3)
  end
  
  L8_2 = nil
  L9_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = nil
  L7_2 = L4_2
  L6_2 = L4_2.getChildAt
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = L6_2.size
    L8_2 = L8_2.width
    L9_2 = L6_2.size
    L9_2 = L9_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.size = L7_2
    L7_2 = {}
    L8_2 = L4_2.width
    L8_2 = L8_2 / 2
    L9_2 = L4_2.height
    L9_2 = L9_2 / 2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2 = L7_2
  else
    L7_2 = {}
    L8_2 = 25
    L9_2 = 25
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2 = L7_2
  end
  L8_2 = L4_2
  L7_2 = L4_2.render
  L7_2(L8_2)
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.Sprite
  L9_2 = L9_2()
  L10_2 = L4_2.image
  L8_2.Image = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.Image
  L8_2.Hotspot = L5_2
  L8_2 = Sandbox
  L8_2 = L8_2.Container
  L8_2 = L8_2()
  L10_2 = L8_2
  L9_2 = L8_2.AddObject
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.get_item_effect_position
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.get_fire_animation_param
  L12_2 = L4_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = "/images/animations/item_show.nxa"
  L13_2 = L10_2.scale
  L12_2.scale = L13_2
  L13_2 = A0_2.thread
  L12_2.thread = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = L10_2.angle
  if L12_2 then
    L12_2 = Sandbox
    L12_2 = L12_2.modules
    L12_2 = L12_2.spine
    if L12_2 then
      L12_2 = L11_2.container
      L13_2 = L12_2
      L12_2 = L12_2.GetTransformModificator
      L12_2 = L12_2(L13_2)
      L13_2 = L10_2.angle
      L14_2 = math
      L14_2 = L14_2.pi
      L13_2 = L13_2 - L14_2
      L12_2.Angle = L13_2
    else
      L12_2 = L11_2.container
      L13_2 = L12_2
      L12_2 = L12_2.GetTransformModificator
      L12_2 = L12_2(L13_2)
      L13_2 = L10_2.angle
      L12_2.Angle = L13_2
    end
  end
  L13_2 = L8_2
  L12_2 = L8_2.AddObject
  L14_2 = L11_2.container
  L12_2(L13_2, L14_2)
  L12_2 = L11_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "fly"
  L15_2 = 0
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = L8_2
  L12_2 = L8_2.GetTransformModificator
  L12_2 = L12_2(L13_2)
  L13_2 = L2_1.build_sequency
  L14_2 = {}
  L14_2.remove_from_scene = L8_2
  L15_2 = {}
  L16_2 = {}
  L17_2 = {}
  L18_2 = Sandbox
  L18_2 = L18_2.ControllerTranslateMove
  L19_2 = L12_2
  L18_2 = L18_2(L19_2)
  L17_2.Begin = A1_2
  L17_2.End = L9_2
  L19_2 = {}
  L20_2 = 0
  L21_2 = -100
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L17_2.Delta = L19_2
  L17_2[1] = L18_2
  L18_2 = {}
  L19_2 = Sandbox
  L19_2 = L19_2.ControllerScale
  L20_2 = L12_2
  L19_2 = L19_2(L20_2)
  L18_2.Begin = 0.1
  L18_2.End = 1
  L18_2[1] = L19_2
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L17_2 = L15_1
  L15_2.time = L17_2
  L15_2[1] = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L15_2 = L13_2
  L14_2 = L13_2.Start
  L14_2(L15_2)
  L14_2 = A0_2.stars_container
  L15_2 = L14_2
  L14_2 = L14_2.AddObject
  L16_2 = L8_2
  L14_2(L15_2, L16_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
  L14_2 = 0.4
  return L14_2
end

L14_1.create_move = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.getChildCount
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L1_2
    L7_2 = L1_2.getChildAt
    L9_2 = L6_2 - 1
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "item_animation"
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.object = nil
    end
  end
  L3_2 = L4_1.drop_rewards
  L4_2 = L1_2
  L5_2 = A0_2.drop
  L3_2(L4_2, L5_2)
end

L14_1.drop_out_items = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_chest
  L1_2 = L1_2 + 1
  L2_2 = A0_2.chests
  L2_2 = #L2_2
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L14_1.has_next = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.state
  if L1_2 == "finished" then
    L2_2 = A0_2
    L1_2 = A0_2.on_window_close_pressed
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.skip_animation
    L1_2(L2_2)
  end
end

L14_1.on_next_MouseButtonClick = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.resource_labels
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.resource_labels
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.discard
      L6_2(L7_2)
    end
  end
  L1_2 = ui_event_sound
  L2_2 = "tap_gui"
  L1_2(L2_2)
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1
  L1_2 = L1_2()
  L1_2.parent_visible = true
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L14_1.on_add_crystals_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1
  L1_2 = L1_2()
  L1_2.parent_visible = true
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L14_1.on_add_crystals_label_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.has_next
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.open_more_chest
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.window_close_pressed
    L2_2(L3_2)
  end
end

L14_1.on_window_close_pressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.drop_out_items
  L3_2 = A0_2.scene
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.window_close_pressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.fill_items_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.fill_items_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.curr_chest
    L1_2 = L1_2 + 1
    L2_2 = A0_2.rewards
    L2_2 = #L2_2
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2.rewards
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2.curr_in_chest
      L6_2 = L6_2 + 1
      L7_2 = #L5_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = L5_2[L9_2]
        L11_2 = A0_2.current_items
        L11_2 = #L11_2
        L11_2 = L11_2 + 1
        L13_2 = A0_2
        L12_2 = A0_2.create_and_show_item_layout
        L14_2 = L10_2
        L15_2 = L11_2
        L12_2(L13_2, L14_2, L15_2)
      end
      A0_2.curr_in_chest = 0
    end
    A0_2.fill_items_thread = nil
    A0_2.state = "finished"
  end
end

L14_1.skip_animation = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.skip_animation
  L1_2(L2_2)
end

L14_1.on_background_MouseButtonPressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.current_chest
  L1_2 = L1_2 + 1
  A0_2.current_chest = L1_2
  L1_2 = A0_2.chests
  L2_2 = A0_2.current_chest
  L1_2 = L1_2[L2_2]
  A0_2.rewards = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.prepare_data
  L1_2(L2_2)
  L1_2 = A0_2.state
  if L1_2 == "prepare" then
    return
  else
    L1_2 = A0_2.fill_items_thread
    if L1_2 then
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2.fill_items_thread
      L1_2(L2_2, L3_2)
      A0_2.fill_items_thread = nil
    end
    A0_2.state = "prepare"
    L1_2 = Sandbox
    L1_2 = L1_2.LuaThread
    
    function L2_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.drop_out_items
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_items
      L0_3(L1_3)
    end
    
    L1_2 = L1_2(L2_2)
    A0_2.fill_items_thread = L1_2
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = A0_2.fill_items_thread
    L1_2(L2_2, L3_2)
  end
end

L14_1.open_more_chest = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "topgui_buttons_place"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._is_shop
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "more"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._is_shop
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "more_panel_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._is_shop
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "more_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._is_shop
  L1_2.visible = L2_2
  L1_2 = {}
  A0_2.resource_labels = L1_2
  L1_2 = A0_2._is_shop
  if L1_2 then
    L1_2 = {}
    L1_2.gems = "add_crystals_label_button"
    A0_2.money_widgets = L1_2
    L1_2 = pairs
    L2_2 = A0_2.money_widgets
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L6_2
      L7_2 = L6_2.findWidget
      L9_2 = "icon"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L7_2
      L7_2 = L7_2.setUserString
      L9_2 = "resource"
      L10_2 = L4_2
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = L7_1
      L8_2 = L6_2
      L9_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = "configure_"
      L9_2 = L4_2
      L10_2 = "_label"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L8_2 = L8_1[L8_2]
      if L8_2 then
        L8_2 = "configure_"
        L9_2 = L4_2
        L10_2 = "_label"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L8_2 = L8_1[L8_2]
        L9_2 = L7_2
        L8_2(L9_2)
      end
      L8_2 = A0_2.resource_labels
      L8_2[L4_2] = L7_2
    end
    L2_2 = A0_2
    L1_2 = A0_2.update_price
    L1_2(L2_2)
  end
end

L14_1.prepare_shop = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L6_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = L1_2.model
  L3_2 = L3_2.cyber
  L4_2 = L3_2
  L3_2 = L3_2.get_gems_price_def
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L4_2 = L3_2.price
  if L2_2 < L4_2 then
    L5_2 = L10_1.colors
    L5_2 = L5_2.insufficient
    if L5_2 then
      goto lbl_20
    end
  end
  L5_2 = ""
  ::lbl_20::
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "price_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L7_2 = L7_2["chests.for"]
  L8_2 = " "
  L9_2 = L5_2
  L10_2 = L12_1.int_to_string
  L11_2 = L4_2
  L10_2 = L10_2(L11_2)
  L11_2 = "#ffffff"
  L12_2 = TRSTR
  L12_2 = L12_2.icon_gems
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
  L6_2.caption = L7_2
end

L14_1.update_price = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.has_next
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.current_pack
    L1_2 = L1_2 + 1
    A0_2.current_pack = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.open_more_chest
    L1_2(L2_2)
    return
  end
  L1_2 = L6_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = L1_2.model
  L3_2 = L3_2.cyber
  L4_2 = L3_2
  L3_2 = L3_2.get_gems_price_def
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L3_2.price
  if L2_2 >= L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.buy_modules_pack
    L5_2(L6_2)
  else
    L5_2 = L8_1.need_more_gems
    L6_2 = {}
    L7_2 = "actions.not_enought_resource_for_buy_cyber_items"
    L8_2 = A0_2.text_reskin
    L9_2 = "_format"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2.text_format = L7_2
    L6_2.cost = L4_2
    
    function L7_2()
      local L0_3, L1_3, L2_3
      L0_3 = L1_2.model
      L0_3 = L0_3.user
      L0_3 = L0_3.resources
      L0_3 = L0_3.gems
      L1_3 = L4_2
      if L0_3 >= L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.buy_modules_pack
        L1_3(L2_3)
      end
    end
    
    L6_2.wait_callback = L7_2
    L5_2(L6_2)
  end
end

L14_1.on_more_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1.buy_cyber_items
  L2_2 = {}
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = {}
    L3_2.mechanics = "shop"
    L3_2.k1 = "cyber"
    L4_2 = L10_1.stat_rewards
    L5_2 = L1_2.rewards
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = L1_2.spent_currency
    if L4_2 then
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "spent"
      L7_2 = {}
      L7_2.mechanics = "shop"
      L7_2.k1 = "cyber"
      L7_2.type = "gems"
      L8_2 = L1_2.spent_currency
      L7_2.count = L8_2
      L8_2 = L6_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.user
      L8_2 = L8_2.resources
      L8_2 = L8_2.gems
      L7_2.value = L8_2
      L4_2(L5_2, L6_2, L7_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.update_price
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.skip_animation
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.drop_out_items
    L4_2(L5_2)
    L4_2 = L1_2.rewards
    A0_2.full_rewards = L4_2
    A0_2.drop = L2_2
    A0_2.current_chest = 0
    L5_2 = A0_2
    L4_2 = A0_2.prepare_chests
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.open_more_chest
    L4_2(L5_2)
  end
end

L14_1.buy_modules_pack = L18_1
return L14_1
