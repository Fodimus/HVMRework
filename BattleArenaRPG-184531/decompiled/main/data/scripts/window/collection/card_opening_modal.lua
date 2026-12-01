local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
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
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.resource_drop_label"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "card_opening_modal"
L14_1.show_sound = "tinkle_click_06"
L15_1 = 3
L16_1 = 21
L17_1 = L16_1 / L15_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L14_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = "card_opening_modal"
  L4_2(L5_2, L6_2)
  A0_2.layout = "ui/collection/card_opening_window.layout"
  A0_2.full_cards = A1_2
  A0_2.full_drop = A2_2
  A0_2.current_pack = 1
  A0_2.is_shop = A3_2
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.collection
  L6_2 = L5_2
  L5_2 = L5_2.get_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2.current_season
  A0_2.season = L5_2
end

L14_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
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
  L1_2 = A0_2.is_shop
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.prepare_shop
    L1_2(L2_2)
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "topgui_buttons_place"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "more"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "more_panel_bg"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
  L2_2 = A0_2
  L1_2 = A0_2.prepare_cards
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.open_cards
  L1_2(L2_2)
end

L14_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.packs = L1_2
  L1_2 = 0
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.full_cards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L1_2 = L1_2 + 1
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = L16_1
    if L1_2 ~= L8_2 then
      L8_2 = A0_2.full_cards
      L8_2 = #L8_2
      if L6_2 ~= L8_2 then
        goto lbl_30
      end
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.packs
    L10_2 = L2_2
    L8_2(L9_2, L10_2)
    L8_2 = {}
    L2_2 = L8_2
    L1_2 = 0
    ::lbl_30::
  end
end

L14_1.prepare_cards = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L1_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "topgui_buttons_place"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "more"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "more_panel_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = {}
  A0_2.resource_labels = L1_2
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
      L7_2 = L10_1
      L8_2 = L6_2
      L9_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = "configure_"
      L9_2 = L4_2
      L10_2 = "_label"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L8_2 = L11_1[L8_2]
      if L8_2 then
        L8_2 = "configure_"
        L9_2 = L4_2
        L10_2 = "_label"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L8_2 = L11_1[L8_2]
        L9_2 = L7_2
        L8_2(L9_2)
      end
      L8_2 = A0_2.resource_labels
      L8_2[L4_2] = L7_2
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_price
  L1_2(L2_2)
end

L14_1.prepare_shop = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_collection_cards_reset_cost
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if L2_2 < L3_2 then
    L4_2 = L13_1.colors
    L4_2 = L4_2.insufficient
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = ""
  ::lbl_19::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "price_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["chests.for"]
  L7_2 = " "
  L8_2 = L4_2
  L9_2 = L4_1.int_to_string
  L10_2 = L3_2
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L11_2 = TRSTR
  L11_2 = L11_2.icon_gems
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L5_2.caption = L6_2
end

L14_1.update_price = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  if L1_2 == "prepare" then
    return
  else
    L1_2 = A0_2.items_thread
    if L1_2 then
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2.items_thread
      L1_2(L2_2, L3_2)
      A0_2.items_thread = nil
    end
    A0_2.state = "prepare"
    L1_2 = Sandbox
    L1_2 = L1_2.LuaThread
    
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.drop_out_items
      L0_3(L1_3)
      L0_3 = A0_2.packs
      L1_3 = A0_2.current_pack
      L0_3 = L0_3[L1_3]
      A0_2.rewards = L0_3
      L0_3 = A0_2.full_drop
      L1_3 = L0_3
      L0_3 = L0_3.extract
      L2_3 = A0_2.packs
      L3_3 = A0_2.current_pack
      L2_3 = L2_3[L3_3]
      L0_3 = L0_3(L1_3, L2_3)
      A0_2.drop = L0_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.draw_cards
      L0_3(L1_3)
    end
    
    L1_2 = L1_2(L2_2)
    A0_2.items_thread = L1_2
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = A0_2.items_thread
    L1_2(L2_2, L3_2)
  end
end

L14_1.open_cards = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.drop_rewards
  L3_2 = L1_2
  L4_2 = A0_2.drop
  L2_2(L3_2, L4_2)
end

