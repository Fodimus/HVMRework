local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.rewards_fill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.offers_shop.content_list"
L10_1, L11_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1)
L9_1.name = "short_offers"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.order = 30
  A0_2.action_name = "short_offers"
  L2_2 = {}
  A0_2._widgets = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.visible
  if L1_2 then
    L1_2 = A0_2.time_last_view
    L2_2 = A0_2.last_started_at
    L1_2 = L1_2 < L2_2
  end
  return L1_2
end

L9_1.is_new = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["offer_shop.short_offers.name"]
  return L1_2
end

L9_1.get_name = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.short_offers
  L4_2 = L3_2
  L3_2 = L3_2.get_start_info
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 and A2_2 <= L3_2 then
    L5_2 = L3_2 - A2_2
    A0_2.time_left = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.get_user_profile_data
    L7_2 = "last_view_time_"
    L8_2 = A0_2.action_name
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = 0
    end
    A0_2.time_last_view = L5_2
    L5_2 = L4_2 or L5_2
    if not L4_2 then
      L5_2 = 0
    end
    A0_2.last_started_at = L5_2
    A0_2.visible = true
  else
    A0_2.visible = false
  end
end

L9_1.process = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
end

L9_1.fill_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.short_offers
  L4_2 = L3_2
  L3_2 = L3_2.get_active_offers
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = L8_2._def
    L9_2._def = L10_2
    L9_2.info = L8_2
    L10_2 = L8_2.product_id
    L9_2.id = L10_2
    L10_2 = L8_2.donate_def
    L9_2.donate_def = L10_2
    L10_2 = L5_1
    L11_2 = L10_2
    L10_2 = L10_2.get_localized_price
    L12_2 = L9_2.donate_def
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.localized_price = L10_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.items
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2.items
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.info
    L2_3 = L2_3.start_at
    L3_3 = A1_3.info
    L3_3 = L3_3.start_at
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
end

L9_1.fill_items = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "nx_offer_shop_one_item_list"
  return L1_2
end

L9_1.get_list_skin = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "ui/offers_shop/short_offer_cell.layout"
  return L1_2
end

