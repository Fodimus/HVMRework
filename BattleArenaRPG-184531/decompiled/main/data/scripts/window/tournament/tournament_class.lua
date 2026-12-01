local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.resource_drop_label"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L12_1 = L12_1()
L13_1 = {}
L13_1.tickets = "tournament_tickets"
L13_1.energy = "energy"
L14_1 = {}
L14_1.tickets = "tournament_tickets"
L14_1.energy = "energy_tournament"

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.layout = "ui/tournament/tournament_element.layout"
  A0_2.window = A1_2
  A0_2.def = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.get_multy_def
  L3_2 = L3_2(L4_2)
  A0_2.multy_def = L3_2
end

L12_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.has_champion_pass
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L2_2 = "champion_"
    L3_2 = A0_2.def
    L3_2 = L3_2.type
    L2_2 = L2_2 .. L3_2
    if L2_2 then
      goto lbl_20
    end
  end
  L2_2 = "multy_"
  L3_2 = A0_2.def
  L3_2 = L3_2.type
  L2_2 = L2_2 .. L3_2
  ::lbl_20::
  L3_2 = L7_1.tournament_types
  L3_2 = L3_2.by_type
  L3_2 = L3_2[L2_2]
  return L3_2
end

L12_1.get_multy_def = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.type
  L1_2 = L13_1[L1_2]
  return L1_2
end

L12_1.get_currency_name = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.type
  L1_2 = L14_1[L1_2]
  return L1_2
end

L12_1.get_modal_name = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = L1_1.loadLayout
  L4_2 = {}
  L5_2 = assert
  L6_2 = A0_2.layout
  L5_2 = L5_2(L6_2)
  L4_2.name = L5_2
  L4_2.parent = A1_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.root = L2_2
  L2_2 = L1_1.bindEvents
  L3_2 = A0_2.root
  L4_2 = A0_2.__index
  L5_2 = A0_2
  L6_2 = nil
  L7_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_layout
  L2_2(L3_2)
end

L12_1.load_layout = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_name
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.popup
  if not L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.LayoutManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.loadLayout
    L3_2 = "ui/common/notification_popup.layout"
    L4_2 = ""
    L5_2 = A0_2.root
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = L1_2[1]
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "descr"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.setUserString
      L5_2 = "NeedResize"
      L6_2 = "true"
      L3_2(L4_2, L5_2, L6_2)
    end
    L3_2 = L8_1
    L4_2 = L1_2
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.popup = L3_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_info_panel
  L1_2(L2_2)
end

L12_1.fill_layout = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.resource_label
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "resource_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "icon"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.setUserString
    L5_2 = "resource"
    L7_2 = A0_2
    L6_2 = A0_2.get_currency_name
    L6_2, L7_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L2_1
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "resource_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.window
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.resource_label = L3_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_incoming_panel
  L1_2(L2_2)
end

L12_1.fill = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L12_1.on_hide = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = TRSTR
  L2_2 = "tournament.play.header."
  L3_2 = A0_2.def
  L3_2 = L3_2.type
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  return L1_2
end

