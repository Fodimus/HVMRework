local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.load_ui"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.titans.shop.shop_purchase_titans_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.icon"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L10_1
L14_1 = L14_1(L15_1)
L14_1.name = "shop_purchase_stone_modal"

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/shop/purchase_titan_stone_window.layout"
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_titan_with_stone
  L6_2 = A1_2
  L5_2 = A1_2.get_id
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.hero_def = L3_2
  L3_2 = A0_2.hero_def
  if not L3_2 then
    L3_2 = error
    L4_2 = "unknown titan for stone "
    L5_2 = tostring
    L7_2 = A1_2
    L6_2 = A1_2.get_id
    L6_2, L7_2 = L6_2(L7_2)
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L5_1.get_item_name
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L2_2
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
  L2_2 = L6_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_info
  L2_2(L3_2)
end

L14_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = "icon_"
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_currency_name
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 .. L2_2
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.can_afford
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = ""
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = L5_1.colors
  L2_2 = L2_2.insufficient
  ::lbl_16::
  L3_2 = TRSTR
  L3_2 = L3_2["shop.purchase"]
  L4_2 = " "
  L5_2 = L2_2
  L6_2 = L9_1.int_to_string
  L7_2 = A0_2.item_data
  L8_2 = L7_2
  L7_2 = L7_2.get_price
  L7_2, L8_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "#ffffff"
  L8_2 = TRSTR
  L8_2 = L8_2[L1_2]
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "purchase_one"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
end

L14_1.setup_price = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_items_count
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.get_id
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = nil
  L5_2 = L1_2
  L4_2 = L1_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L1_2
    L4_2 = L1_2.get_stones_for_evolve
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
    if L3_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "description"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["shop.titan.evolution_info"]
      L8_2 = L1_2.stars
      L8_2 = L8_2 + 1
      L6_2.stars = L8_2
      L6_2[1] = L7_2
      L5_2 = L5_2(L6_2)
      L4_2.caption = L5_2
    else
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "description"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = TRSTR
      L5_2 = L5_2["shop.hero.evolution_max"]
      L4_2.caption = L5_2
    end
  else
    L5_2 = L1_2
    L4_2 = L1_2.get_stones_for_open
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "description"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L5_1.get_item_descr
    L6_2 = A0_2.item_data
    L7_2 = L6_2
    L6_2 = L6_2.get_id
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2.caption = L5_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "required_progress"
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    L4_2.progressRange = L3_2
    L5_2 = math
    L5_2 = L5_2.min
    L6_2 = L3_2
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.progressPosition = L5_2
  else
    L4_2.progressRange = 1
    L4_2.progressPosition = 1
  end
  if L3_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["shop.need_stones"]
    L6_2.need = L3_2
    L6_2.current = L2_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_91
    end
  end
  L5_2 = TRSTR
  L5_2 = L5_2["inventory.MAXIMUM"]
  ::lbl_91::
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "need"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L5_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "purchase_one"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L8_1.item_count_limit
  L7_2 = L2_2 < L7_2
  L6_2.stateSelected = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.setup_price
  L6_2(L7_2)
end

L14_1.fill_info = L15_1

function L15_1(A0_2, A1_2)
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
      L2_2 = L11_1[L2_2]
      L3_2 = {}
      L4_2 = A0_2.item_data
      L5_2 = L4_2
      L4_2 = L4_2.get_price
      L4_2 = L4_2(L5_2)
      L3_2.cost = L4_2
      L2_2(L3_2)
      return
    end
    L2_2 = L7_1.purchase_item
    L3_2 = {}
    L4_2 = A0_2.item_data
    L5_2 = L4_2
    L4_2 = L4_2.get_cell_id
    L4_2 = L4_2(L5_2)
    L3_2.item_id = L4_2
    L4_2 = A0_2.item_data
    L5_2 = L4_2
    L4_2 = L4_2.get_shop
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L4_2 = L4_2.get_category
    L4_2 = L4_2(L5_2)
    L3_2.category = L4_2
    L4_2 = A0_2.item_data
    L5_2 = L4_2
    L4_2 = L4_2.get_shop
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L4_2 = L4_2.get_id
    L4_2 = L4_2(L5_2)
    L3_2.shop_id = L4_2
    L2_2 = L2_2(L3_2)
    L3_2 = L4_1.instance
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
      L4_2 = L5_1.stat_rewards
      L5_2 = L2_2.rewards
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.spent
      L6_2 = {}
      L7_2 = L8_1.currency
      L7_2 = L7_2._tostring
      L8_2 = L2_2.currency
      L7_2 = L7_2[L8_2]
      L6_2.currency = L7_2
      L7_2 = L2_2.spent_currency
      L6_2.amount = L7_2
      L6_2.mechanics = L3_2
      L7_2 = L4_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.user
      L7_2 = L7_2.resources
      L8_2 = L8_1.currency
      L8_2 = L8_2._tostring
      L9_2 = L2_2.currency
      L8_2 = L8_2[L9_2]
      L7_2 = L7_2[L8_2]
      L6_2.value = L7_2
      L4_2(L5_2, L6_2)
      A0_2.purchased = true
    end
    L4_2 = A0_2
    L3_2 = A0_2.fill_info
    L3_2(L4_2)
    L3_2 = A0_2.item_data
    L4_2 = L3_2
    L3_2 = L3_2.is_out_of_stock
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.close
      L5_2 = {}
      L6_2 = A0_2.purchased
      if L6_2 then
        L6_2 = "purchase_item"
        if L6_2 then
          goto lbl_96
        end
      end
      L6_2 = nil
      ::lbl_96::
      L5_2.sound = L6_2
      L3_2(L4_2, L5_2)
    else
      L3_2 = L12_1.animate_widget
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "item_container"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = nil
      L6_2 = 1.2
      L3_2(L4_2, L5_2, L6_2)
    end
  else
    L2_2 = A0_2.popup
    if not L2_2 then
      L2_2 = L13_1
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

L14_1.on_purchase_one_MouseButtonClick = L15_1
return L14_1
