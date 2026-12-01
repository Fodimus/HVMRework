local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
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
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.icon"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.counter"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.player_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.titans.info.hire_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.units_controller"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.context"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.titan_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.commands"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.actions"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.titans_arena.titans_choose_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "client.utils"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L1_1
L18_1 = L18_1(L19_1)
L18_1.name = "titans_arena_battle_end"
L19_1 = require
L20_1 = "window.battle_end_modal"
L19_1 = L19_1(L20_1)
L20_1 = L19_1.show_stars
L18_1.show_stars = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/titans_arena/battle_end_window.layout"
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = A1_2.log
  L2_2 = L2_2.league
  A0_2.league = L2_2
  L2_2 = A1_2.result
  L2_2 = L2_2.code
  A0_2.result_code = L2_2
  L2_2 = A1_2.result
  L2_2 = L2_2.stars
  A0_2.stars_amount = L2_2
  L2_2 = A1_2.battle_result
  if not L2_2 then
    L2_2 = {}
  end
  A0_2.battle_result = L2_2
  L2_2 = A0_2.battle_result
  L3_2 = A0_2.battle_result
  L3_2 = L3_2.rating
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.battle_result
  L4_2 = L4_2.prev_rating
  if not L4_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 - L4_2
  L2_2.rating_diff = L3_2
  L2_2 = A1_2.road_progress
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.road_progress = L2_2
  L2_2 = A1_2.previous_road_progress
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.previous_road_progress = L2_2
  L2_2 = A1_2.previous_exp
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.previous_exp = L2_2
  L2_2 = {}
  A0_2.dead_enemy_positions = L2_2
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
  L5_2 = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.player_data = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.prepare_player_data
  L4_2 = A1_2.opponent_data
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.opponent_data = L2_2
  L2_2 = A1_2.drop
  A0_2.drop = L2_2
  L2_2 = {}
  A0_2.drop_resources = L2_2
  A0_2.soul_icon = "titan_soul"
end

L18_1._init = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L18_1.get_drop_resources = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L2_1.titans_arena_leagues
  L3_2 = L3_2.by_id
  L4_2 = A0_2.league
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A1_2.units
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_1.set_full_fields
    L12_2 = L10_2
    L13_2 = A1_2
    L14_2 = {}
    L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = L10_2.unit_id
    L11_2.unit_id = L13_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L4_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
    L13_2 = math
    L13_2 = L13_2.min
    L14_2 = L3_2.max_h_level
    L15_2 = A1_2.level
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L12_1.instance
    L14_2 = L14_2.titans_arena
    L15_2 = L14_2
    L14_2 = L14_2.get_titan_max_gs_lv
    L16_2 = L10_2.id
    L17_2 = L13_2
    L18_2 = A0_2.league
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L5_2 = L5_2 + L14_2
  end
  A1_2.units = L4_2
  L6_2 = A1_2.name
  if not L6_2 then
    L6_2 = ""
  end
  A1_2.name = L6_2
  L6_2 = A1_2.guild_name
  if not L6_2 then
    L6_2 = ""
  end
  A1_2.guild_name = L6_2
  L6_2 = A1_2.rating
  A1_2.rating = L6_2
  L6_2 = A0_2.league
  A1_2.league = L6_2
  L6_2 = A1_2.vip_level
  if not L6_2 then
    L6_2 = 0
  end
  A1_2.vip_level = L6_2
  L6_2 = A1_2.level
  if not L6_2 then
    L6_2 = 0
  end
  A1_2.level = L6_2
  A1_2.max_gs = L5_2
  L6_2 = A0_2.battle_result
  L6_2 = L6_2.rating_diff
  if not L6_2 then
    L6_2 = 0
  end
  if A2_2 then
    A1_2.rating_diff = L6_2
    L7_2 = A0_2.log
    L7_2 = L7_2.result
    L8_2 = L3_1.battle_result_code
    L8_2 = L8_2.win
    L7_2 = L7_2 == L8_2
    A1_2.win = L7_2
    A1_2.is_opponent = false
    L7_2 = A0_2.log
    L7_2 = L7_2.player_souls
    A1_2.souls = L7_2
  else
    A1_2.rating_diff = nil
    L7_2 = A0_2.log
    L7_2 = L7_2.result
    L8_2 = L3_1.battle_result_code
    L8_2 = L8_2.loose
    L7_2 = L7_2 == L8_2
    A1_2.win = L7_2
    A1_2.is_opponent = true
    L7_2 = A0_2.log
    L7_2 = L7_2.enemy_souls
    if not L7_2 then
      L7_2 = 0
    end
    A1_2.souls = L7_2
  end
  return A1_2