L9_1.get_element_layout = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2._widgets
  L4_2 = A2_2._def
  L4_2 = L4_2.offer_name
  L5_2 = {}
  L5_2.widget = A1_2
  L5_2.data = A2_2
  L3_2[L4_2] = L5_2
  L4_2 = A0_2
  L3_2 = A0_2.set_bg_art
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_hot
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_timer
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "offer_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = A2_2._def
  L5_2 = L5_2.offer_name
  L6_2 = ".name"
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = A2_2.localized_price
  L5_2 = A2_2.donate_def
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "buy"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.findSkinWidget
  L8_2 = "purchase_bnt_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L4_2
  L6_2 = L6_1.int_to_string
  L7_2 = L5_2.vip_points
  if not L7_2 then
    L7_2 = L5_2.gems
  end
  L6_2 = L6_2(L7_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "vip_points_tb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["vip_shop.base_gems_format"]
  L9_2.points = L6_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L7_2 = A2_2.info
  L7_2 = L7_2.taken_at
  L8_2 = A2_2.info
  L8_2 = L8_2.start_at
  if L7_2 < L8_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "buy"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseButtonClick
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_purchase_click
      L2_3 = A2_2
      L3_3 = A1_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L7_2(L8_2, L9_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "buy"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "bought_caption"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  else
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "buy"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "bought_caption"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
  end
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = A2_2.info
  L9_2 = L9_2.rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L8_1.extra_reward_type
    L14_2 = L14_2.item
    if L13_2 == L14_2 then
      L13_2 = {}
      L14_2 = L12_2.type
      L13_2.type = L14_2
      L14_2 = A2_2.info
      L14_2 = L14_2.item_id
      L13_2.id = L14_2
      L14_2 = L12_2.amount
      L13_2.amount = L14_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2[1]
  L9_2 = table
  L9_2 = L9_2.remove
  L10_2 = L7_2
  L11_2 = 1
  L9_2(L10_2, L11_2)
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = L7_2
  L11_2 = 2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = L3_1.fill_offers_reward
  L11_2 = L9_2
  L12_2 = L7_2
  L13_2 = {}
  L13_2.scale = 1.5
  L13_2.step = 54
  L13_2.y = 7
  L14_2 = A0_2._window
  L14_2 = L14_2.item_popup
  L13_2.popup = L14_2
  L10_2(L11_2, L12_2, L13_2)
end

L9_1.update_item_widget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "bg_glow"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/offer_packs/bg_glow.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 and L2_2 then
    L2_2.image = L3_2
    L2_2.alpha = 0.75
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "bg_art"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/offer_packs/short_offer_glow.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 and L4_2 then
    L4_2.image = L5_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "sale_icon"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_2.object
    if not L7_2 then
      L7_2 = Sandbox
      L7_2 = L7_2.Container
      L7_2 = L7_2()
      L8_2 = images
      L8_2 = L8_2.icons
      L8_2 = L8_2.offer_sale
      L9_2 = L0_1.new
      L10_2 = {}
      L11_2 = Sandbox
      L11_2 = L11_2.SpriteBox
      L11_2 = L11_2()
      L10_2.Image = L8_2
      L12_2 = {}
      L13_2 = 0
      L14_2 = 0
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L10_2.Pos = L12_2
      L12_2 = {}
      L13_2 = L6_2.width
      L14_2 = L6_2.height
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L10_2.Size = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L11_2 = L7_2
      L10_2 = L7_2.AddObject
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L6_2.object = L7_2
    end
  end
end

L9_1.set_bg_art = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "timer"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = A2_2.info
  L6_2 = L6_2.end_at
  L6_2 = L6_2 - L5_2
  if L6_2 < 0 then
    L6_2 = 0
  end
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["#{clock_battle_icon}"]
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = " #70cffb"
  L9_2 = L4_1.timediff_tostring
  L10_2 = L6_2
  L9_2 = L9_2(L10_2)
  L7_2 = L7_2 .. L8_2 .. L9_2
  L3_2.caption = L7_2
end

L9_1.update_timer = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "hot"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A2_2.donate_def
    L5_2 = L4_2 or L5_2
    if L4_2 then
      L5_2 = L4_2.sale
    end
    L3_2.visible = L5_2
    if L5_2 then
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "hot_count"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = "x"
      L8_2 = L5_2
      L7_2 = L7_2 .. L8_2
      L6_2.caption = L7_2
      L7_2 = L3_2
      L6_2 = L3_2.findWidget
      L8_2 = "hot_descr"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["newbie_offer.benefit"]
      L10_2 = L5_2 * 100
      L8_2.count = L10_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L6_2.caption = L7_2
    end
  end
end

L9_1.set_hot = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_new
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "last_view_time_"
    L5_2 = A0_2.action_name
    L4_2 = L4_2 .. L5_2
    L5_2 = L1_2
    L2_2(L3_2, L4_2, L5_2)
    A0_2.time_last_view = L1_2
    L2_2 = A0_2._select_widget
    if L2_2 then
      L2_2 = A0_2._select_widget
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "notification"
      L2_2 = L2_2(L3_2, L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.is_new
      L3_2 = L3_2(L4_2)
      L2_2.visible = L3_2
    end
  end
end

L9_1.update_notification_state = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._select_widget
  if L3_2 then
    L3_2 = pairs
    L4_2 = A0_2._widgets
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.update_timer
      L10_2 = L7_2.widget
      L11_2 = L7_2.data
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L9_1.process_update = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2._window
    L1_3 = L0_3
    L0_3 = L0_3.lock_scroll
    L0_3(L1_3)
    L0_3 = L7_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = A1_2._def
    L1_3 = L1_3.id
    L2_3 = {}
    L3_3 = A1_2.donate_def
    L3_3 = L3_3.id
    L2_3.donate_id = L3_3
    L2_3.offer_id = L1_3
    L3_3 = L2_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_sync_command
    L5_3 = L1_1.short_offer_product_set
    L6_3 = L2_3
    L5_3, L6_3, L7_3, L8_3, L9_3 = L5_3(L6_3)
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L6_3 = L0_3
    L5_3 = L0_3.close
    L5_3(L6_3)
    if L3_3 and L4_3 then
      L5_3 = A0_2._window
      L6_3 = L5_3
      L5_3 = L5_3.do_purchase_item
      L7_3 = A0_2
      L8_3 = A1_2.donate_def
      L9_3 = A2_2
      L5_3(L6_3, L7_3, L8_3, L9_3)
    end
    L5_3 = A0_2._window
    L6_3 = L5_3
    L5_3 = L5_3.unlock_scroll
    L5_3(L6_3)
  end
  
  L3_2(L4_2, L5_2)
end

L9_1.on_purchase_click = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.info
  L2_2 = L2_2.taken_at
  L3_2 = A1_2.info
  L3_2 = L3_2.start_at
  L2_2 = L2_2 < L3_2
  return L2_2
end

L9_1.check_avalible = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._window
  L2_2 = L1_2
  L1_2 = L1_2.start_thread
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L9_1.start_thread = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_purcased
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._window
  L2_2 = L1_2
  L1_2 = L1_2.update_content
  L1_2(L2_2)
end

L9_1.on_purcased = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.destroy
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.destroy = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.create_select_btn = L10_1
return L9_1
