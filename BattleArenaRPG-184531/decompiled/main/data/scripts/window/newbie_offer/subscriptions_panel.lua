local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.anim.chest"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  A0_2._modal = A1_2
  L4_2 = nil
  L5_2 = nil
  L6_2 = L2_1.settings
  L6_2 = L6_2.newbie_calendar_new_layout
  A0_2.new_layout = L6_2
  L6_2 = A0_2.new_layout
  if L6_2 then
    L4_2 = "ui/newbie_offer/subscription_panel_v2.layout"
    L5_2 = "gamedata/art/actions/purple_arrow.nxi"
  else
    L4_2 = "ui/newbie_offer/subscription_panel.layout"
  end
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = L4_2
  L9_2 = ""
  L11_2 = A2_2
  L10_2 = A2_2.findWidget
  L12_2 = "_Main"
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L6_2[1]
  A0_2.subscription_panel_gui = L6_2
  if L5_2 then
    L6_2 = A0_2.subscription_panel_gui
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "purple_arrow"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = application
    L7_2 = L7_2.resources
    L8_2 = L7_2
    L7_2 = L7_2.GetDelayedImage
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.image = L7_2
  end
  L6_2 = L1_1
  L6_2 = L6_2()
  A0_2._chest = L6_2
  L6_2 = A0_2.subscription_panel_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "chest_button"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = A3_2
    L0_3()
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_open_chest_MouseButtonClick
    L0_3(L1_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = {}
  A0_2._widget_by_id = L6_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L2_1.newbie_subscription
  L1_2 = L1_2.by_id_sorted
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.enable
    if L7_2 then
      L7_2 = L6_2.id
      L7_2 = L1_2[L7_2]
      L8_2 = L3_1.instance
      L9_2 = L8_2
      L8_2 = L8_2.server_time
      L8_2 = L8_2(L9_2)
      L9_2 = L3_1.instance
      L9_2 = L9_2.model
      L9_2 = L9_2.donate
      L10_2 = L7_2.product_id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2
      L9_2 = L9_2.state
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L5_1.donate_state
      L10_2 = L10_2.disabled
      if L9_2 ~= L10_2 then
        L9_2 = A0_2._widget_by_id
        L10_2 = L6_2.id
        L9_2 = L9_2[L10_2]
        if not L9_2 then
          L9_2 = nil
          L10_2 = A0_2.new_layout
          if L10_2 then
            L10_2 = MyGUI
            L10_2 = L10_2.LayoutManager
            L10_2 = L10_2.getInstancePtr
            L10_2 = L10_2()
            L11_2 = L10_2
            L10_2 = L10_2.loadLayout
            L12_2 = "ui/newbie_offer/newbie_subscription_card_v2.layout"
            L13_2 = ""
            L14_2 = A0_2.subscription_panel_gui
            L15_2 = L14_2
            L14_2 = L14_2.findWidget
            L16_2 = "progress_items_container"
            L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
            L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
            L9_2 = L10_2[1]
            L10_2 = MyGUI
            L10_2 = L10_2.IntPoint
            L11_2 = L6_2.order
            L11_2 = L11_2 - 1
            L11_2 = 33 * L11_2
            L11_2 = 140 + L11_2
            L12_2 = 6
            L10_2 = L10_2(L11_2, L12_2)
            L9_2.position = L10_2
          else
            L10_2 = MyGUI
            L10_2 = L10_2.LayoutManager
            L10_2 = L10_2.getInstancePtr
            L10_2 = L10_2()
            L11_2 = L10_2
            L10_2 = L10_2.loadLayout
            L12_2 = "ui/newbie_offer/newbie_subscription_card.layout"
            L13_2 = ""
            L14_2 = A0_2.subscription_panel_gui
            L15_2 = L14_2
            L14_2 = L14_2.findWidget
            L16_2 = "progress_panel"
            L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
            L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
            L9_2 = L10_2[1]
            L10_2 = MyGUI
            L10_2 = L10_2.IntPoint
            L11_2 = L6_2.order
            L11_2 = L11_2 - 1
            L11_2 = 42 * L11_2
            L11_2 = 120 + L11_2
            L12_2 = 0
            L13_2 = 30
            L14_2 = 30
            L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
            L9_2.position = L10_2
          end
          L11_2 = L9_2
          L10_2 = L9_2.findWidget
          L12_2 = "item_container"
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L11_2 = application
            L11_2 = L11_2.resources
            L12_2 = L11_2
            L11_2 = L11_2.GetDelayedImage
            L13_2 = "gamedata/art/purchase_icons/"
            L14_2 = L6_2.card_icon
            L15_2 = ".nxi"
            L13_2 = L13_2 .. L14_2 .. L15_2
            L11_2 = L11_2(L12_2, L13_2)
            L10_2.image = L11_2
          end
          L11_2 = A0_2._widget_by_id
          L12_2 = L6_2.id
          L11_2[L12_2] = L9_2
        end
        L10_2 = A0_2
        L9_2 = A0_2.update_subscription_item
        L11_2 = L6_2.id
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L6_1.fill_subscriptions = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_widget_by_subscription_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.newbie_subscriptions
  L4_2 = L3_2[A1_2]
  L4_2 = L4_2.reward_taken
  L6_2 = L3_2
  L5_2 = L3_2.chest_taken
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 > L5_2
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.iif
  L7_2 = L4_2
  L8_2 = "#ffffff"
  L9_2 = "#4d4d4d"
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2.colour = L6_2
  L5_2 = L3_2[A1_2]
  L5_2 = L5_2.reward_taken
  L7_2 = L3_2
  L6_2 = L3_2.chest_taken
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  if 0 < L5_2 then
    L7_2 = L2_2
    L6_2 = L2_2.findWidget
    L8_2 = "amount"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = "x"
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L6_2.caption = L7_2
  else
    L7_2 = L2_2
    L6_2 = L2_2.findWidget
    L8_2 = "amount"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.caption = ""
  end
end

L6_1.update_subscription_item = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._widget_by_id
  L2_2 = L2_2[A1_2]
  return L2_2
end

L6_1.get_widget_by_subscription_id = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.subscription_panel_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = tonumber
  L4_2 = L1_2
  L3_2 = L1_2.getUserString
  L5_2 = "Scale"
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  if not L2_2 then
    L2_2 = 0.2
  end
  L3_2 = A0_2._chest
  L4_2 = L3_2
  L3_2 = L3_2.load
  L5_2 = {}
  L5_2.widget = L1_2
  L5_2.shadow = true
  L5_2.scale = L2_2
  L6_2 = assert
  L7_2 = L2_1.settings
  L7_2 = L7_2.newbie_subscriptions_reward_chest
  L6_2 = L6_2(L7_2)
  L5_2.type = L6_2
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.subscription_panel_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.subscription_panel_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "chest_hint_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.subscription_panel_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "red_dot"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.newbie_subscriptions
  L6_2 = L4_2
  L5_2 = L4_2.is_chest_available
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  if L5_2 then
    L7_2 = A0_2._chest
    L8_2 = L7_2
    L7_2 = L7_2.play
    if L5_2 then
      L9_2 = "chest_ready"
      if L9_2 then
        goto lbl_31
      end
    end
    L9_2 = "static"
    ::lbl_31::
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = A0_2._chest
    L8_2 = L7_2
    L7_2 = L7_2.play
    L9_2 = "disable"
    L7_2(L8_2, L9_2)
  end
  L7_2 = A0_2.subscription_panel_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "tick"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2.visible = false
  end
  L1_2.visible = L5_2
  L3_2.visible = L5_2
  L8_2 = L4_1
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/common/notification_popup2.layout"
  L12_2 = ""
  L13_2 = A0_2.subscription_panel_gui
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = L9_2[1]
  L10_2 = {}
  L10_2.resizable = true
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.chest_popup = L8_2
  L8_2 = A0_2.subscription_panel_gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "progress_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.eventMouseButtonPressed
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = nil
    L1_3 = L3_1.instance
    L1_3 = L1_3.model
    L1_3 = L1_3.newbie_subscriptions
    L2_3 = L1_3
    L1_3 = L1_3.is_chest_taken
    L3_3 = L3_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.server_time
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    if L1_3 then
      L1_3 = TRSTR
      L0_3 = L1_3["newbie_subscriptions.reward_chest.popup.taken"]
    else
      L1_3 = TRSTR
      L0_3 = L1_3["newbie_subscriptions.reward_chest.popup.collect_rewards"]
    end
    L1_3 = A0_2.chest_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_2.subscription_panel_gui
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "scene"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = {}
    L4_3.description = L0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L8_2(L9_2, L10_2)
end

L6_1.fill_reward = L7_1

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
end

L6_1.update = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update
  L1_2(L2_2)
end

L6_1.on_open_chest_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.chest_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L6_1.on_close = L7_1
return L6_1