end

L18_1.prepare_player_data = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "next"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["islands.revenge.return"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_play_again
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

L18_1.on_show = L20_1

function L20_1(A0_2)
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

L18_1.setup_window = L20_1

function L20_1(A0_2)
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

L18_1.setup_win_window = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.result_code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.timeout
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.result_code
    L2_2 = L3_1.battle_result_code
    L2_2 = L2_2.draw
    if L1_2 ~= L2_2 then
      goto lbl_34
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
  goto lbl_51
  ::lbl_34::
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
  ::lbl_51::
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

L18_1.setup_lose_window = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reward_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.drop
  if L3_2 then
    L3_2 = A0_2.drop
    L3_2 = L3_2.get_locker
    if L3_2 then
      L3_2 = A0_2.drop
      L4_2 = L3_2
      L3_2 = L3_2.get_locker
      L5_2 = "exp"
      L3_2 = L3_2(L4_2, L5_2)
    end
  end
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_diff
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_23
    end
  end
  L4_2 = 0
  ::lbl_23::
  L5_2 = A0_2.previous_exp
  L5_2 = L5_2 + L4_2
  A0_2.total_exp = L5_2
  L5_2 = A0_2.drop
  if L5_2 then
    L5_2 = A0_2.drop
    L5_2 = L5_2.get_locker
    if L5_2 then
      L5_2 = A0_2.drop
      L6_2 = L5_2
      L5_2 = L5_2.get_locker
      L7_2 = "titans_arena_road_progress"
      L5_2 = L5_2(L6_2, L7_2)
    end
  end
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.get_diff
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_44
    end
  end
  L6_2 = A0_2.road_progress
  ::lbl_44::
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "exp_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L2_2
  L8_2 = L2_2.findWidget
  L10_2 = "road_progress_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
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
    L0_3 = A0_2.total_exp
    if 0 < L0_3 then
      L2_2.visible = true
      L7_2.visible = true
      L0_3 = L4_1.setup_exp_color
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "exp_label"
      L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3 = L1_3(L2_3, L3_3)
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
      L0_3 = L5_1.animate_widget
      L1_3 = L7_2
      L0_3(L1_3)
      L0_3 = L7_1
      L1_3 = {}
      L2_3 = A0_2
      L1_3.window = L2_3
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "exp_label"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.object = L2_3
      L2_3 = L6_1.int_to_string_plus
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = A0_2.total_exp
      L0_3(L1_3, L2_3)
      L0_3 = L3_2
      if L0_3 then
        L0_3 = table
        L0_3 = L0_3.insert
        L1_3 = A0_2.drop_resources
        L2_3 = {}
        L3_3 = L3_2
        L2_3.locker = L3_3
        L3_3 = L4_1.absolute_center
        L4_3 = A0_2.root
        L5_3 = L4_3
        L4_3 = L4_3.findWidget
        L6_3 = "exp_label"
        L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3, L6_3)
        L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
        L2_3.start_pos = L3_3
        L3_3 = L4_2
        L2_3.count = L3_3
        L0_3(L1_3, L2_3)
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.remove_locker
        L2_3 = L3_2
        L0_3(L1_3, L2_3)
      end
    end
    L0_3 = A0_2.previous_road_progress
    L1_3 = L6_2
    L0_3 = L0_3 + L1_3
    if 0 < L0_3 then
      L2_2.visible = true
      L8_2.visible = true
      L1_3 = A0_2.total_exp
      if L1_3 <= 0 then
        L1_3 = MyGUI
        L1_3 = L1_3.IntPoint
        L2_3 = 24
        L3_3 = 0
        L1_3 = L1_3(L2_3, L3_3)
        L8_2.position = L1_3
      end
      L1_3 = L8_2
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "road_progress_icon"
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = application
      L2_3 = L2_3.resources
      L3_3 = L2_3
      L2_3 = L2_3.GetDelayedImage
      L4_3 = "gamedata/art/titans_arena/road_progress.nxi"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.image = L2_3
      L2_3 = L4_1.setup_button_click
      L3_3 = L8_2
      
      function L4_3()
        local L0_4, L1_4, L2_4, L3_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.show_popup
        L2_4 = L1_3
        L3_4 = TRSTR
        L3_4 = L3_4["titans_arena.progress_road_info"]
        L0_4(L1_4, L2_4, L3_4)
      end
      
      L2_3(L3_3, L4_3)
      L2_3 = L5_1.animate_widget
      L3_3 = L8_2
      L2_3(L3_3)
      L2_3 = L8_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "road_progress_label"
      L2_3 = L2_3(L3_3, L4_3)
      L2_3.visible = true
      L3_3 = L7_1
      L4_3 = {}
      L5_3 = A0_2
      L4_3.window = L5_3
      L4_3.object = L2_3
      
      function L5_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = "x"
        L2_4 = L6_1.int_to_string
        L3_4 = A0_4
        L2_4 = L2_4(L3_4)
        L1_4 = L1_4 .. L2_4
        return L1_4
      end
      
      L4_3.format = L5_3
      L3_3 = L3_3(L4_3)
      L4_3 = L3_3
      L3_3 = L3_3.set_target
      L5_3 = L0_3
      L3_3(L4_3, L5_3)
      L3_3 = L5_2
      if L3_3 then
        L3_3 = table
        L3_3 = L3_3.insert
        L4_3 = A0_2.drop_resources
        L5_3 = {}
        L6_3 = L5_2
        L5_3.locker = L6_3
        L6_3 = L4_1.absolute_center
        L7_3 = L1_3
        L6_3 = L6_3(L7_3)
        L5_3.start_pos = L6_3
        L6_3 = L6_2
        L5_3.count = L6_3
        L3_3(L4_3, L5_3)
        L3_3 = A0_2.drop
        L4_3 = L3_3
        L3_3 = L3_3.remove_locker
        L5_3 = L5_2
        L3_3(L4_3, L5_3)
      end
    end
  end
  
  L9_2(L10_2, L11_2)
