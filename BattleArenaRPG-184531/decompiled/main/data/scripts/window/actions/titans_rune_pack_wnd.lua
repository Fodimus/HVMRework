local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.actions.rune_pack.rune_pack_wnd"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L12_1
L13_1 = L13_1(L14_1)
L13_1.name = "titans_rune_pack_window"

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.action_name = "titans_rune_pack"
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.titans_rune_pack.title"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["titans_rune_pack.descr"]
  L1_2.caption = L2_2
end

L13_1.on_show = L14_1
L14_1 = {}
L15_1 = "rune_pack_ornament_blue"
L16_1 = "rune_pack_ornament_purple"
L17_1 = "rune_pack_ornament_orange"
L14_1[1] = L15_1
L14_1[2] = L16_1
L14_1[3] = L17_1
L15_1 = {}
L16_1 = "rune_pack_glow_bl"
L17_1 = "rune_pack_glow_purple"
L18_1 = "rune_pack_glow_orange"
L15_1[1] = L16_1
L15_1[2] = L17_1
L15_1[3] = L18_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/actions/rune_pack/pack.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "cell_root"
  L5_2 = L5_2(L6_2, L7_2)
  if A3_2 == 2 then
    L7_2 = L5_2
    L6_2 = L5_2.changeWidgetSkin
    L8_2 = "nx_action_bg_purple"
    L6_2(L7_2, L8_2)
  elseif A3_2 == 3 then
    L7_2 = L5_2
    L6_2 = L5_2.changeWidgetSkin
    L8_2 = "nx_action_bg_orange"
    L6_2(L7_2, L8_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "ornament"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/actions/"
  L10_2 = L14_1[A3_2]
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "benefit_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "x_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2.donate
  L9_2 = L9_2.sale
  L10_2 = "x"
  L11_2 = L9_2
  L10_2 = L10_2 .. L11_2
  L8_2.caption = L10_2
  L11_2 = L7_2
  L10_2 = L7_2.findWidget
  L12_2 = "benefit"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["newbie_offer.benefit"]
  L14_2 = L9_2 * 100
  L12_2.count = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L10_2.caption = L11_2
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "runes_container"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = {}
  L12_2 = {}
  L13_2 = 0
  L14_2 = ipairs
  L15_2 = A2_2.sale
  L15_2 = L15_2.variants
  L15_2 = L15_2.by_n_sorted
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.type
    L20_2 = L7_1.extra_reward_type
    L20_2 = L20_2.titans_rune_rnd
    if L19_2 == L20_2 then
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L11_2
      L21_2 = {}
      L22_2 = L18_2.type
      L21_2.type = L22_2
      L22_2 = L18_2.amount
      L21_2.amount = L22_2
      L22_2 = tonumber
      L23_2 = L18_2.tag
      L22_2 = L22_2(L23_2)
      L21_2.quality = L22_2
      L19_2(L20_2, L21_2)
    else
      L19_2 = L18_2.type
      L20_2 = L7_1.reward_type
      L20_2 = L20_2.item
      if L19_2 == L20_2 then
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L12_2
        L21_2 = {}
        L22_2 = L18_2.type
        L21_2.type = L22_2
        L22_2 = L18_2.amount
        L21_2.amount = L22_2
        L22_2 = L18_2.id
        L21_2.id = L22_2
        L19_2(L20_2, L21_2)
      else
        L19_2 = L18_2.type
        L20_2 = L7_1.reward_type
        L20_2 = L20_2.gems
        if L19_2 == L20_2 then
          L19_2 = L1_1.instance
          L19_2 = L19_2.model
          L19_2 = L19_2.user
          L20_2 = L19_2
          L19_2 = L19_2.get_vip_bonus_gems
          L21_2 = L18_2.amount
          L19_2 = L19_2(L20_2, L21_2)
          L13_2 = L19_2
        end
      end
    end
  end
  L15_2 = L4_2
  L14_2 = L4_2.findWidget
  L16_2 = "gems_container"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.alpha = 0
  L15_2 = L4_2
  L14_2 = L4_2.findWidget
  L16_2 = "pack_title"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L11_1.int_to_string
  L16_2 = L13_2
  L15_2 = L15_2(L16_2)
  L16_2 = TRSTR
  L16_2 = L16_2.icon_gems
  L15_2 = L15_2 .. L16_2
  L14_2.caption = L15_2
  L14_2 = nil
  L15_2 = #L11_2
  if L15_2 == 2 then
    L15_2 = {}
    L16_2 = {}
    L17_2 = 35
    L18_2 = 0
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L17_2 = {}
    L18_2 = 35
    L19_2 = 50
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L14_2 = L15_2
  else
    L15_2 = #L11_2
    if L15_2 == 3 then
      L15_2 = {}
      L16_2 = {}
      L17_2 = 35
      L18_2 = 0
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L17_2 = {}
      L18_2 = 5
      L19_2 = 50
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L18_2 = {}
      L19_2 = 65
      L20_2 = 50
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L15_2[3] = L18_2
      L14_2 = L15_2
    else
      L15_2 = #L11_2
      if L15_2 == 4 then
        L15_2 = {}
        L16_2 = {}
        L17_2 = 5
        L18_2 = 0
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L17_2 = {}
        L18_2 = 65
        L19_2 = 0
        L17_2[1] = L18_2
        L17_2[2] = L19_2
        L18_2 = {}
        L19_2 = 5
        L20_2 = 50
        L18_2[1] = L19_2
        L18_2[2] = L20_2
        L19_2 = {}
        L20_2 = 65
        L21_2 = 50
        L19_2[1] = L20_2
        L19_2[2] = L21_2
        L15_2[1] = L16_2
        L15_2[2] = L17_2
        L15_2[3] = L18_2
        L15_2[4] = L19_2
        L14_2 = L15_2
      end
    end
  end
  L15_2 = ipairs
  L16_2 = L11_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = {}
    L21_2 = L14_2 or L21_2
    if L14_2 then
      L21_2 = L14_2[L18_2]
      if not L21_2 then
        L21_2 = {}
      end
      L21_2 = L21_2[1]
    end
    L20_2.x = L21_2
    L21_2 = L14_2 or L21_2
    if L14_2 then
      L21_2 = L14_2[L18_2]
      if not L21_2 then
        L21_2 = {}
      end
      L21_2 = L21_2[2]
    end
    L20_2.y = L21_2
    if A3_2 == 3 then
      L21_2 = {}
      L21_2.w = 62
      L21_2.h = 62
      if L21_2 then
        goto lbl_225
      end
    end
    L21_2 = {}
    L21_2.w = 138
    L21_2.h = 96
    ::lbl_225::
    L22_2 = L8_1.create_image_widget
    L23_2 = L5_2
    L24_2 = L21_2
    L22_2 = L22_2(L23_2, L24_2)
    if A3_2 == 3 then
      L23_2 = MyGUI
      L23_2 = L23_2.IntPoint
      L24_2 = L20_2.x
      L25_2 = L20_2.y
      L25_2 = L25_2 + 38
      L23_2 = L23_2(L24_2, L25_2)
      if L23_2 then
        goto lbl_245
      end
    end
    L23_2 = MyGUI
    L23_2 = L23_2.IntPoint
    L24_2 = L20_2.x
    L24_2 = L24_2 - 38
    L25_2 = L20_2.y
    L23_2 = L23_2(L24_2, L25_2)
    ::lbl_245::
    L22_2.position = L23_2
    L23_2 = application
    L23_2 = L23_2.resources
    L24_2 = L23_2
    L23_2 = L23_2.GetDelayedImage
    L25_2 = "gamedata/art/actions/"
    L26_2 = L15_1[A3_2]
    L27_2 = ".nxi"
    L25_2 = L25_2 .. L26_2 .. L27_2
    L23_2 = L23_2(L24_2, L25_2)
    L22_2.image = L23_2
    L23_2 = L8_1.fill_titans_rune_rnd
    L24_2 = L10_2
    L25_2 = L19_2
    L26_2 = {}
    L27_2 = A0_2.popup
    L26_2.popup = L27_2
    L27_2 = L20_2.x
    L26_2.x = L27_2
    L27_2 = L20_2.y
    L26_2.y = L27_2
    L26_2.glare = true
    L23_2(L24_2, L25_2, L26_2)
  end
  L16_2 = L4_2
  L15_2 = L4_2.findWidget
  L17_2 = "items_container"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L15_2.width
  L17_2 = 30
  L18_2 = math
  L18_2 = L18_2.ceil
  L19_2 = #L12_2
  L19_2 = L19_2 * L17_2
  L19_2 = L16_2 - L19_2
  L19_2 = L19_2 / 2
  L18_2 = L18_2(L19_2)
  L19_2 = next
  L20_2 = L12_2
  L19_2 = L19_2(L20_2)
  if L19_2 then
    L19_2 = L8_1.fill_mixed
    L20_2 = L15_2
    L21_2 = L12_2
    L22_2 = {}
    L23_2 = A0_2.popup
    L22_2.popup = L23_2
    L22_2.x = L18_2
    L22_2.step = L17_2
    L22_2.dnt_destroy = true
    L23_2 = get_popup_text
    L22_2.get_popup_text = L23_2
    L19_2(L20_2, L21_2, L22_2)
  end
  L20_2 = L4_2
  L19_2 = L4_2.findWidget
  L21_2 = "buy_bnt"
  L19_2 = L19_2(L20_2, L21_2)
  L21_2 = L19_2
  L20_2 = L19_2.eventMouseButtonClick
  
  function L22_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A3_2
    L0_3(L1_3, L2_3)
  end
  
  L20_2(L21_2, L22_2)
  L20_2 = L6_1
  L21_2 = L20_2
  L20_2 = L20_2.get_localized_price
  L22_2 = A2_2.donate
  L20_2 = L20_2(L21_2, L22_2)
  L19_2.caption = L20_2
  L22_2 = L4_2
  L21_2 = L4_2.findWidget
  L23_2 = "vip_points"
  L21_2 = L21_2(L22_2, L23_2)
  L22_2 = L0_1.format
  L23_2 = {}
  L24_2 = TRSTR
  L24_2 = L24_2["vip_shop.base_gems_format"]
  L25_2 = A2_2.donate
  L25_2 = L25_2.vip_points
  if not L25_2 then
    L25_2 = A2_2.donate
    L25_2 = L25_2.gems
  end
  L23_2.points = L25_2
  L23_2[1] = L24_2
  L22_2 = L22_2(L23_2)
  L21_2.caption = L22_2
  L23_2 = A0_2
  L22_2 = A0_2.update_pack_widget
  L24_2 = A3_2
  L22_2(L23_2, L24_2)
end

L13_1.load_pack_widget = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pack_"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "cell_root"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "buy_bnt"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "buyed"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.visible = true
  L8_2 = L6_2.visible
  L8_2 = not L8_2
  L7_2.visible = L8_2
end

L13_1.update_pack_widget = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.packs
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    return
  end
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = A0_2.action_name
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
    return
  end
  L6_2 = L2_2.donate
  L6_2 = L6_2.id
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2.lock_close = true
    L0_3 = L2_2.donate
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "pack_"
    L4_3 = A1_2
    L3_3 = L3_3 .. L4_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L9_1.purchas_item_select
    L3_3 = L0_3
    L4_3 = A0_2
    L5_3 = L1_3
    L6_3 = true
    L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_pack_widget
    L4_3 = A1_2
    L2_3(L3_3, L4_3)
    A0_2.lock_close = false
  end
  
  L7_2(L8_2, L9_2)
end

L13_1.on_purchase_click = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.get_locker
    L8_2 = "gems"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.get_locker
      L8_2 = "gems"
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = A1_2
      L7_2 = A1_2.findWidget
      L9_2 = "gems_container"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = {}
        L9_2 = L7_2.absolutePosition
        L9_2 = L9_2.left
        L10_2 = L7_2.size
        L10_2 = L10_2.width
        L10_2 = L10_2 / 3
        L9_2 = L9_2 + L10_2
        L10_2 = L7_2.absolutePosition
        L10_2 = L10_2.top
        L11_2 = L7_2.size
        L11_2 = L11_2.height
        L11_2 = L11_2 / 2
        L10_2 = L10_2 + L11_2
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L9_2 = A0_2.scene
        L10_2 = L9_2
        L9_2 = L9_2.drop_resource
        L11_2 = {}
        L11_2.locker = L6_2
        L12_2 = L6_2._diff
        L11_2.count = L12_2
        L11_2.start_pos = L8_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = L6_2
        L8_2 = L6_2.free
        L8_2(L9_2)
      end
    end
  end
  L6_2 = L4_1.drop_rewards
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "items_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
  L6_2 = require
  L7_2 = "window.titans.rune.random_rune_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L8_2 = A5_2.drop_rune_rnd
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
end

L13_1.drop_rewards = L16_1
return L13_1
