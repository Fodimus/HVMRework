local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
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
L12_1 = "client.units_controller"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.context"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.utils"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "hero_event_battle_end"
L16_1 = require
L17_1 = "window.battle_end_modal"
L16_1 = L16_1(L17_1)
L17_1 = L16_1.show_stars
L15_1.show_stars = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/hero_event/battle_end_window.layout"
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = A1_2.result_code
  A0_2.result_code = L2_2
  L2_2 = A1_2.log
  L2_2 = L2_2.stars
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
  L2_2 = A1_2.battle_result
  L2_2 = L2_2.scores
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.battle_scores = L2_2
  A0_2.full_data = A1_2
  L2_2 = A1_2.rewards
  A0_2.rewards = L2_2
  L2_2 = {}
  A0_2.drop_data = L2_2
  L2_2 = A1_2.final_boss_coins
  A0_2.final_boss_coins = L2_2
  L2_2 = A0_2.final_boss_coins
  if L2_2 then
    L2_2 = A0_2.drop
    L3_2 = L2_2
    L2_2 = L2_2.extract
    L4_2 = {}
    L5_2 = {}
    L6_2 = L3_1.reward_type
    L6_2 = L6_2.he_coins
    L5_2.type = L6_2
    L6_2 = A0_2.final_boss_coins
    L5_2.amount = L6_2
    L4_2[1] = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.boss_drop = L2_2
  end
  L2_2 = A1_2.log
  L2_2 = L2_2.start_time
  if L2_2 then
    if L2_2 then
      L3_2 = L13_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.actions
      L3_2 = L3_2.hero_event
      L4_2 = L3_2
      L3_2 = L3_2.get_modifier
      L5_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        goto lbl_67
      end
    end
    L3_2 = 1
    ::lbl_67::
    L4_2 = 1 < L3_2
    A0_2.is_mod = L4_2
  end
  L3_2 = A1_2.battle_result
  L3_2 = L3_2.season_id
  if L3_2 then
    L4_2 = L2_1.hero_event_seasons
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    if L4_2 then
      goto lbl_82
    end
  end
  L4_2 = {}
  ::lbl_82::
  if L4_2 then
    L5_2 = L4_2.reskin
    if L5_2 then
      goto lbl_88
    end
  end
  L5_2 = "common"
  ::lbl_88::
  A0_2._reskin = L5_2
end

L15_1._init = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_data
  L1_2 = L1_2.drop_resources
  return L1_2
end

L15_1.get_drop_resources = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_data
  L1_2 = L1_2.drop_rewards
  return L1_2
end

L15_1.get_drop_rewards = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  A1_2.units = L2_2
  return A1_2
end

L15_1.prepare_player_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L15_1.baseclass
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

L15_1.on_show = L17_1

function L17_1(A0_2)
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
end

L15_1.setup_window = L17_1

function L17_1(A0_2)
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

L15_1.setup_win_window = L17_1

function L17_1(A0_2)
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

L15_1.setup_lose_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.battle_scores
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
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_diff
    L3_2 = L3_2(L4_2)
  end
  L4_2 = A0_2.drop
  if L4_2 then
    L4_2 = A0_2.drop
    L4_2 = L4_2.get_locker
    if L4_2 then
      L4_2 = A0_2.drop
      L5_2 = L4_2
      L4_2 = L4_2.get_locker
      L6_2 = "he_coins"
      L4_2 = L4_2(L5_2, L6_2)
    end
  end
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_diff
    L5_2 = L5_2(L6_2)
  end
  L6_2 = L1_2
  L7_2 = L3_2
  L8_2 = L5_2
  return L6_2, L7_2, L8_2
end

