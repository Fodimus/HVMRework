local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.drop"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.resource_drop_label"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.vip.vip_shop_modal"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L2_1
L16_1 = L16_1(L17_1)
L16_1.name = "dungeon_chests_opening"

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.type
  L2_2 = L5_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = L6_1.items
    L1_2 = L1_2.by_id
    L2_2 = A0_2.id
    L1_2 = L1_2[L2_2]
    L2_2 = L1_2 or L2_2
    if L1_2 then
      L2_2 = L1_2.category
      L3_2 = L5_1.item_category_types
      L3_2 = L3_2.soul_stone
      L2_2 = L2_2 == L3_2
    end
    if L2_2 then
      L3_2 = TRSTR
      L3_2 = L3_2["dungeon.popup.soul_stone"]
      return L3_2
    end
    L3_2 = TRSTR
    L3_2 = L3_2["dungeon.popup.unknown_item"]
    return L3_2
  end
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.popup
  if L3_2 then
    L4_2 = L17_1
    L5_2 = L4_2
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L7_2 = A2_2
    L6_2 = A2_2.eventMouseButtonPressed
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = L3_2
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = L5_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L6_2(L7_2, L8_2)
  end
end

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/dungeon/chests_opening_window.layout"
  A0_2.mechanics = "dungeon"
  L1_2 = {}
  A0_2.drop_data = L1_2
  L1_2 = {}
  A0_2.resource_labels = L1_2
end

L16_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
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
  L2_2 = A0_2
  L1_2 = A0_2.prepare_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_chests
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_close_button
  L1_2(L2_2)
end

L16_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L1_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L1_2
  L1_2 = A0_2.money_widgets
  if L1_2 then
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
      L7_2 = L14_1
      L8_2 = L6_2
      L9_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = "configure_"
      L9_2 = L4_2
      L10_2 = "_label"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L8_2 = L12_1[L8_2]
      if L8_2 then
        L8_2 = "configure_"
        L9_2 = L4_2
        L10_2 = "_label"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L8_2 = L12_1[L8_2]
        L9_2 = L7_2
        L8_2(L9_2)
      end
      L8_2 = A0_2.resource_labels
      L8_2[L4_2] = L7_2
    end
  end
end

L16_1.prepare_gui = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_price_button
  L1_2(L2_2)
end

L16_1.on_show_modal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = {}
  A0_2.anim = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.dungeon
  L4_2 = L3_2.info
  L4_2 = L4_2.take_rewards
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L8_2 <= L4_2
    L11_2 = L1_2
    L10_2 = L1_2.findWidget
    L12_2 = "open_"
    L13_2 = L8_2
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    if L9_2 then
      L10_2.visible = false
    else
      L10_2.visible = true
      L12_2 = A0_2
      L11_2 = A0_2.get_price_caption
      L11_2 = L11_2(L12_2)
      L10_2.caption = L11_2
    end
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "chest_"
    L14_2 = L8_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L12_2 = Sandbox
      L12_2 = L12_2.ContainerBlend
      L12_2 = L12_2()
      L13_2 = L10_1.load_skeleton_animation
      L14_2 = {}
      L14_2.skelet = "/images/scenes/dungeon/map/chest.nxa"
      L14_2.scale = 0.3
      L13_2 = L13_2(L14_2)
      L14_2 = A0_2.thread
      L15_2 = L14_2
      L14_2 = L14_2.AddThread
      L16_2 = L13_2.controller
      L14_2(L15_2, L16_2)
      L14_2 = {}
      L15_2 = 34
      L16_2 = 70
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L15_2 = L13_2.transform
      L15_2.Translate = L14_2
      L16_2 = L12_2
      L15_2 = L12_2.AddObject
      L17_2 = L13_2.container
      L15_2(L16_2, L17_2)
      L11_2.object = L12_2
      L15_2 = A0_2.anim
      L15_2[L8_2] = L13_2
      if L9_2 then
        L15_2 = L13_2.controller
        L16_2 = L15_2
        L15_2 = L15_2.StartAnimation
        L17_2 = "chest_opened_2"
        L18_2 = 0
        L15_2(L16_2, L17_2, L18_2)
      else
        L15_2 = L13_2.controller
        L16_2 = L15_2
        L15_2 = L15_2.StartAnimation
        L17_2 = "chest_ready"
        L18_2 = 0
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

