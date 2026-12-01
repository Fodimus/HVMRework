local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.load_ui"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.attribs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.hero_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.item_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.string"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.actions"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "shop_purchase_modal"
L16_1.parent_visible = true

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L16_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/shop/purchase_window.layout"
  L3_2 = L6_1.instance
  L5_2 = A0_2
  L4_2 = A0_2.init_item_data
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A2_2.category
  A0_2.category = L4_2
  A0_2.shop_model = A2_2
  L4_2 = L2_1.markets
  L4_2 = L4_2.by_name
  L5_2 = A0_2.category
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = L4_2.open_time
    if L5_2 ~= nil then
      L5_2 = L4_2.open_time
      if L5_2 ~= 0 then
        L5_2 = L4_2.summon_price
        if not L5_2 then
          goto lbl_43
        end
        L5_2 = L4_2.summon_price
        L5_2 = L5_2 ~= 0
      end
    end
    ::lbl_43::
    A0_2.skip_time_check = L5_2
  else
    A0_2.skip_time_check = true
  end
  A0_2.time = 1
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.markets
  L1_2 = L1_2.by_name
  L2_2 = A0_2.category
  L1_2 = L1_2[L2_2]
  return L1_2
end

L16_1.get_shop_def = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.item_data = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_count
  L2_2 = L2_2(L3_2)
  A0_2.item_amount = L2_2
end

L16_1.init_item_data = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.skip_time_check
  if L2_2 then
    return
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  if 1 < L2_2 then
    L2_2 = 0
    L3_2 = L6_1.instance
    L4_2 = A0_2.shop_model
    L5_2 = L4_2
    L4_2 = L4_2.lost_time
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2, L7_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 <= 0 then
      L5_2 = A0_2
      L4_2 = A0_2.close
      L4_2(L5_2)
    end
  end
  A0_2.time = L2_2
end

L16_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_price
  L1_2(L2_2)
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.item_data
  L2_2 = L1_2
  L1_2 = L1_2.can_afford
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = ""
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = L7_1.colors
  L1_2 = L1_2.insufficient
  ::lbl_11::
  L2_2 = "icon_"
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_currency_name
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 .. L3_2
  L3_2 = L1_2
  L4_2 = L13_1.int_to_string
  L5_2 = A0_2.item_data
  L6_2 = L5_2
  L5_2 = L5_2.get_price
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "#ffffff"
  L6_2 = TRSTR
  L6_2 = L6_2[L2_2]
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "purchase"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
end

L16_1.setup_price = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.get_item_name
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_id
  L2_2, L3_2 = L2_2(L3_2)
  return L1_2(L2_2, L3_2)
end

L16_1.get_item_name = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_id
  L2_2 = L2_2(L3_2)
  L1_2.id = L2_2
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_amount_per_purchase
  L2_2 = L2_2(L3_2)
  L1_2.amount = L2_2
  L2_2 = L10_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L16_1.setup_item = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.get_heroes_for_item
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_heroes
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "need_for_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L3_2 = L2_2.size
    L3_2 = L3_2.height
    L3_2 = L3_2 + 15
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "purchase_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.position
    L6_2 = L5_2.top
    L6_2 = L6_2 - L3_2
    L5_2.top = L6_2
    L4_2.position = L5_2
    L4_2 = A0_2.root
    L4_2 = L4_2.size
    L5_2 = L4_2.height
    L5_2 = L5_2 - L3_2
    L4_2.height = L5_2
    L5_2 = A0_2.root
    L5_2.size = L4_2
    L6_2 = A0_2
    L5_2 = A0_2.center_root
    L5_2(L6_2)
  end
end

L16_1.setup_heroes = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_items_count
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L16_1.get_current_count = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L3_2 = A0_2
  L2_2 = A0_2.get_item_name
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_item
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_current_count
  L1_2 = L1_2(L2_2)
  L2_2 = TRSTR
  L2_2 = L2_2["shop.purchase.buy"]
  L3_2 = " "
  L4_2 = L13_1.int_to_string
  L5_2 = A0_2.item_data
  L6_2 = L5_2
  L5_2 = L5_2.get_amount_per_purchase
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "available"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "purchase"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L12_1.item_count_limit
  L4_2 = L1_2 < L4_2
  L3_2.stateSelected = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_price
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_info
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_heroes
  L3_2(L4_2)
end