L12_1.get_name = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = L5_1.reward_type
  L2_2 = L2_2.exp
  L1_2[L2_2] = 0
  L2_2 = L5_1.reward_type
  L2_2 = L2_2.tournament_coins
  L1_2[L2_2] = 0
  L2_2 = L6_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.tournament
  L4_2 = L3_2
  L3_2 = L3_2.has_champion_pass
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  if L3_2 then
    L3_2 = L7_1.tournament_settings
    L3_2 = L3_2.champion_pass_exp_bonus
    if L3_2 then
      goto lbl_22
    end
  end
  L3_2 = 0
  ::lbl_22::
  L4_2 = ipairs
  L5_2 = A0_2.def
  L5_2 = L5_2.battle_rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2.rewards
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.type
      L14_2 = L1_2[L14_2]
      if L14_2 then
        L14_2 = L13_2.amount
        L15_2 = L13_2.type
        L16_2 = L5_1.reward_type
        L16_2 = L16_2.exp
        if L15_2 == L16_2 then
          L15_2 = math
          L15_2 = L15_2.ceil
          L16_2 = L14_2 * L3_2
          L16_2 = L16_2 / 100
          L15_2 = L15_2(L16_2)
          L14_2 = L14_2 + L15_2
        end
        L15_2 = L13_2.type
        L16_2 = L13_2.type
        L16_2 = L1_2[L16_2]
        L16_2 = L16_2 + L14_2
        L1_2[L15_2] = L16_2
      end
    end
  end
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["tournament.play.rewards_descr"]
  L7_2 = L5_1.reward_type
  L7_2 = L7_2.tournament_coins
  L7_2 = L1_2[L7_2]
  L5_2.bonus = L7_2
  L7_2 = L5_1.reward_type
  L7_2 = L7_2.exp
  L7_2 = L1_2[L7_2]
  L5_2.bonus_exp = L7_2
  L5_2[1] = L6_2
  return L4_2(L5_2)
end

L12_1.get_all_rewards_descr = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.def
  L1_2 = L1_2.final_rewards
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.bonus_chest_probe
    if L7_2 then
      L7_2 = L6_2.bonus_chest_probe
      if 0 < L7_2 then
        L7_2 = [[


]]
        L8_2 = TRSTR
        L8_2 = L8_2["tournament.play.winner_rewards_descr"]
        L7_2 = L7_2 .. L8_2
        return L7_2
      end
    end
  end
  L2_2 = ""
  return L2_2
end

L12_1.final_rewards_descr = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "on_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.def
  L2_2 = L2_2.join_cost
  L3_2 = "icon_"
  L5_2 = A0_2
  L4_2 = A0_2.get_currency_name
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 .. L4_2
  L1_2.visible = true
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["tournament.play.participate"]
  L7_2 = " "
  L8_2 = L2_2
  L9_2 = "#{"
  L10_2 = L3_2
  L11_2 = "}"
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L1_2.caption = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "on_bnt_mult"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.multy_def
  if L5_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["tournament.play.participate"]
    L8_2 = " "
    L9_2 = A0_2.multy_def
    L9_2 = L9_2.join_cost
    L10_2 = "#{"
    L11_2 = L3_2
    L12_2 = "}"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.change_bnt_state
  L5_2(L6_2)
end

L12_1.setup_incoming_panel = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = "add_"
  L3_2 = A0_2
  L2_2 = A0_2.get_modal_name
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 .. L2_2
  L2_2 = L3_1[L1_2]
  L2_2()
end

L12_1.go_to_buy_resource = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.go_to_buy_resource
  L1_2(L2_2)
end

L12_1.on_add_currency_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.go_to_buy_resource
  L1_2(L2_2)
end

