local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.hero_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.titan_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.player_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.hire_hero.hire_hero_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.titans.info.hire_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.units_controller"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "clanwar_battle_end"
L12_1 = require
L13_1 = "window.battle_end_modal"
L12_1 = L12_1(L13_1)
L13_1 = L12_1.show_stars
L11_1.show_stars = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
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
  L2_2 = A0_2.opponent_data
  L2_2.is_opponent = true
  L2_2 = A1_2.drop
  A0_2.drop = L2_2
  L2_2 = {}
  A0_2.drop_resources = L2_2
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L11_1.get_drop_resources = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.units
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L10_1.units
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = L9_1.get_model_class
    L10_2 = L8_2.unit_type
    L9_2, L10_2 = L9_2(L10_2)
    L11_2 = L7_2.skills
    if not L11_2 then
      L11_2 = L9_2.normalize_skill_levels
      L12_2 = L7_2.id
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
    end
    L7_2.skills = L11_2
    L11_2 = L7_2.equip
    if not L11_2 then
      L11_2 = L9_2.normalize_equip
      L12_2 = L7_2.id
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
    end
    L7_2.equip = L11_2
    L11_2 = L9_1.set_full_fields
    L12_2 = L7_2
    L13_2 = A1_2
    L14_2 = {}
    L14_2.reused = true
    L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = L11_2.unit_type
    L14_2 = L2_1.unit_type
    L14_2 = L14_2.titan
    if L13_2 == L14_2 then
      A0_2._titans_battle = true
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L2_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
  end
  A1_2.units = L2_2
  return A1_2
end

L11_1.prepare_player_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tournament_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["clanwar.battle_end.scores"]
  L1_2.caption = L2_2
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
  L7_2 = L2_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result
  L7_2 = L7_2.code
  L8_2 = L2_1.battle_result_code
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
  L7_2 = L2_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result
  L7_2 = L7_2.code
  L8_2 = L2_1.battle_result_code
  L8_2 = L8_2.lose
  L7_2 = L7_2 == L8_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = L2_1.battle_result_code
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

L11_1.setup_window = L13_1

function L13_1(A0_2, ...)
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

L11_1.setup_win_window = L13_1

function L13_1(A0_2, ...)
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
  L2_2 = L2_1.battle_result_code
  L2_2 = L2_2.timeout
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.result
    L1_2 = L1_2.code
    L2_2 = L2_1.battle_result_code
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

L11_1.setup_lose_window = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tournament_time"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["tournament.battle_end.time"]
  L6_2 = L8_1.timediff_tostring
  L7_2 = A0_2.log
  L7_2 = L7_2.battle_time
  L6_2 = L6_2(L7_2)
  L4_2.time = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tournament_scores"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.scores
  L4_2 = TRSTR
  L4_2 = L4_2.icon_tournament_points
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3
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
  end
  
  L2_2(L3_2, L4_2)
end

L11_1.reward_animation = L13_1

function L13_1(A0_2)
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

L11_1.move_down = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L8_2 = L5_1.fill_info
  L9_2 = A3_2
  L10_2 = A1_2
  L11_2 = A5_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L11_1.setup_units
  L9_2 = A1_2
  L10_2 = A3_2.units
  L11_2 = L7_2
  L12_2 = A3_2.is_opponent
  L13_2 = A0_2._titans_battle
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
end

L11_1.setup_player = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = L9_1.filter_by_unit_type
  L6_2 = A1_2
  L7_2 = {}
  L8_2 = L2_1.unit_type
  L8_2 = L8_2.hero
  L9_2 = L2_1.unit_type
  L9_2 = L9_2.titan
  L10_2 = L2_1.unit_type
  L10_2 = L10_2.monster
  L11_2 = L2_1.unit_type
  L11_2 = L11_2.mercenary
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L9_1.setup_units_panel
  L7_2 = {}
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "hero_container"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.container = L8_2
  L7_2.units = L5_2
  L7_2.hero_layout = "ui/battle_end/unit_cell.layout"
  L7_2.pet_layout = "ui/battle_end/unit_cell.layout"
  L7_2.titan_layout = "ui/battle_end/titan_cell.layout"
  L8_2 = {}
  L8_2.mirror = A2_2
  L7_2.flags = L8_2
  L8_2 = L11_1.common_setup_unit
  L7_2.setup_item = L8_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L10_1.units
    L1_3 = L1_3.by_id
    L1_3 = L1_3[A0_3]
    L2_3 = L1_3.unit_type
    L3_3 = L2_1.unit_type
    L3_3 = L3_3.hero
    if L2_3 == L3_3 then
      L2_3 = L6_1
      L3_3 = L5_2
      L4_3 = A0_3
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = L2_3
      L2_3 = L2_3.show
      L4_3 = {}
      L4_3.mute = true
      L2_3(L3_3, L4_3)
    else
      L2_3 = L1_3.unit_type
      L3_3 = L2_1.unit_type
      L3_3 = L3_3.titan
      if L2_3 == L3_3 then
        L2_3 = L7_1
        L3_3 = L5_2
        L4_3 = A0_3
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = L2_3
        L2_3 = L2_3.show
        L4_3 = {}
        L4_3.mute = true
        L2_3(L3_3, L4_3)
      end
    end
  end
  
  L7_2.on_unit_click = L8_2
  L6_2(L7_2)
end

L11_1.setup_units = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L10_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.unit_type
  L5_2 = L2_1.unit_type
  L5_2 = L5_2.titan
  if L4_2 == L5_2 then
    L4_2 = L11_1.setup_titan_unit
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = L11_1.setup_unit
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L11_1.common_setup_unit = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.is_dead
  if L3_2 then
    L3_2 = L3_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "hero_cell"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = L3_1.set_alive
    L4_2 = A0_2
    L3_2(L4_2)
  end
end

L11_1.setup_unit = L13_1

function L13_1(A0_2, A1_2, A2_2)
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
  else
    L3_2 = L4_1.set_alive
    L4_2 = A0_2
    L3_2(L4_2)
  end
end

L11_1.setup_titan_unit = L13_1

function L13_1(A0_2)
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
  L4_2 = A0_2.result
  L4_2 = L4_2.stars
  L2_2.stars = L4_2
  L4_2 = A0_2.result
  L4_2 = L4_2.stars
  L3_2.stars = L4_2
  L1_2.hero_info = L2_2
  L1_2.enemy_info = L3_2
  L1_2.type = "clanwar"
  L4_2 = A0_2.log
  L1_2.log = L4_2
  L1_2.my_log = true
  L4_2 = A0_2.battle_bg
  L1_2.battle_bg = L4_2
  L4_2 = require
  L5_2 = "window.fight_stat.fight_stat_controller"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.show_stat_wnd
  L6_2 = L1_2
  L5_2(L6_2)
end

L11_1.on_statistic_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L11_1.on_next_MouseButtonClick = L13_1
return L11_1
