local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L12_1 = "utils.time"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.units_controller"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "bastion_all_battle_end"
L14_1 = require
L15_1 = "window.battle_end_modal"
L14_1 = L14_1(L15_1)
L15_1 = L14_1.show_stars
L13_1.show_stars = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/battle_end/bastion_all_window.layout"
  L2_2 = A1_2.logs
  A0_2.logs = L2_2
  L2_2 = A1_2.result_code
  A0_2.result_code = L2_2
  L2_2 = A1_2.opp_souls
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.opp_souls = L2_2
  L2_2 = A1_2.souls
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.souls = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.collect_stars
  L2_2 = L2_2(L3_2)
  A0_2.stars_amount = L2_2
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
  L2_2 = A1_2.battle_scores
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.battle_scores = L2_2
  A0_2.full_data = A1_2
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result_code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.win
  if L1_2 == L2_2 then
    L1_2 = A0_2.souls
    return L1_2
  end
  L1_2 = 0
  return L1_2
end

L13_1.collect_stars = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L13_1.get_drop_resources = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  A1_2.units = L2_2
  return A1_2
end

L13_1.prepare_player_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L13_1.baseclass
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
  L6_2 = A0_2.result_code
  L7_2 = L3_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result_code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.win
  L7_2 = L7_2 == L8_2
  L8_2 = "heroes"
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_player
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "ui/player_cell/opponent_player_cell.layout"
  L5_2 = A0_2.opponent_data
  L6_2 = A0_2.result_code
  L7_2 = L3_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result_code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.lose
  L7_2 = L7_2 == L8_2
  L8_2 = "enemies"
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
end

L13_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result_code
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
  L2_2 = A0_2
  L1_2 = A0_2.setup_results
  L1_2(L2_2)
end

L13_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "results"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.souls
  L3_2 = A0_2.opp_souls
  L4_2 = L2_2
  L5_2 = " : "
  L6_2 = L3_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L1_2.caption = L4_2
end

L13_1.setup_results = L15_1

function L15_1(A0_2)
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

L13_1.setup_win_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.result_code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.timeout
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.result_code
    L2_2 = L3_1.battle_result_code
    L2_2 = L2_2.draw
    if L1_2 ~= L2_2 then
      goto lbl_29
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
  goto lbl_46
  ::lbl_29::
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
  ::lbl_46::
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
  L2_2 = A0_2
  L1_2 = A0_2.reward_animation
  L1_2(L2_2)
end