L12_1.on_resource_panel_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_try_join
  L4_2 = A1_2
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_on_bnt_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_try_join
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_on_bnt_mult_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = TRSTR
  L3_2 = "tournament.play."
  L4_2 = A0_2.def
  L4_2 = L4_2.type
  L5_2 = "_type_descr"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L3_2 = [[


]]
  L5_2 = A0_2
  L4_2 = A0_2.get_all_rewards_descr
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.final_rewards_descr
  L5_2 = L5_2(L6_2)
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.on_descr_info_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L6_1.instance
  L4_2 = L3_2.tournament
  L6_2 = L4_2
  L5_2 = L4_2.is_requested
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_active
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      goto lbl_12
    end
  end
  do return end
  ::lbl_12::
  L5_2 = A1_2.stateSelected
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.check_ressourses
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = application
      L5_2 = L5_2.stat
      L6_2 = L5_2
      L5_2 = L5_2.send_event
      L7_2 = "window"
      L8_2 = {}
      L8_2.mechanics = "button_click"
      L8_2.k1 = "tournament"
      L8_2.k2 = "group_search"
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = require
      L6_2 = "window.tournament.hero_choose_tournament_modal"
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2()
      L6_2 = A0_2.window
      L7_2 = L6_2
      L6_2 = L6_2.start_thread
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
        L0_3 = true
        L1_3 = A2_2
        if L1_3 then
          L1_3 = require
          L2_3 = "window.tournament.tournament_multy_alert"
          L1_3 = L1_3(L2_3)
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.get_currency_name
          L2_3 = L2_3(L3_3)
          L3_3 = A0_2.multy_def
          L3_3 = L3_3.join_cost
          L1_3 = L1_3(L2_3, L3_3)
          L3_3 = L1_3
          L2_3 = L1_3.show
          L2_3(L3_3)
          L3_3 = L1_3
          L2_3 = L1_3.wait_close
          L2_3(L3_3)
          L0_3 = L1_3.accepted
        end
        if L0_3 then
          L1_3 = L5_2
          L2_3 = L1_3
          L1_3 = L1_3.show
          L1_3(L2_3)
          L1_3 = L5_2
          L2_3 = L1_3
          L1_3 = L1_3.wait_close
          L1_3(L2_3)
          L1_3 = L5_2.accepted
          if L1_3 then
            L1_3 = L5_2
            L2_3 = L1_3
            L1_3 = L1_3.get_selected_list
            L1_3 = L1_3(L2_3)
            L2_3 = L11_1
            L3_3 = {}
            L4_3 = TRSTR
            L4_3 = L4_3["tournament_canceled.applying_command"]
            L3_3.text = L4_3
            L2_3 = L2_3(L3_3)
            L3_3 = {}
            L4_3 = A2_2
            if L4_3 then
              L4_3 = A0_2.multy_def
              L4_3 = L4_3.id
              if L4_3 then
                goto lbl_49
              end
            end
            L4_3 = A0_2.def
            L4_3 = L4_3.id
            ::lbl_49::
            L3_3.type_id = L4_3
            L3_3.heroes = L1_3
            L4_3 = L6_1.instance
            L4_3 = L4_3.tournament
            L5_3 = L4_3
            L4_3 = L4_3.request_join
            L6_3 = L3_3
            L4_3, L5_3 = L4_3(L5_3, L6_3)
            L7_3 = L2_3
            L6_3 = L2_3.close
            L6_3(L7_3)
            if L4_3 then
            else
              L6_3 = log
              L6_3 = L6_3.info
              L7_3 = "[tournament] request_join fail, reason"
              L8_3 = L5_3
              L6_3(L7_3, L8_3)
              L6_3 = L9_1.show
              L7_3 = {}
              L8_3 = TRSTR
              L8_3 = L8_3["tournament.request_join.fail_title"]
              L7_3.caption = L8_3
              L8_3 = TRSTR
              L8_3 = L8_3["tournament.request_join.fail_text"]
              L7_3.text = L8_3
              L6_3(L7_3)
            end
          end
        end
      end
      
      L6_2(L7_2, L8_2)
    else
      L6_2 = A0_2
      L5_2 = A0_2.show_resources_fail_popup
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
    end
  else
    L5_2 = L6_1.instance
    L6_2 = L5_2.tournament
    L8_2 = L6_2
    L7_2 = L6_2.get_model
    L7_2 = L7_2(L8_2)
    L9_2 = L5_2
    L8_2 = L5_2.server_time
    L8_2 = L8_2(L9_2)
    L9_2 = L6_1.instance
    L10_2 = L9_2
    L9_2 = L9_2.check_server_update
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = A0_2.popup
      L10_2 = L9_2
      L9_2 = L9_2.show_on_widget
      L11_2 = A1_2
      L12_2 = TRSTR
      L12_2 = L12_2["server_is_update.popup"]
      L9_2(L10_2, L11_2, L12_2)
    else
      L10_2 = A0_2
      L9_2 = A0_2.check_season_lock
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        L9_2 = L9_1.show
        L10_2 = {}
        L11_2 = TRSTR
        L11_2 = L11_2["tournament.season.alert_title"]
        L10_2.caption = L11_2
        L11_2 = TRSTR
        L11_2 = L11_2["tournament.season.alert_text"]
        L10_2.text = L11_2
        L9_2(L10_2)
      else
        if A2_2 then
          L10_2 = L7_2
          L9_2 = L7_2.has_pass
          L11_2 = L8_2
          L9_2 = L9_2(L10_2, L11_2)
          if not L9_2 then
            L9_2 = A0_2.popup
            L10_2 = L9_2
            L9_2 = L9_2.show_on_widget
            L11_2 = A1_2
            L12_2 = TRSTR
            L12_2 = L12_2["tournament.disable_reason"]
            L9_2(L10_2, L11_2, L12_2)
        end
        else
          L10_2 = A0_2
          L9_2 = A0_2.check_ressourses
          L11_2 = A2_2
          L9_2 = L9_2(L10_2, L11_2)
          if not L9_2 then
            L10_2 = A0_2
            L9_2 = A0_2.go_to_buy_resource
            L9_2(L10_2)
          end
        end
      end
    end
  end