end

L18_1.reward_animation = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  if L8_2 then
    L8_2.visible = false
  end
  L10_2 = L7_2
  L9_2 = L7_2.getUserString
  L11_2 = "mirror"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2 == "true"
  if L9_2 then
    L10_2 = {}
    L11_2 = A1_2.width
    L12_2 = L7_2.width
    L11_2 = L11_2 - L12_2
    L11_2 = L11_2 - 6
    L12_2 = 6
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L7_2.position = L10_2
  else
    L10_2 = {}
    L11_2 = 6
    L12_2 = 6
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L7_2.position = L10_2
  end
  L10_2 = L8_1.fill_info
  L11_2 = A3_2
  L12_2 = A1_2
  L13_2 = A5_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "souls_panel"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.visible = true
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "souls_label"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A3_2.souls
  if not L11_2 then
    L11_2 = 0
  end
  L10_2.caption = L11_2
  L10_2 = A3_2.units
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "hero_container"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.setup_units
  L14_2 = L11_2
  L15_2 = L10_2
  L16_2 = L9_2
  L17_2 = A3_2.is_opponent
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "rating"
  L12_2 = L12_2(L13_2, L14_2)
  if L12_2 then
    L12_2.visible = true
    L13_2 = L6_1.int_to_string
    L14_2 = A3_2.rating
    if not L14_2 then
      L14_2 = 0
    end
    L13_2 = L13_2(L14_2)
    L14_2 = A3_2.rating_diff
    if L14_2 then
      L14_2 = A3_2.rating_diff
      if L14_2 ~= 0 then
        L14_2 = A3_2.rating_diff
        if L14_2 < 0 then
          L14_2 = L13_2
          L15_2 = "#ff4c4c"
          L16_2 = A3_2.rating_diff
          L13_2 = L14_2 .. L15_2 .. L16_2
        else
          L14_2 = L13_2
          L15_2 = "#67ef54+"
          L16_2 = A3_2.rating_diff
          L13_2 = L14_2 .. L15_2 .. L16_2
        end
        L14_2 = TRSTR
        L14_2 = L14_2["stat.rating"]
        L15_2 = L13_2
        L16_2 = "#ffffff"
        L17_2 = TRSTR
        L17_2 = L17_2.icon_sword
        L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
        L12_2.caption = L14_2
      end
    end
  end
  if A6_2 == "heroes" then
    L13_2 = A0_2.log
    L13_2 = L13_2.player_power
    if L13_2 then
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "player_power"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = math
      L14_2 = L14_2.floor
      L15_2 = A0_2.log
      L15_2 = L15_2.player_power
      L15_2 = L15_2 + 0.5
      L14_2 = L14_2(L15_2)
      L15_2 = TRSTR
      L15_2 = L15_2.icon_power
      L14_2 = L14_2 .. L15_2
      L13_2.caption = L14_2
      L13_2 = L4_1.setup_power_percent
      L14_2 = {}
      L15_2 = A0_2.log
      L15_2 = L15_2.player_power
      L14_2.gs = L15_2
      L15_2 = A3_2.max_gs
      L14_2.max_gs = L15_2
      L16_2 = A1_2
      L15_2 = A1_2.findWidget
      L17_2 = "power_percent"
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.label = L15_2
      L16_2 = A1_2
      L15_2 = A1_2.findWidget
      L17_2 = "power_progress"
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.progress_w = L15_2
      L13_2(L14_2)
  end
  elseif A6_2 == "enemies" then
    L13_2 = A0_2.log
    L13_2 = L13_2.enemy_power
    if L13_2 then
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "opponent_power"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = math
      L14_2 = L14_2.floor
      L15_2 = A0_2.log
      L15_2 = L15_2.enemy_power
      L15_2 = L15_2 + 0.5
      L14_2 = L14_2(L15_2)
      L15_2 = TRSTR
      L15_2 = L15_2.icon_power
      L14_2 = L14_2 .. L15_2
      L13_2.caption = L14_2
      L13_2 = L4_1.setup_power_percent
      L14_2 = {}
      L15_2 = A0_2.log
      L15_2 = L15_2.enemy_power
      L14_2.gs = L15_2
      L15_2 = A3_2.max_gs
      L14_2.max_gs = L15_2
      L16_2 = A1_2
      L15_2 = A1_2.findWidget
      L17_2 = "power_percent"
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.label = L15_2
      L16_2 = A1_2
      L15_2 = A1_2.findWidget
      L17_2 = "power_progress"
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.progress_w = L15_2
      L13_2(L14_2)
    end
  end