L15_1.get_rewards = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  A0_2._block_close = true
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "points_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "exp_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "coins_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "boss_coins_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.prepear_reward_widgets
  L9_2(L10_2)
  L9_2 = A0_2.is_mod
  if L9_2 then
    L9_2 = L14_1.colors
    L9_2 = L9_2.attrib_base
    if L9_2 then
      goto lbl_30
    end
  end
  L9_2 = ""
  ::lbl_30::
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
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
    L0_3 = L2_2
    if L0_3 then
      L0_3 = L2_2
      if 0 < L0_3 then
        L5_2.visible = true
        L0_3 = L6_1.animate_widget
        L1_3 = L5_2
        L2_3 = L1_3
        L1_3 = L1_3.findWidget
        L3_3 = "icon"
        L1_3, L2_3, L3_3, L4_3, L5_3 = L1_3(L2_3, L3_3)
        L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
        L0_3 = L8_1
        L1_3 = {}
        L2_3 = A0_2
        L1_3.window = L2_3
        L2_3 = L5_2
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
        L2_3 = L2_2
        L0_3(L1_3, L2_3)
      end
    end
    L0_3 = L3_2
    if L0_3 then
      L0_3 = L3_2
      if 0 < L0_3 then
        L6_2.visible = true
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.get_locker
        L2_3 = "exp"
        L0_3 = L0_3(L1_3, L2_3)
        L1_3 = L6_1.animate_widget
        L2_3 = L6_2
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "icon"
        L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3, L4_3)
        L1_3(L2_3, L3_3, L4_3, L5_3)
        L1_3 = L5_1.setup_exp_color
        L2_3 = L6_2
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "label"
        L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3, L4_3)
        L1_3(L2_3, L3_3, L4_3, L5_3)
        L1_3 = L6_2
        L2_3 = L1_3
        L1_3 = L1_3.findWidget
        L3_3 = "label"
        L1_3 = L1_3(L2_3, L3_3)
        L2_3 = L3_2
        L1_3.caption = L2_3
        L1_3 = L8_1
        L2_3 = {}
        L3_3 = A0_2
        L2_3.window = L3_3
        L3_3 = L6_2
        L4_3 = L3_3
        L3_3 = L3_3.findWidget
        L5_3 = "label"
        L3_3 = L3_3(L4_3, L5_3)
        L2_3.object = L3_3
        L3_3 = L7_1.int_to_string_plus
        L2_3.format = L3_3
        L1_3 = L1_3(L2_3)
        L2_3 = L1_3
        L1_3 = L1_3.set_target
        L3_3 = L3_2
        L1_3(L2_3, L3_3)
        L1_3 = A0_2.drop
        L2_3 = L1_3
        L1_3 = L1_3.remove_locker
        L3_3 = L0_3
        L1_3(L2_3, L3_3)
      end
    end
    L0_3 = L4_2
    if L0_3 then
      L0_3 = L4_2
      if 0 < L0_3 then
        L7_2.visible = true
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.get_locker
        L2_3 = "he_coins"
        L0_3 = L0_3(L1_3, L2_3)
        L1_3 = L6_1.animate_widget
        L2_3 = L7_2
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "icon"
        L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3, L4_3)
        L1_3(L2_3, L3_3, L4_3, L5_3)
        L1_3 = L8_1
        L2_3 = {}
        L3_3 = A0_2
        L2_3.window = L3_3
        L3_3 = L7_2
        L4_3 = L3_3
        L3_3 = L3_3.findWidget
        L5_3 = "label"
        L3_3 = L3_3(L4_3, L5_3)
        L2_3.object = L3_3
        
        function L3_3(A0_4)
          local L1_4, L2_4, L3_4
          L1_4 = L9_2
          L2_4 = L7_1.int_to_string_plus
          L3_4 = A0_4
          L2_4 = L2_4(L3_4)
          L3_4 = "#ffffff"
          L1_4 = L1_4 .. L2_4 .. L3_4
          return L1_4
        end
        
        L2_3.format = L3_3
        L1_3 = L1_3(L2_3)
        L2_3 = L1_3
        L1_3 = L1_3.set_target
        L3_3 = L4_2
        L1_3(L2_3, L3_3)
        L1_3 = A0_2.drop
        L2_3 = L1_3
        L1_3 = L1_3.remove_locker
        L3_3 = L0_3
        L1_3(L2_3, L3_3)
      end
    end
    L0_3 = A0_2.boss_drop
    if L0_3 then
      L8_2.visible = true
      L0_3 = A0_2.boss_drop
      L1_3 = L0_3
      L0_3 = L0_3.get_locker
      L2_3 = "he_coins"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L6_1.animate_widget
      L2_3 = L8_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "icon"
      L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3, L4_3)
      L1_3(L2_3, L3_3, L4_3, L5_3)
      L1_3 = L8_1
      L2_3 = {}
      L3_3 = A0_2
      L2_3.window = L3_3
      L3_3 = L8_2
      L4_3 = L3_3
      L3_3 = L3_3.findWidget
      L5_3 = "label"
      L3_3 = L3_3(L4_3, L5_3)
      L2_3.object = L3_3
      
      function L3_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = L9_2
        L2_4 = L7_1.int_to_string_plus
        L3_4 = A0_4
        L2_4 = L2_4(L3_4)
        L3_4 = "#ffffff"
        L1_4 = L1_4 .. L2_4 .. L3_4
        return L1_4
      end
      
      L2_3.format = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = L1_3
      L1_3 = L1_3.set_target
      L3_3 = A0_2.final_boss_coins
      L1_3(L2_3, L3_3)
      L1_3 = A0_2.boss_drop
      L2_3 = L1_3
      L1_3 = L1_3.remove_locker
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
    end
    A0_2._block_close = nil
  end
  
  L10_2(L11_2, L12_2)