L16_1.setup_chests = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = TRSTR
  L1_2 = L1_2["dungeon.chest_open.open"]
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.dungeon
  L4_2 = L3_2.info
  L4_2 = L4_2.take_rewards
  if 0 < L4_2 then
    L5_2 = L1_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gems
    L7_2 = L3_2
    L6_2 = L3_2.get_chest_price
    L6_2 = L6_2(L7_2)
    if L5_2 >= L6_2 then
      L7_2 = ""
      if L7_2 then
        goto lbl_24
      end
    end
    L7_2 = L9_1.colors
    L7_2 = L7_2.insufficient
    ::lbl_24::
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["dungeon.chest_open.price"]
    L11_2 = L7_2
    L12_2 = L6_2
    L13_2 = "#ffffff#{icon_gems}"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2.price = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L1_2 = L8_2
  end
  return L1_2
end

L16_1.get_price_caption = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.get_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.info
  L4_2 = L4_2.take_rewards
  if L4_2 == 0 then
    L5_2 = false
    return L5_2
  end
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    L10_2 = L9_2.id
    if L10_2 == A0_2 then
      L10_2 = true
      return L10_2
    end
  end
  L5_2 = false
  return L5_2
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = L6_1.dungeon_rewards
  L2_2 = L2_2.by_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.drop
  L3_2 = L3_2[1]
  L3_2 = L3_2.drop_type
  L4_2 = L13_1.drop_type_to_reward_type
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = nil
  L6_2 = A0_2.item_id
  if L6_2 then
    L6_2 = A0_2.item_id
    if L6_2 ~= 0 then
      L5_2 = A0_2.item_id
    end
  end
  L6_2 = {}
  L6_2.id = L5_2
  L6_2.type = L4_2
  L7_2 = A0_2.amount
  L6_2.amount = L7_2
  L7_2 = L1_2.id
  L6_2.def_id = L7_2
  L7_2 = L2_2.drop
  L7_2 = L7_2[1]
  L7_2 = L7_2.quality
  L6_2.quality = L7_2
  L1_2 = L6_2
  L6_2 = L19_1
  L7_2 = A0_2.id
  L6_2 = L6_2(L7_2)
  L1_2.is_taken = L6_2
  return L1_2
