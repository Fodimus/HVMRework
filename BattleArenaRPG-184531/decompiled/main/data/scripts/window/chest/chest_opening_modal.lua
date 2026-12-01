local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.chest.chest_opening_base_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L9_1
L10_1 = L10_1(L11_1)
L10_1.name = "chest_opening"

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/chests/opening_window.layout"
  A0_2.mechanics = "dock_chest"
end

L10_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.multiple_chests
  if L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = 0
    L4_2 = -10
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.position = L2_2
  end
  L2_2 = {}
  L3_2 = L1_2.absolutePosition
  L3_2 = L3_2.left
  L3_2 = L3_2 + 282
  L4_2 = L1_2.absolutePosition
  L4_2 = L4_2.top
  L4_2 = L4_2 + 90
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.chest_pos = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_price
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.prepare_more_button
  L2_2(L3_2)
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2 = ...
  L2_2(L3_2, L4_2)
end

L10_1.prepare_gui = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.gold = "add_gold_label_button"
  L1_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L1_2
end

L10_1.prepare_money_widgets = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  A0_2.heroes_amount = 0
  L1_2 = ipairs
  L2_2 = A0_2.rewards
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.type
      L12_2 = L3_1.reward_type
      L12_2 = L12_2.hero
      if L11_2 == L12_2 then
        L11_2 = A0_2.heroes_amount
        L11_2 = L11_2 + 1
        A0_2.heroes_amount = L11_2
      end
    end
  end
  L1_2 = A0_2.heroes_amount
  if 0 < L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "more"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.enabled = false
  end
end

L10_1.prepare_more_button = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.dock_chests
  L3_2 = A0_2.data
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2
  L2_2 = L2_2.get_price
  L4_2 = L1_2
  L5_2 = A0_2.data
  L5_2 = L5_2.multiple_chests
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.price = L2_2
  L2_2 = L3_1.currency
  L2_2 = L2_2._tostring
  L3_2 = A0_2.data
  L3_2 = L3_2.currency
  L2_2 = L2_2[L3_2]
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.price
  if L3_2 < L4_2 then
    L4_2 = L5_1.colors
    L4_2 = L4_2.insufficient
    if L4_2 then
      goto lbl_34
    end
  end
  L4_2 = ""
  ::lbl_34::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "price_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["chests.for"]
  L7_2 = " "
  L8_2 = L4_2
  L9_2 = L7_1.int_to_string
  L10_2 = A0_2.price
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L11_2 = TRSTR
  L12_2 = "icon_"
  L13_2 = L3_1.currency
  L13_2 = L13_2._tostring
  L14_2 = A0_2.data
  L14_2 = L14_2.currency
  L13_2 = L13_2[L14_2]
  L12_2 = L12_2 .. L13_2
  L11_2 = L11_2[L12_2]
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L5_2.caption = L6_2
end

L10_1.update_price = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.currency
  L1_2 = L1_2._tostring
  L2_2 = A0_2.data
  L2_2 = L2_2.currency
  L1_2 = L1_2[L2_2]
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.price
  if L2_2 < L3_2 then
    L3_2 = "need_more_"
    L4_2 = L1_2
    L3_2 = L3_2 .. L4_2
    L3_2 = L8_1[L3_2]
    L4_2 = {}
    L5_2 = A0_2.price
    L4_2.cost = L5_2
    L3_2(L4_2)
  else
    L3_2 = true
    return L3_2
  end
end

L10_1.check_available = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.state
  if L1_2 ~= "prepare" then
    L2_2 = A0_2
    L1_2 = A0_2.update_price
    L1_2(L2_2)
    L1_2 = A0_2.state
    if L1_2 ~= "finished" then
      L2_2 = A0_2
      L1_2 = A0_2.skip_animation
      L1_2(L2_2)
    end
    L2_2 = A0_2
    L1_2 = A0_2.check_available
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.open_more_chest
      L1_2(L2_2)
    end
  end
end

L10_1.on_more_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.accept_hero
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.heroes_amount
  L3_2 = L3_2 - 1
  A0_2.heroes_amount = L3_2
  L3_2 = A0_2.heroes_amount
  if L3_2 <= 0 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "more"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.enabled = true
  end
  return L2_2
end

L10_1.accept_hero = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.open_dock_chest
  L2_2 = {}
  L3_2 = A0_2.data
  L3_2 = L3_2.id
  L2_2.chest_id = L3_2
  L3_2 = A0_2.data
  L3_2 = L3_2.multiple_chests
  if L3_2 then
    L3_2 = true
    if L3_2 then
      goto lbl_14
    end
  end
  L3_2 = false
  ::lbl_14::
  L2_2.multi = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L4_2 = L1_2
  L5_2 = L1_2.rewards
  return L3_2, L4_2, L5_2
end

L10_1.open_chest = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.open_chest
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  if L1_2 then
    L4_2 = L10_1.baseclass
    L4_2 = L4_2.send_stat
    L5_2 = L2_2
    L6_2 = A0_2.mechanics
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
  else
  end
  L5_2 = A0_2
  L4_2 = A0_2.prepare_more_button
  L4_2(L5_2)
end

L10_1.open_more_chest = L11_1
return L10_1