end

L15_1.reward_animation = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "drop_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "points_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "exp_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "coins_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "boss_coins_panel"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L6_2.visible = false
  L7_2.visible = false
  L8_2.visible = false
  
  function L11_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    A0_3.visible = false
    L4_3 = A0_3
    L3_3 = A0_3.findWidget
    L5_3 = "label"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L7_1.int_to_string_plus
    L5_3 = A1_3
    L4_3 = L4_3(L5_3)
    L3_3.caption = L4_3
    L5_3 = A0_3
    L4_3 = A0_3.findWidget
    L6_3 = "icon"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L3_3.textSize
    L5_3 = L5_3.width
    L6_3 = MyGUI
    L6_3 = L6_3.IntSize
    L7_3 = L5_3
    L8_3 = L3_3.height
    L6_3 = L6_3(L7_3, L8_3)
    L3_3.size = L6_3
    L6_3 = MyGUI
    L6_3 = L6_3.IntSize
    L7_3 = L4_3.width
    L7_3 = L5_3 + L7_3
    L8_3 = A0_3.height
    L6_3 = L6_3(L7_3, L8_3)
    A0_3.size = L6_3
    L6_3 = MyGUI
    L6_3 = L6_3.IntPoint
    L7_3 = L5_3
    L8_3 = L4_3.top
    L6_3 = L6_3(L7_3, L8_3)
    L4_3.position = L6_3
    L6_3 = table
    L6_3 = L6_3.insert
    L7_3 = L10_2
    L8_3 = A0_3
    L6_3(L7_3, L8_3)
    L6_3 = L5_1.setup_button_click
    L7_3 = A0_3
    
    function L8_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4
      L1_4 = A0_2
      L2_4 = L1_4
      L1_4 = L1_4.show_popup
      L3_4 = A0_4
      L4_4 = A2_3
      L1_4(L2_4, L3_4, L4_4)
    end
    
    L6_3(L7_3, L8_3)
  end
  
  if L1_2 and 0 < L1_2 then
    L12_2 = L11_2
    L13_2 = L6_2
    L14_2 = L1_2
    L15_2 = TRSTR
    L15_2 = L15_2.treasure_scores_default
    L12_2(L13_2, L14_2, L15_2)
  end
  if L2_2 and 0 < L2_2 then
    L12_2 = L11_2
    L13_2 = L7_2
    L14_2 = L2_2
    L15_2 = TRSTR
    L15_2 = L15_2["hero_info.exp_description"]
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = A0_2
    L12_2 = A0_2.save_drop
    L14_2 = A0_2.drop
    L15_2 = "exp"
    L17_2 = L7_2
    L16_2 = L7_2.findWidget
    L18_2 = "icon"
    L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  if L3_2 and 0 < L3_2 then
    L12_2 = L11_2
    L13_2 = L8_2
    L14_2 = L3_2
    L15_2 = TRSTR
    L15_2 = L15_2.he_coins
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = A0_2
    L12_2 = A0_2.save_drop
    L14_2 = A0_2.drop
    L15_2 = "he_coins"
    L17_2 = L8_2
    L16_2 = L8_2.findWidget
    L18_2 = "icon"
    L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L12_2 = A0_2.boss_drop
  if L12_2 then
    L12_2 = L11_2
    L13_2 = L9_2
    L14_2 = A0_2.final_boss_coins
    L15_2 = TRSTR
    L15_2 = L15_2.he_coins
    L16_2 = "\n"
    L17_2 = TRSTR
    L17_2 = L17_2.he_boss_coins
    L15_2 = L15_2 .. L16_2 .. L17_2
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = A0_2
    L12_2 = A0_2.save_drop
    L14_2 = A0_2.boss_drop
    L15_2 = "he_coins"
    L17_2 = L9_2
    L16_2 = L9_2.findWidget
    L18_2 = "icon"
    L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L12_2 = L5_1.center_widgets_in_container_h
  L13_2 = L5_2
  L14_2 = L10_2
  L15_2 = nil
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_drop_data
  L12_2(L13_2)