end

L18_1.setup_player = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = L13_1.setup_units_panel
  L6_2 = {}
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = A2_2
  L6_2.layout = "ui/battle_end/titan_cell.layout"
  L7_2 = L18_1.setup_unit
  L6_2.setup_item = L7_2
  L7_2 = {}
  L7_2.mirror = A3_2
  L6_2.flags = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L9_1
    L2_3 = A2_2
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = {}
    L3_3.mute = true
    L1_3(L2_3, L3_3)
  end
  
  L6_2.on_unit_click = L7_2
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.unit
      L11_2 = L11_2.is_dead
      if L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A0_2.dead_enemy_positions
        L13_2 = L4_1.absolute_center
        L14_2 = L10_2.layout
        L13_2, L14_2 = L13_2(L14_2)
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = L10_2.layout
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "soul"
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L12_2 = images
          L12_2 = L12_2.icons
          L12_2 = L12_2.titan_soul
          L11_2.image = L12_2
          L11_2.visible = true
          L12_2 = MyGUI
          L12_2 = L12_2.IntSize
          L13_2 = 14
          L14_2 = 14
          L12_2 = L12_2(L13_2, L14_2)
          L11_2.size = L12_2
          L12_2 = MyGUI
          L12_2 = L12_2.IntPoint
          L13_2 = 25
          L14_2 = -2
          L12_2 = L12_2(L13_2, L14_2)
          L11_2.position = L12_2
        end
      end
    end
  end
