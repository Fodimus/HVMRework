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
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.money_get"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "season_battle_offer_window"
L12_1.parent_visible = true

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/season_battle/offer_window.layout"
  A0_2.time = 0
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2.offer
  L5_2 = L3_2
  L4_2 = L3_2.is_active
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L4_2 = L9_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/baloon_title.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.item_popup = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_window
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_anim_item
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_rewards
  L4_2(L5_2)
  A0_2._active = true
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
  L2_2 = L2_2.GetImage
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
  L11_2 = 0
  L12_2 = 0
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sale_item"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1.fill_season_offer_item
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = require
  L3_2 = "utils.animation"
  L2_2 = L2_2(L3_2)
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_animation"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L5_2.height
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L6_2 * 0.5
  L10_2 = L7_2 * 0.5
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.Translate = L8_2
  L8_2 = L2_2.load_skeleton_animation
  L9_2 = {}
  L9_2.skelet = "/images/animations/item_back.nxa"
  L9_2.scale = 0.3
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2.controller
  L9_2(L10_2, L11_2)
  L9_2 = L8_2.controller
  L10_2 = L9_2
  L9_2 = L9_2.StartAnimation
  L11_2 = "Loop"
  L12_2 = true
  L9_2(L10_2, L11_2, L12_2)
  L5_2.object = L3_2
  L10_2 = L3_2
  L9_2 = L3_2.AddObject
  L11_2 = L8_2.container
  L9_2(L10_2, L11_2)
end

L12_1.fill_anim_item = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle
  L4_2 = L2_2
  L3_2 = L2_2.get_battle_pass_donate
  L5_2 = "golden"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._donate_def = L3_2
  L4_2 = L5_1
  L5_2 = L4_2
  L4_2 = L4_2.get_localized_price
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "buy"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findSkinWidget
  L7_2 = "purchase_bnt_lb"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "vip_points_tb"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.base_gems_format"]
  L9_2 = L4_1.int_to_string
  L10_2 = L3_2.vip_points
  if not L10_2 then
    L10_2 = L3_2.gems
  end
  L9_2 = L9_2(L10_2)
  L7_2.points = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.set_hot
  L5_2(L6_2)
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hot"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "hot_count"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.caption = "x3"
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "hot_descr"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["newbie_offer.benefit"]
    L4_2.count = 300
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  end
end

L12_1.set_hot = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.createWidget
  L4_2 = "ImageWidget"
  L5_2 = "ng_common_image_keep_aspect"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = 48
  L10_2 = 40
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2()
  L8_2 = ""
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = "golden_pass"
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.season_battle
  L4_2 = L4_2[L3_2]
  L2_2.image = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.eventMouseButtonPressed
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2.item_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L4_3 = TRSTR
    L4_3 = L4_3["season_battle.golden"]
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reward_lable"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.season_battle
  L7_2 = L6_2.offer
  L9_2 = L7_2
  L8_2 = L7_2.get_bonus
  L8_2 = L8_2(L9_2)
  A0_2._bonus = L8_2
  L9_2 = "#fbcc0f +"
  L10_2 = L4_1.int_to_string
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  L11_2 = "#ffffff"
  L12_2 = TRSTR
  L12_2 = L12_2.icon_season_progress
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  L4_2.caption = L9_2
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.season_battle
  L6_2 = L4_2
  L5_2 = L4_2.get_season_info
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2.end_at
    if L6_2 then
      goto lbl_19
    end
  end
  L1_2.caption = "---"
  do return end
  ::lbl_19::
  L6_2 = L5_2.end_at
  L6_2 = L6_2 - L3_2
  if L6_2 < 0 then
    L6_2 = 0
    L7_2 = A0_2._lock_close
    if not L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.close
      L7_2(L8_2)
    end
  end
  L7_2 = L6_1.timediff_tostring
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L1_2.caption = L7_2
  L7_2 = A0_2.time
  L7_2 = L7_2 + 1
  A0_2.time = L7_2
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
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_next_pass_level
  L2_2 = L2_2(L3_2)
  if not L2_2 or L2_2 ~= "golden" then
    L3_2 = A0_2._lock_close
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
    return
  end
  L3_2 = A0_2._donate_def
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_1.instance
    L0_3 = L0_3.model
    L0_3 = L0_3.season_rewards
    L1_3 = L0_3
    L0_3 = L0_3.can_buy_pass
    L2_3 = L2_2
    L0_3 = L0_3(L1_3, L2_3)
    A0_2._lock_close = true
    if L0_3 then
      L1_3 = L7_1.purchas_item_select
      L2_3 = L3_2
      L3_3 = A0_2
      L4_3 = nil
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        A0_2.purchased = true
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.drop_rewards
        L1_3(L2_3)
      end
    end
    A0_2._lock_close = false
  end
  
  L4_2(L5_2, L6_2)
end

L12_1.on_purchase_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._prev_modal
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rewards_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.getChildAt
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  if L1_2 then
    L3_2 = L1_2.name
    if L3_2 == "season_battle_modal" then
      L3_2 = L3_1.widget_to_drop
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L3_2.image_scale = 1
      L4_2 = L1_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "battle_pass_icon"
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        return
      end
      L5_2 = {}
      L6_2 = L4_2.absoluteLeft
      L7_2 = L4_2.width
      L7_2 = L7_2 * 0.4
      L6_2 = L6_2 + L7_2
      L7_2 = L4_2.absoluteTop
      L8_2 = L4_2.height
      L8_2 = L8_2 * 0.5
      L7_2 = L7_2 + L8_2
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L6_2 = L10_1.play
      L7_2 = {}
      L7_2.modal = L1_2
      L8_2 = L3_2.image
      L7_2.icon = L8_2
      L8_2 = L3_2.from
      L7_2.start_pos = L8_2
      L7_2.end_pos = L5_2
      L7_2.time = 0.8
      L7_2.hide_time = 0
      L8_2 = L3_2.image_scale
      L8_2 = L8_2 * 0.5
      L7_2.end_scale = L8_2
      L8_2 = {}
      L9_2 = 0
      L10_2 = -50
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2.delta = L8_2
      
      function L8_2()
        local L0_3, L1_3, L2_3
        L0_3 = L1_2.update_anim_content
        if L0_3 then
          L0_3 = L1_2
          L1_3 = L0_3
          L0_3 = L0_3.update_anim_content
          L2_3 = A0_2._bonus
          L0_3(L1_3, L2_3)
        end
      end
      
      L7_2.on_end = L8_2
      L6_2(L7_2)
  end
  else
    L4_2 = L2_2
    L3_2 = L2_2.setUserString
    L5_2 = "drop_to"
    L6_2 = "s_b"
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L3_1.widget_to_drop
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L3_2.image_scale = 1
    L4_2 = L3_1.drop_item
    L5_2 = L3_2
    L6_2 = L11_1.current_scene
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L12_1.drop_rewards = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.purchased
  if not L1_2 then
    L1_2 = A0_2._active
    if L1_2 then
      L1_2 = A0_2._prev_modal
      if L1_2 then
        L2_2 = L1_2.name
        if L2_2 == "season_battle_modal" then
          goto lbl_31
        end
      end
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "sale_item"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L3_1.widget_to_drop
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L3_2.image_scale = 1
      L4_2 = L3_1.drop_item
      L5_2 = L3_2
      L6_2 = L11_1.current_scene
      L4_2(L5_2, L6_2)
    end
  end
  ::lbl_31::
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L13_1
return L12_1
