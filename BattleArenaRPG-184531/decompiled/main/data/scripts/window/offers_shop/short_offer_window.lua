local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.iap"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_shop_modal"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "short_offer_window"

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/offers_shop/short_offer_window.layout"
  A0_2._offer_name = A1_2
  A0_2.time = 0
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_rewards
  L1_2(L2_2)
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = A0_2._offer_name
  L4_2 = ".name"
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg_art"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/offer_packs/short_offer_back.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_girl"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetTexture
  L6_2 = "gamedata/art/offer_packs/bg_girl.nxi"
  L7_2 = false
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L4_2.Filtered = true
  L5_2 = {}
  L5_2.w = 365
  L5_2.h = 508
  L5_2.x = 68
  L6_2 = Sandbox
  L6_2 = L6_2.ImageBox
  L6_2 = L6_2()
  L6_2.Texture = L4_2
  L7_2 = L3_2.width
  L8_2 = L5_2.w
  L7_2 = L7_2 / L8_2
  L9_2 = L6_2
  L8_2 = L6_2.SetTextureRect
  L10_2 = 0
  L11_2 = 0
  L12_2 = L5_2.w
  L13_2 = L5_2.x
  L12_2 = L12_2 + L13_2
  L13_2 = L5_2.h
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L6_2
  L8_2 = L6_2.SetSize
  L10_2 = L5_2.w
  L11_2 = L5_2.x
  L10_2 = L10_2 + L11_2
  L11_2 = L5_2.h
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L0_1.new
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.SpriteBox
  L10_2 = L10_2()
  L9_2.Image = L6_2
  L11_2 = {}
  L12_2 = L3_2.left
  L12_2 = -L12_2
  L13_2 = L3_2.top
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2.Pos = L11_2
  L11_2 = {}
  L12_2 = L3_2.width
  L13_2 = L5_2.x
  L13_2 = L13_2 * L7_2
  L12_2 = L12_2 + L13_2
  L13_2 = L3_2.height
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2.Size = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = L3_1.create_delayed_container
  L10_2 = {}
  L11_2 = {}
  L12_2 = 100
  L13_2 = 150
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.pos = L11_2
  L10_2.scale = 0.5
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.AddObject
  L12_2 = L8_2
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L10_2.ScaleX = -0.86
  L10_2.ScaleY = 0.76
  L11_2 = {}
  L12_2 = L5_2.w
  L12_2 = L12_2 * L7_2
  L12_2 = 2 + L12_2
  L13_2 = 16
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.Translate = L11_2
  L3_2.object = L9_2
end

L13_1.setup_window = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.short_offers
  L4_2 = L2_2
  L3_2 = L2_2.get
  L5_2 = A0_2._offer_name
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L4_2 = L4_2(L5_2)
  A0_2.data = L4_2
  L6_2 = A0_2
  L5_2 = A0_2.set_hot
  L5_2(L6_2)
  L5_2 = L4_2.donate_def
  L6_2 = L7_1
  L7_2 = L6_2
  L6_2 = L6_2.get_localized_price
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "buy"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.findSkinWidget
  L9_2 = "purchase_bnt_lb"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = L6_2
  L7_2 = L6_1.int_to_string
  L8_2 = L5_2.vip_points
  if not L8_2 then
    L8_2 = L5_2.gems
  end
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "vip_points_tb"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["vip_shop.base_gems_format"]
  L10_2.points = L7_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
end

L13_1.fill_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hot"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2.data
    L3_2 = L2_2.donate_def
    L4_2 = L3_2 or L4_2
    if L3_2 then
      L4_2 = L3_2.sale
    end
    L1_2.visible = L4_2
    if L4_2 then
      L6_2 = L1_2
      L5_2 = L1_2.findWidget
      L7_2 = "hot_count"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = "x"
      L7_2 = L4_2
      L6_2 = L6_2 .. L7_2
      L5_2.caption = L6_2
      L6_2 = L1_2
      L5_2 = L1_2.findWidget
      L7_2 = "hot_descr"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["newbie_offer.benefit"]
      L9_2 = L4_2 * 100
      L7_2.count = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    end
  end
end

L13_1.set_hot = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.data
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rewards_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "big_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.destroyAllChilds
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = {}
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L1_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = nil
    L12_2 = L10_2.type
    L13_2 = L5_1.extra_reward_type
    L13_2 = L13_2.item
    if L12_2 == L13_2 then
      L12_2 = {}
      L13_2 = L10_2.type
      L12_2.type = L13_2
      L13_2 = L1_2.item_id
      L12_2.id = L13_2
      L13_2 = L10_2.amount
      L12_2.amount = L13_2
      L11_2 = L12_2
    else
      L11_2 = L10_2
    end
    if not L5_2 then
      L12_2 = {}
      L13_2 = L11_2
      L12_2[1] = L13_2
      L5_2 = L12_2
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  A0_2.big_reward = L5_2
  L6_2 = L10_1.fill_offers_reward
  L7_2 = L2_2
  L8_2 = L4_2
  L9_2 = {}
  L9_2.x = 2
  L9_2.y = 0
  L9_2.step = 58
  L9_2.scale = 1.5
  L10_2 = A0_2.item_popup
  L9_2.popup = L10_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L10_1.fill_offers_reward
  L7_2 = L3_2
  L8_2 = L5_2
  L9_2 = {}
  L9_2.x = 8
  L9_2.y = 10
  L9_2.scale = 1.9
  L10_2 = A0_2.item_popup
  L9_2.popup = L10_2
  L6_2(L7_2, L8_2, L9_2)
