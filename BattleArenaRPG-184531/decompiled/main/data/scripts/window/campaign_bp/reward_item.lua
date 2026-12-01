local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = "#969696"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.window = A1_2
  L3_2 = A2_2.id
  A0_2.id = L3_2
  L3_2 = A2_2.def
  A0_2.def = L3_2
  L3_2 = A2_2.model
  A0_2.model = L3_2
end

L10_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/campaign_bp/reward_item.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.widget = L2_2
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pedestal"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pedestal_unit"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = nil
  L5_2 = A0_2.def
  L5_2 = L5_2.reward_type
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.item
  if L5_2 == L6_2 then
    L5_2 = L1_1.items
    L5_2 = L5_2.by_id
    L6_2 = A0_2.def
    L6_2 = L6_2.reward_id
    L5_2 = L5_2[L6_2]
    L6_2 = L5_2.category
    L7_2 = L2_1.item_category_types
    L7_2 = L7_2.soul_stone
    if L6_2 ~= L7_2 then
      L6_2 = L5_2.category
      L7_2 = L2_1.item_category_types
      L7_2 = L7_2.pet_soul_stone
      if L6_2 ~= L7_2 then
        goto lbl_44
      end
    end
    L4_2 = "unit"
    L3_2.visible = true
  end
  ::lbl_44::
  if not L4_2 then
    L3_2.visible = false
    L5_2 = A0_2.def
    L5_2 = L5_2.is_donate
    if L5_2 then
      L5_2 = "gold"
      if L5_2 then
        goto lbl_55
        L4_2 = L5_2 or L4_2
      end
    end
    L4_2 = "common"
    ::lbl_55::
    L5_2 = images
    L5_2 = L5_2.campaign_bp
    L6_2 = "pedestal_"
    L7_2 = L4_2
    L6_2 = L6_2 .. L7_2
    L5_2 = L5_2[L6_2]
    L2_2.image = L5_2
  end
  L5_2 = L3_2.visible
  L5_2 = not L5_2
  L2_2.visible = L5_2
  A0_2.type = L4_2
  L5_2 = A0_2.type
  if L5_2 == "gold" then
    L5_2 = A0_2.widget
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "reward_frame"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.changeWidgetSkin
    L7_2 = "nx_bp_gold_frame"
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2.widget
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "reward_frame"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.changeWidgetSkin
    L7_2 = "nx_bp_blue_frame"
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2.widget
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "reward_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.widget
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.widget
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "arrow"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.widget
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "hero_scene"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L5_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.on_item_click
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L6_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.on_item_click
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L7_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.on_item_click
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L2_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.on_item_click
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L3_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.on_item_click
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L8_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.on_item_click
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.widget
  return L9_2
end

