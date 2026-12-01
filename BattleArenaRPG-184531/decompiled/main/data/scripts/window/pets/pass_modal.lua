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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.iap"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "assignments_pass_modal"
L12_1 = nil

function L13_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = L3_1.pets_settings
  L0_2 = L0_2.assignments_task_count
  L1_2 = L3_1.pets_settings
  L1_2 = L1_2.assignments_task_pass_count
  L0_2 = L0_2 + L1_2
  L1_2 = 12
  L2_2 = L3_1.assignments_pass_rewards
  L2_2 = L2_2.by_donate_id
  L3_2 = L3_1.pets_settings
  L3_2 = L3_2.donate_pass_id
  L2_2 = L2_2[L3_2]
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L2_2.rewards
  L6_2 = L6_2.by_num_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L8_1.reward_type
    L11_2 = L11_2.pet_coins
    if L10_2 == L11_2 then
      L3_2 = L9_2.amount
    else
      L10_2 = L9_2.type
      L11_2 = L8_1.reward_type
      L11_2 = L11_2.pet_fragments
      if L10_2 == L11_2 then
        L4_2 = L9_2.amount
      end
    end
  end
  L5_2 = {}
  L6_2 = {}
  L7_2 = images
  L7_2 = L7_2.assignments
  L7_2 = L7_2.standard
  L6_2.icon = L7_2
  L6_2.text = "assignments.pass.reward_standard"
  L6_2.amount = L0_2
  L7_2 = {}
  L8_2 = images
  L8_2 = L8_2.assignments
  L8_2 = L8_2.key
  L7_2.icon = L8_2
  L7_2.text = "assignments.pass.reward_key"
  L7_2.amount = L1_2
  L8_2 = {}
  L9_2 = images
  L9_2 = L9_2.assignments
  L9_2 = L9_2.double
  L8_2.icon = L9_2
  L8_2.text = "assignments.pass.reward_double"
  L9_2 = {}
  L10_2 = images
  L10_2 = L10_2.assignments
  L10_2 = L10_2.summon
  L9_2.icon = L10_2
  L9_2.text = "assignments.pass.reward_pet_coins"
  L9_2.amount = L3_2
  L10_2 = {}
  L11_2 = images
  L11_2 = L11_2.assignments
  L11_2 = L11_2.scroll
  L10_2.icon = L11_2
  L10_2.text = "assignments.pass.reward_scroll"
  L10_2.amount = L4_2
  L11_2 = {}
  L12_2 = images
  L12_2 = L12_2.assignments
  L12_2 = L12_2.clock
  L11_2.icon = L12_2
  L11_2.text = "assignments.pass.reward_clock"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L5_2[6] = L11_2
  L12_1 = L5_2
end

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/pets/pass_window.layout"
  A0_2._timer = 0
end

L11_1._init = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.assignments
  return L1_2
end

L11_1.get_model = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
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

L11_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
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

L11_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.have_pass
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  A0_2._have_pass = L2_2
  A0_2._next_update = L3_2
end

L11_1.update_state = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L12_1
  if not L1_2 then
    L1_2 = L13_1
    L1_2()
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = 0
  L3_2 = 0
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    if L7_2 == 4 then
      L2_2 = 0
      L3_2 = 180
    end
    L8_2 = L12_1[L7_2]
    L10_2 = L1_2
    L9_2 = L1_2.createWidget
    L11_2 = "ImageWidget"
    L12_2 = "ng_common_image_keep_aspect"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = L3_2
    L15_2 = L2_2 + 10
    L16_2 = 30
    L17_2 = 30
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L8_2.icon
    L9_2.image = L10_2
    L11_2 = L1_2
    L10_2 = L1_2.createWidget
    L12_2 = "TextWidget"
    L13_2 = "ng_label_autosize"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = L3_2 + 35
    L16_2 = L2_2
    L17_2 = 140
    L18_2 = 50
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2()
    L16_2 = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L10_2.wordWrap = true
    L10_2.textAlign = "Left VCenter"
    L10_2.fontName = "ng_main_12"
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L14_2 = L8_2.text
    L13_2 = L13_2[L14_2]
    L14_2 = L8_2.amount
    L12_2.amount = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
    L2_2 = L2_2 + 60
  end
end

L11_1.setup_window = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L3_2 = L3_2.assignments
  L3_2 = L3_2.pass
  L2_2.image = L3_2
  L2_2 = L3_1.assignments_pass_rewards
  L2_2 = L2_2.by_donate_id
  L3_2 = L3_1.pets_settings
  L3_2 = L3_2.donate_pass_id
  L2_2 = L2_2[L3_2]
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L2_2.rewards
  L5_2 = L5_2.by_num_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L8_1.reward_type
    L10_2 = L10_2.pet_coins
    if L9_2 == L10_2 then
      L10_2 = L3_2
      L9_2 = L3_2.findWidget
      L11_2 = "pet_coins_lb"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = "+ "
      L11_2 = L8_2.amount
      L10_2 = L10_2 .. L11_2
      L9_2.caption = L10_2
      L11_2 = L3_2
      L10_2 = L3_2.findWidget
      L12_2 = "pet_coins_icon"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2
      L10_2 = L10_2.setUserString
      L12_2 = "item_amount"
      L13_2 = L8_2.amount
      L10_2(L11_2, L12_2, L13_2)
    else
      L9_2 = L8_2.type
      L10_2 = L8_1.reward_type
      L10_2 = L10_2.pet_fragments
      if L9_2 == L10_2 then
        L10_2 = L3_2
        L9_2 = L3_2.findWidget
        L11_2 = "pet_fragments_lb"
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = "+ "
        L11_2 = L8_2.amount
        L10_2 = L10_2 .. L11_2
        L9_2.caption = L10_2
        L11_2 = L3_2
        L10_2 = L3_2.findWidget
        L12_2 = "pet_fragments_icon"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L10_2
        L10_2 = L10_2.setUserString
        L12_2 = "item_amount"
        L13_2 = L8_2.amount
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_buy_button
  L4_2(L5_2)
end

L11_1.fill_pass = L14_1

function L14_1(A0_2)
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
  L5_2 = L3_1.pets_settings
  L5_2 = L5_2.donate_pass_id
  L4_2 = L4_2[L5_2]
  L5_2 = L7_1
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
  L10_2 = L9_1.int_to_string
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

L11_1.setup_buy_button = L14_1

function L14_1(A0_2, A1_2, A2_2)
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

L11_1.show_popup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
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
end

L11_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "activate_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._next_update
  if L2_2 then
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._next_update
    L3_2 = L3_2 - L2_2
    if L3_2 < 0 then
      L3_2 = 0
      L5_2 = A0_2
      L4_2 = A0_2.update_state
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.setup_buy_button
      L4_2(L5_2)
    end
    L4_2 = L5_1.timediff_tostring
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L1_2.caption = L4_2
  else
    L1_2.caption = "---"
  end
end

L11_1.update_timer = L14_1

function L14_1(A0_2, A1_2)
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
      L1_3 = L3_1.pets_settings
      L1_3 = L1_3.donate_pass_id
      L0_3 = L0_3[L1_3]
      L1_3 = L6_1.purchas_item_select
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
        A0_2._rewarded = true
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

L11_1.on_activate_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.drop_rewards
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rewards_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L11_1.drop_rewards = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L11_1.on_close_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.pet_coins
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_pet_coins_icon_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.pet_fragments
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_pet_fragments_icon_MouseButtonClick = L14_1
return L11_1
