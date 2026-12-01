local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "window.chest.chest_opening_base_modal"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)
L6_1.name = "pets_chest_opening"

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = L6_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.layout = "ui/chests/pet_summon_opening_window.layout"
  L5_2 = {}
  L6_2 = "pet"
  L7_2 = tostring
  L8_2 = A4_2.type
  L7_2 = L7_2(L8_2)
  L5_2.k1 = L7_2
  L5_2[1] = L6_2
  A0_2.mechanics = L5_2
  L5_2 = A4_2.price
  A0_2._price = L5_2
  L5_2 = A4_2.type
  A0_2._type = L5_2
end

L6_1._init = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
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
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "more_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2 = ...
  L2_2(L3_2, L4_2)
end

L6_1.prepare_gui = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.pet_coins
  L3_2 = A0_2._price
  if L2_2 < L3_2 then
    L4_2 = L2_1.colors
    L4_2 = L4_2.insufficient
    if L4_2 then
      goto lbl_14
    end
  end
  L4_2 = ""
  ::lbl_14::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "price_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["chests.for"]
  L9_2 = " "
  L10_2 = L4_2
  L11_2 = L3_2
  L12_2 = "#ffffff"
  L13_2 = TRSTR
  L13_2 = L13_2.icon_pet_coins
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "more"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["pet_chests.open_more"]
  L5_2.caption = L6_2
end

L6_1.update_price = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.pet_coins = "add_pet_coins_label_button"
  A0_2.money_widgets = L1_2
end

L6_1.prepare_money_widgets = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2.data
  L2_2 = L2_2.type
  L1_2.type = L2_2
  L2_2 = A0_2.chest_scene
  L1_2.container = L2_2
  L2_2 = A0_2.thread
  L1_2.thread = L2_2
  L2_2 = A0_2.data
  L2_2 = L2_2.scale
  L1_2.scale = L2_2
  L2_2 = A0_2.data
  L2_2 = L2_2.chest_pos
  L1_2.pos = L2_2
  L1_2.animation_name = "/images/animations/pet_summon.nxa"
  return L1_2
end

L6_1.get_chest_anim_data = L7_1

function L7_1(A0_2, ...)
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

L6_1.on_more_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.pet_coins
  L3_2 = A0_2._price
  if L2_2 < L3_2 then
    L4_2 = L4_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["actions.need_more_pet_coins"]
    L5_2.text = L6_2
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  else
    L4_2 = true
    return L4_2
  end
end

L6_1.check_available = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.open_pet_chest
  L2_2 = {}
  L3_2 = A0_2._type
  L2_2.type = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L1_2.dnt_show_spent = L2_2
  L2_2 = L1_2.dnt_show_spent
  L2_2.pet_coins = true
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.spent
  L5_2 = {}
  L6_2 = A0_2._price
  L5_2.amount = L6_2
  L5_2.currency = "pet_coins"
  L6_2 = A0_2.mechanics
  L5_2.mechanics = L6_2
  L6_2 = L1_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.pet_coins
  L5_2.value = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_2
  L4_2 = L1_2
  L5_2 = L1_2.rewards
  return L3_2, L4_2, L5_2
end

L6_1.open_chest = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.open_chest
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  if L1_2 then
    L4_2 = L2_1.stat_rewards
    L5_2 = L3_2
    L6_2 = A0_2.mechanics
    L4_2(L5_2, L6_2)
    L4_2 = {}
    A0_2.rewards = L4_2
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.rewards
      L11_2 = {}
      L12_2 = L8_2
      L11_2[1] = L12_2
      L9_2(L10_2, L11_2)
    end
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
end

L6_1.open_more_chest = L7_1
return L6_1
