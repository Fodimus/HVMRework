local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.iap"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.vip.vip_shop_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.time"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_fill"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.string"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = L1_1.class
L16_1 = L2_1
L15_1 = L15_1(L16_1)
L15_1.name = "start_offer_wnd"
L16_1 = 3

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/start_offer_window.layout"
  L1_2 = {}
  A0_2._item_widgets = L1_2
  A0_2._time = 0
end

L15_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "start_offer"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_packs
  L2_2 = L2_2(L3_2)
  A0_2.packs = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_packs
  L2_2(L3_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "start_offer_view"
  L5_2 = A0_2.action
  L5_2 = L5_2.start_at
  L2_2(L3_2, L4_2, L5_2)
end

L15_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = L3_1.instance
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L0_1.start_offer_packs
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2.model
    L9_2 = L9_2.donate
    L10_2 = L8_2.donate_id
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2.last_purchased_at
    if 0 < L10_2 then
      L3_2 = L3_2 + 1
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L1_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    L10_2 = math
    L10_2 = L10_2.fmod
    L11_2 = L7_2
    L12_2 = L16_1
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 == 0 then
      L10_2 = L16_1
      if L3_2 == L10_2 then
        L10_2 = {}
        L1_2 = L10_2
        L3_2 = 0
      end
    end
    L10_2 = #L1_2
    L11_2 = L16_1
    if L10_2 == L11_2 then
      break
    end
  end
  return L1_2
end

L15_1.get_packs = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L16_1
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2._item_widgets
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L5_2 = MyGUI
      L5_2 = L5_2.Gui
      L5_2 = L5_2.getInstancePtr
      L5_2 = L5_2()
      L6_2 = L5_2
      L5_2 = L5_2.destroyWidget
      L7_2 = A0_2._item_widgets
      L7_2 = L7_2[L4_2]
      L5_2(L6_2, L7_2)
      L5_2 = A0_2._item_widgets
      L5_2[L4_2] = nil
    end
  end
  L1_2 = 1
  L2_2 = L16_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.packs
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "pack_"
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = MyGUI
      L7_2 = L7_2.LayoutManager
      L7_2 = L7_2.getInstancePtr
      L7_2 = L7_2()
      L8_2 = L7_2
      L7_2 = L7_2.loadLayout
      L9_2 = "ui/actions/start_offer_pack.layout"
      L10_2 = ""
      L11_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = L7_2[1]
      L8_2 = A0_2._item_widgets
      L8_2[L4_2] = L7_2
      L9_2 = A0_2
      L8_2 = A0_2.fill_item_pack
      L10_2 = L4_2
      L11_2 = L5_2
      L12_2 = L7_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L15_1.fill_packs = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L4_2 = L3_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.start_offer
  L7_2 = L5_2
  L6_2 = L5_2.pack_can_buy
  L8_2 = L4_2
  L9_2 = A2_2.id
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = false
  L9_2 = A3_2
  L8_2 = A3_2.findWidget
  L10_2 = "lock_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A3_2
  L9_2 = A3_2.findWidget
  L11_2 = "got_lb"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A3_2
  L10_2 = A3_2.findWidget
  L12_2 = "buy"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L4_2.model
  L11_2 = L11_2.donate
  L12_2 = A2_2.donate_id
  L11_2 = L11_2[L12_2]
  L12_2 = L11_2.last_purchased_at
  if 0 < L12_2 then
    L10_2.visible = false
    L8_2.visible = false
    L9_2.visible = true
    L7_2 = true
  elseif not L6_2 then
    L10_2.visible = false
    L9_2.visible = false
    L8_2.visible = true
  else
    L10_2.visible = true
    L8_2.visible = false
    L9_2.visible = false
  end
  L12_2 = L7_1
  L13_2 = L12_2
  L12_2 = L12_2.get_localized_price
  L14_2 = A2_2.donate
  L12_2 = L12_2(L13_2, L14_2)
  L10_2.caption = L12_2
  L13_2 = A3_2
  L12_2 = A3_2.findWidget
  L14_2 = "vip_points"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L1_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["vip_shop.base_gems_format"]
  L16_2 = A2_2.donate
  L16_2 = L16_2.vip_points
  L14_2.points = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L13_2 = L9_2.visible
  L13_2 = not L13_2
  L12_2.visible = L13_2
  L13_2 = L5_1.setup_button_click
  L14_2 = L10_2
  
  function L15_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L13_2(L14_2, L15_2)
  L14_2 = A3_2
  L13_2 = A3_2.findWidget
  L15_2 = "pack_base"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L5_1.setup_button_click
  L15_2 = L13_2
  
  function L16_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L14_2(L15_2, L16_2)
  if L7_2 then
    L15_2 = A3_2
    L14_2 = A3_2.findWidget
    L16_2 = "cell_frame"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L14_2
    L14_2 = L14_2.changeWidgetSkin
    L16_2 = "cell_gold_frame_disactive"
    L14_2(L15_2, L16_2)
  end
  L15_2 = A3_2
  L14_2 = A3_2.findWidget
  L16_2 = "hot"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A2_2.donate
  L15_2 = L15_2.sale
  L17_2 = L14_2
  L16_2 = L14_2.findWidget
  L18_2 = "hot_count"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = "x"
  L18_2 = L15_2
  L17_2 = L17_2 .. L18_2
  L16_2.caption = L17_2
  L17_2 = L14_2
  L16_2 = L14_2.findWidget
  L18_2 = "hot_descr"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L1_1.format
  L18_2 = {}
  L19_2 = TRSTR
  L19_2 = L19_2["newbie_offer.benefit"]
  L20_2 = L15_2 * 100
  L18_2.count = L20_2
  L18_2[1] = L19_2
  L17_2 = L17_2(L18_2)
  L16_2.caption = L17_2
  L16_2 = not L7_2
  L14_2.enabled = L16_2
  if L7_2 then
    L17_2 = L14_2
    L16_2 = L14_2.findWidget
    L18_2 = "pink_panel"
    L16_2 = L16_2(L17_2, L18_2)
    L16_2.colour = "#969696"
  end
  L17_2 = A3_2
  L16_2 = A3_2.findWidget
  L18_2 = "glow"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = application
  L17_2 = L17_2.resources
  L18_2 = L17_2
  L17_2 = L17_2.GetDelayedImage
  L19_2 = "gamedata/art/actions/start_offer_glow.nxi"
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.image = L17_2
  L17_2 = L6_2 or L17_2
  if L6_2 then
    L17_2 = not L7_2
  end
  L16_2.visible = L17_2
  L17_2 = 0
  L18_2 = 0
  L19_2 = ipairs
  L20_2 = A2_2.variants
  L20_2 = L20_2.by_n_sorted
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L24_2 = nil
    L25_2 = L23_2.type
    L26_2 = L9_1.reward_type
    L26_2 = L26_2.avatar
    if L25_2 == L26_2 then
      L26_2 = A3_2
      L25_2 = A3_2.findWidget
      L27_2 = "avatar"
      L25_2 = L25_2(L26_2, L27_2)
      L24_2 = L25_2
      L26_2 = L24_2
      L25_2 = L24_2.findWidget
      L27_2 = "icon"
      L25_2 = L25_2(L26_2, L27_2)
      L26_2 = L5_1.get_avatar_image
      L27_2 = L23_2.tag
      L26_2 = L26_2(L27_2)
      L25_2.image = L26_2
      L26_2 = L24_2
      L25_2 = L24_2.findWidget
      L27_2 = "frame"
      L25_2 = L25_2(L26_2, L27_2)
      L25_2.multistate = 1
      L27_2 = L24_2
      L26_2 = L24_2.setUserString
      L28_2 = "drop_to"
      L29_2 = "avatars"
      L26_2(L27_2, L28_2, L29_2)
    else
      L25_2 = L23_2.type
      L26_2 = L9_1.reward_type
      L26_2 = L26_2.gems
      if L25_2 == L26_2 then
        L26_2 = A3_2
        L25_2 = A3_2.findWidget
        L27_2 = "gems"
        L25_2 = L25_2(L26_2, L27_2)
        L24_2 = L25_2
        L25_2 = L6_1.resource_cell
        L26_2 = L24_2
        L27_2 = {}
        L28_2 = L9_1.reward_type
        L28_2 = L28_2._tostring
        L29_2 = L23_2.type
        L28_2 = L28_2[L29_2]
        L27_2.resource_name = L28_2
        L28_2 = L13_1.int_to_string
        L29_2 = L23_2.amount
        L28_2 = L28_2(L29_2)
        L27_2.amount = L28_2
        L25_2(L26_2, L27_2)
        L26_2 = L24_2
        L25_2 = L24_2.setUserString
        L27_2 = "create_fireworks"
        L28_2 = L9_1.reward_type
        L28_2 = L28_2._tostring
        L29_2 = L23_2.type
        L28_2 = L28_2[L29_2]
        L25_2(L26_2, L27_2, L28_2)
        L26_2 = L24_2
        L25_2 = L24_2.setUserString
        L27_2 = "item_amount"
        L28_2 = L23_2.amount
        L25_2(L26_2, L27_2, L28_2)
      else
        L26_2 = A3_2
        L25_2 = A3_2.findWidget
        L27_2 = "rewards_container"
        L25_2 = L25_2(L26_2, L27_2)
        L26_2 = {}
        L26_2.x = L17_2
        L26_2.y = L18_2
        L27_2 = L12_1.create_mini_reward_item
        L28_2 = L25_2
        L29_2 = L23_2
        L30_2 = L26_2
        L31_2 = {}
        L31_2.skin = "nx_item_40x35_text_no_select"
        L31_2.skin_x = 40
        L31_2.skin_y = 35
        L31_2.dnt_destroy = true
        L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
        L24_2 = L27_2
        L24_2.inheritsPick = false
        L24_2.needMouse = true
        L17_2 = L17_2 + 54
        if 60 < L17_2 then
          L17_2 = 0
          L18_2 = 50
        end
      end
    end
    if L24_2 then
      L25_2 = L12_1.set_not_active
      L26_2 = L24_2
      L27_2 = L23_2.type
      L28_2 = L7_2
      L25_2(L26_2, L27_2, L28_2)
      L25_2 = L5_1.setup_button_click
      L26_2 = L24_2
      
      function L27_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_reward_popup
        L2_3 = L24_2
        L3_3 = {}
        L4_3 = L23_2.type
        L3_3.reward_type = L4_3
        L4_3 = L23_2.id
        L3_3.reward_id = L4_3
        L4_3 = L23_2.amount
        L3_3.reward_amount = L4_3
        L4_3 = L23_2.tag
        L3_3.reward_tag = L4_3
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L25_2(L26_2, L27_2)
    end
  end
  if 1 < A1_2 then
    L20_2 = A0_2
    L19_2 = A0_2.create_arrows
    L21_2 = A3_2
    L19_2(L20_2, L21_2)
  end
end

L15_1.fill_item_pack = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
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

L15_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.action
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - L2_2
    if L4_2 < 0 then
      A0_2._need_close = true
      L4_2 = 0
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "timer"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L11_1.timediff_tostring
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2.lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L15_1.update = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "start_offer"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
end

L15_1.on_show_modal = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.lock_close
  if L2_2 then
    return
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "start_offer"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2.packs
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    return
  end
  L5_2 = L3_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.start_offer
  L8_2 = L6_2
  L7_2 = L6_2.pack_can_buy
  L9_2 = L5_2
  L10_2 = L4_2.id
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L5_2.model
  L8_2 = L8_2.donate
  L9_2 = L4_2.donate_id
  L8_2 = L8_2[L9_2]
  L9_2 = A0_2._item_widgets
  L9_2 = L9_2[A1_2]
  L10_2 = L8_2.last_purchased_at
  if 0 < L10_2 then
    return
  elseif not L7_2 then
    L10_2 = L15_1
    L11_2 = L10_2
    L10_2 = L10_2.show_poppup
    L12_2 = L9_2
    L13_2 = TRSTR
    L13_2 = L13_2["start_offer.lock"]
    L10_2(L11_2, L12_2, L13_2)
    return
  end
  L11_2 = A0_2
  L10_2 = A0_2.start_thread
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    A0_2.lock_close = true
    L0_3 = L4_2.donate
    L1_3 = L8_1.purchas_item_select
    L2_3 = L0_3
    L3_3 = A0_2
    L4_3 = L9_2
    L5_3 = true
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_all_items
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.goto_new_packs
    L1_3(L2_3)
    A0_2.lock_close = false
  end
  
  L10_2(L11_2, L12_2)
end

L15_1.on_purchase_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 1
  L2_2 = L16_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.fill_item_pack
    L7_2 = L4_2
    L8_2 = A0_2.packs
    L8_2 = L8_2[L4_2]
    L9_2 = A0_2._item_widgets
    L9_2 = L9_2[L4_2]
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L15_1.update_all_items = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L5_1.drop_rewards_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "avatar"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = L5_1.drop_rewards_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "gems"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rewards_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.drop_rewards
  L6_2 = L4_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L15_1.drop_rewards = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.start_offer
  L4_2 = L2_2
  L3_2 = L2_2.have_pack
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_packs
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.packs
  L4_2 = L4_2[1]
  if L4_2 then
    L4_2 = L3_2[1]
    if L4_2 then
      L4_2 = A0_2.packs
      L4_2 = L4_2[1]
      L4_2 = L4_2.id
      L5_2 = L3_2[1]
      L5_2 = L5_2.id
      if L4_2 == L5_2 then
        return
      end
    end
  end
  A0_2.packs = L3_2
  L4_2 = 0.3
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "pack_"
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L15_1.animated_hide
    L11_2 = L9_2
    L12_2 = L4_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L1_1.pause
  L6_2 = L4_2
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_packs
  L5_2(L6_2)
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "pack_"
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L15_1.animated_show
    L11_2 = L9_2
    L12_2 = L4_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L1_1.pause
  L6_2 = L4_2
  L5_2(L6_2)
end

L15_1.goto_new_packs = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "arrow"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = false
  end
  L3_2 = L4_1.build_sequency
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerScaleX
  L8_2 = A0_2.Transform
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 1
  L6_2.End = 0.05
  L6_2[1] = L7_2
  L5_2.time = A1_2
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = A0_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L15_1.animated_hide = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L4_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerScaleX
  L7_2 = A0_2.Transform
  L6_2 = L6_2(L7_2)
  L5_2.Begin = 0.05
  L5_2.End = 1
  L5_2[1] = L6_2
  L4_2.time = A1_2
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "arrow"
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L0_3.visible = true
    end
  end
  
  L4_2.on_end = L6_2
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  L3_2 = A0_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L15_1.animated_show = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.reward_popup
  if not L3_2 then
    L3_2 = L10_1
    L4_2 = A0_2.root
    L5_2 = nil
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.reward_popup = L3_2
  end
  L3_2 = A0_2.reward_popup
  L3_2 = L3_2.get_reward_info
  L4_2 = A2_2
  L5_2 = nil
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.reward_popup
  L5_2 = L4_2
  L4_2 = L4_2.update_info
  L6_2 = L3_2
  L7_2 = {}
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.reward_popup
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L15_1.show_reward_popup = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L14_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget_vert
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_poppup = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "arrow"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.big_right_arrow
  L5_2 = L1_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.SpriteBox
  L7_2 = L7_2()
  L6_2.Image = L4_2
  L8_2 = {}
  L9_2 = -24
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2.Pos = L8_2
  L8_2 = {}
  L9_2 = L2_2.width
  L10_2 = L2_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2.Size = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L2_2.object = L3_2
end

L15_1.create_arrows = L17_1
return L15_1