end

L12_1.on_try_join = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L7_1
  L4_2 = L3_2
  L3_2 = L3_2.get_tournament_season
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[tournament] lock by seson end"
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L12_1.check_season_lock = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.popup
  if not L2_2 then
    L2_2 = L8_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.popup = L2_2
  end
  L2_2 = A0_2.popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L6_2 = "tournament.requested_alert."
  L7_2 = A0_2.def
  L7_2 = L7_2.type
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.show_resources_fail_popup = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L2_2 = A0_2.multy_def
    L2_2 = L2_2.join_cost
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.join_cost
  ::lbl_9::
  L3_2 = L6_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_resource_value
  L7_2 = A0_2
  L6_2 = A0_2.get_currency_name
  L6_2 = L6_2(L7_2)
  L8_2 = L3_2
  L7_2 = L3_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = L2_2 <= L4_2
  return L5_2
end

L12_1.check_ressourses = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tournament_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = "tournament_"
  L3_2 = A0_2.def
  L3_2 = L3_2.type
  L2_2 = L2_2 .. L3_2
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/tournament/"
  L6_2 = L2_2
  L7_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.image = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards_info_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L4_2.x = 0
  L4_2.y = 0
  if L3_2 then
    L5_2 = 1
    L6_2 = 3
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A0_2.def
      L9_2 = L9_2.final_rewards
      L9_2 = L9_2[L8_2]
      if L9_2 then
        L11_2 = A0_2
        L10_2 = A0_2.create_reward_widget
        L12_2 = L3_2
        L13_2 = L9_2
        L14_2 = L4_2
        L15_2 = "nx_tournament_win_reward"
        L16_2 = 145
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        L10_2 = L4_2.y
        L10_2 = L10_2 + 24
        L4_2.y = L10_2
      end
    end
    L5_2 = {}
    L5_2.x = 150
    L5_2.y = 0
    L4_2 = L5_2
    L5_2 = 4
    L6_2 = 6
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A0_2.def
      L9_2 = L9_2.final_rewards
      L9_2 = L9_2[L8_2]
      if L9_2 then
        L11_2 = A0_2
        L10_2 = A0_2.create_reward_widget
        L12_2 = L3_2
        L13_2 = L9_2
        L14_2 = L4_2
        L15_2 = "nx_tournament_reward"
        L16_2 = 98
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        L10_2 = L4_2.y
        L10_2 = L10_2 + 24
        L4_2.y = L10_2
      end
    end
  end
end

L12_1.setup_info_panel = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["tournament.play.place_name"]
  L3_2.place = L1_2
  L3_2[1] = L4_2
  return L2_2(L3_2)
