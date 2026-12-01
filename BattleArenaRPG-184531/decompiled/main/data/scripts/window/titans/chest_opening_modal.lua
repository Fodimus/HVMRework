local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.chest.chest_opening_modal"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)
L8_1.name = "shop_chest_opening"

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = L8_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.mechanics = "titans_chest"
  L5_2 = A4_2 or L5_2
  if not A4_2 then
    L5_2 = 1
  end
  A0_2.chest_amount = L5_2
  L5_2 = A0_2.chest_amount
  L5_2 = 1 < L5_2
  A0_2.multi = L5_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.data
  L1_2 = L1_2.price
  A0_2.price = L1_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = A0_2.data
  L3_2 = L3_2.currency
  if not L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "more"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "more_panel_bg"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    return
  else
    L3_2 = A0_2.data
    L3_2 = L3_2.currency
    L4_2 = L1_1.currency
    L4_2 = L4_2.none
    if L3_2 == L4_2 then
      L3_2 = L2_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.titans_dock_chests
      L3_2 = L3_2[1]
      L5_2 = L3_2
      L4_2 = L3_2.get_chest_stat
      L6_2 = "advanced"
      L4_2 = L4_2(L5_2, L6_2)
      L1_2 = L4_2
      L2_2 = ""
    else
      L3_2 = L2_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.user
      L4_2 = L3_2
      L3_2 = L3_2.get_resource
      L5_2 = A0_2.data
      L5_2 = L5_2.currency
      L3_2 = L3_2(L4_2, L5_2)
      L1_2 = L3_2
      L3_2 = TRSTR
      L4_2 = "icon_"
      L5_2 = L1_1.currency
      L5_2 = L5_2._tostring
      L6_2 = A0_2.data
      L6_2 = L6_2.currency
      L5_2 = L5_2[L6_2]
      L4_2 = L4_2 .. L5_2
      L2_2 = L3_2[L4_2]
    end
  end
  L3_2 = A0_2.price
  if L1_2 < L3_2 then
    L3_2 = L3_1.colors
    L3_2 = L3_2.insufficient
    if L3_2 then
      goto lbl_62
    end
  end
  L3_2 = ""
  ::lbl_62::
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "price_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["chests.for"]
  L6_2 = " "
  L7_2 = L3_2
  L8_2 = L4_1.int_to_string
  L9_2 = A0_2.price
  L8_2 = L8_2(L9_2)
  L9_2 = "#ffffff"
  L10_2 = L2_2
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
  L4_2.caption = L5_2
end

L8_1.update_price = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.titans_open_dock_chest
  L2_2 = {}
  L3_2 = A0_2.data
  L3_2 = L3_2.id
  L2_2.chest_id = L3_2
  L3_2 = A0_2.data
  L3_2 = L3_2.currency
  L2_2.currency = L3_2
  L3_2 = A0_2.multi
  L2_2.multi = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L4_2 = L1_2
  L5_2 = L1_2.rewards
  return L3_2, L4_2, L5_2
end

