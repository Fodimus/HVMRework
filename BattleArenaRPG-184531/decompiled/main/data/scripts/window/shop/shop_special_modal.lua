local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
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
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.shop.shop_base_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.shop.shop_purchase_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.chest.coins_chests_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.vip.vip_shop_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.notification_popup"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L12_1
L17_1 = L17_1(L18_1)
L17_1.name = "shop_special_modal"

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/shop/special_window.layout"
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.config
  L3_2 = L3_2.summon_permanently
  L3_2 = L3_2 ~= 0
  A0_2.is_summoned = L3_2
  A0_2.show_sound = "coin_jingle15"
  A0_2.canceled = nil
  A0_2.last_update = nil
end

L17_1._init = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.end_at
  L3_2 = L3_2 - L2_2
  L4_2 = A1_2.name
  A0_2.action = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L10_1.timediff_tostring
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "action_timer"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "action_notification_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L11_1.get_action_notification_text
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L5_2.visible = true
  L6_2 = L16_1
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/common/baloon_title.layout"
  L10_2 = ""
  L11_2 = A0_2.root
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L6_2 = L6_2(L7_2)
  A0_2.timer_popup = L6_2
end

L17_1.add_timer = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = L5_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get_all
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  L6_2 = pairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.active
    if L11_2 then
      L11_2 = pairs
      L12_2 = L10_2.def
      L12_2 = L12_2.building
      if not L12_2 then
        L12_2 = {}
      end
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        if L15_2 == A1_2 then
          L5_2 = L10_2
          L16_2 = true
          L17_2 = L5_2
          return L16_2, L17_2
        end
      end
    end
  end
  L6_2 = false
  L7_2 = nil
  return L6_2, L7_2
end

L17_1.check_action_in_gui = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.register_resource_ui
  L3_2 = "add_gold_label_button"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.gold_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.register_resource_ui
  L3_2 = "add_gems_label_button"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_panel
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L3_2 = "shop.name."
  L4_2 = A0_2.category
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = L2_1.building_types
  L1_2 = L1_2.by_name
  L1_2 = L1_2.trade_ship
  L1_2 = L1_2.id
  L3_2 = A0_2
  L2_2 = A0_2.check_action_in_gui
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2.action
    if not L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.add_timer
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.show_auto_sell_window
  L4_2(L5_2)
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items
  L1_2(L2_2)
end

L17_1.on_show_modal = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.action
  if L1_2 then
    L1_2 = L5_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L5_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.actions
    L3_2 = L2_2
    L2_2 = L2_2.get
    L4_2 = A0_2.action
    L5_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = L2_2.active
    if not L3_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "action_timer"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
      A0_2.action = nil
      return
    end
    L3_2 = L2_2.end_at
    L3_2 = L3_2 - L1_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "timer_caption"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L10_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
end

L17_1.update_timer = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.action
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.is_summoned
  if not L3_2 then
    L3_2 = A0_2.canceled
    if not L3_2 then
      L3_2 = A0_2.last_update
      if L3_2 ~= L2_2 then
        goto lbl_24
      end
    end
  end
  do return end
  ::lbl_24::
  A0_2.last_update = L2_2
  L3_2 = "shop_"
  L4_2 = A0_2.category
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "canceled_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2[L3_2]
  L7_2 = L5_2
  L6_2 = L5_2.lost_time
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  if 0 < L6_2 then
    L7_2 = TRSTR
    L7_2 = L7_2["shop.lost_time"]
    L8_2 = L10_1.timediff_tostring
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L4_2.caption = L7_2
  else
    L7_2 = TRSTR
    L7_2 = L7_2["shop.lost_time"]
    L8_2 = L10_1.timediff_tostring
    L9_2 = 0
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L4_2.caption = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.shop_canceled
    L7_2(L8_2)
  end
end

L17_1.update = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.is_summoned
  if L1_2 then
    L1_2 = L17_1.baseclass
    L1_2 = L1_2.setup_window
    L2_2 = A0_2
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.setup_refresh
    L1_2(L2_2)
  end
end

L17_1.setup_window = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "refresh_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "canceled_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.is_summoned
  if L3_2 then
    L1_2.visible = true
    L2_2.visible = false
  else
    L1_2.visible = false
    L2_2.visible = true
  end
end

L17_1.setup_panel = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.canceled = true
  L1_2 = A0_2.refresh_msg
  if L1_2 then
    L1_2 = A0_2.refresh_msg
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.timer_popup
  if L1_2 then
    L1_2 = A0_2.timer_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L3_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["shop.shop_closed"]
  L2_2.text = L3_2
  L3_2 = {}
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L3_2.on = L4_2
  L2_2.ok = L3_2
  L1_2(L2_2)
end