end

L18_1.setup_units = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L13_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.is_dead
  if L3_2 then
    L3_2 = L13_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "hero_cell"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L18_1.setup_unit = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L12_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_titans_arena_attack
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 < 1 then
    L5_2 = L17_1.colors
    L5_2 = L5_2.insufficient
    if L5_2 then
      goto lbl_20
    end
  end
  L5_2 = ""
  ::lbl_20::
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "play_again"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["titans_arena.do_fight"]
  L10_2 = L5_2
  L11_2 = 1
  L12_2 = "#ffffff"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.amount = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2.enabled = L3_2
  return L3_2
end

L18_1.update_play_again = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_play_again
  L2_2(L3_2)
end

L18_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._choosing_units
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_play_again
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = L12_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_titans_arena_attack
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 < 1 then
    L2_2 = L15_1.add_titans_arena_attack
    L2_2()
    return
  end
  A0_2._choosing_units = true
  L2_2 = L16_1
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    A0_2._choosing_units = nil
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_play_again
      L0_3 = L0_3(L1_3)
      if L0_3 then
        goto lbl_14
      end
    end
    do return end
    ::lbl_14::
    L0_3 = L1_2.model
    L0_3 = L0_3.user
    L1_3 = L0_3
    L0_3 = L0_3.get_titans_arena_attack
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 < 1 then
      L0_3 = L15_1.add_titans_arena_attack
      L0_3()
      return
    end
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.get_selected_list
    L0_3 = L0_3(L1_3)
    L1_3 = #L0_3
    if L1_3 < 1 then
      return
    end
    L1_3 = L12_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L14_1.set_squad
    L4_3 = {}
    L4_3.heroes = L0_3
    L4_3.type = "titans_arena"
    L3_3, L4_3 = L3_3(L4_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    if not L1_3 then
      L1_3 = log
      L1_3 = L1_3.error
      L2_3 = "failed set titans_arena units"
      L1_3(L2_3)
      return
    end
    A0_2.play_again = true
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L18_1.on_play_again_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_next_MouseButtonClick = L20_1

function L20_1(A0_2)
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
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L11_1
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

L18_1.show_popup = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = L0_1.copy
  L3_2 = A0_2.log
  L3_2 = L3_2.heroes
  L2_2 = L2_2(L3_2)
  L1_2.heroes = L2_2
  L2_2 = L0_1.copy
  L3_2 = A0_2.log
  L3_2 = L3_2.enemies
  L2_2 = L2_2(L3_2)
  L1_2.enemies = L2_2
  L2_2 = L0_1.copy
  L3_2 = A0_2.stat_info
  L3_2 = L3_2.player_data
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.copy
  L4_2 = A0_2.stat_info
  L4_2 = L4_2.opponent_data
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.stars_amount
  L2_2.stars = L4_2
  L4_2 = L2_2.rating
  L2_2.start_rating = L4_2
  L4_2 = A0_2.player_data
  L4_2 = L4_2.rating
  L5_2 = A0_2.player_data
  L5_2 = L5_2.rating_diff
  L4_2 = L4_2 + L5_2
  L2_2.rating = L4_2
  L4_2 = A0_2.stars_amount
  L3_2.stars = L4_2
  L4_2 = L3_2.rating
  L3_2.start_rating = L4_2
  L1_2.hero_info = L2_2
  L1_2.enemy_info = L3_2
  L1_2.type = "titans_arena"
  L4_2 = A0_2.log
  L1_2.log = L4_2
  L1_2.my_log = true
  L4_2 = A0_2.soul_icon
  L1_2.soul_icon = L4_2
  L4_2 = require
  L5_2 = "window.fight_stat.fight_stat_controller"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.show_stat_wnd
  L6_2 = L1_2
  L5_2(L6_2)
end

L18_1.on_statistic_MouseButtonClick = L20_1
return L18_1