L8_1.open_chest = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.currency
  L4_2 = L1_1.currency
  L4_2 = L4_2.none
  if L3_2 == L4_2 then
    L4_2 = {}
    L5_2 = A1_2
    L6_2 = A0_2.chest
    L6_2 = L6_2.type
    L4_2.k1 = L6_2
    L6_2 = A0_2.chest
    L6_2 = L6_2.level
    L4_2.k2 = L6_2
    L6_2 = A0_2.chest
    L6_2 = L6_2.count
    if not L6_2 then
      L6_2 = 1
    end
    L4_2.k3 = L6_2
    L4_2[1] = L5_2
    L5_2 = L2_1.instance
    L6_2 = application
    L6_2 = L6_2.stat
    L7_2 = L6_2
    L6_2 = L6_2.send_event
    L8_2 = "chest_open"
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L5_2.model
    L6_2 = L6_2.titans_dock_chests
    L6_2 = L6_2[1]
    L8_2 = L6_2
    L7_2 = L6_2.get_chest_stat
    L9_2 = "advanced"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.spent_currency
    if L8_2 then
      L8_2 = A0_2.spent_currency
      if 0 < L8_2 then
        L8_2 = application
        L8_2 = L8_2.stat
        L9_2 = L8_2
        L8_2 = L8_2.spent
        L10_2 = {}
        L10_2.currency = "titans_advanced"
        L11_2 = A0_2.spent_currency
        L10_2.amount = L11_2
        L10_2.mechanics = L4_2
        L10_2.value = L7_2
        L8_2(L9_2, L10_2)
      end
    end
    L8_2 = {}
    L8_2.mechanics = "chest"
    L9_2 = A0_2.chest
    L9_2 = L9_2.type
    L8_2.chest = L9_2
    L4_2.count = nil
    L4_2.value = nil
    L9_2 = L3_1.stat_rewards
    L10_2 = A0_2.rewards
    L11_2 = L0_1.merge
    L12_2 = L4_2
    L13_2 = {}
    L14_2 = L5_2.model
    L14_2 = L14_2.user
    L15_2 = L14_2
    L14_2 = L14_2.get_vip_level
    L14_2 = L14_2(L15_2)
    L13_2.k3 = L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  else
    L4_2 = L8_1.baseclass
    L4_2 = L4_2.send_stat
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L8_1.send_stat = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.data
  L1_2 = L1_2.currency
  L2_2 = L1_1.currency
  L2_2 = L2_2.none
  if L1_2 == L2_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.titans_dock_chests
    L1_2 = L1_2[1]
    L3_2 = L1_2
    L2_2 = L1_2.get_chest_stat
    L4_2 = "advanced"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.price
    if L2_2 < L3_2 then
      L3_2 = L6_1.show
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2.need_more_titans_advanced_open
      L4_2.text = L5_2
      L3_2(L4_2)
      L3_2 = false
      return L3_2
    else
      L3_2 = true
      return L3_2
    end
  else
    L1_2 = L8_1.baseclass
    L1_2 = L1_2.check_available
    L2_2 = A0_2
    L3_2, L4_2, L5_2 = ...
    return L1_2(L2_2, L3_2, L4_2, L5_2)
  end
end

L8_1.check_available = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.open_chest
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  if L1_2 then
    L4_2 = L8_1.send_stat
    L5_2 = L2_2
    L6_2 = "titans_dock_chest"
    L4_2(L5_2, L6_2)
    A0_2.rewards = L3_2
    L5_2 = A0_2
    L4_2 = A0_2.prepare_data
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_price
    L4_2(L5_2)
    L4_2 = A0_2.state
    if L4_2 == "prepare" then
      A0_2.drop = L1_2
      return
    else
      L4_2 = A0_2.fill_items_thread
      if L4_2 then
        L4_2 = A0_2.thread
        L5_2 = L4_2
        L4_2 = L4_2.RemoveThread
        L6_2 = A0_2.fill_items_thread
        L4_2(L5_2, L6_2)
        A0_2.fill_items_thread = nil
      end
      A0_2.state = "prepare"
      L4_2 = Sandbox
      L4_2 = L4_2.LuaThread
      
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.drop_out_items
        L0_3(L1_3)
        L0_3 = L1_2
        A0_2.drop = L0_3
        L0_3 = A0_2.skeleton
        L0_3 = L0_3.controller
        L1_3 = L0_3
        L0_3 = L0_3.StartAnimation
        L2_3 = "chest_opened"
        L3_3 = 0
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.fill_items
        L0_3(L1_3)
      end
      
      L4_2 = L4_2(L5_2)
      A0_2.fill_items_thread = L4_2
      L4_2 = A0_2.thread
      L5_2 = L4_2
      L4_2 = L4_2.AddThread
      L6_2 = A0_2.fill_items_thread
      L4_2(L5_2, L6_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.prepare_more_button
  L4_2(L5_2)
end

L8_1.open_more_chest = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = L8_1.baseclass
  L6_2 = L6_2.create_item_widget
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L12_2 = A5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  if L6_2 then
    L7_2 = A1_2.type
    L8_2 = L1_1.reward_type
    L8_2 = L8_2.titan_item
    if L7_2 == L8_2 then
      L7_2 = A0_2.data
      L7_2 = L7_2.items_drop
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.setUserString
        L9_2 = "drop_to"
        L10_2 = A0_2.data
        L10_2 = L10_2.items_drop
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
  return L6_2
end

L8_1.create_item_widget = L9_1
return L8_1
