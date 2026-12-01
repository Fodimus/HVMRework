local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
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
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.shop.shop_purchase_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.icon"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L11_1
L15_1 = L15_1(L16_1)
L15_1.name = "shop_purchase_stone_modal"

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L15_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/shop/purchase_stone_window.layout"
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_with_stone
  L6_2 = A1_2
  L5_2 = A1_2.get_id
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.hero_def = L3_2
  L3_2 = A0_2.hero_def
  if not L3_2 then
    L3_2 = error
    L4_2 = "unknown hero for stone "
    L5_2 = tostring
    L7_2 = A1_2
    L6_2 = A1_2.get_id
    L6_2, L7_2 = L6_2(L7_2)
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
end

L15_1._init = L16_1

function L16_1(A0_2)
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
  L2_2 = L7_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_info
  L2_2(L3_2)
end

L15_1.setup_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L6_2 = L10_1.int_to_string
  L7_2 = A0_2.item_data
  L8_2 = L7_2
  L7_2 = L7_2.get_price
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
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
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.can_afford
  L6_2 = true
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = ""
    if L4_2 then
      goto lbl_45
      L2_2 = L4_2 or L2_2
    end
  end
  L4_2 = L5_1.colors
  L2_2 = L4_2.insufficient
  ::lbl_45::
  L4_2 = TRSTR
  L4_2 = L4_2["shop.purchase_all"]
  L5_2 = " "
  L6_2 = L2_2
  L7_2 = L10_1.int_to_string
  L8_2 = A0_2.item_data
  L9_2 = L8_2
  L8_2 = L8_2.get_price
  L10_2 = true
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = "#ffffff"
  L9_2 = TRSTR
  L9_2 = L9_2[L1_2]
  L3_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "purchase_all"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
end

L15_1.setup_price = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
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
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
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
      L7_2 = L7_2["shop.hero.evolution_info"]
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
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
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
  L6_2 = A0_2.item_data
  L7_2 = L6_2
  L6_2 = L6_2.get_remaining_buy_count
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "available"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["shop.remain_count"]
  L9_2.count = L6_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "purchase_one"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L9_1.item_count_limit
  L8_2 = L2_2 < L8_2
  L7_2.stateSelected = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "purchase_all"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L2_2 + L6_2
  L9_2 = L9_1.item_count_limit
  L8_2 = L8_2 <= L9_2
  L7_2.stateSelected = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.setup_price
  L7_2(L8_2)
end

L15_1.fill_info = L16_1

function L16_1(A0_2, A1_2)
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
      L2_2 = L12_1[L2_2]
      L3_2 = {}
      L4_2 = A0_2.item_data
      L5_2 = L4_2
      L4_2 = L4_2.get_price
      L4_2 = L4_2(L5_2)
      L3_2.cost = L4_2
      L2_2(L3_2)
      return
    end
    L2_2 = L8_1.purchase_item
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
      L7_2 = L9_1.currency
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
      L8_2 = L9_1.currency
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
      L3_2 = L13_1.animate_widget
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

L15_1.on_purchase_one_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.item_data
    L3_2 = L2_2
    L2_2 = L2_2.can_afford
    L4_2 = true
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L2_2 = "need_more_"
      L3_2 = A0_2.item_data
      L4_2 = L3_2
      L3_2 = L3_2.get_currency_name
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L2_2 = L12_1[L2_2]
      L3_2 = {}
      L4_2 = A0_2.item_data
      L5_2 = L4_2
      L4_2 = L4_2.get_price
      L6_2 = true
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.cost = L4_2
      L2_2(L3_2)
      return
    end
    L2_2 = L8_1.purchase_item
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
    L3_2.buy_all = true
    L2_2 = L2_2(L3_2)
    L3_2 = L4_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = L5_1.stat_rewards
      L4_2 = L2_2.rewards
      L5_2 = {}
      L6_2 = "shop"
      L7_2 = A0_2.category
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L6_2 = "buy"
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = application
      L3_2 = L3_2.stat
      L4_2 = L3_2
      L3_2 = L3_2.spent
      L5_2 = {}
      L6_2 = L9_1.currency
      L6_2 = L6_2._tostring
      L7_2 = L2_2.currency
      L6_2 = L6_2[L7_2]
      L5_2.currency = L6_2
      L6_2 = L2_2.spent_currency
      L5_2.amount = L6_2
      L5_2.put = "buy"
      L6_2 = {}
      L7_2 = "shop"
      L8_2 = A0_2.category
      L6_2.k1 = L8_2
      L6_2[1] = L7_2
      L5_2.mechanics = L6_2
      L6_2 = L4_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.user
      L6_2 = L6_2.resources
      L7_2 = L9_1.currency
      L7_2 = L7_2._tostring
      L8_2 = L2_2.currency
      L7_2 = L7_2[L8_2]
      L6_2 = L6_2[L7_2]
      L5_2.value = L6_2
      L3_2(L4_2, L5_2)
      A0_2.purchased = true
    end
    L4_2 = A0_2
    L3_2 = A0_2.close
    L5_2 = {}
    L6_2 = A0_2.purchased
    if L6_2 then
      L6_2 = "purchase_item"
      if L6_2 then
        goto lbl_97
      end
    end
    L6_2 = nil
    ::lbl_97::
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
    L5_2 = L5_2["shop.purchase.popup.after_buy_limit"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L15_1.on_purchase_all_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L16_1
return L15_1
