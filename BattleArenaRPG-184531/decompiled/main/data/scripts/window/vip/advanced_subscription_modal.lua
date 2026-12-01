local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "client.iap"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.modal_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L4_1
L8_1 = L8_1(L9_1)
L8_1.parent_visible = true
L8_1.name = "vip_advanced_subscription"

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/vip_shop/advanced_subscription_window.layout"
  A0_2.upgdade_def = A1_2
  L3_2 = A1_2.upgrade
  A0_2.def = L3_2
  A0_2.delegate = A2_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.donate
  L4_2 = A0_2.upgdade_def
  L4_2 = L4_2.base_id
  L3_2 = L3_2[L4_2]
  L4_2 = L1_2.model
  L4_2 = L4_2.donate
  L5_2 = A0_2.upgdade_def
  L5_2 = L5_2.upgrade_id
  L4_2 = L4_2[L5_2]
  L6_2 = L3_2
  L5_2 = L3_2.gems_by_categories
  L7_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L9_2 = L4_2
  L8_2 = L4_2.gems_by_categories
  L10_2 = L2_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L11_2 = L6_2 * L7_2
  L5_2 = L5_2 + L11_2
  L11_2 = L9_2 * L10_2
  L11_2 = L8_2 + L11_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "benefit"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["advanced_subscription.benefit"]
  L16_2 = A0_2.upgdade_def
  L16_2 = L16_2.benefit
  L14_2.benefit = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "x_label"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = "x"
  L14_2 = A0_2.upgdade_def
  L14_2 = L14_2.benefit
  L14_2 = L14_2 / 100
  L13_2 = L13_2 .. L14_2
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "base_name"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = TRSTR
  L14_2 = "purchase."
  L15_2 = L3_2.id
  L16_2 = ".upgrade"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2 = L13_2[L14_2]
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "upgrade_name"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = TRSTR
  L14_2 = "purchase."
  L15_2 = L4_2.id
  L16_2 = ".upgrade"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2 = L13_2[L14_2]
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "card_icon_base"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = application
  L13_2 = L13_2.resources
  L14_2 = L13_2
  L13_2 = L13_2.GetDelayedImage
  L15_2 = "gamedata/art/purchase_icons/"
  L16_2 = A0_2.upgdade_def
  L16_2 = L16_2.base
  L16_2 = L16_2.icon
  L17_2 = ".nxi"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.image = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "card_icon_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = application
  L13_2 = L13_2.resources
  L14_2 = L13_2
  L13_2 = L13_2.GetDelayedImage
  L15_2 = "gamedata/art/purchase_icons/"
  L16_2 = A0_2.upgdade_def
  L16_2 = L16_2.upgrade
  L16_2 = L16_2.icon
  L17_2 = ".nxi"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.image = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "gems_all_base"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L5_1.int_to_string
  L14_2 = L5_2
  L13_2 = L13_2(L14_2)
  L14_2 = TRSTR
  L14_2 = L14_2.icon_gems
  L13_2 = L13_2 .. L14_2
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "gems_all_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L5_1.int_to_string
  L14_2 = L11_2
  L13_2 = L13_2(L14_2)
  L14_2 = TRSTR
  L14_2 = L14_2.icon_gems
  L13_2 = L13_2 .. L14_2
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "vip_points_base"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["vip_shop.base_gems_format"]
  L16_2 = A0_2.upgdade_def
  L16_2 = L16_2.base
  L16_2 = L16_2.gems
  L14_2.points = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "vip_points_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["vip_shop.base_gems_format"]
  L16_2 = A0_2.upgdade_def
  L16_2 = L16_2.upgrade
  L16_2 = L16_2.gems
  L14_2.points = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "gems_day_base"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["subscribe.day_gems"]
  L14_2.gems = L6_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "gems_day_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["subscribe.day_gems"]
  L14_2.gems = L9_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "days_base"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["subscribe.days"]
  L14_2.days = L7_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "days_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = TRSTR
  L14_2 = "purchase."
  L15_2 = L4_2.id
  L16_2 = ".period"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2 = L13_2[L14_2]
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "gems_left_base"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["subscribe.gems_left"]
  L17_2 = L3_2
  L16_2 = L3_2.get_left_gems
  L19_2 = L1_2
  L18_2 = L1_2.server_time
  L18_2, L19_2 = L18_2(L19_2)
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L14_2.gems = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "gems_immediate_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["subscribe.gems_immediate"]
  L14_2.gems = L8_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "gems_immediate_upgrade"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.setUserString
  L14_2 = "items_amount"
  L15_2 = L8_2
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = L3_1
  L13_2 = L12_2
  L12_2 = L12_2.get_localized_price
  L14_2 = A0_2.def
  L12_2 = L12_2(L13_2, L14_2)
  A0_2.localized_price = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.update_price
  L12_2(L13_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.localized_price
  if not L1_2 then
    L1_2 = string
    L1_2 = L1_2.format
    L2_2 = "$%0.2f"
    L3_2 = A0_2.def
    L3_2 = L3_2.price
    L1_2 = L1_2(L2_2, L3_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "purchase_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
  L2_2 = {}
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["advanced_subscription.descr.1"]
  L6_2.price = L1_2
  L6_2[1] = L7_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = TRSTR
  L5_2 = L5_2["advanced_subscription.descr.2"]
  L3_2(L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = TRSTR
  L5_2 = L5_2["advanced_subscription.descr.3"]
  L3_2(L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = TRSTR
  L5_2 = L5_2["advanced_subscription.descr.4"]
  L3_2(L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = TRSTR
  L5_2 = L5_2["advanced_subscription.descr.5"]
  L3_2(L4_2, L5_2)
  L3_2 = platform
  L3_2 = L3_2.os
  if L3_2 == "ios" then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L2_2
    L5_2 = TRSTR
    L5_2 = L5_2["advanced_subscription.descr.6.ios"]
    L3_2(L4_2, L5_2)
  else
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L2_2
    L5_2 = TRSTR
    L5_2 = L5_2["advanced_subscription.descr.6.android"]
    L3_2(L4_2, L5_2)
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = TRSTR
  L5_2 = L5_2["advanced_subscription.descr.7"]
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "store_description"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = table
  L4_2 = L4_2.concat
  L5_2 = L2_2
  L6_2 = "\n"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.caption = L4_2
end

L8_1.update_price = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.update
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = L3_1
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

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L8_1.on_window_close_pressed = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.OpenURL
  L3_2 = L1_1.settings
  L3_2 = L3_2.privacy_url
  L1_2(L2_2, L3_2)
end

L8_1.on_privacy_policy_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.OpenURL
  L3_2 = L1_1.settings
  L3_2 = L3_2.terms_url
  L1_2(L2_2, L3_2)
end

L8_1.on_terms_of_usage_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = require
  L2_2 = "window.vip.vip_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.def
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L1_2.purchas_item
    L1_3 = L2_2
    L2_3 = A0_2
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "gems_immediate_upgrade"
    L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
    L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
    L0_3 = A0_2.delegate
    L1_3 = L0_3
    L0_3 = L0_3.upgrade
    L0_3(L1_3)
    L0_3 = L7_1.current_scene
    L1_3 = L0_3
    L0_3 = L0_3.process_events
    L2_3 = {}
    L2_3.subscription_upgraded = true
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L8_1.on_purchase_btn_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.update_progress = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.fill_data = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.fill_items = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L6_1.drop_rewards_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L8_1.drop_rewards = L9_1
return L8_1
