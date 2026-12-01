local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.icon"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.counter"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.player_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.hire_hero.hire_hero_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.item_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.time"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.units_controller"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "tournament_battle_end"
L15_1 = require
L16_1 = "window.battle_end_modal"
L15_1 = L15_1(L16_1)
L16_1 = L15_1.show_stars
L14_1.show_stars = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/battle_end/tournament_window.layout"
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = A1_2.result
  A0_2.result = L2_2
  L2_2 = A1_2.result
  L2_2 = L2_2.stars
  A0_2.stars_amount = L2_2
  L2_2 = A1_2.scores
  A0_2.scores = L2_2
  L2_2 = {}
  L3_2 = L0_1.copy
  L4_2 = A1_2.player_data
  L3_2 = L3_2(L4_2)
  L2_2.player_data = L3_2
  L3_2 = L0_1.copy
  L4_2 = A1_2.opponent_data
  L3_2 = L3_2(L4_2)
  L2_2.opponent_data = L3_2
  A0_2.stat_info = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.prepare_player_data
  L4_2 = A1_2.player_data
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.player_data = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.prepare_player_data
  L4_2 = A1_2.opponent_data
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.opponent_data = L2_2
  L2_2 = A1_2.drop
  A0_2.drop = L2_2
  L2_2 = {}
  A0_2.drop_resources = L2_2
end

L14_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L14_1.get_drop_resources = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L13_1.set_full_fields
    L9_2 = L7_2
    L10_2 = A1_2
    L11_2 = {}
    L11_2.reused = true
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  A1_2.units = L2_2
  return A1_2
end

L14_1.prepare_player_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_player
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "ui/player_cell/player_cell.layout"
  L5_2 = A0_2.player_data
  L6_2 = A0_2.result
  L6_2 = L6_2.code
  L7_2 = L3_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result
  L7_2 = L7_2.code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.win
  L7_2 = L7_2 == L8_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_player
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "ui/player_cell/opponent_player_cell.layout"
  L5_2 = A0_2.opponent_data
  L6_2 = A0_2.result
  L6_2 = L6_2.code
  L7_2 = L3_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result
  L7_2 = L7_2.code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.lose
  L7_2 = L7_2 == L8_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
end

L14_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.win
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_win_window
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.setup_lose_window
    L1_2(L2_2)
  end
end

