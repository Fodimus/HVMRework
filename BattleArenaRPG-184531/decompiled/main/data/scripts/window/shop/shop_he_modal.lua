local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.shop.shop_base_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.vip.vip_shop_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.actions.hero_event.shop_cell_item"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.actions.hero_event.shop_cell_resourse"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.actions.hero_event.shop_cell_skillpoints"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L4_1
L12_1 = L12_1(L13_1)
L12_1.name = "shop_he_modal"

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "hero_event"
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/shop/he_market_window.layout"
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.register_resource_ui
  L3_2 = "add_coins_label_button"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.coins_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.register_resource_ui
  L3_2 = "add_gems_label_button"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_coins_label
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L2_2 = L2_2["shop.name.hero_event"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "resource_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "add_coins_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.left
  L6_2 = 3
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.scene
  if L1_2 then
    L1_2 = A0_2.scene
    L1_2 = L1_2.he_coins_label
    if L1_2 then
      goto lbl_9
    end
  end
  L1_2 = nil
  ::lbl_9::
  if L1_2 then
    L2_2 = pairs
    L3_2 = L1_2._lockers
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = L5_2
      L7_2 = L5_2.free
      L7_2(L8_2)
    end
  end
end

L12_1.check_coins_label = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L12_1.on_show_modal = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.update_window
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.update_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_next_refresh_time
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.timestamp_to_time
  L6_2 = application
  L6_2 = L6_2.app
  L6_2 = L6_2.UTCOffset
  L6_2 = L4_2 + L6_2
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.timestamp_to_time
  L7_2 = application
  L7_2 = L7_2.app
  L7_2 = L7_2.UTCOffset
  L7_2 = L3_2 + L7_2
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.minutes
  if L7_2 < 10 then
    L8_2 = "0"
    L9_2 = L7_2
    L7_2 = L8_2 .. L9_2
  end
  L8_2 = TRSTR
  L8_2 = L8_2["shop.today"]
  L9_2 = L6_2.day_of_week
  L10_2 = L5_2.day_of_week
  if L9_2 ~= L10_2 then
    L9_2 = TRSTR
    L8_2 = L9_2["shop.tomorrow"]
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "refresh_label"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["shop.refresh_at_format"]
  L11_2.day = L8_2
  L13_2 = L5_2.hours
  L11_2.hh = L13_2
  L11_2.mm = L7_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L10_2 = A0_2
  L9_2 = A0_2.setup_refresh
  L9_2(L10_2)
end

L12_1.setup_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.hero_event_shop_slots
  L1_2 = L1_2.by_type
  L2_2 = A0_2.slot_type
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.variants
    L2_2 = L2_2.by_id
    L3_2 = A0_2.variant_id
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = L2_2.show_priority
      if not L3_2 then
        L3_2 = 100500
      end
      return L3_2
    end
  end
  L2_2 = 100500
  return L2_2
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.items
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_3._priority
    L3_3 = A1_3._priority
    if L2_3 == L3_3 then
      L4_3 = A0_3.item
      L5_3 = L4_3
      L4_3 = L4_3.get_id
      L4_3 = L4_3(L5_3)
      L5_3 = A1_3.item
      L6_3 = L5_3
      L5_3 = L5_3.get_id
      L5_3 = L5_3(L6_3)
      L6_3 = L4_3 < L5_3
      return L6_3
    else
      L4_3 = L2_3 < L3_3
      return L4_3
    end
  end
  
  L1_2(L2_2, L3_2)
end

L12_1.sort_items = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.he_coins
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["he_coins.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_add_coins_label_button_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L12_1.on_add_gems_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gems_MouseButtonClick
  L1_2(L2_2)
end

L12_1.on_add_gems_label_button_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L12_1.on_close_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2
  L3_2 = A2_2.get_type
  L3_2 = L3_2(L4_2)
  L4_2 = L10_1.get_reward_icon
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L8_1
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = L13_1
    L7_2 = A2_2
    L6_2 = L6_2(L7_2)
    L5_2._priority = L6_2
    return L5_2
  else
    L5_2 = L3_1.reward_type
    L5_2 = L5_2.item
    if L3_2 == L5_2 then
      L5_2 = L7_1
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A0_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L5_2._layout = "item_cell"
      L6_2 = L13_1
      L7_2 = A2_2
      L6_2 = L6_2(L7_2)
      L5_2._priority = L6_2
      return L5_2
    else
      L5_2 = L3_1.extra_reward_type
      L5_2 = L5_2.skillpoints
      if L3_2 == L5_2 then
        L5_2 = L9_1
        L6_2 = A1_2
        L7_2 = A2_2
        L8_2 = A0_2
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L6_2 = L13_1
        L7_2 = A2_2
        L6_2 = L6_2(L7_2)
        L5_2._priority = L6_2
        return L5_2
      end
    end
  end
end

L12_1.create_item = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L11_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.show_popup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L14_1
return L12_1
