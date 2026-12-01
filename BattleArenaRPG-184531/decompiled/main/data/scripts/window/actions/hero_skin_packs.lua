local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L4_1 = "model.attribs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.item_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_shop_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.actions.special_actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.iap"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.notification_popup"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L5_1
L16_1 = L16_1(L17_1)
L16_1.parent_visible = false
L16_1.name = "hero_skin_packs_window"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_skin_packs_window.layout"
  A0_2.cell_layout = "ui/actions/hero_skin_packs_cell.layout"
  A0_2.action_name = "skin_packs"
  A0_2._time = 1
  L1_2 = {}
  A0_2.packs = L1_2
  L1_2 = {}
  A0_2.animations = L1_2
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = L12_1.skin_packs
  L3_2 = L2_2
  L2_2 = L2_2.get
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.action = L1_2
  L1_2 = A0_2.skins_popup
  if not L1_2 then
    L1_2 = L15_1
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
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.packs = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.action
  L2_2 = L2_2.sale_def
  L2_2 = L2_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L8_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.donate_id
    L6_2 = L6_2[L7_2]
    L7_2 = L8_1.skins
    L7_2 = L7_2.by_id
    L8_2 = L5_2.item_id
    L7_2 = L7_2[L8_2]
    if L6_2 and L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.packs
      L10_2 = {}
      L10_2.donate = L6_2
      L10_2.skin = L7_2
      L10_2.action_item = L5_2
      L8_2(L9_2, L10_2)
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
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

