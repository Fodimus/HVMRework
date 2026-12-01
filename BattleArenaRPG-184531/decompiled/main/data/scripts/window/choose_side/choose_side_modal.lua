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
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "choose_side_modal"

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_side/choose_side_window_v2.layout"
  A0_2._attack_time = 0
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L12_1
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
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L1_2 = {}
  A0_2.animation = L1_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.choose_side
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.action = L3_2
  L3_2 = A0_2.action
  if L3_2 then
    L3_2 = A0_2.action
    L3_2 = L3_2.active
    if L3_2 then
      goto lbl_45
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
  do return end
  ::lbl_45::
  L3_2 = L6_1
  L4_2 = L3_2
  L3_2 = L3_2.get_action_extra_data
  L5_2 = A0_2.action
  L5_2 = L5_2.def
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.extra_data = L3_2
  L3_2 = L6_1.donate
  L3_2 = L3_2.by_id
  L4_2 = A0_2.extra_data
  L4_2 = L4_2.donate_id
  L3_2 = L3_2[L4_2]
  A0_2.donate_def = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "left_hero"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.left_hero_w = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "right_hero"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.right_hero_w = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_hero
  L5_2 = A0_2.left_hero_w
  L6_2 = L1_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.choose_side
  L6_2 = L6_2.left_hero
  L7_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_hero
  L5_2 = A0_2.right_hero_w
  L6_2 = L1_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.choose_side
  L6_2 = L6_2.right_hero
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2.extra_data
  L3_2 = L3_2.all_donate_id
  if L3_2 then
    L3_2 = L6_1.donate
    L3_2 = L3_2.by_id
    L4_2 = A0_2.extra_data
    L4_2 = L4_2.all_donate_id
    L3_2 = L3_2[L4_2]
    A0_2.all_donate_def = L3_2
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.get_localized_price
    L5_2 = A0_2.all_donate_def
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "buy_all_btn"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.left_hero_w
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "buy"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.right_hero_w
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "buy"
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.visible = true
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["choose_side.all_price.text"]
    L8_2.price = L3_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L4_2.caption = L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = 7
    L9_2 = 182
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.position = L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = 119
    L9_2 = 182
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.position = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.vs_bg_amimation
    L7_2(L8_2)
    L7_2 = L7_1.setup_button_click
    L8_2 = L4_2
    
    function L9_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.buy_all
      L0_3(L1_3)
    end
    
    L7_2(L8_2, L9_2)
  end
end

L13_1.on_show = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L13_1.on_close = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_close_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = L6_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "hero."
  L8_2 = L4_2.id
  L9_2 = ".name"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L5_2 = A0_2.extra_data
  if L5_2 then
    L5_2 = A0_2.extra_data
    L5_2 = L5_2.amount
    if L5_2 then
      goto lbl_23
    end
  end
  L5_2 = 0
  ::lbl_23::
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "descr"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 10 < L5_2
  L6_2.visible = L7_2
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["choose_side_high_hero_packs.item.text"]
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.show_hero
  L9_2 = A1_2
  L10_2 = L4_2
  L11_2 = A3_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "gems_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L11_1.fill_layout
  L10_2 = L7_2
  L11_2 = {}
  L11_2.id = A2_2
  L11_2.amount = L5_2
  L9_2(L10_2, L11_2)
  L9_2 = L11_1.resource_cell
  L10_2 = L8_2
  L11_2 = {}
  L12_2 = A0_2.donate_def
  L12_2 = L12_2.gems
  L11_2.amount = L12_2
  L12_2 = L5_1.reward_type
  L12_2 = L12_2._tostring
  L13_2 = L5_1.reward_type
  L13_2 = L13_2.gems
  L12_2 = L12_2[L13_2]
  L11_2.resource_name = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.findSkinWidget
  L11_2 = "x_value"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.findSkinWidget
  L12_2 = "x_value"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L7_2
  L11_2 = L7_2.findSkinWidget
  L13_2 = "type"
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2.visible = false
  end
  if L9_2 then
    L13_2 = L9_2
    L12_2 = L9_2.setProperty
    L14_2 = "TextAlign"
    L15_2 = "VCenter"
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = -4
    L14_2 = 27
    L12_2 = L12_2(L13_2, L14_2)
    L9_2.position = L12_2
  end
  if L10_2 then
    L13_2 = L10_2
    L12_2 = L10_2.setProperty
    L14_2 = "TextAlign"
    L15_2 = "VCenter"
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = -2
    L14_2 = 28
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.position = L12_2
  end
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "hero_click"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L7_1.setup_button_click
  L14_2 = L12_2
  
  function L15_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = L12_2
    L3_3 = {}
    L4_3 = L5_1.reward_type
    L4_3 = L4_3.item
    L3_3.reward_type = L4_3
    L4_3 = A2_2
    L3_3.reward_id = L4_3
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L13_2(L14_2, L15_2)
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "gems_click"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L7_1.setup_button_click
  L15_2 = L13_2
  
  function L16_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = L13_2
    L3_3 = {}
    L4_3 = L5_1.reward_type
    L4_3 = L4_3.gems
    L3_3.reward_type = L4_3
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L14_2(L15_2, L16_2)
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "buy"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L2_1
  L16_2 = L15_2
  L15_2 = L15_2.get_localized_price
  L17_2 = A0_2.donate_def
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.caption = L15_2
  L16_2 = A1_2
  L15_2 = A1_2.findWidget
  L17_2 = "vip_points"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["vip_shop.base_gems_format_short"]
  L19_2 = A0_2.donate_def
  L19_2 = L19_2.vip_points
  if not L19_2 then
    L19_2 = A0_2.donate_def
    L19_2 = L19_2.gems
  end
  L17_2.points = L19_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  L15_2 = L7_1.setup_button_click
  L16_2 = L14_2
  
  function L17_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.inapp_click
    L2_3 = A1_2
    L3_3 = L4_2.soul_stone_id
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L15_2(L16_2, L17_2)
end