L13_1.setup_lose_window = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.drop
  if L2_2 then
    L2_2 = A0_2.drop
    L2_2 = L2_2.get_locker
    if L2_2 then
      L2_2 = A0_2.drop
      L3_2 = L2_2
      L2_2 = L2_2.get_locker
      L4_2 = "bastion_soul"
      L2_2 = L2_2(L3_2, L4_2)
    end
  end
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_diff
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = 0
  ::lbl_19::
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "soul_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.drop
  if L5_2 then
    L5_2 = A0_2.drop
    L5_2 = L5_2.get_locker
    if L5_2 then
      L5_2 = A0_2.drop
      L6_2 = L5_2
      L5_2 = L5_2.get_locker
      L7_2 = "exp"
      L5_2 = L5_2(L6_2, L7_2)
    end
  end
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.get_diff
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_41
    end
  end
  L6_2 = 0
  ::lbl_41::
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "exp_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.battle_scores
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "points_container"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  
  function L12_2()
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
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.prepear_reward_widgets
    L2_3 = L3_2
    L3_3 = L6_2
    L4_3 = L8_2
    L0_3(L1_3, L2_3, L3_3, L4_3)
    L0_3 = L3_2
    if 0 < L0_3 then
      L4_2.visible = true
      L0_3 = L6_1.animate_widget
      L1_3 = L4_2
      L0_3(L1_3)
      L0_3 = L8_1
      L1_3 = {}
      L2_3 = A0_2
      L1_3.window = L2_3
      L2_3 = L4_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "label"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.object = L2_3
      
      function L2_3(A0_4)
        local L1_4, L2_4
        L1_4 = L7_1.int_to_string_plus
        L2_4 = A0_4
        return L1_4(L2_4)
      end
      
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = L3_2
      L0_3(L1_3, L2_3)
      L0_3 = L2_2
      if L0_3 then
        L0_3 = table
        L0_3 = L0_3.insert
        L1_3 = A0_2.drop_resources
        L2_3 = {}
        L3_3 = L2_2
        L2_3.locker = L3_3
        L3_3 = L5_1.absolute_center
        L4_3 = L4_2
        L5_3 = L4_3
        L4_3 = L4_3.findWidget
        L6_3 = "label"
        L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
        L3_3 = L3_3(L4_3, L5_3, L6_3)
        L2_3.start_pos = L3_3
        L3_3 = L3_2
        L2_3.count = L3_3
        L0_3(L1_3, L2_3)
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.remove_locker
        L2_3 = L2_2
        L0_3(L1_3, L2_3)
      end
    end
    L0_3 = L6_2
    if 0 < L0_3 then
      L7_2.visible = true
      L0_3 = L6_1.animate_widget
      L1_3 = L7_2
      L0_3(L1_3)
      L0_3 = L8_1
      L1_3 = {}
      L2_3 = A0_2
      L1_3.window = L2_3
      L2_3 = L7_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "label"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.object = L2_3
      
      function L2_3(A0_4)
        local L1_4, L2_4
        L1_4 = L7_1.int_to_string_plus
        L2_4 = A0_4
        return L1_4(L2_4)
      end
      
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
      L0_3 = L5_2
      if L0_3 then
        L0_3 = table
        L0_3 = L0_3.insert
        L1_3 = A0_2.drop_resources
        L2_3 = {}
        L3_3 = L5_2
        L2_3.locker = L3_3
        L3_3 = L5_1.absolute_center
        L4_3 = L7_2
        L5_3 = L4_3
        L4_3 = L4_3.findWidget
        L6_3 = "label"
        L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
        L3_3 = L3_3(L4_3, L5_3, L6_3)
        L2_3.start_pos = L3_3
        L3_3 = L6_2
        L2_3.count = L3_3
        L0_3(L1_3, L2_3)
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.remove_locker
        L2_3 = L5_2
        L0_3(L1_3, L2_3)
      end
    end
    L0_3 = L8_2
    if 0 < L0_3 then
      L9_2.visible = true
      L0_3 = L6_1.animate_widget
      L1_3 = L9_2
      L0_3(L1_3)
      L0_3 = L8_1
      L1_3 = {}
      L2_3 = A0_2
      L1_3.window = L2_3
      L2_3 = L9_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "label"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.object = L2_3
      
      function L2_3(A0_4)
        local L1_4, L2_4
        L1_4 = L7_1.int_to_string_plus
        L2_4 = A0_4
        return L1_4(L2_4)
      end
      
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = L8_2
      L0_3(L1_3, L2_3)
    end
  end
  
  L10_2(L11_2, L12_2)
end

L13_1.reward_animation = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "soul_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "exp_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "points_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  if 0 < A1_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L8_2
    L11_2 = L5_2
    L9_2(L10_2, L11_2)
    L5_2.visible = true
    L10_2 = L5_2
    L9_2 = L5_2.findWidget
    L11_2 = "label"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_1.int_to_string_plus
    L11_2 = A1_2
    L10_2 = L10_2(L11_2)
    L9_2.caption = L10_2
  else
    L5_2.visible = false
  end
  if 0 < A2_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L8_2
    L11_2 = L6_2
    L9_2(L10_2, L11_2)
    L6_2.visible = true
    L10_2 = L6_2
    L9_2 = L6_2.findWidget
    L11_2 = "label"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_1.int_to_string_plus
    L11_2 = A2_2
    L10_2 = L10_2(L11_2)
    L9_2.caption = L10_2
  else
    L6_2.visible = false
  end
  if 0 < A3_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L8_2
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L7_2.visible = true
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "label"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_1.int_to_string_plus
    L11_2 = A3_2
    L10_2 = L10_2(L11_2)
    L9_2.caption = L10_2
  else
    L7_2.visible = false
  end
  L9_2 = 5
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L8_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = L15_2
    L16_2 = L15_2.findWidget
    L18_2 = "label"
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L15_2
    L17_2 = L15_2.findWidget
    L19_2 = "icon"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L16_2.textSize
    L18_2 = L18_2.width
    L18_2 = L18_2 + 4
    L19_2 = L10_2 + L18_2
    L20_2 = L17_2.width
    L10_2 = L19_2 + L20_2
    L19_2 = MyGUI
    L19_2 = L19_2.IntSize
    L20_2 = L18_2
    L21_2 = L16_2.height
    L19_2 = L19_2(L20_2, L21_2)
    L16_2.size = L19_2
  end
  L11_2 = #L8_2
  L11_2 = L11_2 - 1
  L11_2 = L9_2 * L11_2
  L10_2 = L10_2 + L11_2
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = L4_2.width
  L12_2 = L12_2 - L10_2
  L12_2 = L12_2 / 2
  L11_2 = L11_2(L12_2)
  if L11_2 < 0 then
    L11_2 = 0
  end
  L12_2 = ipairs
  L13_2 = L8_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L18_2 = L16_2
    L17_2 = L16_2.findWidget
    L19_2 = "label"
    L17_2 = L17_2(L18_2, L19_2)
    L19_2 = L16_2
    L18_2 = L16_2.findWidget
    L20_2 = "icon"
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = {}
    L20_2 = L11_2
    L21_2 = L17_2.top
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L17_2.position = L19_2
    L19_2 = L17_2.width
    L11_2 = L11_2 + L19_2
    L19_2 = {}
    L20_2 = L11_2
    L21_2 = L18_2.top
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L18_2.position = L19_2
    L19_2 = L18_2.width
    L19_2 = L11_2 + L19_2
    L11_2 = L19_2 + L9_2
  end
