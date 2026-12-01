local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.vip.vip_shop_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.defs"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "start_offer_v2_window"

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/start_offer_v2_window.layout"
  A0_2.time = 0
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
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
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "start_offer_v2_view"
  L4_2 = A0_2.data
  L4_2 = L4_2.start_at
  L1_2(L2_2, L3_2, L4_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_art"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/offer_packs/short_offer_back.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "vip_girl"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetTexture
  L5_2 = "gamedata/art/offer_packs/bg_girl.nxi"
  L6_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.Filtered = true
  L4_2 = {}
  L4_2.w = 365
  L4_2.h = 508
  L4_2.x = 68
  L5_2 = Sandbox
  L5_2 = L5_2.ImageBox
  L5_2 = L5_2()
  L5_2.Texture = L3_2
  L6_2 = L2_2.width
  L7_2 = L4_2.w
  L6_2 = L6_2 / L7_2
  L8_2 = L5_2
  L7_2 = L5_2.SetTextureRect
  L9_2 = 0
  L10_2 = 0
  L11_2 = L4_2.w
  L12_2 = L4_2.x
  L11_2 = L11_2 + L12_2
  L12_2 = L4_2.h
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L8_2 = L5_2
  L7_2 = L5_2.SetSize
  L9_2 = L4_2.w
  L10_2 = L4_2.x
  L9_2 = L9_2 + L10_2
  L10_2 = L4_2.h
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.SpriteBox
  L9_2 = L9_2()
  L8_2.Image = L5_2
  L10_2 = {}
  L11_2 = L2_2.left
  L11_2 = -L11_2
  L12_2 = L2_2.top
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.Pos = L10_2
  L10_2 = {}
  L11_2 = L2_2.width
  L12_2 = L4_2.x
  L12_2 = L12_2 * L6_2
  L11_2 = L11_2 + L12_2
  L12_2 = L2_2.height
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.Size = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L3_1.create_delayed_container
  L9_2 = {}
  L10_2 = {}
  L11_2 = 100
  L12_2 = 150
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L9_2.scale = 0.5
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.AddObject
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L9_2.ScaleX = -0.86
  L9_2.ScaleY = 0.76
  L10_2 = {}
  L11_2 = L4_2.w
  L11_2 = L11_2 * L6_2
  L11_2 = 2 + L11_2
  L12_2 = 16
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.Translate = L10_2
  L2_2.object = L8_2
end

L12_1.setup_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "start_offer_v2"
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.data = L2_2
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.start_offer_v2
  L3_2 = L3_2.donate_id
  A0_2.donate_id = L3_2
  L3_2 = L11_1.donate
  L3_2 = L3_2.by_id
  L4_2 = A0_2.donate_id
  L3_2 = L3_2[L4_2]
  A0_2.donate_def = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.set_hot
  L3_2(L4_2)
  L3_2 = L6_1
  L4_2 = L3_2
  L3_2 = L3_2.get_localized_price
  L5_2 = A0_2.donate_def
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "buy"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "purchase_bnt_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
  L4_2 = L5_1.int_to_string
  L5_2 = A0_2.donate_def
  L5_2 = L5_2.vip_points
  if not L5_2 then
    L5_2 = A0_2.donate_def
    L5_2 = L5_2.gems
  end
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "vip_points_tb"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.base_gems_format"]
  L7_2.points = L4_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hot"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2.donate_def
    L3_2 = L2_2 or L3_2
    if L2_2 then
      L3_2 = L2_2.sale
    end
    L1_2.visible = L3_2
    if L3_2 then
      L5_2 = L1_2
      L4_2 = L1_2.findWidget
      L6_2 = "hot_count"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = "x"
      L6_2 = L3_2
      L5_2 = L5_2 .. L6_2
      L4_2.caption = L5_2
      L5_2 = L1_2
      L4_2 = L1_2.findWidget
      L6_2 = "hot_descr"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["newbie_offer.benefit"]
      L8_2 = L3_2 * 100
      L6_2.count = L8_2
      L6_2[1] = L7_2
      L5_2 = L5_2(L6_2)
      L4_2.caption = L5_2
    end
  end
end

L12_1.set_hot = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2.ds
  L3_2 = L3_2.donate
  L4_2 = A0_2.donate_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_gems_for_purchase
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = {}
  L6_2 = L4_1.reward_type
  L6_2 = L6_2.gems
  L5_2.type = L6_2
  L5_2.amount = L4_2
  L6_2 = L8_1.fill_offers_reward
  L7_2 = L1_2
  L8_2 = {}
  L9_2 = L5_2
  L8_2[1] = L9_2
  L9_2 = {}
  L9_2.x = 8
  L9_2.y = 10
  L9_2.scale = 1.9
  L10_2 = A0_2.item_popup
  L9_2.popup = L10_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L1_2
  L6_2 = L1_2.findSkinWidget
  L8_2 = "x_value"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.setProperty
    L9_2 = "FontName"
    L10_2 = "ng_main_12_ol"
    L7_2(L8_2, L9_2, L10_2)
  end
end

L12_1.fill_rewards = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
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

L12_1.update = L13_1

function L13_1(A0_2)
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
  L6_2 = L7_1.timediff_tostring
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  A0_2.time = 1
end

L12_1.update_timer = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_purchase_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.on_buy_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    A0_2.lock_close = true
    L0_3 = L10_1.purchas_item_select
    L1_3 = A0_2.donate_def
    L2_3 = A0_2
    L3_3 = A1_2
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      A0_2.lock_close = nil
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
    end
    A0_2.lock_close = nil
  end
  
  L2_2(L3_2, L4_2)
end

L12_1.on_purchase_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "reward_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.drop_rewards
  L8_2 = L6_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L7_2 = ui_event_sound
  L8_2 = "purchase_crystall"
  L7_2(L8_2)
end

L12_1.drop_rewards = L13_1
return L12_1