L16_1.setup_window = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L9_1.fill_heroes
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L16_1.fill_heroes = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "improve_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.category
  L5_2 = L12_1.item_category_types
  L5_2 = L5_2.parts
  if L4_2 ~= L5_2 then
    L4_2 = L3_2.category
    L5_2 = L12_1.item_category_types
    L5_2 = L5_2.fragment
    if L4_2 ~= L5_2 then
      L4_2 = L3_2.category
      L5_2 = L12_1.item_category_types
      L5_2 = L5_2.synthetics
      if L4_2 ~= L5_2 then
        L4_2 = L3_2.category
        L5_2 = L12_1.item_category_types
        L5_2 = L5_2.reel
        if L4_2 ~= L5_2 then
          goto lbl_45
        end
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.create_text
  L6_2 = 4
  L7_2 = L2_2
  L8_2 = 216
  L9_2 = 14
  L10_2 = "hero_label"
  L11_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = TRSTR
  L5_2 = L5_2.NEEDS_HERO_LEVEL
  L6_2 = " #5cc6ff"
  L7_2 = L3_2.level
  L8_2 = "#ffffff"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.caption = L5_2
  L2_2 = L2_2 + 14
  ::lbl_45::
  L5_2 = A0_2
  L4_2 = A0_2.create_text
  L6_2 = 4
  L7_2 = L2_2
  L8_2 = 216
  L9_2 = 14
  L10_2 = "available_label"
  L11_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = TRSTR
  L5_2 = L5_2["shop.available"]
  L6_2 = " #5cc6ff"
  L7_2 = A0_2.item_amount
  L8_2 = "#ffffff"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.caption = L5_2
  L2_2 = L2_2 + 14
  L5_2 = L3_2.category
  L6_2 = L12_1.item_category_types
  L6_2 = L6_2.fragment
  if L5_2 == L6_2 then
    L5_2 = L2_1
    L6_2 = L5_2
    L5_2 = L5_2.get_fragment_crafts
    L7_2 = A0_2.item_data
    L8_2 = L7_2
    L7_2 = L7_2.get_id
    L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    if L5_2 then
      L6_2 = L5_2[1]
      if L6_2 then
        L6_2 = L2_1.craft
        L6_2 = L6_2.by_item_id
        L7_2 = L5_2[1]
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.components
        L6_2 = L6_2[1]
        L7_2 = L4_2.caption
        L8_2 = "#5cc6ff/"
        L9_2 = L6_2.count
        L7_2 = L7_2 .. L8_2 .. L9_2
        L4_2.caption = L7_2
      end
    end
  end
  return L2_2
end

L16_1.create_info_caption = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.item_data
  L2_2 = L1_2
  L1_2 = L1_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "improve_list"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_info_caption
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.category
  L5_2 = L12_1.item_category_types
  L5_2 = L5_2.parts
  if L4_2 ~= L5_2 then
    L4_2 = L1_2.category
    L5_2 = L12_1.item_category_types
    L5_2 = L5_2.synthetics
    if L4_2 ~= L5_2 then
      goto lbl_73
    end
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.create_text
    L12_2 = 4
    L13_2 = L3_2 + 4
    L14_2 = L8_2 - 1
    L14_2 = L14_2 * 14
    L13_2 = L13_2 + L14_2
    L14_2 = 216
    L15_2 = 14
    L16_2 = "improvement_label_"
    L17_2 = L8_2
    L16_2 = L16_2 .. L17_2
    L17_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L11_2 = L7_1.colors
    L11_2 = L11_2.attrib_base
    L12_2 = " +"
    L13_2 = L13_1.int_to_string
    L14_2 = L9_2.base
    L13_2 = L13_2(L14_2)
    L11_2 = L11_2 .. L12_2 .. L13_2
    L12_2 = L9_2.add
    if L12_2 ~= 0 then
      L12_2 = L7_1.colors
      L12_2 = L12_2.attrib_base
      L13_2 = "+"
      L14_2 = L13_1.int_to_string
      L15_2 = L9_2.base
      L14_2 = L14_2(L15_2)
      L15_2 = L7_1.colors
      L15_2 = L15_2.attrib_add
      L16_2 = "+"
      L17_2 = L13_1.int_to_string
      L18_2 = L9_2.add
      L17_2 = L17_2(L18_2)
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
      L11_2.caption = L12_2
    end
    L12_2 = L9_2.name
    L13_2 = L11_2
    L12_2 = L12_2 .. L13_2
    L10_2.caption = L12_2
  end
  L5_2 = #L4_2
  L5_2 = L5_2 * 14
  L5_2 = L3_2 + L5_2
  L3_2 = L5_2 + 8
  goto lbl_102
  ::lbl_73::
  L5_2 = L2_2
  L4_2 = L2_2.createWidget
  L6_2 = "TextWidget"
  L7_2 = "nx_label_text10"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = 4
  L10_2 = L3_2 + 4
  L11_2 = 216
  L12_2 = 20
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Align
  L9_2 = L9_2()
  L10_2 = widget_name
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L7_1.get_item_descr
  L6_2 = A0_2.item_data
  L7_2 = L6_2
  L6_2 = L6_2.get_id
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L4_2.caption = L5_2
  L5_2 = L4_2.textSize
  L3_2 = L5_2.height
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.width
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  ::lbl_102::
  L4_2 = L2_2.canvasSize
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = L4_2.height
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.height = L5_2
  L2_2.canvasSize = L4_2
