local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.anim.chest"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2._modal = A1_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/vip_shop/subscription_panel.layout"
  L7_2 = ""
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L9_2 = A2_2
    L8_2 = A2_2.findWidget
    L10_2 = "_Main"
    L8_2 = L8_2(L9_2, L10_2)
  end
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  A0_2.subscription_panel_gui = L4_2
  L4_2 = L1_1
  L4_2 = L4_2()
  A0_2._chest = L4_2
  L4_2 = A0_2.subscription_panel_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest_button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_open_chest_MouseButtonClick
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = {}
  A0_2._card_widgets = L4_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A0_2._modal
  L5_2 = L5_2.elements
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.type
    L10_2 = L2_1.donate_type
    L10_2 = L10_2.subscribe
    if L9_2 == L10_2 then
      L9_2 = L8_2.def
      L9_2 = L9_2.disabled
      if not L9_2 then
        L9_2 = L3_1.subscription_upgrade
        L9_2 = L9_2.by_upgrade_id
        L10_2 = L8_2.def
        L10_2 = L10_2.id
        L9_2 = L9_2[L10_2]
        if not L9_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L3_2
          L11_2 = L8_2.def
          L9_2(L10_2, L11_2)
        else
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L3_2
          L11_2 = L8_2.def
          L9_2(L10_2, L11_2)
        end
      end
    end
    L9_2 = L8_2.def
    L9_2 = L9_2.type
    L10_2 = L2_1.donate_type
    L10_2 = L10_2.energy_subscribe
    if L9_2 == L10_2 then
      L9_2 = L8_2.def
      L9_2 = L9_2.disabled
      if not L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L8_2.def
        L9_2(L10_2, L11_2)
      end
    end
    L9_2 = L8_2.def
    L9_2 = L9_2.type
    L10_2 = L2_1.donate_type
    L10_2 = L10_2.legend_subscribe
    if L9_2 == L10_2 then
      L9_2 = L8_2.def
      L9_2 = L9_2.disabled
      if not L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L8_2.def
        L9_2(L10_2, L11_2)
      end
    end
  end
  L4_2 = 1
  L5_2 = 4
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "card_icon_"
    L9_2 = L7_2
    L8_2 = L8_2 .. L9_2
    L9_2 = L1_2[L7_2]
    L10_2 = L2_2[L7_2]
    L11_2 = L3_2[L7_2]
    L12_2 = A0_2.subscription_panel_gui
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = L8_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = application
    L13_2 = L13_2.resources
    L14_2 = L13_2
    L13_2 = L13_2.GetDelayedImage
    L15_2 = "gamedata/art/purchase_icons/subscribe"
    L16_2 = L7_2
    L17_2 = ".nxi"
    L15_2 = L15_2 .. L16_2 .. L17_2
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.image = L13_2
    L13_2 = {}
    L13_2.widget = L12_2
    if L9_2 then
      L14_2 = L9_2.id
      L13_2.energy_id = L14_2
    end
    if L10_2 then
      L14_2 = L10_2.id
      L13_2.legend_id = L14_2
    end
    if L11_2 then
      L14_2 = L11_2.id
      L13_2.gems_id = L14_2
    end
    L14_2 = A0_2._card_widgets
    L14_2[L8_2] = L13_2
    L15_2 = A0_2
    L14_2 = A0_2.update_subscription_item
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
end