L10_1.create_widget = L12_1
L12_1 = {}
L12_1.energy = "icon_energy"
L12_1.gems = "icon_gems"
L12_1.money = "icon_money"
L12_1.skillpoints = "icon_skillpoints"

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.widget
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "reward_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "reward_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.extra_reward_type
  L4_2 = L4_2._tostring
  L5_2 = A0_2.def
  L5_2 = L5_2.reward_type
  L4_2 = L4_2[L5_2]
  L5_2 = L12_1[L4_2]
  if not L5_2 and L4_2 == "item" then
    L6_2 = L1_1.items
    L6_2 = L6_2.by_id
    L7_2 = A0_2.def
    L7_2 = L7_2.reward_id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.category
    L8_2 = L2_1.item_category_types
    L8_2 = L8_2.exp
    if L7_2 == L8_2 then
      L5_2 = "icon_exp"
    end
  end
  if L5_2 then
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetDelayedImage
    L8_2 = "gamedata/art/campaign_bp/"
    L9_2 = L5_2
    L10_2 = ".nxi"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.image = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.set_drop
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.model
  L7_2 = L6_2
  L6_2 = L6_2.is_taken
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "price"
  L7_2 = L7_2(L8_2, L9_2)
  if L6_2 then
    L8_2 = L11_1
    if L8_2 then
      goto lbl_55
    end
  end
  L8_2 = ""
  ::lbl_55::
  L9_2 = L8_2
  L10_2 = A0_2.def
  L10_2 = L10_2.progress_target
  L11_2 = TRSTR
  L11_2 = L11_2.icon_star
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.caption = L9_2
  L10_2 = L2_2
  L9_2 = L2_2.findWidget
  L11_2 = "x_value"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L11_2 = "x"
  L12_2 = L8_1.int_to_string
  L13_2 = A0_2.def
  L13_2 = L13_2.reward_amount
  L12_2 = L12_2(L13_2)
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2.caption = L10_2
  L9_2 = A0_2.widget
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "complete"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L9_2 = A0_2.widget
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "pass_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.def
  L10_2 = L10_2.is_donate
  if L10_2 then
    L10_2 = not L6_2
  end
  L9_2.visible = L10_2
  L9_2 = A0_2.widget
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "arrow"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L6_2 or L10_2
  if not L6_2 then
    L10_2 = A0_2.model
    L11_2 = L10_2
    L10_2 = L10_2.can_be_taken
    L12_2 = A0_2.window
    L12_2 = L12_2.stars
    L10_2 = L10_2(L11_2, L12_2)
  end
  L9_2.visible = L10_2
  L9_2 = A0_2.widget
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "notification"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.model
  L11_2 = L10_2
  L10_2 = L10_2.can_be_taken
  L12_2 = A0_2.window
  L12_2 = L12_2.stars
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.visible = L10_2
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "complete"
  L9_2 = L9_2(L10_2, L11_2)
  if L6_2 then
    L9_2.visible = true
    L10_2 = shaders
    L10_2 = L10_2.grayscaled
    L3_2.shader = L10_2
    L10_2 = L11_1
    L3_2.colour = L10_2
  end
end

L10_1.fill_reward = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.widget
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "reward_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "hero_scene"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.type
  if L4_2 == "unit" then
    L2_2.visible = false
    L3_2.visible = true
    L5_2 = A0_2
    L4_2 = A0_2.fill_hero
    L4_2(L5_2)
  else
    L3_2.visible = false
    L2_2.visible = true
    L5_2 = A0_2
    L4_2 = A0_2.fill_reward
    L4_2(L5_2)
  end
end

L10_1.update_widget = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.widget
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "hero_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.skeleton
  if not L3_2 then
    L3_2 = A0_2.def
    L3_2 = L3_2.reward_id
    L4_2 = L1_1
    L5_2 = L4_2
    L4_2 = L4_2.get_hero_with_stone
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L5_1.create_delayed_container
    L6_2 = {}
    L7_2 = {}
    L8_2 = 0
    L9_2 = -50
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.pos = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = L3_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.server_time
    L6_2 = L6_2(L7_2)
    L7_2 = L1_1
    L8_2 = L7_2
    L7_2 = L7_2.get_unit_skelet
    L9_2 = L4_2.id
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L5_2
    L8_2 = L5_2.GetTransformModificator
    L8_2 = L8_2(L9_2)
    L9_2 = L2_2.width
    L10_2 = L2_2.height
    L11_2 = L6_1.get_skelet_fly_tr
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L12_2 = L11_2 * L10_2
    L13_2 = Sandbox
    L13_2 = L13_2.Vector2f
    L14_2 = L9_2 * 0.5
    L15_2 = L10_2 * 0.5
    L15_2 = L15_2 + L12_2
    L13_2 = L13_2(L14_2, L15_2)
    L8_2.Translate = L13_2
    L13_2 = L8_2.ScaleX
    L13_2 = -L13_2
    L8_2.ScaleX = L13_2
    L13_2 = L4_1.load_skeleton_animation
    L14_2 = {}
    L14_2.skelet = L7_2
    L14_2.shared = true
    L15_2 = L1_1
    L16_2 = L15_2
    L15_2 = L15_2.get_animations_info
    L17_2 = L7_2
    L15_2 = L15_2(L16_2, L17_2)
    L15_2 = L15_2.scale
    L15_2 = L15_2 * 0.7
    L14_2.scale = L15_2
    L13_2 = L13_2(L14_2)
    L14_2 = A0_2.window
    L14_2 = L14_2.thread
    L15_2 = L14_2
    L14_2 = L14_2.AddThread
    L16_2 = L13_2.controller
    L14_2(L15_2, L16_2)
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.StartAnimation
    L16_2 = "Idle"
    L17_2 = 0
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L5_2
    L14_2 = L5_2.AddObject
    L16_2 = L13_2.container
    L14_2(L15_2, L16_2)
    A0_2.skeleton = L13_2
    L2_2.object = L5_2
  end
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.is_taken
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.skeleton
    L3_2 = L3_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.StartAnimation
    L5_2 = "Cheer"
    L6_2 = 1
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A0_2.skeleton
    L3_2 = L3_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.AddAnimation
    L5_2 = "Idle"
    L6_2 = 0
    L3_2(L4_2, L5_2, L6_2)
  end
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "stone_item"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.can_be_taken
  L5_2 = A0_2.window
  L5_2 = L5_2.stars
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = "red"
  end
  L4_2 = L9_1.fill_layout
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "stone_item"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A0_2.def
  L7_2 = L7_2.reward_id
  L6_2.id = L7_2
  L7_2 = A0_2.def
  L7_2 = L7_2.reward_type
  L6_2.type = L7_2
  L7_2 = A0_2.def
  L7_2 = L7_2.reward_amount
  L6_2.amount = L7_2
  L6_2.notification = L3_2
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.fill_hero = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = {}
  L3_2 = L1_2.reward_type
  L2_2.reward_type = L3_2
  L3_2 = L1_2.reward_id
  L2_2.reward_id = L3_2
  L3_2 = L1_2.reward_amount
  L2_2.reward_amount = L3_2
  return L2_2
