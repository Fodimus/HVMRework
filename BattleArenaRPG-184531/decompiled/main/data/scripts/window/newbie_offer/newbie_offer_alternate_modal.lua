local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.iap"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.item_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.time"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.string"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "choose_side_modal"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._time = 0
  A0_2.layout = "ui/newbie_offer/newbie_offer_alternate_window.layout"
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L14_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/calendar/day_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.create_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_widgets
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_widgets
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_skin
  L1_2(L2_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_widgets
  L1_2(L2_2)
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  A0_2._items = L1_2
  L1_2 = L6_1.newbie_alternate_subscription
  L1_2 = L1_2.by_id_sorted
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2._items
    L9_2 = {}
    L9_2.def = L6_2
    L7_2(L8_2, L9_2)
  end
end

L15_1.create_items = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2._items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.update_sub
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "completed"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.newbie_alternate_subscriptions
  L2_2 = L2_2.info
  L2_2 = L2_2.skin_taken
  L2_2 = L2_2 == 1
  L1_2.visible = L2_2
end

L15_1.update_widgets = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "subscriptions"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = 6
  L4_2 = 110
  L5_2 = ipairs
  L6_2 = A0_2._items
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/newbie_offer/sub_new_cell.layout"
    L13_2 = ""
    L14_2 = L1_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = {}
    L12_2 = L2_2
    L13_2 = 0
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.position = L11_2
    L9_2.widget = L10_2
    L11_2 = L2_2 + L4_2
    L2_2 = L11_2 + L3_2
  end
end

L15_1.create_widgets = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.newbie_offer_alternate
  L5_2 = L2_2.model
  L5_2 = L5_2.newbie_alternate_subscriptions
  L6_2 = L5_2
  L5_2 = L5_2.get_subscription
  L7_2 = A1_2.def
  L7_2 = L7_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.was_bought
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.sub_rewards
  L9_2 = A1_2.def
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2.first_amount
  if not L9_2 then
    L9_2 = L7_2.amount
  end
  L10_2 = A1_2.def
  L10_2 = L10_2.day_count
  L10_2 = L10_2 - 1
  L11_2 = L7_2.amount
  L10_2 = L10_2 * L11_2
  L9_2 = L9_2 + L10_2
  L10_2 = L8_2.first_amount
  if not L10_2 then
    L10_2 = L8_2.amount
  end
  L11_2 = A1_2.def
  L11_2 = L11_2.day_count
  L11_2 = L11_2 - 1
  L12_2 = L8_2.amount
  L11_2 = L11_2 * L12_2
  L10_2 = L10_2 + L11_2
  L11_2 = A1_2.widget
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "buy"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A1_2.widget
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "benefit"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A1_2.widget
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "x_label"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A1_2.widget
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "x_label_place"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A1_2.widget
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "vip_points"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = A1_2.widget
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "title"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A1_2.widget
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "gems"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = A1_2.widget
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "stars"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = A1_2.widget
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "progress_container"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = A1_2.widget
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "all_rewards"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = true
  L14_2.visible = false
  L12_2.visible = false
  L16_2.visible = false
  L18_2.visible = false
  L15_2.visible = false
  L11_2.visible = false
  L19_2.visible = false
  L20_2.visible = false
  L22_2 = {}
  L23_2 = L15_2.position
  L23_2 = L23_2.left
  L24_2 = 144
  L22_2[1] = L23_2
  L22_2[2] = L24_2
  L15_2.position = L22_2
  L22_2 = {}
  L23_2 = L16_2.position
  L23_2 = L23_2.left
  L24_2 = 14
  L22_2[1] = L23_2
  L22_2[2] = L24_2
  L16_2.position = L22_2
  L23_2 = L16_2
  L22_2 = L16_2.setProperty
  L24_2 = "FontName"
  L25_2 = "ng_main_12"
  L22_2(L23_2, L24_2, L25_2)
  if not L6_2 then
    L23_2 = L16_2
    L22_2 = L16_2.setProperty
    L24_2 = "FontName"
    L25_2 = "ng_main_10"
    L22_2(L23_2, L24_2, L25_2)
    L22_2 = {}
    L23_2 = L16_2.position
    L23_2 = L23_2.left
    L24_2 = 24
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L16_2.position = L22_2
    L22_2 = "x"
    L23_2 = A1_2.def
    L23_2 = L23_2.benefit
    L23_2 = L23_2 / 100
    L22_2 = L22_2 .. L23_2
    L13_2.caption = L22_2
    L22_2 = L0_1.format
    L23_2 = {}
    L24_2 = TRSTR
    L24_2 = L24_2["newbie_offer.benefit"]
    L25_2 = A1_2.def
    L25_2 = L25_2.benefit
    L23_2.count = L25_2
    L23_2[1] = L24_2
    L22_2 = L22_2(L23_2)
    L12_2.caption = L22_2
    L22_2 = L0_1.format
    L23_2 = {}
    L24_2 = TRSTR
    L24_2 = L24_2["newbie_offer.future_reward"]
    L25_2 = A1_2.def
    L25_2 = L25_2.day_count
    L23_2.amount = L25_2
    L23_2[1] = L24_2
    L22_2 = L22_2(L23_2)
    L16_2.caption = L22_2
    L23_2 = L11_2
    L22_2 = L11_2.changeWidgetSkin
    L24_2 = "nx_common_gold_button"
    L22_2(L23_2, L24_2)
    L22_2 = L2_1
    L23_2 = L22_2
    L22_2 = L22_2.get_localized_price
    L24_2 = A1_2.def
    L24_2 = L24_2.donate
    L22_2 = L22_2(L23_2, L24_2)
    L11_2.caption = L22_2
    L22_2 = L0_1.format
    L23_2 = {}
    L24_2 = TRSTR
    L24_2 = L24_2["high_hero_packs.item.text"]
    L25_2 = A1_2.def
    L25_2 = L25_2.stars
    L23_2.stars_count = L25_2
    L23_2[1] = L24_2
    L22_2 = L22_2(L23_2)
    L18_2.caption = L22_2
    L22_2 = L0_1.format
    L23_2 = {}
    L24_2 = TRSTR
    L24_2 = L24_2["vip_shop.base_gems_format"]
    L25_2 = A1_2.def
    L25_2 = L25_2.donate
    L25_2 = L25_2.vip_points
    if not L25_2 then
      L25_2 = A1_2.def
      L25_2 = L25_2.donate
      L25_2 = L25_2.gems
    end
    L23_2.points = L25_2
    L23_2[1] = L24_2
    L22_2 = L22_2(L23_2)
    L15_2.caption = L22_2
    L12_2.visible = true
    L14_2.visible = true
    L18_2.visible = true
    L15_2.visible = true
    L11_2.visible = true
    L16_2.visible = true
  else
    L23_2 = L5_2
    L22_2 = L5_2.daily_rewards_period
    L22_2 = L22_2(L23_2)
    if not L22_2 then
      L16_2.visible = false
      L20_2.visible = true
      L21_2 = false
    else
      L23_2 = L5_2
      L22_2 = L5_2.daily_reward_available
      L24_2 = L3_2
      L22_2 = L22_2(L23_2, L24_2)
      if L22_2 then
        L22_2 = TRSTR
        L22_2 = L22_2["newbie_subscription.reward_available"]
        L16_2.caption = L22_2
        L11_2.visible = true
        L23_2 = L11_2
        L22_2 = L11_2.changeWidgetSkin
        L24_2 = "nx_common_green_button"
        L22_2(L23_2, L24_2)
        L22_2 = TRSTR
        L22_2 = L22_2["spaceport.complete_button"]
        L11_2.caption = L22_2
      else
        L22_2 = TRSTR
        L22_2 = L22_2["newbie_subscription.reward_tomorrow"]
        L16_2.caption = L22_2
        L22_2 = {}
        L23_2 = L15_2.position
        L23_2 = L23_2.left
        L24_2 = 127
        L22_2[1] = L23_2
        L22_2[2] = L24_2
        L15_2.position = L22_2
        L19_2.visible = true
        L23_2 = L19_2
        L22_2 = L19_2.findWidget
        L24_2 = "tomorrow"
        L22_2 = L22_2(L23_2, L24_2)
        L23_2 = TRSTR
        L23_2 = L23_2["vip_shop.next_reward_after"]
        L22_2.caption = L23_2
        L23_2 = L19_2
        L22_2 = L19_2.findWidget
        L24_2 = "progress"
        L22_2 = L22_2(L23_2, L24_2)
        L24_2 = L5_2
        L23_2 = L5_2.daily_reward_available_in
        L25_2 = L3_2
        L23_2 = L23_2(L24_2, L25_2)
        L22_2.progressRange = 86400
        L24_2 = 86400 - L23_2
        L22_2.progressPosition = L24_2
        L25_2 = L19_2
        L24_2 = L19_2.findWidget
        L26_2 = "progress_label"
        L24_2 = L24_2(L25_2, L26_2)
        L25_2 = L12_1.timediff_tostring
        L26_2 = L23_2
        L25_2 = L25_2(L26_2)
        L24_2.caption = L25_2
      end
      L16_2.visible = true
      L15_2.visible = true
      L22_2 = L0_1.format
      L23_2 = {}
      L24_2 = TRSTR
      L24_2 = L24_2["newbie_subscription.days_left"]
      L25_2 = " "
      L27_2 = L5_2
      L26_2 = L5_2.reward_remainder
      L26_2 = L26_2(L27_2)
      L25_2 = L25_2 .. L26_2
      L23_2.amount = L25_2
      L23_2[1] = L24_2
      L22_2 = L22_2(L23_2)
      L15_2.caption = L22_2
      L23_2 = L5_2
      L22_2 = L5_2.is_first_reward
      L22_2 = L22_2(L23_2)
      if L22_2 then
        L22_2 = L7_2.first_amount
        if L22_2 then
          goto lbl_264
          L9_2 = L22_2 or L9_2
        end
        L22_2 = L7_2.amount
        if L22_2 then
          goto lbl_264
          L9_2 = L22_2 or L9_2
        end
      end
      L9_2 = L7_2.amount
      ::lbl_264::
      L23_2 = L5_2
      L22_2 = L5_2.is_first_reward
      L22_2 = L22_2(L23_2)
      if L22_2 then
        L22_2 = L8_2.first_amount
        if L22_2 then
          goto lbl_275
          L10_2 = L22_2 or L10_2
        end
        L22_2 = L8_2.amount
        if L22_2 then
          goto lbl_275
          L10_2 = L22_2 or L10_2
        end
      end
      L10_2 = L8_2.amount
    end
  end
  ::lbl_275::
  L22_2 = L13_1.int_to_string
  L23_2 = L9_2
  L22_2 = L22_2(L23_2)
  L23_2 = TRSTR
  L23_2 = L23_2.icon_gems
  L22_2 = L22_2 .. L23_2
  L17_2.caption = L22_2
  L22_2 = A1_2.widget
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "hero_container"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = L11_1.fill_layout
  L24_2 = L22_2
  L25_2 = {}
  L26_2 = L4_2.soul_stone
  L25_2.id = L26_2
  L25_2.amount = L10_2
  L26_2 = not L21_2
  L23_2(L24_2, L25_2, L26_2)
  L23_2 = A1_2.widget
  L24_2 = L23_2
  L23_2 = L23_2.findWidget
  L25_2 = "hero_click"
  L23_2 = L23_2(L24_2, L25_2)
  L24_2 = L7_1.setup_button_click
  L25_2 = L23_2
  
  function L26_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = L23_2
    L3_3 = {}
    L4_3 = L5_1.reward_type
    L4_3 = L4_3.item
    L3_3.reward_type = L4_3
    L4_3 = L4_2.soul_stone
    L3_3.reward_id = L4_3
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L24_2(L25_2, L26_2)
  L24_2 = L7_1.setup_button_click
  L25_2 = L11_2
  
  function L26_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.subscription_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L24_2(L25_2, L26_2)
  L24_2 = A1_2.widget
  L24_2.enabled = L21_2
end

L15_1.update_sub = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.newbie_offer_alternate
  L2_2 = L6_1.skins
  L2_2 = L2_2.by_id
  L3_2 = L1_2.skin
  L2_2 = L2_2[L3_2]
  L3_2 = L8_1.skin_type_to_color
  L4_2 = L2_2.type
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "type"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = L8_1.get_skin_name
  L7_2 = L2_2.id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "hero."
  L7_2 = L2_2.hero_id
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "anim_scene_w"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.type
  L7_2 = L5_1.skin_types
  L7_2 = L7_2.epic
  if L6_2 == L7_2 then
    L6_2 = "purple_glow.nxa"
    if L6_2 then
      goto lbl_50
    end
  end
  L6_2 = "green_glow.nxa"
  ::lbl_50::
  L7_2 = L2_2.skelet
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "tap_hero"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_skin_click
    L2_3 = L2_2
    L0_3(L1_3, L2_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L7_1.create_delayed_container
  L9_2 = {}
  L10_2 = {}
  L11_2 = 0
  L12_2 = -50
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L9_2.scale = 1
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = L8_1.get_skelet_fly_tr
  L11_2 = L7_2
  L10_2 = L10_2(L11_2)
  L11_2 = L4_2.height
  L11_2 = L10_2 * L11_2
  L12_2 = Sandbox
  L12_2 = L12_2.Vector2f
  L13_2 = L4_2.width
  L13_2 = L13_2 * 0.5
  L14_2 = L4_2.height
  L14_2 = L14_2 * 0.85
  L14_2 = L14_2 + L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.Translate = L12_2
  L12_2 = L9_2.ScaleX
  L12_2 = -L12_2
  L9_2.ScaleX = L12_2
  L12_2 = L10_1.load_skeleton_animation
  L13_2 = {}
  L13_2.skelet = L7_2
  L13_2.shared = true
  L14_2 = L6_1
  L15_2 = L14_2
  L14_2 = L14_2.get_animations_info
  L16_2 = L7_2
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2.scale
  L14_2 = L14_2 * 1.2
  L13_2.scale = L14_2
  L12_2 = L12_2(L13_2)
  L13_2 = A0_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2.controller
  L13_2(L14_2, L15_2)
  L13_2 = Sandbox
  L13_2 = L13_2.Container
  L13_2 = L13_2()
  L15_2 = L13_2
  L14_2 = L13_2.GetTransformModificator
  L14_2 = L14_2(L15_2)
  L15_2 = Sandbox
  L15_2 = L15_2.Vector2f
  L16_2 = L4_2.width
  L16_2 = L16_2 * 0.5
  L17_2 = L4_2.height
  L17_2 = L17_2 * 0.5
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.Translate = L15_2
  L15_2 = L10_1.load_skeleton_animation
  L16_2 = {}
  L16_2.scale = 0.2
  L17_2 = "/images/animations/"
  L18_2 = L6_2
  L17_2 = L17_2 .. L18_2
  L16_2.skelet = L17_2
  L15_2 = L15_2(L16_2)
  L16_2 = A0_2.thread
  L17_2 = L16_2
  L16_2 = L16_2.AddThread
  L18_2 = L15_2.controller
  L16_2(L17_2, L18_2)
  L16_2 = L12_2.controller
  L17_2 = L16_2
  L16_2 = L16_2.StartAnimation
  L18_2 = "Idle"
  L19_2 = 0
  L16_2(L17_2, L18_2, L19_2)
  L16_2 = L15_2.controller
  L17_2 = L16_2
  L16_2 = L16_2.StartAnimation
  L18_2 = "Start"
  L19_2 = 0
  L16_2(L17_2, L18_2, L19_2)
  A0_2.animation = L12_2
  L5_2.object = L13_2
  L17_2 = L13_2
  L16_2 = L13_2.AddObject
  L18_2 = L15_2.container
  L16_2(L17_2, L18_2)
  L4_2.object = L8_2
  L17_2 = L8_2
  L16_2 = L8_2.AddObject
  L18_2 = L12_2.container
  L16_2(L17_2, L18_2)
end

L15_1.load_skin = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L3_2 = L6_1.units
    L3_2 = L3_2.by_id
    L4_2 = A1_2.hero_id
    L3_2 = L3_2[L4_2]
    if L2_2 and L3_2 then
      L4_2 = L3_2.tap_preview_anim
      if L4_2 == "" then
        L4_2 = "Cheer"
        if L4_2 then
          goto lbl_20
        end
      end
      L4_2 = L3_2.tap_preview_anim
      ::lbl_20::
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.StartAnimation
      L7_2 = L4_2
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.AddAnimation
      L7_2 = "Idle"
      L8_2 = 0
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L15_1.on_skin_click = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_close_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    A0_2._time = 1
    L2_2 = L3_1.instance
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.model
    L4_2 = L4_2.actions
    L5_2 = L4_2
    L4_2 = L4_2.get
    L6_2 = "newbie_offer_alternate"
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L2_2.model
    L5_2 = L5_2.newbie_alternate_subscriptions
    L7_2 = L5_2
    L6_2 = L5_2.daily_rewards_period
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2.active
    if not L7_2 and not L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.close
      L7_2(L8_2)
    end
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "timer"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L12_1.timediff_tostring
    L9_2 = L4_2.end_at
    if not L9_2 then
      L9_2 = 0
    end
    L9_2 = L9_2 - L3_2
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "timer_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = not L6_2
    L7_2.visible = L8_2
  end
end

L15_1.update = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.popup
  L5_2 = L3_2
  L4_2 = L3_2.get_baloon_pos
  L6_2 = A1_2.absoluteRect
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "descr"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.width
  L9_2 = 45
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.size = L7_2
  L7_2 = L8_1.get_item_name
  L8_2 = A2_2.reward_id
  L7_2 = L7_2(L8_2)
  L5_2.caption = L7_2
  L7_2 = L8_1.get_item_descr
  L8_2 = A2_2.reward_id
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L7_2 = L6_2.top
  L8_2 = L6_2.height
  L7_2 = L7_2 + L8_2
  L9_2 = L3_2
  L8_2 = L3_2.show
  L11_2 = L3_2
  L10_2 = L3_2.resize
  L12_2 = 0
  L14_2 = L3_2
  L13_2 = L3_2.findWidget
  L15_2 = "content"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.height
  L13_2 = L7_2 - L13_2
  L14_2 = L4_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
end

L15_1.show_popup = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.newbie_alternate_subscriptions
  L3_2 = L2_2
  L2_2 = L2_2.get_subscription
  L4_2 = A1_2.def
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.was_bought
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_reward
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.buy_inapp
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L15_1.subscription_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.newbie_alternate_subscriptions
  L5_2 = L4_2
  L4_2 = L4_2.get_subscription
  L6_2 = A1_2.def
  L6_2 = L6_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.daily_reward_available
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L4_1.get_newbie_alternate_reward
    L6_2 = {}
    L7_2 = A1_2.def
    L7_2 = L7_2.id
    L6_2.sub_id = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = L2_2.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute_drop
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.drop_sub_rewards
      L9_2 = A1_2.widget
      L10_2 = L6_2
      L11_2 = L5_2.gems_count
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
    L8_2 = A0_2
    L7_2 = A0_2.update_widgets
    L7_2(L8_2)
  end
end

L15_1.get_reward = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "newbie_offer_alternate"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.newbie_alternate_subscriptions
  L7_2 = L5_2
  L6_2 = L5_2.daily_rewards_period
  L6_2 = L6_2(L7_2)
  L7_2 = L4_2.active
  if not L7_2 then
    if L6_2 then
      L8_2 = L5_2
      L7_2 = L5_2.get_subscription
      L9_2 = A1_2.def
      L9_2 = L9_2.id
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L7_2
      L7_2 = L7_2.was_bought
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        goto lbl_33
      end
    end
    A0_2.locked = false
    return
  end
  ::lbl_33::
  A0_2.locked = true
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L9_1.purchas_item_select
    L1_3 = A1_2.def
    L1_3 = L1_3.donate
    L2_3 = A0_2
    L3_3 = nil
    L4_3 = true
    L0_3(L1_3, L2_3, L3_3, L4_3)
    A0_2.locked = false
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_widgets
    L0_3(L1_3)
  end
  
  L7_2(L8_2, L9_2)
end

L15_1.buy_inapp = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L9_1.drop_rewards
  L5_2 = A0_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "gems"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L7_1.drop_rewards_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L15_1.drop_sub_rewards = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A1_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L5_1.drop_type
    L10_2 = L10_2.gems
    if L9_2 == L10_2 then
      L2_2 = L8_2
    else
      L9_2 = L8_2.type
      L10_2 = L5_1.drop_type
      L10_2 = L10_2.soul_stone
      if L9_2 == L10_2 then
        L3_2 = L8_2
      end
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L15_1.sub_rewards = L16_1
return L15_1