end

L15_1.prepear_reward_widgets = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.get_locker
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2.drop_data
    L5_2 = L5_2.drop_resources
    if not L5_2 then
      L5_2 = A0_2.drop_data
      L6_2 = {}
      L5_2.drop_resources = L6_2
    end
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2.drop_data
    L6_2 = L6_2.drop_resources
    L7_2 = {}
    L7_2.locker = L4_2
    L8_2 = L5_1.absolute_center
    L9_2 = A3_2
    L8_2 = L8_2(L9_2)
    L7_2.start_pos = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.get_diff
    L8_2 = L8_2(L9_2)
    L7_2.count = L8_2
    L7_2._widget = A3_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2.drop_data
    L5_2 = L5_2.drop_rewards
    if not L5_2 then
      L5_2 = A0_2.drop_data
      L6_2 = {}
      L5_2.drop_rewards = L6_2
    end
    L5_2 = L5_1.widget_to_drop
    L6_2 = A3_2
    L5_2 = L5_2(L6_2)
    L5_2._widget = A3_2
    L5_2.image_scale = 1
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.drop_data
    L7_2 = L7_2.drop_rewards
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L15_1.save_drop = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.drop_data
  L2_2 = L2_2.drop_resources
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_1.absolute_center
    L7_2 = L5_2._widget
    L6_2 = L6_2(L7_2)
    L5_2.start_pos = L6_2
  end
  L1_2 = ipairs
  L2_2 = A0_2.drop_data
  L2_2 = L2_2.drop_rewards
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_1.absolute_center
    L7_2 = L5_2._widget
    L6_2 = L6_2(L7_2)
    L5_2.from = L6_2
  end
end

L15_1.update_drop_data = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "user_info"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = A2_2
  L11_2 = ""
  L12_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L8_2[1]
  L10_2 = L8_2
  L9_2 = L8_2.getUserString
  L11_2 = "mirror"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2 == "true"
  if L9_2 then
    L10_2 = {}
    L11_2 = A1_2.width
    L12_2 = L8_2.width
    L11_2 = L11_2 - L12_2
    L11_2 = L11_2 - 6
    L12_2 = 6
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L8_2.position = L10_2
  else
    L10_2 = {}
    L11_2 = 6
    L12_2 = 6
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L8_2.position = L10_2
  end
  L10_2 = L9_1.fill_info
  L11_2 = A3_2
  L12_2 = L7_2
  L13_2 = A5_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = "setup_team_"
  L11_2 = A6_2
  L10_2 = L10_2 .. L11_2
  L10_2 = A0_2[L10_2]
  L11_2 = A0_2
  L12_2 = A1_2
  L13_2 = A3_2
  L14_2 = L9_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
end