end

L10_1.get_popup_info = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L2_2 = A1_2.setUserString
  L4_2 = "dnt_destroy"
  L5_2 = "true"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.def
  L2_2 = L2_2.reward_type
  L3_2 = L2_1.reward_type
  L3_2 = L3_2.item
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.reward_type
    L3_2 = L2_1.extra_reward_type
    L3_2 = L3_2.skillpoints
    if L2_2 ~= L3_2 then
      goto lbl_22
    end
  end
  L3_2 = A1_2
  L2_2 = A1_2.setUserString
  L4_2 = "drop_to"
  L5_2 = "items"
  L2_2(L3_2, L4_2, L5_2)
  goto lbl_41
  ::lbl_22::
  L2_2 = L7_1.get_reward_icon
  L3_2 = A0_2.def
  L3_2 = L3_2.reward_type
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = A1_2
    L3_2 = A1_2.setUserString
    L5_2 = "create_fireworks"
    L6_2 = L2_1.reward_type
    L6_2 = L6_2._tostring
    L7_2 = A0_2.def
    L7_2 = L7_2.reward_type
    L6_2 = L6_2[L7_2]
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A1_2
    L3_2 = A1_2.setUserString
    L5_2 = "item_amount"
    L6_2 = A0_2.def
    L6_2 = L6_2.reward_amount
    L3_2(L4_2, L5_2, L6_2)
  end
  ::lbl_41::
end

L10_1.set_drop = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.type
  if L3_2 == "unit" then
    L3_2 = L7_1.create_mini_reward_item
    L4_2 = A0_2.widget
    L5_2 = {}
    L6_2 = A0_2.def
    L6_2 = L6_2.reward_id
    L5_2.id = L6_2
    L6_2 = A0_2.def
    L6_2 = L6_2.reward_type
    L5_2.type = L6_2
    L6_2 = A0_2.def
    L6_2 = L6_2.reward_amount
    L5_2.amount = L6_2
    L6_2 = {}
    L6_2.x = 17
    L6_2.y = 34
    L7_2 = {}
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L5_2 = L3_2
    L4_2 = L3_2.setUserString
    L6_2 = "drop_to"
    L7_2 = "heroes"
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L5_1.drop_rewards_widget
    L5_2 = L3_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    return
  end
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1.drop_rewards_widget
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "reward_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L4_2 = A2_2.free
  L4_2(L5_2)
end

L10_1.drop_reward = L13_1
return L10_1