L13_1.fill_hero = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  A0_2.locked = true
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L9_1.purchas_item_select
    L1_3 = A0_2.all_donate_def
    L2_3 = A0_2
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "buy_all_btn"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    else
      A0_2.locked = false
    end
  end
  
  L1_2(L2_2, L3_2)
end

L13_1.buy_all = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.locked
  if L3_2 then
    return
  end
  A0_2.locked = true
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = {}
    L1_3 = A0_2.donate_def
    L1_3 = L1_3.id
    L0_3.donate_id = L1_3
    L1_3 = A2_2
    L0_3.soul_stone_id = L1_3
    L1_3 = L3_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.exec_sync_command
    L3_3 = L4_1.choose_side_set
    L4_3 = L0_3
    L3_3, L4_3, L5_3, L6_3, L7_3 = L3_3(L4_3)
    L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    if L1_3 and L2_3 then
      L3_3 = L9_1.purchas_item_select
      L4_3 = A0_2.donate_def
      L5_3 = A0_2
      L6_3 = A1_2
      L7_3 = true
      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.close
        L3_3(L4_3)
      else
        A0_2.locked = false
      end
    else
      A0_2.locked = false
    end
  end
  
  L3_2(L4_2, L5_2)
end

L13_1.inapp_click = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A5_2.args
  L6_2 = L6_2.product_id
  L7_2 = A0_2.extra_data
  L7_2 = L7_2.all_donate_id
  if L6_2 == L7_2 then
    L6_2 = A0_2.left_hero_w
    if L6_2 then
      L6_2 = A0_2.right_hero_w
      if L6_2 then
        L6_2 = math
        L6_2 = L6_2.floor
        L7_2 = A3_2 / 2
        L6_2 = L6_2(L7_2)
        A3_2 = L6_2
        L6_2 = L9_1.drop_rewards
        L7_2 = A0_2
        L8_2 = A0_2.left_hero_w
        L9_2 = L8_2
        L8_2 = L8_2.findWidget
        L10_2 = "gems_container"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = A2_2
        L10_2 = A3_2
        L11_2 = A4_2
        L12_2 = A5_2
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
        L6_2 = L9_1.drop_rewards
        L7_2 = A0_2
        L8_2 = A0_2.right_hero_w
        L9_2 = L8_2
        L8_2 = L8_2.findWidget
        L10_2 = "gems_container"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = A2_2
        L10_2 = A3_2
        L11_2 = A4_2
        L12_2 = A5_2
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
        L6_2 = L7_1.drop_rewards_widget
        L7_2 = A0_2.left_hero_w
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = "hero_container"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
        L6_2 = L7_1.drop_rewards_widget
        L7_2 = A0_2.right_hero_w
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = "hero_container"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
      end
    end
  else
    L6_2 = L9_1.drop_rewards
    L7_2 = A0_2
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "gems_container"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A2_2
    L10_2 = A3_2
    L11_2 = A4_2
    L12_2 = A5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L6_2 = L7_1.drop_rewards_widget
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "hero_container"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
  end
end

L13_1.drop_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.skelet
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = L8_1.get_skelet_fly_tr
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L9_2 = L4_2.height
  L9_2 = L8_2 * L9_2
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = L4_2.width
  L11_2 = L11_2 * 0.5
  L12_2 = L4_2.height
  L12_2 = L12_2 * 0.85
  L12_2 = L12_2 + L9_2
  L10_2 = L10_2(L11_2, L12_2)
  L7_2.Translate = L10_2
  L10_2 = L10_1.load_skeleton_animation
  L11_2 = {}
  L11_2.skelet = L5_2
  L11_2.shared = true
  L12_2 = L6_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.scale
  L12_2 = L12_2 * 1.1
  L11_2.scale = L12_2
  L10_2 = L10_2(L11_2)
  if A3_2 then
    L11_2 = L7_2.ScaleX
    L11_2 = -L11_2
    L7_2.ScaleX = L11_2
  end
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  L11_2 = L10_2.controller
  L12_2 = L11_2
  L11_2 = L11_2.StartAnimation
  L13_2 = "Idle"
  L14_2 = 0
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = A0_2.animation
  L12_2 = A2_2.id
  L11_2[L12_2] = L10_2
  L4_2.object = L6_2
  L12_2 = L6_2
  L11_2 = L6_2.AddObject
  L13_2 = L10_2.container
  L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L11_2 = A0_2.start_attack_cycle
  L13_2 = A2_2.id
  L11_2(L12_2, L13_2)
