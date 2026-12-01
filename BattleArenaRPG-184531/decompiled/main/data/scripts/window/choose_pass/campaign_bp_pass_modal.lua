local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.vip.vip_shop_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.animation"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.item_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.rewards_fill"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "campaign_bp_pass_modal"
L14_1.skip_checker_present = true

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/campaign_bp_pass_window.layout"
  A0_2._timer = 0
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.campaign_battle_pass
  return L1_2
end

L14_1.get_model = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L1_2(L2_2)
end

L14_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.have_pass
  L1_2 = L1_2(L2_2)
  A0_2._have_pass = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_end_time
  L2_2 = L2_2(L3_2)
  A0_2._next_update = L2_2
end

L14_1.update_state = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = false
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = A1_2.reward_type
    if L8_2 == L9_2 then
      L8_2 = A1_2.reward_id
      if L8_2 then
        L8_2 = A1_2.reward_id
        L9_2 = L7_2.reward_id
        if L8_2 ~= L9_2 then
          goto lbl_23
        end
      end
      L8_2 = L7_2.amount
      L9_2 = A1_2.reward_amount
      L8_2 = L8_2 + L9_2
      L7_2.amount = L8_2
      L2_2 = true
      break
    end
    ::lbl_23::
  end
  if not L2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2
    L5_2 = {}
    L6_2 = A1_2.reward_id
    L5_2.id = L6_2
    L6_2 = A1_2.reward_type
    L5_2.type = L6_2
    L6_2 = A1_2.reward_amount
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
  end
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_hero
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.dump_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2 or L5_2
  if not L3_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.is_donate
    if L9_2 then
      L9_2 = L15_1
      L10_2 = L2_2
      L11_2 = L8_2.def
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = 0
  L5_2 = 1
  L6_2 = #L2_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L2_2[L8_2]
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/campaign_bp/pass_reward_item.layout"
    L13_2 = ""
    L14_2 = L1_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L4_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
    L12_2 = L10_2
    L11_2 = L10_2.findWidget
    L13_2 = "caption"
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L10_2
    L12_2 = L10_2.findWidget
    L14_2 = "item"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L9_2.type
    L14_2 = L7_1.reward_type
    L14_2 = L14_2.item
    if L13_2 == L14_2 then
      L13_2 = L3_1.items
      L13_2 = L13_2.by_id
      L14_2 = L9_2.id
      L13_2 = L13_2[L14_2]
      L14_2 = L13_2.category
      L15_2 = L7_1.item_category_types
      L15_2 = L15_2.soul_stone
      if L14_2 == L15_2 then
        L14_2 = L12_1.fill_layout
        L15_2 = L12_2
        L16_2 = L9_2
        L17_2 = false
        L14_2(L15_2, L16_2, L17_2)
        L14_2 = TRSTR
        L14_2 = L14_2["dungeon.popup.soul_stone"]
        L15_2 = ": "
        L16_2 = TRSTR
        L17_2 = "item."
        L18_2 = L9_2.id
        L19_2 = ".name"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L16_2 = L16_2[L17_2]
        L14_2 = L14_2 .. L15_2 .. L16_2
        L11_2.caption = L14_2
      end
    else
      L13_2 = L9_2.type
      L14_2 = L7_1.extra_reward_type
      L14_2 = L14_2.skillpoints
      if L13_2 == L14_2 then
        L13_2 = L12_1.resource_cell
        L14_2 = L12_2
        L15_2 = {}
        L15_2.resource_name = "skillpoints"
        L16_2 = L9_2.amount
        L15_2.amount = L16_2
        L13_2(L14_2, L15_2)
        L13_2 = TRSTR
        L13_2 = L13_2.skillpoints
        L11_2.caption = L13_2
      else
        L13_2 = L13_1.get_reward_icon
        L14_2 = L9_2.type
        L13_2 = L13_2(L14_2)
        L14_2 = L12_1.resource_cell
        L15_2 = L12_2
        L16_2 = {}
        L16_2.resource_name = L13_2
        L17_2 = L9_2.amount
        L16_2.amount = L17_2
        L14_2(L15_2, L16_2)
        L14_2 = TRSTR
        L14_2 = L14_2[L13_2]
        L11_2.caption = L14_2
      end
    end
    L4_2 = L4_2 + 40
  end
end

L14_1.setup_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "pass_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.campaign_bp
  L3_2 = L3_2.pass
  L2_2.image = L3_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.donate
  L4_2 = L3_1.settings
  L4_2 = L4_2.campaign_bp_donate_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.gems_by_categories
  L6_2 = 0
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "gems_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "+ "
  L8_2 = L4_2
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "gems_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.setUserString
  L9_2 = "item_amount"
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_buy_button
  L7_2(L8_2)
end