end

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "info_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  A0_2.rewards_order = L2_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.dungeon
  L5_2 = L3_2
  L4_2 = L3_2.get_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.info
  L5_2 = L5_2.seed
  L6_2 = L4_1
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = 1
  L8_2 = 3
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L6_2
    L11_2 = L6_2.random
    L13_2 = 1
    L14_2 = #L4_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L20_1
    L13_2 = L4_2[L11_2]
    L12_2 = L12_2(L13_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.rewards_order
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L4_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "loot_list"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = L16_1.create_loot_widget
  L9_2 = L7_2
  L10_2 = A0_2.rewards_order
  L11_2 = {}
  L11_2.scale = 1.6
  L11_2.x = 0
  L11_2.y = 2
  L12_2 = A0_2.item_popup
  L11_2.popup = L12_2
  L8_2(L9_2, L10_2, L11_2)
end

L16_1.setup_info = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "close"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.dungeon
  L4_2 = L3_2.info
  L4_2 = L4_2.take_rewards
  L5_2 = 0 < L4_2
  L1_2.visible = L5_2
end

L16_1.check_close_button = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = L1_2
    L6_2 = L1_2.findWidget
    L8_2 = "open_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L1_2
    L7_2 = L1_2.findWidget
    L9_2 = "taken_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.visible
    L8_2 = not L8_2
    L7_2.visible = L8_2
    L8_2 = L6_2.visible
    if L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.get_price_caption
      L8_2 = L8_2(L9_2)
      L6_2.caption = L8_2
    end
  end
end

L16_1.set_price_button = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.take_reward
  L4_2 = A1_2
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_open_1_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.take_reward
  L4_2 = A1_2
  L5_2 = 2
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_open_2_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.take_reward
  L4_2 = A1_2
  L5_2 = 3
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_open_3_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.is_lock
  if L3_2 then
    return
  end
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.dungeon
  L5_2 = L3_1.dungeon_take_reward
  L6_2 = {}
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L5_2.dnt_show_spent = L6_2
  L6_2 = L5_2.dnt_show_spent
  L6_2.gems = true
  L7_2 = L4_2
  L6_2 = L4_2.get_chest_price
  L6_2 = L6_2(L7_2)
  L7_2 = L1_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.resources
  L7_2 = L7_2.gems
  if L6_2 and L6_2 > L7_2 then
    L8_2 = L12_1.need_more_gems
    L9_2 = {}
    L9_2.cost = L6_2
    L8_2(L9_2)
    return
  end
  L9_2 = L3_2
  L8_2 = L3_2.execute_drop
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = {}
    L10_2 = "dungeon_chest"
    L12_2 = L4_2
    L11_2 = L4_2.get_level
    L11_2 = L11_2(L12_2)
    L9_2.k1 = L11_2
    L9_2[1] = L10_2
    L10_2 = application
    L10_2 = L10_2.stat
    L11_2 = L10_2
    L10_2 = L10_2.send_event
    L12_2 = "chest_open"
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
    if L6_2 and 0 < L6_2 then
      L10_2 = application
      L10_2 = L10_2.stat
      L11_2 = L10_2
      L10_2 = L10_2.spent
      L12_2 = {}
      L12_2.currency = "gems"
      L12_2.amount = L6_2
      L12_2.mechanics = L9_2
      L13_2 = L1_1.instance
      L13_2 = L13_2.model
      L13_2 = L13_2.user
      L13_2 = L13_2.resources
      L13_2 = L13_2.gems
      L12_2.value = L13_2
      L10_2(L11_2, L12_2)
    end
    L10_2 = L5_2.rewards
    if L10_2 then
      L10_2 = L9_1.stat_rewards
      L11_2 = L5_2.rewards
      L12_2 = "dungeon"
      L13_2 = {}
      L13_2.mechanics = "dungeon"
      L10_2(L11_2, L12_2, L13_2)
      L11_2 = A0_2
      L10_2 = A0_2.start_thread
      
      function L12_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        A0_2.is_lock = true
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.drop_reward
        L2_3 = L5_2.rewards
        L3_3 = A2_2
        L4_3 = L8_2
        L0_3(L1_3, L2_3, L3_3, L4_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_info
        L0_3(L1_3)
        A0_2.is_lock = nil
      end
      
      L10_2(L11_2, L12_2)
    end
    L11_2 = A0_2
    L10_2 = A0_2.check_close_button
    L10_2(L11_2)
    L11_2 = A0_2
    L10_2 = A0_2.update_chest
    L12_2 = A1_2
    L13_2 = A2_2
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = A0_2
    L10_2 = A0_2.set_price_button
    L10_2(L11_2)
  end
end

L16_1.take_reward = L21_1

function L21_1(A0_2, A1_2, A2_2)
  A1_2.visible = false
end

L16_1.update_chest = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.instance
  L3_2 = L3_1.dungeon_finish
  L4_2 = {}
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L16_1.on_close_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
  end
  L3_2 = A2_2.scale
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = {}
  L5_2 = A2_2.x
  if not L5_2 then
    L5_2 = 0
  end
  L4_2.x = L5_2
  L5_2 = A2_2.y
  if not L5_2 then
    L5_2 = 0
  end
  L4_2.y = L5_2
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = nil
    L11_2 = 10
    L12_2 = 12
    L13_2 = L9_2.type
    L14_2 = L5_1.reward_type
    L14_2 = L14_2.item
    if L13_2 == L14_2 then
      L13_2 = L6_1.items
      L13_2 = L13_2.by_id
      L14_2 = L9_2.id
      L13_2 = L13_2[L14_2]
      L14_2 = L13_2 or L14_2
      if L13_2 then
        L14_2 = L13_2.category
        L15_2 = L5_1.item_category_types
        L15_2 = L15_2.soul_stone
        L14_2 = L14_2 == L15_2
      end
      if L14_2 then
        L16_2 = A0_2
        L15_2 = A0_2.createWidget
        L17_2 = "Widget"
        L18_2 = "nx_item_drop_36x36"
        L19_2 = MyGUI
        L19_2 = L19_2.IntCoord
        L20_2 = L4_2.x
        L20_2 = L20_2 + 2
        L21_2 = L4_2.y
        L21_2 = L21_2 + 2
        L22_2 = 39
        L23_2 = 39
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L20_2 = MyGUI
        L20_2 = L20_2.Align
        L20_2 = L20_2()
        L21_2 = ""
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L10_2 = L15_2
        L16_2 = L10_2
        L15_2 = L10_2.findSkinWidget
        L17_2 = "icon"
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = images
        L16_2 = L16_2.icons
        L16_2 = L16_2.loot
        L16_2 = L16_2.icon_sphere
        L15_2.image = L16_2
        L17_2 = L9_2.amount
        L19_2 = L10_2
        L18_2 = L10_2.findSkinWidget
        L20_2 = "x_value"
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = "x"
        L20_2 = L17_2
        L19_2 = L19_2 .. L20_2
        L18_2.caption = L19_2
        L11_2 = 6
        L12_2 = 10
      else
        L16_2 = A0_2
        L15_2 = A0_2.createWidget
        L17_2 = "ItemWidget"
        L18_2 = "nx_item_29x27_text"
        L19_2 = MyGUI
        L19_2 = L19_2.IntCoord
        L20_2 = L4_2.x
        L21_2 = L4_2.y
        L22_2 = 29 * L3_2
        L23_2 = 27 * L3_2
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L20_2 = MyGUI
        L20_2 = L20_2.Align
        L20_2 = L20_2()
        L21_2 = ""
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L10_2 = L15_2
        L15_2 = L9_1.quality_to_color
        L16_2 = L9_2.quality
        L15_2 = L15_2(L16_2)
        L16_2 = application
        L16_2 = L16_2.resources
        L17_2 = L16_2
        L16_2 = L16_2.GetDelayedImage
        L18_2 = "gamedata/art/item_icon/unknown_item.jpg"
        L16_2 = L16_2(L17_2, L18_2)
        L10_2.image = L16_2
        L10_2.frame_color = L15_2
        L16_2 = L9_2.amount
        L18_2 = L10_2
        L17_2 = L10_2.findSkinWidget
        L19_2 = "x_value"
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = "x"
        L19_2 = L16_2
        L18_2 = L18_2 .. L19_2
        L17_2.caption = L18_2
        L17_2.visible = true
        L19_2 = L10_2
        L18_2 = L10_2.findSkinWidget
        L20_2 = "type"
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = L13_2.category
        L20_2 = L5_1.item_category_types
        L20_2 = L20_2.fragment
        if L19_2 == L20_2 then
          L19_2 = "icon_fragment"
          if L19_2 then
            goto lbl_131
          end
        end
        L19_2 = nil
        ::lbl_131::
        if L18_2 and L19_2 then
          L20_2 = images
          L20_2 = L20_2.icons
          L20_2 = L20_2.loot
          L20_2 = L20_2[L19_2]
          L18_2.image = L20_2
        end
      end
      L15_2 = L18_1
      L16_2 = L9_2
      L17_2 = A2_2
      L18_2 = L10_2
      L15_2(L16_2, L17_2, L18_2)
    else
      L13_2 = L8_1.create_mini_reward_item
      L14_2 = A0_2
      L15_2 = L9_2
      L16_2 = L4_2
      L17_2 = A2_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L10_2 = L13_2
    end
    L13_2 = L9_2.is_taken
    if L13_2 then
      L14_2 = L10_2
      L13_2 = L10_2.createWidget
      L15_2 = "Widget"
      L16_2 = "nx_common_choose_tick"
      L17_2 = MyGUI
      L17_2 = L17_2.IntCoord
      L18_2 = L11_2
      L19_2 = L12_2
      L20_2 = 28
      L21_2 = 20
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L18_2 = MyGUI
      L18_2 = L18_2.Align
      L18_2 = L18_2()
      L19_2 = ""
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      L13_2.inheritsPick = true
      L14_2 = "#969696"
      L16_2 = L10_2
      L15_2 = L10_2.isTypeOf
      L17_2 = "ItemWidget"
      L15_2 = L15_2(L16_2, L17_2)
      L15_2 = L10_2 or L15_2
      if not L15_2 or not L10_2 then
        L16_2 = L10_2
        L15_2 = L10_2.findSkinWidget
        L17_2 = "item_container"
        L15_2 = L15_2(L16_2, L17_2)
      end
      if L15_2 then
        L15_2.colour = L14_2
        L15_2.item_color = L14_2
      else
        L17_2 = L10_2
        L16_2 = L10_2.findSkinWidget
        L18_2 = "icon"
        L16_2 = L16_2(L17_2, L18_2)
        if L16_2 then
          L17_2 = shaders
          L17_2 = L17_2.grayscaled
          L16_2.shader = L17_2
          L16_2.colour = L14_2
        end
      end
    end
    if L10_2 then
      L10_2.inheritsPick = false
      L13_2 = L10_2.right
      L13_2 = L13_2 + 8
      L4_2.x = L13_2
    end
  end
end

L16_1.create_loot_widget = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "cell_"
  L8_2 = A2_2
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "reward_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.Transform
  L7_2.Scale = 0
  L7_2 = ipairs
  L8_2 = A1_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.create_reward_layout
    L14_2 = L6_2
    L15_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = A0_2
    L13_2 = A0_2.save_drop
    L15_2 = A3_2
    L16_2 = L11_2
    L17_2 = L12_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L7_2 = A0_2.anim
  L7_2 = L7_2[A2_2]
  if L7_2 then
    L8_2 = L7_2.controller
    L9_2 = L8_2
    L8_2 = L8_2.StartAnimation
    L10_2 = "chest_opening"
    L11_2 = 1
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L7_2.controller
    L9_2 = L8_2
    L8_2 = L8_2.AddAnimation
    L10_2 = "chest_opened_2"
    L11_2 = 0
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = L0_1.pause
  L9_2 = 1
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.anim_drop
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
end

L16_1.drop_reward = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = L8_1.create_mini_reward_item
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = {}
  L7_2.x = 14
  L7_2.y = 14
  L8_2 = {}
  L9_2 = A0_2.item_popup
  L8_2.popup = L9_2
  L8_2.skin = "nx_item_38x33_text"
  L8_2.skin_x = 46
  L8_2.skin_y = 45
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L3_2 = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "x_value"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.setProperty
    L7_2 = "TextColour"
    L8_2 = "#f9da0c"
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = MyGUI
    L5_2 = L5_2.LanguageManager
    L5_2 = L5_2.getOnlyText
    L6_2 = L4_2.caption
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
  L6_2 = L3_2
  L5_2 = L3_2.setUserString
  L7_2 = "dnt_destroy"
  L8_2 = "true"
  L5_2(L6_2, L7_2, L8_2)
  return L3_2
end

L16_1.create_reward_layout = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L8_1.get_reward_icon
  L5_2 = A2_2.type
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_locker
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2.drop_data
    L6_2 = L6_2.drop_resources
    if not L6_2 then
      L6_2 = A0_2.drop_data
      L7_2 = {}
      L6_2.drop_resources = L7_2
    end
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.drop_data
    L7_2 = L7_2.drop_resources
    L8_2 = {}
    L8_2.locker = L5_2
    L9_2 = L11_1.absolute_center
    L10_2 = A3_2
    L9_2 = L9_2(L10_2)
    L8_2.start_pos = L9_2
    L10_2 = L5_2
    L9_2 = L5_2.get_diff
    L9_2 = L9_2(L10_2)
    L8_2.count = L9_2
    L6_2(L7_2, L8_2)
  else
    L6_2 = A0_2.drop_data
    L6_2 = L6_2.drop_rewards
    if not L6_2 then
      L6_2 = A0_2.drop_data
      L7_2 = {}
      L6_2.drop_rewards = L7_2
    end
    L6_2 = L11_1.widget_to_drop
    L7_2 = A3_2
    L6_2 = L6_2(L7_2)
    L6_2.image_scale = 1
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.drop_data
    L8_2 = L8_2.drop_rewards
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L16_1.save_drop = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    return
  end
  L2_2 = {}
  L3_2 = A1_2.width
  L3_2 = L3_2 / 2
  L4_2 = A1_2.height
  L4_2 = L4_2 / 2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A1_2.Origin = L2_2
  L3_2 = L10_1.build_sequency
  L4_2 = {}
  L4_2.processor = nil
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerScale
  L9_2 = A1_2.Transform
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0.05
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2[1] = L7_2
  L5_2.time = 0.3
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
end

L16_1.anim_drop = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_data
  return L1_2
end

L16_1.get_drop_rewards = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L1_2 = L1_2()
  L1_2.parent_visible = true
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L16_1.on_add_crystals_button_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L1_2 = L1_2()
  L1_2.parent_visible = true
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L16_1.on_add_crystals_label_button_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = A0_2.resource_labels
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.discard
    L6_2(L7_2)
  end
end

L16_1.on_close = L21_1
return L16_1