L17_1.shop_canceled = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.add_gold
  L2_2 = A0_2.gold_label
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L17_1.on_add_gold_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L17_1.on_add_gems_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gold_MouseButtonClick
  L1_2(L2_2)
end

L17_1.on_add_gold_label_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gems_MouseButtonClick
  L1_2(L2_2)
end

L17_1.on_add_gems_label_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.timer_popup
  if L1_2 then
    L1_2 = A0_2.timer_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L17_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L5_1.instance
  L2_2 = L2_1.markets
  L2_2 = L2_2.by_name
  L3_2 = A0_2.category
  L2_2 = L2_2[L3_2]
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "shop_special_modal.show_summon_shop_offer/shop"
  L5_2 = L0_1.tostringf
  L6_2 = A0_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = L2_2.summon_price
  L4_2 = L6_1.currency
  L4_2 = L4_2._tostring
  L5_2 = L2_2.summon_currency
  L4_2 = L4_2[L5_2]
  L5_2 = L3_1.show
  L6_2 = {}
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["shop.purchase_for_format"]
  L8_2.price = L3_2
  L10_2 = TRSTR
  L11_2 = "icon_"
  L12_2 = L4_2
  L11_2 = L11_2 .. L12_2
  L10_2 = L10_2[L11_2]
  L8_2.currency = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.text = L7_2
  L7_2 = {}
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    
    function L0_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4
      L0_4 = L1_2.model
      L0_4 = L0_4.user
      L0_4 = L0_4.resources
      L1_4 = L4_2
      L0_4 = L0_4[L1_4]
      L1_4 = L3_2
      if L0_4 >= L1_4 then
        L0_4 = L1_2
        L1_4 = L0_4
        L0_4 = L0_4.execute
        L2_4 = L7_1.summon_special_shop
        L3_4 = {}
        L4_4 = A0_2.category
        L3_4.category = L4_4
        L2_4, L3_4, L4_4 = L2_4(L3_4)
        L0_4(L1_4, L2_4, L3_4, L4_4)
        L0_4 = L17_1
        L1_4 = A0_2.category
        L0_4 = L0_4(L1_4)
        L1_4 = L0_4
        L0_4 = L0_4.show
        L0_4(L1_4)
      else
        L0_4 = L17_1.show_summon_shop_offer
        L1_4 = A0_2
        L0_4(L1_4)
      end
    end
    
    L1_3 = L1_2.model
    L1_3 = L1_3.user
    L1_3 = L1_3.resources
    L2_3 = L4_2
    L1_3 = L1_3[L2_3]
    L2_3 = L3_2
    if L1_3 < L2_3 then
      L1_3 = "need_more_"
      L2_3 = L4_2
      L1_3 = L1_3 .. L2_3
      L1_3 = L9_1[L1_3]
      L2_3 = {}
      L3_3 = L3_2
      L4_3 = L1_2.model
      L4_3 = L4_3.user
      L4_3 = L4_3.resources
      L5_3 = L4_2
      L4_3 = L4_3[L5_3]
      L3_3 = L3_3 - L4_3
      L2_3.cost = L3_3
      L2_3.wait_callback = L0_3
      L1_3(L2_3)
    else
      L1_3 = L0_3
      L1_3()
    end
  end
  
  L7_2.on = L8_2
  L6_2.ok = L7_2
  L7_2 = {}
  L7_2.red = true
  L6_2.cancel = L7_2
  L5_2(L6_2)
end

L17_1.show_summon_shop_offer = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L3_2 = "shop_"
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L3_2 = L2_1.markets
  L3_2 = L3_2.by_name
  L3_2 = L3_2[A0_2]
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[shop]"
  L6_2 = "time to dissapear: "
  L8_2 = L2_2
  L7_2 = L2_2.lost_time
  L9_2 = L5_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L6_2 = L6_2 .. L7_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.is_summoned
  L7_2 = L1_2
  L6_2 = L1_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if L4_2 then
    L4_2 = L17_1
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L4_2 = L4_2.show
    L4_2(L5_2)
  else
    L5_2 = L2_2
    L4_2 = L2_2.can_summoned_permanently
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L17_1.show_summon_shop_offer
      L5_2 = L2_2
      L4_2(L5_2)
    else
      L4_2 = L3_1.show
      L5_2 = {}
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["shop.not_summoned_format"]
      L9_2 = TRSTR
      L10_2 = "shop.name."
      L11_2 = A0_2
      L10_2 = L10_2 .. L11_2
      L9_2 = L9_2[L10_2]
      L7_2.shop = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.text = L6_2
      L4_2(L5_2)
    end
  end
end

L17_1.check_and_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "action_timer"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.timer_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = L1_2
  L5_2 = TRSTR
  L6_2 = "action."
  L7_2 = A0_2.action
  L8_2 = ".text"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L17_1.on_action_timer_MouseButtonClick = L18_1
return L17_1