L14_1.setup_window = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_gold"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_gold_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.VICTORY
  L1_2.caption = L2_2
  L2_2 = {}
  L3_2 = {}
  A0_2._stars = L3_2
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "star_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L2_2[L6_2] = L7_2
    L7_2 = L2_2[L6_2]
    L7_2.visible = false
    L7_2 = L2_2[L6_2]
    L8_2 = A0_2.stars_amount
    L8_2 = L6_2 <= L8_2
    L7_2.enabled = L8_2
    L7_2 = L2_2[L6_2]
    L7_2 = L7_2.enabled
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._stars
      L9_2 = L2_2[L6_2]
      L7_2(L8_2, L9_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.reward_animation
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L14_1.setup_win_window = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.move_down
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tournament_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.timeout
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.result
    L1_2 = L1_2.code
    L2_2 = L3_1.battle_result_code
    L2_2 = L2_2.draw
    if L1_2 ~= L2_2 then
      goto lbl_38
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_font"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.changeWidgetSkin
  L3_2 = "ng_battle_end_header_green"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_green_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.DRAW
  L1_2.caption = L2_2
  goto lbl_55
  ::lbl_38::
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_font"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.changeWidgetSkin
  L3_2 = "ng_battle_end_header_blue"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_blue_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.FAILED
  L1_2.caption = L2_2
  ::lbl_55::
  L1_2 = 1
  L2_2 = 3
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "star_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.position
  L3_2 = L3_2.left
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L4_2 = L4_2 + 20
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.reward_animation
  L2_2(L3_2)
end

L14_1.setup_lose_window = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.drop
  if L2_2 then
    L2_2 = A0_2.drop
    L2_2 = L2_2.get_locker
    if L2_2 then
      L2_2 = A0_2.drop
      L3_2 = L2_2
      L2_2 = L2_2.get_locker
      L4_2 = "exp"
      L2_2 = L2_2(L3_2, L4_2)
    end
  end
  L3_2 = A0_2.drop
  if L3_2 then
    L3_2 = A0_2.drop
    L3_2 = L3_2.get_locker
    if L3_2 then
      L3_2 = A0_2.drop
      L4_2 = L3_2
      L3_2 = L3_2.get_locker
      L5_2 = "tournament_coins"
      L3_2 = L3_2(L4_2, L5_2)
    end
  end
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_diff
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_30
    end
  end
  L4_2 = 0
  ::lbl_30::
  if L2_2 then
    L6_2 = L2_2
    L5_2 = L2_2.get_diff
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_37
    end
  end
  L5_2 = 0
  ::lbl_37::
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "exp_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "coins_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L11_1.resource_cell
  L9_2 = L7_2
  L10_2 = {}
  L11_2 = L3_1.currency
  L11_2 = L11_2._tostring
  L12_2 = L3_1.currency
  L12_2 = L12_2.tournament_coins
  L11_2 = L11_2[L12_2]
  L10_2.resource_name = L11_2
  L8_2(L9_2, L10_2)
  L8_2 = L2_1.instance
  L8_2 = L8_2.tournament
  L10_2 = L8_2
  L9_2 = L8_2.get_active_type_def
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L11_2 = L9_2.type
  if L11_2 ~= "multy_tickets" then
    L11_2 = L9_2.type
    if L11_2 ~= "multy_energy" then
      L11_2 = L9_2.type
      if L11_2 ~= "champion_tickets" then
        L11_2 = L9_2.type
        if L11_2 ~= "champion_energy" then
          goto lbl_73
        end
      end
    end
  end
  L10_2 = "#67ef54"
  ::lbl_73::
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "tournament_time"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["tournament.battle_end.time"]
  L15_2 = L12_1.timediff_tostring
  L16_2 = A0_2.log
  L16_2 = L16_2.battle_time
  L15_2 = L15_2(L16_2)
  L13_2.time = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "tournament_scores"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.scores
  L13_2 = TRSTR
  L13_2 = L13_2.icon_tournament_points
  L12_2 = L12_2 .. L13_2
  L11_2.caption = L12_2
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L0_1.pause
    L1_3 = 0.2
    L0_3(L1_3)
    L0_3 = A1_2
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_stars
      L2_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait
      L1_3(L2_3)
    end
    L0_3 = L5_2
    if 0 < L0_3 then
      L6_2.visible = true
      L0_3 = L5_1.setup_exp_color
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "exp_label"
      L1_3, L2_3, L3_3, L4_3, L5_3, L6_3 = L1_3(L2_3, L3_3)
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      L0_3 = L6_1.animate_widget
      L1_3 = L6_2
      L0_3(L1_3)
      L0_3 = L8_1
      L1_3 = {}
      L2_3 = A0_2
      L1_3.window = L2_3
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "exp_label"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.object = L2_3
      
      function L2_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = L10_2
        L2_4 = L7_1.int_to_string_plus
        L3_4 = A0_4
        L2_4 = L2_4(L3_4)
        L1_4 = L1_4 .. L2_4
        return L1_4
      end
      
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
      L0_3 = table
      L0_3 = L0_3.insert
      L1_3 = A0_2.drop_resources
      L2_3 = {}
      L3_3 = L2_2
      L2_3.locker = L3_3
      L3_3 = L5_1.absolute_center
      L4_3 = A0_2.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "exp_label"
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L2_3.start_pos = L3_3
      L3_3 = L5_2
      L2_3.count = L3_3
      L0_3(L1_3, L2_3)
      L0_3 = L2_2
      if L0_3 then
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.remove_locker
        L2_3 = L2_2
        L0_3(L1_3, L2_3)
      end
    end
    L0_3 = L4_2
    if 0 < L0_3 then
      L7_2.visible = true
      L0_3 = L6_1.animate_widget
      L1_3 = L7_2
      L0_3(L1_3)
      L0_3 = L8_1
      L1_3 = {}
      L2_3 = A0_2
      L1_3.window = L2_3
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "coins_label"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.object = L2_3
      
      function L2_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4
        L1_4 = L10_2
        L2_4 = "x"
        L3_4 = L7_1.int_to_string
        L4_4 = A0_4
        L3_4 = L3_4(L4_4)
        L1_4 = L1_4 .. L2_4 .. L3_4
        return L1_4
      end
      
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = L4_2
      L0_3(L1_3, L2_3)
      L0_3 = table
      L0_3 = L0_3.insert
      L1_3 = A0_2.drop_resources
      L2_3 = {}
      L3_3 = L3_2
      L2_3.locker = L3_3
      L3_3 = L5_1.absolute_center
      L4_3 = A0_2.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "coins_label"
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L2_3.start_pos = L3_3
      L3_3 = L4_2
      L2_3.count = L3_3
      L0_3(L1_3, L2_3)
      L0_3 = L3_2
      if L0_3 then
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.remove_locker
        L2_3 = L3_2
        L0_3(L1_3, L2_3)
      end
    end
  end
  
  L11_2(L12_2, L13_2)
end

L14_1.reward_animation = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "player_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "opponent_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "versus"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L1_2.position
  L5_2 = L5_2.left
  L6_2 = L1_2.position
  L6_2 = L6_2.top
  L6_2 = L6_2 + 20
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.position
  L5_2 = L5_2.left
  L6_2 = L3_2.position
  L6_2 = L6_2.top
  L6_2 = L6_2 + 20
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L2_2.position
  L5_2 = L5_2.left
  L6_2 = L2_2.position
  L6_2 = L6_2.top
  L6_2 = L6_2 + 20
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.position = L4_2
end

L14_1.move_down = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = A2_2
  L9_2 = ""
  L10_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "flag"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L8_2 = L6_2
  L7_2 = L6_2.getUserString
  L9_2 = "mirror"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2 == "true"
  if L7_2 then
    L8_2 = {}
    L9_2 = A1_2.width
    L10_2 = L6_2.width
    L9_2 = L9_2 - L10_2
    L9_2 = L9_2 - 6
    L10_2 = 6
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2.position = L8_2
  else
    L8_2 = {}
    L9_2 = 6
    L10_2 = 6
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2.position = L8_2
  end
  L8_2 = L9_1.fill_info
  L9_2 = A3_2
  L10_2 = A1_2
  L11_2 = A5_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L14_1.setup_units
  L9_2 = A1_2
  L10_2 = A3_2.units
  L11_2 = L7_2
  L12_2 = A3_2.is_opponent
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L14_1.setup_player = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L13_1.filter_heroes
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.setup_units_panel
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = L4_2
  if A3_2 then
    L7_2 = "ui/spaceport/opp_hero_cell_battle_end.layout"
    if L7_2 then
      goto lbl_17
    end
  end
  L7_2 = "ui/spaceport/hero_cell_battle_end.layout"
  ::lbl_17::
  L6_2.layout = L7_2
  L7_2 = {}
  L7_2.mirror = A2_2
  L6_2.flags = L7_2
  L7_2 = L14_1.setup_unit
  L6_2.setup_item = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L10_1
    L2_3 = L4_2
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = {}
    L3_3.mute = true
    L1_3(L2_3, L3_3)
  end
  
  L6_2.on_unit_click = L7_2
  L5_2(L6_2)
end

L14_1.setup_units = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.hp_percent
  if 0 < L3_2 then
    L3_2 = L4_1.set_alive
    L4_2 = A0_2
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.findWidget
    L5_2 = "hp_progress"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A1_2.hp_percent
    L3_2.progressPosition = L4_2
    L4_2 = A0_2
    L3_2 = A0_2.findWidget
    L5_2 = "mp_progress"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A1_2.mp_percent
      L3_2.progressPosition = L4_2
    end
  else
    L3_2 = L4_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "container"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L14_1.setup_unit = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = {}
  L3_2 = L0_1.copy
  L4_2 = A0_2.log
  L4_2 = L4_2.heroes
  L3_2 = L3_2(L4_2)
  L2_2.heroes = L3_2
  L3_2 = L0_1.copy
  L4_2 = A0_2.log
  L4_2 = L4_2.enemies
  L3_2 = L3_2(L4_2)
  L2_2.enemies = L3_2
  L3_2 = L0_1.copy
  L4_2 = A0_2.stat_info
  L4_2 = L4_2.player_data
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.copy
  L5_2 = A0_2.stat_info
  L5_2 = L5_2.opponent_data
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.result
  L5_2 = L5_2.stars
  L3_2.stars = L5_2
  L5_2 = A0_2.result
  L5_2 = L5_2.stars
  L4_2.stars = L5_2
  L2_2.hero_info = L3_2
  L2_2.enemy_info = L4_2
  L2_2.type = "tournament"
  L5_2 = A0_2.log
  L2_2.log = L5_2
  L2_2.my_log = true
  L5_2 = A0_2.battle_bg
  L2_2.battle_bg = L5_2
  L5_2 = require
  L6_2 = "window.fight_stat.fight_stat_controller"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.show_stat_wnd
  L7_2 = L2_2
  L6_2(L7_2)
end

L14_1.on_statistic_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_next_MouseButtonClick = L16_1
return L14_1