L16_1.fill_data = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A2_2
  L3_2 = A2_2.findWidget
  L5_2 = "vip_points"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["vip_shop.base_gems_format"]
  L7_2 = A1_2.donate
  L7_2 = L7_2.vip_points
  if not L7_2 then
    L7_2 = A1_2.donate
    L7_2 = L7_2.gems
  end
  L5_2.points = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "item_header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.get_skin_name
  L6_2 = A1_2.skin
  L6_2 = L6_2.id
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.action
  L4_2 = L4_2.def
  L4_2 = L4_2.benefit
  if not L4_2 then
    L4_2 = 1
  end
  if 1 < L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.findWidget
    L7_2 = "x_label_place"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L6_2 = A2_2
    L5_2 = A2_2.findWidget
    L7_2 = "x_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = "x"
    L7_2 = L4_2
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
  L5_2 = L7_1.skin_type_to_color
  L6_2 = A1_2.skin
  L6_2 = L6_2.type
  L5_2 = L5_2(L6_2)
  L7_2 = A2_2
  L6_2 = A2_2.findWidget
  L8_2 = "type"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L8_2 = TRSTR
  L9_2 = "hero_skin."
  L10_2 = L2_1.skin_types
  L10_2 = L10_2._tostring
  L11_2 = A1_2.skin
  L11_2 = L11_2.type
  L10_2 = L10_2[L11_2]
  L11_2 = "_skin"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L7_2 = A2_2
  L6_2 = A2_2.findWidget
  L8_2 = "price_btn"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A2_2
  L7_2 = A2_2.findWidget
  L9_2 = "buyed"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L6_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.actions
  L10_2 = L9_2
  L9_2 = L9_2.get
  L11_2 = A0_2.action_name
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L6_1.instance
  L10_2 = L10_2.model
  L10_2 = L10_2.donate
  L11_2 = A1_2.donate
  L11_2 = L11_2.id
  L10_2 = L10_2[L11_2]
  L11_2 = L10_2
  L10_2 = L10_2.get_purchases_from
  L12_2 = L9_2.start_at
  L10_2 = L10_2(L11_2, L12_2)
  if 0 < L10_2 then
    L6_2.visible = false
    L7_2.visible = true
  else
    L7_2.visible = false
    L6_2.visible = true
    L11_2 = L13_1
    L12_2 = L11_2
    L11_2 = L11_2.get_localized_price
    L13_2 = A1_2.donate
    L11_2 = L11_2(L12_2, L13_2)
    L6_2.caption = L11_2
  end
  L12_2 = A2_2
  L11_2 = A2_2.findWidget
  L13_2 = "skin_descr_info"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L14_1.setup_button_click
  L13_2 = L11_2
  
  function L14_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_skins_popup
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.skins_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L11_2
    L0_3(L1_3, L2_3)
  end
  
  L12_2(L13_2, L14_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_attribs
  L14_2 = A1_2
  L15_2 = A2_2
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_bonus
  L14_2 = A1_2
  L15_2 = A2_2
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = A0_2
  L12_2 = A0_2.load_skin
  L14_2 = A1_2
  L15_2 = A2_2
  L12_2(L13_2, L14_2, L15_2)
end

L16_1.update_cell = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L8_1.skin_unlocks
  L2_2 = L2_2.by_id
  L3_2 = A1_2.skin
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.skins_popup
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "#0fe7ff"
  L5_2 = TRSTR
  L5_2 = L5_2["hero_skin.action_popup"]
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["hero_skin.action_popup"]
  L5_2.line_space = "\n"
  L5_2.color = "#0fe7ff"
  L7_2 = "#ffffff"
  L8_2 = L1_1.int_to_string
  L9_2 = L2_2.price
  L8_2 = L8_2(L9_2)
  L9_2 = TRSTR
  L10_2 = "icon_"
  L11_2 = L2_1.currency
  L12_2 = L2_2.currency
  L11_2 = L11_2[L12_2]
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2.skin_coins = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = A0_2.skins_popup
  L4_2 = L4_2.widget
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = 170
  L7_2 = 95
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
end

L16_1.update_skins_popup = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = 0
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "hero_desc_attribs"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.attrib_names
  L6_2 = A1_2.skin
  L6_2 = L6_2.skin_template_def
  L6_2 = L6_2.levels
  L6_2 = #L6_2
  L7_2 = A1_2.skin
  L7_2 = L7_2.skin_template_def
  L7_2 = L7_2.levels
  L7_2 = L7_2[L6_2]
  L8_2 = ipairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2
    L14_2 = "_INC"
    L13_2 = L13_2 .. L14_2
    L13_2 = L7_2[L13_2]
    if not L13_2 then
      L13_2 = 0
    end
    if 0 < L13_2 then
      L15_2 = L4_2
      L14_2 = L4_2.createWidget
      L16_2 = "TextBox"
      L17_2 = "nx_label_h4"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = 0
      L20_2 = L3_2
      L21_2 = 116
      L22_2 = 11
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2.parse
      L20_2 = "Left Top"
      L19_2 = L19_2(L20_2)
      L20_2 = ""
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L15_2 = MyGUI
      L15_2 = L15_2.Align
      L15_2 = L15_2.parse
      L16_2 = "Center VCenter"
      L15_2 = L15_2(L16_2)
      L14_2.textAlign = L15_2
      L15_2 = L0_1.format
      L16_2 = {}
      L17_2 = TRSTR
      L17_2 = L17_2["hero_skin.attrib_up_to"]
      L18_2 = TRSTR
      L19_2 = "ATTR_"
      L20_2 = L12_2
      L19_2 = L19_2 .. L20_2
      L18_2 = L18_2[L19_2]
      L16_2.attrib_name = L18_2
      L16_2.color = "#ffea70"
      L16_2.value = L13_2
      L16_2.max_value = ""
      L16_2[1] = L17_2
      L15_2 = L15_2(L16_2)
      L14_2.caption = L15_2
      L3_2 = L3_2 + 12
    end
  end
  L8_2 = L4_2.size
  L9_2 = L4_2.position
  L8_2.height = L3_2
  if 12 < L3_2 then
    L10_2 = 122
    if L10_2 then
      goto lbl_78
    end
  end
  L10_2 = 128
  ::lbl_78::
  L9_2.top = L10_2
  L4_2.size = L8_2
  L4_2.position = L9_2
end

L16_1.update_attribs = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_1.skin_currency
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.action_item
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L9_2 = 0
    end
    if 0 < L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = {}
      L12_2.cost = L9_2
      L12_2.currency = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.cost
    L3_3 = A1_3.cost
    if L2_3 == L3_3 then
      L2_3 = L2_1.currency
      L3_3 = A0_3.currency
      L2_3 = L2_3[L3_3]
      L3_3 = L2_1.currency
      L4_3 = A1_3.currency
      L3_3 = L3_3[L4_3]
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.cost
    L3_3 = A1_3.cost
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = ""
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2
    L11_2 = " "
    L12_2 = TRSTR
    L13_2 = "icon_"
    L14_2 = L9_2.currency
    L13_2 = L13_2 .. L14_2
    L12_2 = L12_2[L13_2]
    L13_2 = L1_1.int_to_string
    L14_2 = L9_2.cost
    L13_2 = L13_2(L14_2)
    L4_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
  end
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "bonus"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = L4_2
end

L16_1.update_bonus = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A2_2
  L3_2 = A2_2.findWidget
  L5_2 = "hero_scene_w"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "anim_scene_w"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.skin
  L5_2 = L5_2.type
  L6_2 = L2_1.skin_types
  L6_2 = L6_2.epic
  if L5_2 == L6_2 then
    L5_2 = "purple_glow.nxa"
    if L5_2 then
      goto lbl_17
    end
  end
  L5_2 = "green_glow.nxa"
  ::lbl_17::
  L6_2 = L8_1.skins
  L6_2 = L6_2.by_id
  L7_2 = A1_2.skin
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.skelet
  L8_2 = A2_2
  L7_2 = A2_2.findWidget
  L9_2 = "glow"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.animations
  L8_2 = A1_2.skin
  L8_2 = L8_2.id
  L7_2 = L7_2[L8_2]
  if L7_2 then
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.RemoveThread
    L9_2 = A0_2.animations
    L10_2 = A1_2.skin
    L10_2 = L10_2.id
    L9_2 = L9_2[L10_2]
    L9_2 = L9_2.hero
    L9_2 = L9_2.controller
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.RemoveThread
    L9_2 = A0_2.animations
    L10_2 = A1_2.skin
    L10_2 = L10_2.id
    L9_2 = L9_2[L10_2]
    L9_2 = L9_2.anim
    L9_2 = L9_2.controller
    L7_2(L8_2, L9_2)
  end
  L7_2 = L7_1.get_skelet_fly_tr
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2.height
  L8_2 = L7_2 * L8_2
  L9_2 = L14_1.create_delayed_container
  L10_2 = {}
  L11_2 = {}
  L12_2 = 0
  L13_2 = -50
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.pos = L11_2
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Vector2f
  L12_2 = L3_2.width
  L12_2 = L12_2 * 0.5
  L13_2 = L3_2.height
  L13_2 = L13_2 * 0.85
  L13_2 = L13_2 + L8_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.Translate = L11_2
  L11_2 = L4_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = L6_2
  L12_2.shared = true
  L13_2 = L8_1
  L14_2 = L13_2
  L13_2 = L13_2.get_animations_info
  L15_2 = L6_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.scale
  L13_2 = L13_2 * 0.8
  L12_2.scale = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2.controller
  L12_2(L13_2, L14_2)
  L12_2 = Sandbox
  L12_2 = L12_2.Container
  L12_2 = L12_2()
  L13_2 = L4_1.load_skeleton_animation
  L14_2 = {}
  L14_2.scale = 0.15
  L15_2 = "/images/animations/"
  L16_2 = L5_2
  L15_2 = L15_2 .. L16_2
  L14_2.skelet = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  L14_2 = L11_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Idle"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L13_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Start"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = A0_2.animations
  L15_2 = A1_2.skin
  L15_2 = L15_2.id
  L16_2 = {}
  L16_2.hero = L11_2
  L16_2.anim = L13_2
  L14_2[L15_2] = L16_2
  L4_2.object = L12_2
  L15_2 = L12_2
  L14_2 = L12_2.AddObject
  L16_2 = L13_2.container
  L14_2(L15_2, L16_2)
  L3_2.object = L9_2
  L15_2 = L9_2
  L14_2 = L9_2.AddObject
  L16_2 = L11_2.container
  L14_2(L15_2, L16_2)
end

L16_1.load_skin = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.animations
  L4_2 = A1_2.skin
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = A0_2.animations
    L4_2 = A1_2.skin
    L4_2 = L4_2.id
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.hero
    L4_2 = L8_1.units
    L4_2 = L4_2.by_id
    L5_2 = A1_2.skin
    L5_2 = L5_2.hero_id
    L4_2 = L4_2[L5_2]
    if L3_2 and L4_2 then
      L5_2 = L4_2.tap_preview_anim
      if L5_2 == "" then
        L5_2 = "Cheer"
        if L5_2 then
          goto lbl_28
        end
      end
      L5_2 = L4_2.tap_preview_anim
      ::lbl_28::
      L6_2 = L3_2.controller
      L7_2 = L6_2
      L6_2 = L6_2.StartAnimation
      L8_2 = L5_2
      L9_2 = 1
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = L3_2.controller
      L7_2 = L6_2
      L6_2 = L6_2.AddAnimation
      L8_2 = "Idle"
      L9_2 = 0
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

L16_1.on_hero_click = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A0_2.action_name
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L6_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.donate
  L6_2 = A1_2.donate
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.get_purchases_from
  L7_2 = L4_2.start_at
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.active
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "action not active"
    L8_2 = A0_2.action_name
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  if L5_2 < 1 then
    L7_2 = A0_2
    L6_2 = A0_2.start_thread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      A0_2._lock_close = true
      L0_3 = L11_1.purchas_item_select
      L1_3 = A1_2.donate
      L2_3 = A0_2
      L3_3 = nil
      L4_3 = true
      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
      if L0_3 then
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_data
      L0_3(L1_3)
      A0_2._lock_close = false
    end
    
    L6_2(L7_2, L8_2)
  end
end

L16_1.on_purchase_item = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = A0_2.action
    L2_2 = L2_2.end_at
    L3_2 = L6_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 - L3_2
    if 0 < L2_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "timer_caption"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L9_1.timediff_tostring
      L5_2 = L2_2
      L4_2 = L4_2(L5_2)
      L3_2.caption = L4_2
    else
      L3_2 = A0_2._lock_close
      if not L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      end
    end
  end
end

L16_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skins_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L17_1
return L16_1