end

L13_1.show_hero = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._attackers
  if not L2_2 then
    L2_2 = {}
  end
  A0_2._attackers = L2_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2._attackers
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.start_attack_cycle = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._attackers
  if L2_2 then
    L2_2 = A0_2._attackers
    L2_2 = #L2_2
    if not (L2_2 < 2) then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = A0_2._attack_time
  L2_2 = L2_2 + A1_2
  A0_2._attack_time = L2_2
  L2_2 = A0_2._attack_time
  if 2 <= L2_2 then
    L2_2 = A0_2._attack_time
    L2_2 = L2_2 - 2
    A0_2._attack_time = L2_2
    L2_2 = table
    L2_2 = L2_2.remove
    L3_2 = A0_2._attackers
    L4_2 = 1
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.play_attack_animation
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.play_damage_animation
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2._attackers
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L13_1.update = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.animation
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.StartAnimation
    L5_2 = "atk"
    L6_2 = 1
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L2_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.AddAnimation
    L5_2 = "Idle"
    L6_2 = 0
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.play_attack_animation = L14_1
L14_1 = {}
L14_1[528] = true
L14_1[539] = true
L14_1[534] = true
L14_1[516] = true
L15_1 = {}
L15_1[534] = "snd_hit_punch_2"
L15_1[558] = "snd_hit_punch_2"

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L14_1[A1_2]
  if L2_2 then
    L2_2 = 0.7
    if L2_2 then
      goto lbl_8
    end
  end
  L2_2 = 0.5
  ::lbl_8::
  L3_2 = L15_1[A1_2]
  if not L3_2 then
    L3_2 = "snd_blow_sword_3"
  end
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = coroutine
    L0_3 = L0_3.yield
    L1_3 = L2_2
    L0_3(L1_3)
    L0_3 = ipairs
    L1_3 = A0_2._attackers
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = A1_2
      if L4_3 ~= L5_3 then
        L5_3 = A0_2.animation
        L5_3 = L5_3[L4_3]
        if L5_3 then
          L6_3 = L5_3.controller
          L7_3 = L6_3
          L6_3 = L6_3.StartAnimation
          L8_3 = "Damaged"
          L9_3 = 1
          L6_3(L7_3, L8_3, L9_3)
          L6_3 = L5_3.controller
          L7_3 = L6_3
          L6_3 = L6_3.AddAnimation
          L8_3 = "Idle"
          L9_3 = 0
          L6_3(L7_3, L8_3, L9_3)
          L6_3 = ui_event_sound
          L7_3 = L3_2
          L6_3(L7_3)
        end
        break
      end
    end
  end
  
  L4_2(L5_2, L6_2)
end

L13_1.play_damage_animation = L16_1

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
  L7_2 = A2_2.reward_type
  L8_2 = L5_1.reward_type
  L8_2 = L8_2.gems
  if L7_2 == L8_2 then
    L7_2 = {}
    L8_2 = L6_2.width
    L9_2 = 35
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.size = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2.gems
    L5_2.caption = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["gems.descr"]
    L6_2.caption = L7_2
  else
    L7_2 = A2_2.reward_type
    L8_2 = L5_1.reward_type
    L8_2 = L8_2.item
    if L7_2 == L8_2 then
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
    else
      L7_2 = L6_1.units
      L7_2 = L7_2.by_id
      L8_2 = A2_2.reward_id
      L7_2 = L7_2[L8_2]
      L8_2 = {}
      L9_2 = L6_2.width
      L10_2 = 45
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L6_2.size = L8_2
      L8_2 = L8_1.get_hero_name
      L9_2 = A2_2.reward_id
      L8_2 = L8_2(L9_2)
      L5_2.caption = L8_2
      L8_2 = L8_1.get_hero_descr
      L9_2 = A2_2.reward_id
      L8_2 = L8_2(L9_2)
      L6_2.caption = L8_2
    end
  end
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

L13_1.show_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "vs_effect"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L1_2.object = L2_2
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.width
  L4_2 = L4_2 * 0.53
  L5_2 = L1_2.height
  L5_2 = L5_2 * 0.53
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = L4_2
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.Translate = L6_2
  L6_2 = "/images/animations/choose_side.nxa"
  L7_2 = L10_1.load_skeleton_animation
  L8_2 = {}
  L8_2.skelet = L6_2
  L8_2.shared = true
  L8_2.scale = 0.6
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L7_2.controller
  L8_2(L9_2, L10_2)
  L8_2 = L7_2.controller
  L9_2 = L8_2
  L8_2 = L8_2.StartAnimation
  L10_2 = "Loop"
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L2_2
  L8_2 = L2_2.AddObject
  L10_2 = L7_2.container
  L8_2(L9_2, L10_2)
end

L13_1.vs_bg_amimation = L16_1
return L13_1