L6_1.fill_subscriptions = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A1_2 then
    L2_2 = A1_2.widget
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.get_donate_state
      L4_2 = A1_2.gems_id
      L2_2 = L2_2(L3_2, L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.get_donate_state
      L5_2 = A1_2.energy_id
      L3_2 = L3_2(L4_2, L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.get_donate_state
      L6_2 = A1_2.legend_id
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L2_2 or L5_2
      L5_2 = L3_2 or L5_2
      if not L2_2 and not L3_2 then
        L5_2 = L4_2
      end
      L6_2 = A1_2.widget
      L7_2 = L0_1.iif
      L8_2 = L5_2
      L9_2 = "#ffffff"
      L10_2 = "#4d4d4d"
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L6_2.colour = L7_2
    end
  end
end

L6_1.update_subscription_item = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = L5_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L5_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.donate
    L3_2 = L3_2[A1_2]
    L5_2 = L3_2
    L4_2 = L3_2.state
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L2_1.donate_state
    L5_2 = L5_2.active
    if L4_2 == L5_2 then
      L5_2 = L5_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.quests_daily
      L6_2 = L5_2
      L5_2 = L5_2.get_active_donation_quest
      L7_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L6_2 = L5_2.state
        L7_2 = L2_1.quest_state
        L7_2 = L7_2.taken
        if L6_2 == L7_2 then
          L6_2 = true
          return L6_2
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L6_1.get_donate_state = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2._card_widgets
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.gems_id
    if L7_2 ~= A1_2 then
      L7_2 = L6_2.energy_id
      if L7_2 ~= A1_2 then
        L7_2 = L6_2.legend_id
        if L7_2 ~= A1_2 then
          goto lbl_16
        end
      end
    end
    L7_2 = L6_2.widget
    do return L7_2 end
    ::lbl_16::
  end
  L2_2 = nil
  return L2_2
end

L6_1.get_widget_by_subscription_id = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.subscription_panel_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = tonumber
  L4_2 = L1_2
  L3_2 = L1_2.getUserString
  L5_2 = "Scale"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L2_2 = 0.2
  end
  L3_2 = A0_2._chest
  L4_2 = L3_2
  L3_2 = L3_2.load
  L5_2 = {}
  L5_2.animation_name = "/images/chests.nxa#pairs"
  L5_2.widget = L1_2
  L5_2.shadow = true
  L5_2.scale = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L1_2.object
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = L1_2.width
  L5_2 = L5_2 / 2
  L6_2 = L1_2.height
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
end

L6_1.setup_chest = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.subscription_panel_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.subscription_panel_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "red_dot"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.subscription_panel_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "s_panel_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.donate
  L6_2 = L5_2
  L5_2 = L5_2.get_subscriptions_chest_state
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_1.subscription_chest_state
  L7_2 = L7_2.available
  if L5_2 == L7_2 and not L6_2 then
    L7_2 = L2_1.subscription_chest_state
    L5_2 = L7_2.disabled
  end
  L7_2 = L2_1.subscription_chest_state
  L7_2 = L7_2.available
  L7_2 = L5_2 == L7_2
  L8_2 = A0_2._chest
  L9_2 = L8_2
  L8_2 = L8_2.play
  if L7_2 then
    L10_2 = "chest_ready"
    if L10_2 then
      goto lbl_44
    end
  end
  L10_2 = "static"
  ::lbl_44::
  L11_2 = true
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = TRSTR
  L9_2 = "vip_info.subscriptions_status."
  L10_2 = L2_1.subscription_chest_state
  L10_2 = L10_2._tostring
  L10_2 = L10_2[L5_2]
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L3_2.caption = L8_2
  L1_2.visible = L7_2
  L2_2.visible = L7_2
end

L6_1.fill_reward = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L3_1.pair_chests
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    if L8_2 == "vip_bonus" then
      L8_2 = L5_1.instance
      L8_2 = L8_2.ds
      L8_2 = L8_2.pair_chests
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2
      L8_2 = L8_2.get_quantums_configuration
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      L6_2 = L10_2
      L2_2 = L9_2
      L1_2 = L8_2
      break
    end
  end
  L3_2 = A0_2.subscription_panel_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pairs_count"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "x"
  L5_2 = L1_2
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L3_2 = A0_2.subscription_panel_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "stones_count"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "x"
  L5_2 = L2_2 * L1_2
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
end

L6_1.fill_chest_parametrs = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_subscriptions
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_chest
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_reward
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_chest_parametrs
  L1_2(L2_2)
end

L6_1.update = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.donate
  L3_2 = L2_2
  L2_2 = L2_2.get_subscriptions_chest_state
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.subscription_chest_state
  L3_2 = L3_2.available
  if L2_2 == L3_2 then
    L3_2 = L4_1.open_subscribe_chest
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L4_2 = L5_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.force_checker
    if L4_2 then
      L4_2 = A0_2._modal
      L5_2 = L4_2
      L4_2 = L4_2.start_thread
      
      function L6_2()
        local L0_3, L1_3, L2_3
        L0_3 = L5_1.instance
        L1_3 = L0_3
        L0_3 = L0_3.force_checker
        L2_3 = L3_2.force_checker
        L0_3(L1_3, L2_3)
      end
      
      L4_2(L5_2, L6_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.update
    L4_2(L5_2)
  end
end

L6_1.on_open_chest_MouseButtonClick = L7_1
return L6_1