L14_1.drop_out_items = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = {}
  A0_2.anims = L1_2
  L1_2 = 60
  L2_2 = 75
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2.rewards
  L4_2 = #L4_2
  L5_2 = L17_1
  L4_2 = L4_2 / L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.rewards
  L4_2 = #L4_2
  L5_2 = L17_1
  L4_2 = L4_2 % L5_2
  L5_2 = 0
  if 0 < L4_2 then
    if L3_2 == 2 then
      L5_2 = 1
    elseif L3_2 == 3 then
      L5_2 = 3
    else
      L5_2 = 1
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = 0
  L8_2 = 1
  L9_2 = 0
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = L6_2.height
  L12_2 = L3_2 * L2_2
  L11_2 = L11_2 - L12_2
  L11_2 = L11_2 / 2
  L10_2 = L10_2(L11_2)
  L11_2 = ipairs
  L12_2 = A0_2.rewards
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L7_2 = L7_2 + 1
    L16_2 = L4_2 or L16_2
    if L8_2 ~= L5_2 or not L4_2 then
      L16_2 = L17_1
    end
    if L7_2 > L16_2 then
      L7_2 = 1
      L8_2 = L8_2 + 1
      L16_2 = L4_2 or L16_2
      if L8_2 ~= L5_2 or not L4_2 then
        L16_2 = L17_1
      end
      L9_2 = 0
      L10_2 = L10_2 + L2_2
    end
    if L9_2 == 0 then
      L17_2 = math
      L17_2 = L17_2.floor
      L18_2 = L6_2.width
      L19_2 = L16_2 * L1_2
      L18_2 = L18_2 - L19_2
      L18_2 = L18_2 / 2
      L17_2 = L17_2(L18_2)
      L9_2 = L17_2
    end
    L18_2 = A0_2
    L17_2 = A0_2.create_card_widget
    L19_2 = L15_2
    L17_2, L18_2 = L17_2(L18_2, L19_2)
    L17_2.visible = false
    L19_2 = table
    L19_2 = L19_2.insert
    L20_2 = A0_2.anims
    L21_2 = {}
    L21_2.anim = L18_2
    L21_2.layout = L17_2
    L19_2(L20_2, L21_2)
    L19_2 = {}
    L20_2 = math
    L20_2 = L20_2.floor
    L21_2 = L17_2.width
    L21_2 = L1_2 - L21_2
    L21_2 = L21_2 / 2
    L20_2 = L20_2(L21_2)
    L20_2 = L9_2 + L20_2
    L21_2 = L10_2
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L17_2.position = L19_2
    L9_2 = L9_2 + L1_2
  end
  L11_2 = ipairs
  L12_2 = A0_2.anims
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.layout
    L16_2.visible = true
    L16_2 = A0_2.thread
    L17_2 = L16_2
    L16_2 = L16_2.AddThread
    L18_2 = L15_2.anim
    L18_2 = L18_2.controller
    L16_2(L17_2, L18_2)
    L16_2 = L15_2.anim
    L16_2 = L16_2.controller
    L17_2 = L16_2
    L16_2 = L16_2.StartAnimation
    L18_2 = "card_appearance"
    L19_2 = 1
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = L15_2.anim
    L16_2 = L16_2.controller
    L17_2 = L16_2
    L16_2 = L16_2.AddAnimation
    L18_2 = "card_flip"
    L19_2 = 1
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = L15_2.anim
    L16_2 = L16_2.controller
    L17_2 = L16_2
    L16_2 = L16_2.AddAnimation
    L18_2 = "static_face"
    L19_2 = 0
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = L0_1.pause
    L17_2 = 0.05
    L16_2(L17_2)
  end
end