L14_1.fill_pass = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "activate"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "activate_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._have_pass
  L4_2 = not L4_2
  L2_2.visible = L4_2
  L4_2 = A0_2._have_pass
  L3_2.visible = L4_2
  L4_2 = L3_1.donate
  L4_2 = L4_2.by_id
  L5_2 = L3_1.settings
  L5_2 = L5_2.campaign_bp_donate_id
  L4_2 = L4_2[L5_2]
  L5_2 = L6_1
  L6_2 = L5_2
  L5_2 = L5_2.get_localized_price
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "vip_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["vip_shop.base_gems_format"]
  L10_2 = L8_1.int_to_string
  L11_2 = L4_2.vip_points
  L10_2 = L10_2(L11_2)
  L8_2.points = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = TRSTR
  L6_2 = L6_2["actions.purchase"]
  L7_2 = " "
  L8_2 = L5_2
  L6_2 = L6_2 .. L7_2 .. L8_2
  L2_2.caption = L6_2
end

L14_1.setup_buy_button = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L4_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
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
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._timer
  L2_2 = L2_2 - A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if L2_2 <= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
    L2_2 = A0_2._timer
    L2_2 = L2_2 + 1
    A0_2._timer = L2_2
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2._lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L14_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._next_update
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._next_update
    L2_2 = L2_2 - L1_2
    if L2_2 < 0 then
      A0_2._need_close = true
    end
  end
end

L14_1.update_timer = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
  L2_2 = A0_2._have_pass
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L0_3 = L3_1.donate
      L0_3 = L0_3.by_id
      L1_3 = L3_1.settings
      L1_3 = L1_3.campaign_bp_donate_id
      L0_3 = L0_3[L1_3]
      L1_3 = L5_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2
      L4_3 = A0_2.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "pass"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_state
        L1_3(L2_3)
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.setup_buy_button
        L1_3(L2_3)
        A0_2.accepted = true
      end
    end
    
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["action.event_sale.bought.popup"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L14_1.on_activate_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "gems_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1.drop_rewards_widget
  L6_2 = L4_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L14_1.drop_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.gems
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_gems_icon_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = nil
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.dump_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2 or L5_2
  if not L3_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.reward_type
    L10_2 = L7_1.reward_type
    L10_2 = L10_2.item
    if L9_2 == L10_2 then
      L9_2 = L3_1.items
      L9_2 = L9_2.by_id
      L10_2 = L8_2.def
      L10_2 = L10_2.reward_id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2.category
      L11_2 = L7_1.item_category_types
      L11_2 = L11_2.soul_stone
      if L10_2 == L11_2 then
        L10_2 = L8_2.def
        L1_2 = L10_2.reward_id
        L10_2 = L8_2.def
        L2_2 = L10_2.reward_amount
        break
      end
    end
  end
  if not L1_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "hero_container"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    return
  end
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1
  L7_2 = L6_2
  L6_2 = L6_2.get_unit_skelet
  L8_2 = L4_2.id
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "hero_scene"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "hero_name"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L10_2 = "hero."
  L11_2 = L4_2.id
  L12_2 = ".name"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "skin_type"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 10 < L2_2
  L8_2.visible = L9_2
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["high_hero_packs.item.text"]
  L10_2.stars_count = 2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "tap_hero"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.eventMouseButtonClick
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = L4_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L9_1.create_delayed_container
  L10_2 = {}
  L11_2 = {}
  L12_2 = 0
  L13_2 = -50
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.pos = L11_2
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L11_2 = 1.6
  L12_2 = L10_1.get_skelet_fly_tr
  L13_2 = L6_2
  L12_2 = L12_2(L13_2)
  L13_2 = L7_2.height
  L13_2 = L12_2 * L13_2
  L13_2 = L13_2 * L11_2
  L14_2 = Sandbox
  L14_2 = L14_2.Vector2f
  L15_2 = L7_2.width
  L15_2 = L15_2 * 0.5
  L16_2 = L7_2.height
  L16_2 = L16_2 * 0.5
  L16_2 = L16_2 + L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L10_2.Translate = L14_2
  L14_2 = L11_1.load_skeleton_animation
  L15_2 = {}
  L15_2.skelet = L6_2
  L16_2 = L3_1
  L17_2 = L16_2
  L16_2 = L16_2.get_animations_info
  L18_2 = L6_2
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.scale
  L16_2 = L16_2 * L11_2
  L15_2.scale = L16_2
  L15_2.shared = true
  L14_2 = L14_2(L15_2)
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  L17_2 = L14_2.controller
  L15_2(L16_2, L17_2)
  L15_2 = L14_2.controller
  L16_2 = L15_2
  L15_2 = L15_2.StartAnimation
  L17_2 = "Idle"
  L18_2 = 0
  L15_2(L16_2, L17_2, L18_2)
  L7_2.object = L9_2
  L16_2 = L9_2
  L15_2 = L9_2.AddObject
  L17_2 = L14_2.container
  L15_2(L16_2, L17_2)
  A0_2.skeleton = L14_2
end

L14_1.fill_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.skeleton
  if L2_2 and A1_2 then
    L2_2 = A0_2.skeleton
    L3_2 = A1_2.tap_preview_anim
    if L3_2 == "" then
      L3_2 = "Cheer"
      if L3_2 then
        goto lbl_14
      end
    end
    L3_2 = A1_2.tap_preview_anim
    ::lbl_14::
    L4_2 = L2_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = L3_2
    L7_2 = 1
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.AddAnimation
    L6_2 = "Idle"
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
  end
end

L14_1.on_hero_click = L16_1
return L14_1