end

L16_1.fill_info = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L8_2 = A6_2
  L7_2 = A6_2.createWidget
  L9_2 = "TextBox"
  L10_2 = "nx_label_h3"
  L11_2 = MyGUI
  L11_2 = L11_2.IntCoord
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = A3_2
  L15_2 = A4_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.Align
  L12_2 = L12_2()
  L13_2 = A5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L7_2
  L8_2 = L7_2.setProperty
  L10_2 = "TextAlign"
  L11_2 = "Left VCenter"
  L8_2(L9_2, L10_2, L11_2)
  return L7_2
end

L16_1.create_text = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1.purchase_item
  L2_2 = {}
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_cell_id
  L3_2 = L3_2(L4_2)
  L2_2.item_id = L3_2
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_shop
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_category
  L3_2 = L3_2(L4_2)
  L2_2.category = L3_2
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_shop
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2 = L3_2(L4_2)
  L2_2.shop_id = L3_2
  return L1_2(L2_2)
end

L16_1.create_command = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.item_data
    L3_2 = L2_2
    L2_2 = L2_2.can_afford
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = "need_more_"
      L3_2 = A0_2.item_data
      L4_2 = L3_2
      L3_2 = L3_2.get_currency_name
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L2_2 = L15_1[L2_2]
      L3_2 = {}
      L4_2 = A0_2.item_data
      L5_2 = L4_2
      L4_2 = L4_2.get_price
      L4_2 = L4_2(L5_2)
      L3_2.cost = L4_2
      L2_2(L3_2)
      return
    end
    L3_2 = A0_2
    L2_2 = A0_2.create_command
    L2_2 = L2_2(L3_2)
    L3_2 = L6_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = {}
      L4_2 = "shop"
      L5_2 = A0_2.category
      L3_2.k1 = L5_2
      L3_2[1] = L4_2
      L4_2 = L7_1.stat_rewards
      L5_2 = L2_2.rewards
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.spent
      L6_2 = {}
      L7_2 = L12_1.currency
      L7_2 = L7_2._tostring
      L8_2 = L2_2.currency
      L7_2 = L7_2[L8_2]
      L6_2.currency = L7_2
      L7_2 = L2_2.spent_currency
      L6_2.amount = L7_2
      L6_2.mechanics = L3_2
      L7_2 = L6_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.user
      L7_2 = L7_2.resources
      L8_2 = L12_1.currency
      L8_2 = L8_2._tostring
      L9_2 = L2_2.currency
      L8_2 = L8_2[L9_2]
      L7_2 = L7_2[L8_2]
      L6_2.value = L7_2
      L4_2(L5_2, L6_2)
      A0_2.purchased = true
    end
    L4_2 = A0_2
    L3_2 = A0_2.close
    L5_2 = {}
    L6_2 = A0_2.purchased
    if L6_2 then
      L6_2 = "purchase_item"
      if L6_2 then
        goto lbl_72
      end
    end
    L6_2 = nil
    ::lbl_72::
    L5_2.sound = L6_2
    L3_2(L4_2, L5_2)
  else
    L2_2 = A0_2.popup
    if not L2_2 then
      L2_2 = L14_1
      L3_2 = MyGUI
      L3_2 = L3_2.LayoutManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.loadLayout
      L5_2 = "ui/common/baloon_title.layout"
      L6_2 = ""
      L7_2 = A0_2.root
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = L3_2[1]
      L2_2 = L2_2(L3_2)
      A0_2.popup = L2_2
    end
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["shop.purchase.popup.item_limit"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L16_1.on_purchase_MouseButtonClick = L17_1
return L16_1