L14_1.draw_cards = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = L5_1.collection_cards
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L5_1.collections
  L3_2 = L3_2.by_id
  L4_2 = L2_2.collection_id
  L3_2 = L3_2[L4_2]
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.collection
  L5_2 = L4_2
  L4_2 = L4_2.get_card_state
  L6_2 = L2_1.instance
  L7_2 = A1_2.id
  L8_2 = A1_2.amount
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = L3_2.tag
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/collection/collection_item_animated.layout"
  L10_2 = ""
  L11_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "card"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Container
  L9_2 = L9_2()
  L10_2 = L6_1.load_skeleton_animation
  L11_2 = {}
  L11_2.scale = 0.5
  L11_2.skelet = "/images/animations/collection_card.nxa"
  L10_2 = L10_2(L11_2)
  L11_2 = L3_1.get_collection_card_image
  L12_2 = A1_2.id
  L11_2 = L11_2(L12_2)
  L13_2 = A0_2
  L12_2 = A0_2.attach_image
  L14_2 = L10_2
  L15_2 = "PNG/Hero"
  L16_2 = nil
  L17_2 = {}
  L18_2 = L8_2.width
  L18_2 = -L18_2
  L18_2 = L18_2 + 5
  L17_2.x = L18_2
  L18_2 = L8_2.height
  L18_2 = -L18_2
  L18_2 = L18_2 + 5
  L17_2.y = L18_2
  L18_2 = nil
  L19_2 = L11_2
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L13_2 = A0_2
  L12_2 = A0_2.attach_image
  L14_2 = L10_2
  L15_2 = "tag"
  L16_2 = "gamedata/art/collection/tags/"
  L17_2 = L5_2
  L18_2 = ".nxi"
  L16_2 = L16_2 .. L17_2 .. L18_2
  L17_2 = {}
  L18_2 = L8_2.width
  L18_2 = -L18_2
  L18_2 = L18_2 + 12
  L17_2.x = L18_2
  L18_2 = L8_2.height
  L18_2 = -L18_2
  L18_2 = L18_2 + 29
  L17_2.y = L18_2
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L12_2 = "gamedata/art/collection/frame_"
  L13_2 = A0_2.season
  L13_2 = L13_2.card_reskin
  L14_2 = ".nxi"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L13_2 = "gamedata/art/collection/back_"
  L14_2 = A0_2.season
  L14_2 = L14_2.card_reskin
  L15_2 = ".nxi"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L15_2 = A0_2
  L14_2 = A0_2.attach_image
  L16_2 = L10_2
  L17_2 = "Frame"
  L18_2 = L12_2
  L19_2 = {}
  L20_2 = L8_2.width
  L20_2 = -L20_2
  L19_2.x = L20_2
  L20_2 = L8_2.height
  L20_2 = -L20_2
  L19_2.y = L20_2
  L20_2 = L4_2
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L15_2 = A0_2
  L14_2 = A0_2.attach_image
  L16_2 = L10_2
  L17_2 = "PNG/back"
  L18_2 = L13_2
  L19_2 = {}
  L20_2 = L8_2.width
  L20_2 = -L20_2
  L19_2.x = L20_2
  L20_2 = L8_2.height
  L20_2 = -L20_2
  L19_2.y = L20_2
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
  L8_2.object = L9_2
  L15_2 = L9_2
  L14_2 = L9_2.AddObject
  L16_2 = L10_2.container
  L14_2(L15_2, L16_2)
  L15_2 = L7_2
  L14_2 = L7_2.setUserString
  L16_2 = "drop_to"
  L17_2 = "collection"
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L7_2
  L14_2 = L7_2.findWidget
  L16_2 = "counter"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = "x"
  L16_2 = L4_1.int_to_string
  L17_2 = A1_2.amount
  L16_2 = L16_2(L17_2)
  L15_2 = L15_2 .. L16_2
  L14_2.caption = L15_2
  L15_2 = L7_2
  L14_2 = L7_2.eventMouseButtonPressed
  
  function L16_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2.item_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L4_3 = TRSTR
    L5_3 = L7_1.extra_reward_type
    L5_3 = L5_3._tostring
    L6_3 = A1_2.type
    L5_3 = L5_3[L6_3]
    L4_3 = L4_3[L5_3]
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L14_2(L15_2, L16_2)
  L14_2 = L7_2
  L15_2 = L10_2
  return L14_2, L15_2
end