L15_1.setup_player = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2.log
  L5_2 = L4_2.heroes
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_1.set_full_fields
    L13_2 = L11_2
    L14_2 = A2_2
    L15_2 = {}
    L15_2.reused = true
    L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L6_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "units_block_1"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L15_1.setup_units
  L9_2 = L7_2
  L10_2 = L6_2
  L11_2 = A3_2
  L12_2 = A2_2.is_opponent
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L15_1.setup_team_heroes = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = 1
  L5_2 = A0_2.log
  L5_2 = L5_2.waves
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.log
    L8_2 = L8_2.waves
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.enemies
    L10_2 = {}
    L11_2 = nil
    L12_2 = ipairs
    L13_2 = L9_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L2_1.units
      L17_2 = L17_2.by_id
      L18_2 = L16_2.id
      L17_2 = L17_2[L18_2]
      L18_2 = L17_2.unit_type
      L19_2 = L3_1.unit_type
      L19_2 = L19_2.monster
      if L18_2 == L19_2 then
        L11_2 = true
      else
        L18_2 = L17_2.unit_type
        L19_2 = L3_1.unit_type
        L19_2 = L19_2.pet
        if L18_2 == L19_2 then
        else
          L18_2 = L11_1.set_full_fields
          L19_2 = L16_2
          L20_2 = A2_2
          L21_2 = {}
          L21_2.reused = true
          L18_2, L19_2 = L18_2(L19_2, L20_2, L21_2)
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = L10_2
          L22_2 = L18_2
          L20_2(L21_2, L22_2)
        end
      end
    end
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "units_block_"
    L15_2 = L7_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L15_1.setup_units
    L14_2 = L12_2
    L15_2 = L10_2
    L16_2 = A3_2
    L17_2 = A2_2.is_opponent
    L18_2 = L11_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L4_2 = A0_2.log
  L4_2 = L4_2.waves
  L4_2 = #L4_2
  L4_2 = L4_2 + 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "units_block_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
end

L15_1.setup_team_enemies = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A4_2 then
    L5_2 = L4_1.setup_units_panel
    L6_2 = {}
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "hero_container"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.container = L7_2
    L6_2.units = A1_2
    L6_2.layout = "ui/battle_end/unit_cell.layout"
    L7_2 = L15_1.setup_unit
    L6_2.setup_item = L7_2
    L7_2 = {}
    L7_2.mirror = A2_2
    L6_2.flags = L7_2
    L5_2(L6_2)
  else
    L5_2 = L11_1.filter_heroes
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    L6_2 = L4_1.setup_units_panel
    L7_2 = {}
    L9_2 = A0_2
    L8_2 = A0_2.findWidget
    L10_2 = "hero_container"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.container = L8_2
    L7_2.units = L5_2
    L7_2.layout = "ui/battle_end/unit_cell.layout"
    L8_2 = {}
    L8_2.mirror = A2_2
    L7_2.flags = L8_2
    L8_2 = L15_1.setup_unit
    L7_2.setup_item = L8_2
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L10_1
      L2_3 = L5_2
      L3_3 = A0_3
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = L1_3
      L1_3 = L1_3.show
      L3_3 = {}
      L3_3.mute = true
      L1_3(L2_3, L3_3)
    end
    
    L7_2.on_unit_click = L8_2
    L6_2(L7_2)
  end
end

L15_1.setup_units = L17_1

function L17_1(A0_2, A1_2, A2_2)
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

L15_1.setup_unit = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_next_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L12_1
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

L15_1.show_popup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = L0_1.copy
  L3_2 = A0_2.log
  L3_2 = L3_2.heroes
  L2_2 = L2_2(L3_2)
  L1_2.heroes = L2_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.log
  L4_2 = L4_2.waves
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.enemies
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L0_1.copy
      L14_2 = L12_2
      L13_2 = L13_2(L14_2)
      L14_2 = L7_2.wave_id
      L13_2.wave_id = L14_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L2_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L1_2.enemies = L2_2
  L3_2 = A0_2.log
  L1_2.log = L3_2
  L3_2 = A0_2.player_data
  L1_2.hero_info = L3_2
  L3_2 = A0_2.opponent_data
  L1_2.enemy_info = L3_2
  L1_2.type = "hero_event"
  L1_2.my_log = true
  L3_2 = require
  L4_2 = "window.fight_stat.new_fight_stat_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.show
  L4_2(L5_2)
end

L15_1.on_statistic_MouseButtonClick = L17_1
return L15_1