end

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = A1_2
  L6_2 = A1_2.createWidget
  L8_2 = "Widget"
  L9_2 = A4_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = A3_2.x
  L12_2 = A3_2.y
  L13_2 = A5_2
  L14_2 = 24
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L12_2 = "Center"
  L11_2 = L11_2(L12_2)
  L12_2 = ""
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L8_2 = L6_2
  L7_2 = L6_2.findSkinWidget
  L9_2 = "rewards_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.getUserString
  L10_2 = "RewardOffset"
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L0_1.copy_table
  L10_2 = A2_2.rewards
  L9_2 = L9_2(L10_2)
  L10_2 = A2_2.chest_reward
  if L10_2 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L9_2
    L12_2 = {}
    L12_2.type = "chest"
    L13_2 = A2_2.chest_reward
    L12_2.chest = L13_2
    L10_2(L11_2, L12_2)
  end
  L11_2 = A0_2
  L10_2 = A0_2.fill_rewards
  L12_2 = L7_2
  L13_2 = L9_2
  L14_2 = L8_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = L6_2
  L10_2 = L6_2.findSkinWidget
  L12_2 = "place_lable"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L11_2 = L15_1
    L12_2 = A2_2.place
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  end
  L12_2 = L6_2
  L11_2 = L6_2.findSkinWidget
  L13_2 = "place_bg"
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L12_2 = A2_2.place
    L11_2.multistate = L12_2
  end
end

L12_1.create_reward_widget = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.type
  L2_2 = L5_1.reward_type
  L2_2 = L2_2.tournament_coins
  if L1_2 == L2_2 then
    L1_2 = "#efd955"
    L2_2 = TRSTR
    L2_2 = L2_2.tournament_coins
    L3_2 = [[


#FFFFFF]]
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.play.tournament_coins.descr"]
    L1_2 = L1_2 .. L2_2 .. L3_2 .. L4_2
    return L1_2
  else
    L1_2 = A0_2.type
    L2_2 = L5_1.reward_type
    L2_2 = L2_2.tournament_tickets
    if L1_2 == L2_2 then
      L1_2 = "#efd955"
      L2_2 = TRSTR
      L2_2 = L2_2.tournament_tickets
      L3_2 = [[


#FFFFFF]]
      L4_2 = TRSTR
      L4_2 = L4_2["tournament.play.tournament_tickets.descr"]
      L1_2 = L1_2 .. L2_2 .. L3_2 .. L4_2
      return L1_2
    else
      L1_2 = type
      L2_2 = A0_2.type
      L1_2 = L1_2(L2_2)
      if L1_2 == "string" then
        L1_2 = A0_2.type
        if L1_2 == "pair_chest" then
          L1_2 = L10_1.get_pairs_chest_descr
          L2_2 = A0_2
          return L1_2(L2_2)
        end
      end
    end
  end
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L5_1.reward_type
    L11_2 = L11_2.exp
    if L10_2 ~= L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  if A1_2 then
    L6_2 = A1_2
    L5_2 = A1_2.destroyAllChilds
    L5_2(L6_2)
    L5_2 = L4_1.fill_mixed
    L6_2 = A1_2
    L7_2 = L4_2
    L8_2 = {}
    L8_2.scale = 0.75
    L8_2.x = A3_2
    L8_2.y = 1
    L9_2 = A0_2.popup
    L8_2.popup = L9_2
    L9_2 = L16_1
    L8_2.get_popup_text = L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L12_1.fill_rewards = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.check_ressourses
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.check_season_lock
    L1_2 = L1_2(L2_2)
  end
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.check_server_update
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L1_2 = false
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "on_bnt"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "on_bnt_mult"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L6_1.instance
  L4_2 = L3_2.tournament
  L6_2 = L4_2
  L5_2 = L4_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.has_pass
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = A0_2.multy_def
    if L7_2 and L1_2 then
      L8_2 = A0_2
      L7_2 = A0_2.check_ressourses
      L9_2 = true
      L7_2 = L7_2(L8_2, L9_2)
      L1_2 = L7_2
      L2_2.stateSelected = L1_2
  end
  else
    L2_2.stateSelected = false
  end
end

L12_1.change_bnt_state = L17_1

function L17_1(A0_2, A1_2)
end

L12_1.update = L17_1
return L12_1
