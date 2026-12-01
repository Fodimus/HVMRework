local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.actions.special_actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.iap"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.hero_skin_packs"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.item_cell"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L11_1
L15_1 = L15_1(L16_1)
L15_1.name = "skin_artifact_window"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.action_name = "skin_artifact"
  A0_2.layout = "ui/actions/skins_artifact_window.layout"
  A0_2.cell_layout = "ui/actions/artifact_skin_packs_cell.layout"
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = L7_1.skin_artifact
  L3_2 = L2_2
  L2_2 = L2_2.get
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.action = L1_2
  L1_2 = A0_2.skins_popup
  if not L1_2 then
    L1_2 = L10_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/notification_popup.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.skins_popup = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_artifact_item
  L1_2(L2_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.packs = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.action
  L2_2 = L2_2.sale_def
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.donate_id
    L6_2 = L6_2[L7_2]
    L7_2 = L5_1.skins
    L7_2 = L7_2.by_id
    L8_2 = L5_2.skin_id
    L7_2 = L7_2[L8_2]
    if L6_2 and L7_2 then
      L8_2 = L6_2.gems
      if not L8_2 then
        L8_2 = 0
      end
      L9_2 = L6_2.bonus
      if not L9_2 then
        L9_2 = 0
      end
      L8_2 = L8_2 + L9_2
      L9_2 = L3_1.instance
      L9_2 = L9_2.model
      L9_2 = L9_2.user
      L10_2 = L9_2
      L9_2 = L9_2.get_vip_bonus_gems
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.packs
      L12_2 = {}
      L12_2.donate = L6_2
      L12_2.all_gems = L9_2
      L12_2.skin = L7_2
      L12_2.action_item = L5_2
      L12_2.sale_id = L4_2
      L13_2 = L5_2.skin_coins
      L12_2.skin_coins = L13_2
      L10_2(L11_2, L12_2)
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.manualScroll = false
  L2_2 = {}
  L3_2 = A0_2.packs
  L2_2.items = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.window
    L4_3 = L4_3.cell_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L5_3 = L3_3
    L4_3 = L3_3.eventMouseButtonClick
    
    function L6_3()
      local L0_4, L1_4, L2_4
      L0_4 = L2_2
      L1_4 = L0_4
      L0_4 = L0_4.on_mouse_clicked
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L4_3(L5_3, L6_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "price_btn"
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_mouse_clicked
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.update_cell
      L6_3 = A2_3
      L7_3 = A1_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.scrollToWidget
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L3_3 = A0_3
    L2_3 = A0_3.getItemData
    L4_3 = L1_2
    L5_3 = L4_3
    L4_3 = L4_3.getIndexByWidget
    L6_3 = A1_3
    L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.on_purchase_item
    L5_3 = L2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L2_2.on_mouse_clicked = L3_2
  L1_2.delegate = L2_2
end

L15_1.fill_data = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A2_2
  L3_2 = A2_2.findWidget
  L5_2 = "vip_points"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.donate
  L4_2 = L4_2.vip_points
  if not L4_2 then
    L4_2 = A1_2.donate
    L4_2 = L4_2.gems
  end
  if 0 < L4_2 then
    L3_2.visible = true
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["vip_shop.base_gems_format"]
    L6_2.points = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L3_2.caption = L5_2
  else
    L3_2.visible = false
  end
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "item_header"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.get_hero_name
  L7_2 = A1_2.skin
  L7_2 = L7_2.hero_id
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.action
  L5_2 = L5_2.def
  L5_2 = L5_2.benefit
  if not L5_2 then
    L5_2 = 1
  end
  if 1 < L5_2 then
    L7_2 = A2_2
    L6_2 = A2_2.findWidget
    L8_2 = "x_label_place"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L7_2 = A2_2
    L6_2 = A2_2.findWidget
    L8_2 = "x_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = "x"
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L6_2.caption = L7_2
  end
  L6_2 = L4_1.skin_type_to_color
  L7_2 = A1_2.skin
  L7_2 = L7_2.type
  L6_2 = L6_2(L7_2)
  L8_2 = A2_2
  L7_2 = A2_2.findWidget
  L9_2 = "type"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L9_2 = TRSTR
  L10_2 = "hero_skin."
  L11_2 = L2_1.skin_types
  L11_2 = L11_2._tostring
  L12_2 = A1_2.skin
  L12_2 = L12_2.type
  L11_2 = L11_2[L12_2]
  L12_2 = "_skin"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L8_2 = A2_2
  L7_2 = A2_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L9_2 = L4_1.get_skin_name
  L10_2 = A1_2.skin
  L10_2 = L10_2.id
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L8_2 = A2_2
  L7_2 = A2_2.findWidget
  L9_2 = "price_btn"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A2_2
  L8_2 = A2_2.findWidget
  L10_2 = "buyed"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.actions
  L10_2 = A0_2.action_name
  L9_2 = L9_2[L10_2]
  L11_2 = L9_2
  L10_2 = L9_2.get_donate_skins
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.is_element_in_table
  L12_2 = L10_2
  L13_2 = A1_2.sale_id
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L7_2.visible = false
    L8_2.visible = true
  else
    L8_2.visible = false
    L7_2.visible = true
    L12_2 = L8_1
    L13_2 = L12_2
    L12_2 = L12_2.get_localized_price
    L14_2 = A1_2.donate
    L12_2 = L12_2(L13_2, L14_2)
    L7_2.caption = L12_2
  end
  L13_2 = A2_2
  L12_2 = A2_2.findWidget
  L14_2 = "skin_descr_info"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L9_1.setup_button_click
  L14_2 = L12_2
  
  function L15_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_skins_popup
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.skins_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L12_2
    L0_3(L1_3, L2_3)
  end
  
  L13_2(L14_2, L15_2)
  L14_2 = A0_2
  L13_2 = A0_2.update_attribs
  L15_2 = A1_2
  L16_2 = A2_2
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = A0_2
  L13_2 = A0_2.update_bonus
  L15_2 = A1_2
  L16_2 = A2_2
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = A0_2
  L13_2 = A0_2.load_skin
  L15_2 = A1_2
  L16_2 = A2_2
  L13_2(L14_2, L15_2, L16_2)
end

L15_1.update_cell = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "artifact_item"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L14_1.fill_layout
  L3_2 = L1_2
  L4_2 = 100001
  L2_2(L3_2, L4_2)
  L2_2 = require
  L3_2 = "utils.animation"
  L2_2 = L2_2(L3_2)
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_animation"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L5_2.height
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L6_2 * 0.5
  L10_2 = L7_2 * 0.5
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.Translate = L8_2
  L8_2 = L2_2.load_skeleton_animation
  L9_2 = {}
  L9_2.skelet = "/images/animations/item_back.nxa"
  L9_2.scale = 0.3
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2.controller
  L9_2(L10_2, L11_2)
  L9_2 = L8_2.controller
  L10_2 = L9_2
  L9_2 = L9_2.StartAnimation
  L11_2 = "Loop"
  L12_2 = true
  L9_2(L10_2, L11_2, L12_2)
  L5_2.object = L3_2
  L10_2 = L3_2
  L9_2 = L3_2.AddObject
  L11_2 = L8_2.container
  L9_2(L10_2, L11_2)
end

L15_1.fill_artifact_item = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.skin_coins
  L4_2 = L5_1.skin_unlocks
  L4_2 = L4_2.by_id
  L5_2 = A1_2.skin
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = ""
  L6_2 = A1_2.all_gems
  if 0 < L6_2 then
    L6_2 = TRSTR
    L6_2 = L6_2.icon_gems
    L7_2 = L1_1.int_to_string
    L8_2 = A1_2.all_gems
    L7_2 = L7_2(L8_2)
    L5_2 = L6_2 .. L7_2
  end
  if 0 < L3_2 then
    L6_2 = L5_2
    L7_2 = TRSTR
    L8_2 = "icon_"
    L9_2 = L2_1.currency
    L10_2 = L4_2.currency
    L9_2 = L9_2[L10_2]
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L8_2 = L1_1.int_to_string
    L9_2 = L3_2
    L8_2 = L8_2(L9_2)
    L5_2 = L6_2 .. L7_2 .. L8_2
  end
  L7_2 = A2_2
  L6_2 = A2_2.findWidget
  L8_2 = "bonus"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L5_2
  L7_2 = A2_2
  L6_2 = A2_2.findWidget
  L8_2 = "bonus"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.setUserString
  L8_2 = "coins_currency"
  L9_2 = L2_1.currency
  L10_2 = L4_2.currency
  L9_2 = L9_2[L10_2]
  L6_2(L7_2, L8_2, L9_2)
end

L15_1.update_bonus = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A0_2.action_name
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L6_2 = A0_2.action_name
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_donate_skins
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.is_element_in_table
  L8_2 = L6_2
  L9_2 = A1_2.sale_id
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.active
  if not L8_2 then
    L8_2 = log
    L8_2 = L8_2.error
    L9_2 = "action not active"
    L10_2 = A0_2.action_name
    L11_2 = L3_2
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  if not L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.start_thread
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      A0_2._lock_close = true
      L0_3 = L13_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["guild.applying_command"]
      L1_3.text = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = {}
      L2_3 = A1_2.donate
      L2_3 = L2_3.id
      L1_3.donate_id = L2_3
      L2_3 = A1_2.skin
      L2_3 = L2_3.id
      L1_3.skin_id = L2_3
      L2_3 = L3_1.instance
      L3_3 = L2_3
      L2_3 = L2_3.exec_sync_command
      L4_3 = L12_1.skin_product_set
      L5_3 = L1_3
      L4_3, L5_3, L6_3, L7_3, L8_3 = L4_3(L5_3)
      L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L5_3 = L0_3
      L4_3 = L0_3.close
      L4_3(L5_3)
      if L2_3 then
        L4_3 = L6_1.purchas_item_select
        L5_3 = A1_2.donate
        L6_3 = A0_2
        L7_3 = A2_2
        L8_3 = true
        L4_3(L5_3, L6_3, L7_3, L8_3)
      end
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.fill_data
      L4_3(L5_3)
      A0_2._lock_close = false
    end
    
    L8_2(L9_2, L10_2)
  end
end

L15_1.on_purchase_item = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bonus"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    if A2_2 then
      L8_2 = A2_2
      L7_2 = A2_2.get_locker
      L9_2 = "gems"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = A2_2
        L7_2 = A2_2.get_locker
        L9_2 = "gems"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = {}
        L9_2 = L6_2.absolutePosition
        L9_2 = L9_2.left
        L10_2 = L6_2.size
        L10_2 = L10_2.width
        L10_2 = L10_2 / 2
        L9_2 = L9_2 + L10_2
        L10_2 = L6_2.absolutePosition
        L10_2 = L10_2.top
        L11_2 = L6_2.size
        L11_2 = L11_2.height
        L11_2 = L11_2 / 2
        L10_2 = L10_2 + L11_2
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L9_2 = A0_2.scene
        L10_2 = L9_2
        L9_2 = L9_2.drop_resource
        L11_2 = {}
        L11_2.locker = L7_2
        L12_2 = L7_2._diff
        L11_2.count = L12_2
        L11_2.start_pos = L8_2
        L9_2(L10_2, L11_2)
      end
    end
    L8_2 = L6_2
    L7_2 = L6_2.getUserString
    L9_2 = "coins_currency"
    L7_2 = L7_2(L8_2, L9_2)
    if A2_2 and L7_2 then
      L9_2 = A2_2
      L8_2 = A2_2.get_locker
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L9_2 = A2_2
        L8_2 = A2_2.get_locker
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = {}
        L10_2 = L6_2.absolutePosition
        L10_2 = L10_2.left
        L11_2 = L6_2.size
        L11_2 = L11_2.width
        L11_2 = L11_2 / 2
        L10_2 = L10_2 + L11_2
        L11_2 = L6_2.absolutePosition
        L11_2 = L11_2.top
        L12_2 = L6_2.size
        L12_2 = L12_2.height
        L12_2 = L12_2 / 2
        L11_2 = L11_2 + L12_2
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L10_2 = A0_2.scene
        L11_2 = L10_2
        L10_2 = L10_2.drop_resource
        L12_2 = {}
        L12_2.locker = L8_2
        L13_2 = L8_2._diff
        L12_2.count = L13_2
        L12_2.start_pos = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L8_2 = A2_2
  L7_2 = A2_2.free
  L7_2(L8_2)
end

L15_1.drop_rewards = L16_1
return L15_1