L14_1.create_card_widget = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = L3_1.create_delayed_container
  L8_2 = {}
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.pos = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = Sandbox
  L8_2 = L8_2.Container
  L8_2 = L8_2()
  if A3_2 then
    L9_2 = L0_1.new
    L10_2 = {}
    L11_2 = Sandbox
    L11_2 = L11_2.Sprite
    L11_2 = L11_2()
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetDelayedImage
    L14_2 = A3_2
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.Image = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
  elseif A6_2 then
    L9_2 = L0_1.new
    L10_2 = {}
    L11_2 = Sandbox
    L11_2 = L11_2.Sprite
    L11_2 = L11_2()
    L10_2.Image = A6_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
  end
  L10_2 = L7_2
  L9_2 = L7_2.AddObject
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  if A5_2 then
    L9_2 = application
    L9_2 = L9_2.resources
    L10_2 = L9_2
    L9_2 = L9_2.GetDelayedImage
    L11_2 = "gamedata/art/collection/"
    L12_2 = A5_2
    L13_2 = "_dot.nxi"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = Sandbox
    L10_2 = L10_2.Vector2f
    L11_2 = A4_2.x
    L11_2 = L11_2 + 110
    L12_2 = A4_2.y
    L12_2 = L12_2 + 68
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L0_1.new
    L12_2 = {}
    L13_2 = Sandbox
    L13_2 = L13_2.Sprite
    L13_2 = L13_2()
    L12_2.Image = L9_2
    L12_2.Pos = L10_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L8_2 = L11_2
    L12_2 = L7_2
    L11_2 = L7_2.AddObject
    L13_2 = L8_2
    L11_2(L12_2, L13_2)
  end
  L10_2 = L7_2
  L9_2 = L7_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = A4_2.x
  L12_2 = A4_2.y
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.Translate = L10_2
  L10_2 = A1_2.object
  L11_2 = L10_2
  L10_2 = L10_2.SetAttachement
  L12_2 = A2_2
  L13_2 = L7_2
  L10_2(L11_2, L12_2, L13_2)
end

L14_1.attach_image = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_pack
  L1_2 = L1_2 + 1
  L2_2 = A0_2.packs
  L2_2 = #L2_2
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L14_1.has_next = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.items_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.items_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.anims
    if L1_2 then
      L1_2 = A0_2.anims
      L1_2 = #L1_2
      if L1_2 then
        L1_2 = ipairs
        L2_2 = A0_2.anims
        L1_2, L2_2, L3_2 = L1_2(L2_2)
        for L4_2, L5_2 in L1_2, L2_2, L3_2 do
          L6_2 = L5_2.layout
          L6_2.visible = true
          L6_2 = L5_2.anim
          L6_2 = L6_2.controller
          L7_2 = L6_2
          L6_2 = L6_2.StartAnimation
          L8_2 = "static_face"
          L9_2 = 0
          L6_2(L7_2, L8_2, L9_2)
        end
      end
    end
    A0_2.items_thread = nil
  end
  A0_2.state = "finished"
end

L14_1.skip_animation = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.skip_animation
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L14_1.on_next_MouseButtonClick = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.skip_animation
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.has_next
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2.current_pack
    L2_2 = L2_2 + 1
    A0_2.current_pack = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.open_cards
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.drop_out_items
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
end

L14_1.on_window_close_pressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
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
end

L14_1.on_close = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1
  L1_2 = L1_2()
  L1_2.parent_visible = true
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L14_1.on_add_crystals_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1
  L1_2 = L1_2()
  L1_2.parent_visible = true
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L14_1.on_add_crystals_label_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.has_next
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.current_pack
    L1_2 = L1_2 + 1
    A0_2.current_pack = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.open_cards
    L1_2(L2_2)
    return
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_collection_cards_reset_cost
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L2_2 >= L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.buy_cards_pack
    L4_2(L5_2)
  else
    L4_2 = L11_1.need_more_gems
    L5_2 = {}
    L5_2.text_format = "actions.not_enought_resource_for_buy_collection_card_format"
    L5_2.cost = L3_2
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = L1_2.model
      L0_3 = L0_3.user
      L0_3 = L0_3.resources
      L0_3 = L0_3.gems
      L1_3 = L3_2
      if L0_3 >= L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.buy_cards_pack
        L1_3(L2_3)
      end
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
  end
end

L14_1.on_more_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L12_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "buy"
  L2_2.category = "collection_cards"
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_price
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.skip_animation
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.drop_out_items
    L3_2(L4_2)
    L3_2 = L1_2.rewards
    A0_2.full_cards = L3_2
    A0_2.full_drop = L2_2
    A0_2.current_pack = 1
    L4_2 = A0_2
    L3_2 = A0_2.prepare_cards
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.open_cards
    L3_2(L4_2)
  end
end

L14_1.buy_cards_pack = L18_1
return L14_1
