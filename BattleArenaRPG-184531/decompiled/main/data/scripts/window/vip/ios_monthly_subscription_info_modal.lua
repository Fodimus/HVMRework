local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L5_1
L9_1 = L9_1(L10_1)
L9_1.parent_visible = true
L9_1.name = "vip_ios_monthly_autoprolongation_subscription"
L10_1 = require
L11_1 = "client.iap"
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/vip_shop/ios_monthly_autoprolongation_info_window.layout"
  A0_2.def = A1_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "client_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.colour = "#307192"
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "purchase."
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L5_2 = ".name"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.donate
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.gems_by_categories
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L6_2 = L4_2 * L5_2
  L6_2 = L3_2 + L6_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "gems_all_base"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_1.int_to_string
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L9_2 = TRSTR
  L9_2 = L9_2.icon_gems
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "vip_points_base"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["vip_shop.base_gems_format"]
  L11_2 = A0_2.def
  L11_2 = L11_2.vip_points
  if not L11_2 then
    L11_2 = A0_2.def
    L11_2 = L11_2.gems
  end
  L9_2.points = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "subscribe_descr_tb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_1.get_vip_shop_subscribe_descr
  L9_2 = A0_2.def
  L9_2 = L9_2.id
  L10_2 = true
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "privacy_policy"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "terms_of_usage"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "texts_holder"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L7_2.textSize
  L10_2 = L10_2.width
  L11_2 = L8_2.textSize
  L11_2 = L11_2.width
  L10_2 = L10_2 + L11_2
  L10_2 = L10_2 + 4
  L11_2 = L9_2.size
  L11_2 = L11_2.width
  L11_2 = L11_2 - L10_2
  L11_2 = L11_2 / 2
  L12_2 = {}
  L13_2 = L11_2
  L14_2 = L7_2.position
  L14_2 = L14_2.top
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L7_2.position = L12_2
  L12_2 = {}
  L13_2 = L7_2.textSize
  L13_2 = L13_2.width
  L14_2 = L7_2.size
  L14_2 = L14_2.height
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L7_2.size = L12_2
  L12_2 = {}
  L13_2 = L7_2.position
  L13_2 = L13_2.left
  L14_2 = L7_2.textSize
  L14_2 = L14_2.width
  L13_2 = L13_2 + L14_2
  L13_2 = L13_2 + 4
  L14_2 = L8_2.position
  L14_2 = L14_2.top
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L8_2.position = L12_2
  L12_2 = {}
  L13_2 = L8_2.textSize
  L13_2 = L13_2.width
  L14_2 = L8_2.size
  L14_2 = L14_2.height
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L8_2.size = L12_2
  L12_2 = L10_1
  L13_2 = L12_2
  L12_2 = L12_2.get_localized_price
  L14_2 = A0_2.def
  L12_2 = L12_2(L13_2, L14_2)
  A0_2.localized_price = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.update_price
  L12_2(L13_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.localized_price
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.donate
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "purchase_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L7_2 = "subscriptions.price_"
  L9_2 = L2_2
  L8_2 = L2_2.get_length
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.cost = L1_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = {}
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["advanced_subscription.descr.1"]
  L7_2.price = L1_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = TRSTR
  L6_2 = L6_2["advanced_subscription.descr.2"]
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = TRSTR
  L6_2 = L6_2["advanced_subscription.descr.3"]
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = TRSTR
  L6_2 = L6_2["advanced_subscription.descr.4"]
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = TRSTR
  L6_2 = L6_2["advanced_subscription.descr.5"]
  L4_2(L5_2, L6_2)
  L4_2 = platform
  L4_2 = L4_2.os
  if L4_2 == "ios" then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = TRSTR
    L6_2 = L6_2["advanced_subscription.descr.6.ios"]
    L4_2(L5_2, L6_2)
  else
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = TRSTR
    L6_2 = L6_2["advanced_subscription.descr.6.android"]
    L4_2(L5_2, L6_2)
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = TRSTR
  L6_2 = L6_2["advanced_subscription.descr.7"]
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "store_description"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = table
  L5_2 = L5_2.concat
  L6_2 = L3_2
  L7_2 = "\n"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.caption = L5_2
end

L9_1.update_price = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.update
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = L10_1
  L2_2 = L1_2
  L1_2 = L1_2.get_localized_price
  L3_2 = A0_2.def
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.localized_price
  if L2_2 ~= L1_2 then
    A0_2.localized_price = L1_2
    L3_2 = A0_2
    L2_2 = A0_2.update_price
    L2_2(L3_2)
  end
end

L9_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L9_1.on_window_close_pressed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.OpenURL
  L3_2 = L1_1.settings
  L3_2 = L3_2.privacy_url
  L1_2(L2_2, L3_2)
end

L9_1.on_privacy_policy_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.OpenURL
  L3_2 = L1_1.settings
  L3_2 = L3_2.terms_url
  L1_2(L2_2, L3_2)
end

L9_1.on_terms_of_usage_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1
  L2_2 = L1_2
  L1_2 = L1_2.restore_payments
  L1_2(L2_2)
end

L9_1.on_restore_purchases_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = require
  L2_2 = "window.vip.vip_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.def
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "gems_immediate_upgrade"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L1_2.purchas_item
    L1_3 = L2_2
    L2_3 = A0_2
    L3_3 = L3_2
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L8_1.current_scene
    L1_3 = L0_3
    L0_3 = L0_3.process_events
    L2_3 = {}
    L2_3.subscription_bought = true
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
end

L9_1.on_purchase_btn_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2
end

L9_1.update_progress = L11_1

function L11_1(A0_2)
  local L1_2
end

L9_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2
end

L9_1.fill_items = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.drop_rewards_widget
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L9_1.drop_rewards = L11_1
return L9_1