end

L13_1.prepear_reward_widgets = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = A2_2
  L10_2 = ""
  L11_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "flag"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = false
  L9_2 = L7_2
  L8_2 = L7_2.getUserString
  L10_2 = "mirror"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2 == "true"
  if L8_2 then
    L9_2 = {}
    L10_2 = A1_2.width
    L11_2 = L7_2.width
    L10_2 = L10_2 - L11_2
    L10_2 = L10_2 - 6
    L11_2 = 6
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2.position = L9_2
  else
    L9_2 = {}
    L10_2 = 6
    L11_2 = 6
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2.position = L9_2
  end
  L9_2 = L9_1.fill_info
  L10_2 = A3_2
  L11_2 = A1_2
  L12_2 = A5_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = 1
  L10_2 = L3_1.bastion_battles_count
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = A0_2.logs
    L13_2 = L13_2[L12_2]
    L14_2 = L13_2[A6_2]
    L15_2 = {}
    L16_2 = ipairs
    L17_2 = L14_2
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      L21_2 = L12_1.set_full_fields
      L22_2 = L20_2
      L23_2 = A3_2
      L24_2 = {}
      L24_2.reused = true
      L21_2, L22_2 = L21_2(L22_2, L23_2, L24_2)
      L23_2 = table
      L23_2 = L23_2.insert
      L24_2 = L15_2
      L25_2 = L21_2
      L23_2(L24_2, L25_2)
    end
    L17_2 = A1_2
    L16_2 = A1_2.findWidget
    L18_2 = "units_block_"
    L19_2 = L12_2
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L13_1.setup_units
    L18_2 = L16_2
    L19_2 = L15_2
    L20_2 = L8_2
    L21_2 = A3_2.is_opponent
    L17_2(L18_2, L19_2, L20_2, L21_2)
  end
end

L13_1.setup_player = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L12_1.filter_heroes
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
  L6_2.layout = "ui/battle_end/unit_cell.layout"
  L7_2 = {}
  L7_2.mirror = A2_2
  L6_2.flags = L7_2
  L7_2 = L13_1.setup_unit
  L6_2.setup_item = L7_2
  L5_2(L6_2)
end

L13_1.setup_units = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.is_dead
  if L3_2 then
    L3_2 = L4_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "hero_cell"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.setup_unit = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_next_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = {}
  L3_2 = A0_2.full_data
  L3_2 = L3_2.logs
  L2_2.logs = L3_2
  L3_2 = A0_2.full_data
  L3_2 = L3_2.opponent_data
  L2_2.opponent_data = L3_2
  L3_2 = A0_2.full_data
  L3_2 = L3_2.player_data
  L2_2.player_data = L3_2
  L2_2.type = "bastion"
  L2_2.my_log = true
  L3_2 = A0_2.battle_bg
  L2_2.battle_bg = L3_2
  L3_2 = require
  L4_2 = "window.fight_stat.bastion_fight_stat_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.show
  L4_2(L5_2)
end

L13_1.on_statistic_MouseButtonClick = L15_1
return L13_1