end

L13_1.fill_rewards = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  if L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - A1_2
    A0_2.time = L2_2
    L2_2 = A0_2.time
    if L2_2 < 0 then
      L3_2 = A0_2
      L2_2 = A0_2.update_timer
      L2_2(L3_2)
    end
  end
end

L13_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.data
  L3_2 = L3_2.end_at
  L4_2 = L3_2 - L2_2
  if L4_2 < 0 then
    L4_2 = 0
    L5_2 = A0_2._lock_close
    if not L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.close
      L5_2(L6_2)
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "timer_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L9_1.timediff_tostring
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  A0_2.time = 1
end

L13_1.update_timer = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_purchase_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.on_buy_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.data
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    A0_2.lock_close = true
    L0_3 = L8_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L2_2._def
    L1_3 = L1_3.id
    L2_3 = {}
    L3_3 = L2_2.donate_def
    L3_3 = L3_3.id
    L2_3.donate_id = L3_3
    L2_3.offer_id = L1_3
    L3_3 = L2_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_sync_command
    L5_3 = L4_1.short_offer_product_set
    L6_3 = L2_3
    L5_3, L6_3, L7_3, L8_3, L9_3 = L5_3(L6_3)
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L6_3 = L0_3
    L5_3 = L0_3.close
    L5_3(L6_3)
    if L3_3 and L4_3 then
      L5_3 = L12_1.purchas_item_select
      L6_3 = L2_2.donate_def
      L7_3 = A0_2
      L8_3 = A1_2
      L9_3 = true
      L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
      if L5_3 then
        A0_2.lock_close = false
        A0_2.purchased = true
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.close
        L6_3(L7_3)
      end
    end
    A0_2.lock_close = false
  end
  
  L3_2(L4_2, L5_2)
end

L13_1.on_purchase_click = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "ui.scene_manager"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.current_scene
  L3_2 = A0_2.purchased
  if not L3_2 and L2_2 then
    L3_2 = L2_2.show_offers_shop_anim
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.show_offers_shop_anim
      L5_2 = A0_2
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = L13_1.baseclass
  L3_2 = L3_2.on_close
  L4_2 = A0_2
  L3_2(L4_2)
end

L13_1.on_close = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A5_2.chests
  if L7_2 then
    L7_2 = {}
    L8_2 = {}
    L9_2 = {}
    L10_2 = L6_2.absolutePosition
    L10_2 = L10_2.left
    L11_2 = L6_2.absolutePosition
    L11_2 = L11_2.top
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L10_2 = ipairs
    L11_2 = A5_2.chests
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.rewards
      L16_2 = {}
      L16_2.scale = 0.18
      L16_2.chest_pos = L9_2
      L17_2 = L14_2.type
      L16_2.type = L17_2
      L17_2 = L14_2.level
      L16_2.league = L17_2
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L7_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L8_2
      L19_2 = L15_2
      L17_2(L18_2, L19_2)
    end
    L11_2 = A0_2
    L10_2 = A0_2.multi_animate_open
    L12_2 = L8_2
    L13_2 = A2_2
    L14_2 = L7_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
  elseif A4_2 then
    L7_2 = {}
    L8_2 = L6_2.absolutePosition
    L8_2 = L8_2.left
    L9_2 = L6_2.absolutePosition
    L9_2 = L9_2.top
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = {}
    L8_2.scale = 0.18
    L8_2.chest_pos = L7_2
    L9_2 = A4_2.type
    L8_2.type = L9_2
    L9_2 = L2_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L9_2 = L9_2.pvp_arena
    L9_2 = L9_2.league
    L8_2.league = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.multi_animate_open
    L11_2 = {}
    L12_2 = A4_2.rewards
    L11_2[1] = L12_2
    L12_2 = A2_2
    L13_2 = {}
    L14_2 = L8_2
    L13_2[1] = L14_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L7_2 = A0_2.big_reward
  if L7_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "big_container"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L3_1.drop_rewards
    L9_2 = L7_2
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  end
  L7_2 = L3_1.drop_rewards
  L8_2 = L6_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L7_2 = ui_event_sound
  L8_2 = "purchase_crystall"
  L7_2(L8_2)
end

L13_1.drop_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.offers_shop.multy_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L13_1.multi_animate_open = L14_1
return L13_1
