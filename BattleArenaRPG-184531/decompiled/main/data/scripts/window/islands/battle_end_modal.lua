local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L5_1 = "model.hero"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.hire_hero.hire_hero_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.units_controller"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "islands_battle_end"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/battle_end/islands_window.layout"
  L2_2 = {}
  A0_2.layout_subitems = L2_2
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = A1_2.battle_bg
  A0_2.battle_bg = L2_2
  L2_2 = A1_2.result
  A0_2.result = L2_2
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
  L2_2 = require
  L3_2 = "window.battle_end_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.show_stars
  A0_2.show_stars = L3_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L8_1.set_full_fields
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

L9_1.prepare_player_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1.baseclass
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

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = false
  L4_2 = L3_1.battle_result_code
  L4_2 = L4_2.win
  if L1_2 == L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "header_font"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.changeWidgetSkin
    L6_2 = "ng_battle_end_header_gold"
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.changeWidgetSkin
    L6_2 = "ng_header_gold_label"
    L4_2(L5_2, L6_2)
    L4_2 = TRSTR
    L4_2 = L4_2.VICTORY
    L2_2.caption = L4_2
    L3_2 = true
  else
    L4_2 = L3_1.battle_result_code
    L4_2 = L4_2.timeout
    if L1_2 ~= L4_2 then
      L4_2 = L3_1.battle_result_code
      L4_2 = L4_2.draw
      if L1_2 ~= L4_2 then
        goto lbl_49
      end
    end
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "header_font"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.changeWidgetSkin
    L6_2 = "ng_battle_end_header_green"
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.changeWidgetSkin
    L6_2 = "ng_header_green_label"
    L4_2(L5_2, L6_2)
    L4_2 = TRSTR
    L4_2 = L4_2.DRAW
    L2_2.caption = L4_2
    goto lbl_67
    ::lbl_49::
    L4_2 = L3_1.battle_result_code
    L4_2 = L4_2.lose
    if L1_2 == L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "header_font"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L4_2
      L4_2 = L4_2.changeWidgetSkin
      L6_2 = "ng_battle_end_header_blue"
      L4_2(L5_2, L6_2)
      L5_2 = L2_2
      L4_2 = L2_2.changeWidgetSkin
      L6_2 = "ng_header_blue_label"
      L4_2(L5_2, L6_2)
      L4_2 = TRSTR
      L4_2 = L4_2.FAILED
      L2_2.caption = L4_2
      star_skin = "nx_common_big_star_blue"
    end
  end
  ::lbl_67::
end

L9_1.setup_window = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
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
  L8_2 = L6_1.fill_info
  L9_2 = A3_2
  L10_2 = A1_2
  L11_2 = A5_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L9_1.setup_units
  L9_2 = A1_2
  L10_2 = A3_2.units
  L11_2 = L7_2
  L12_2 = A3_2.is_opponent
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L9_1.setup_player = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L8_1.filter_heroes
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.setup_units_panel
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
  L7_2 = L9_1.setup_unit
  L6_2.setup_item = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L7_1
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

L9_1.setup_units = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.hp_percent
  if 0 < L3_2 then
    L3_2 = L5_1.set_alive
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
    L3_2 = L5_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "container"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L9_1.setup_unit = L10_1

function L10_1(A0_2)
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
  L2_2.type = "islands"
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

L9_1.on_statistic_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L9_1.on_next_MouseButtonClick = L10_1
return L9_1
