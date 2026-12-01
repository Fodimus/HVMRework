local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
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
L6_1 = "window.hire_hero.hire_hero_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.units_controller"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "guild_boss_battle_end"
L11_1 = require
L12_1 = "window.battle_end_modal"
L11_1 = L11_1(L12_1)
L12_1 = L11_1.show_stars
L10_1.show_stars = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/battle_end/guild_boss_window.layout"
  L3_2 = {}
  A0_2.layout_subitems = L3_2
  L3_2 = A1_2.log
  A0_2.log = L3_2
  A0_2.data = A1_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.guild
  A0_2.guild = L3_2
  L4_2 = A1_2.result
  A0_2.result = L4_2
  A0_2.drop = A2_2
  L4_2 = {}
  A0_2.drop_resources = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.prepare_player_data
  L6_2 = A1_2.player_data
  L7_2 = A0_2.log
  L7_2 = L7_2.heroes
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.player_data = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.prepare_boss_data
  L6_2 = A1_2.opponent_data
  L7_2 = A0_2.log
  L7_2 = L7_2.enemies
  L8_2 = A0_2.log
  L8_2 = L8_2.boss_soul
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  A0_2.opponent_data = L4_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L10_1.get_drop_resources = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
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
  L6_2 = true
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
  L4_2 = "ui/player_cell/opponent_boss_cell.layout"
  L5_2 = A0_2.opponent_data
  L6_2 = true
  L7_2 = A0_2.result
  L7_2 = L7_2.code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.lose
  L7_2 = L7_2 == L8_2
  L8_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L12_1

function L12_1(A0_2)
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

L10_1.setup_window = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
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
  L2_2 = L2_2["guild_boss.battle_finished"]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "souls_caption"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = TRSTR
  L3_2 = L3_2["guild_boss.taken_souls"]
  L4_2 = " "
  L5_2 = A0_2.log
  L5_2 = L5_2.boss_soul
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = TRSTR
  L6_2 = L6_2.icon_boss_soul
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L2_2.caption = L3_2
end

L10_1.setup_win_window = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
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
end

L10_1.setup_lose_window = L12_1

function L12_1(A0_2, A1_2, A2_2)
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
  else
    L3_2 = L4_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "hero_cell"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L10_1.setup_unit = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L9_2 = L6_1.fill_info
  L10_2 = A3_2
  L11_2 = A1_2
  L12_2 = A5_2
  L9_2(L10_2, L11_2, L12_2)
  if A6_2 then
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "_frame"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.multistate = 2
  end
  L10_2 = A0_2
  L9_2 = A0_2.setup_units
  L11_2 = A1_2
  L12_2 = A3_2.units
  L13_2 = L8_2
  L14_2 = A3_2.is_opponent
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
end

L10_1.setup_player = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = L9_1.filter_heroes
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L6_2 = L4_1.setup_units_panel
  L7_2 = {}
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "hero_container"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.container = L8_2
  L7_2.units = L5_2
  L7_2.layout = "ui/battle_end/unit_cell.layout"
  L8_2 = {}
  L8_2.mirror = A3_2
  L7_2.flags = L8_2
  L8_2 = L10_1.setup_unit
  L7_2.setup_item = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L7_1.units
    L2_3 = L2_3.by_id
    L2_3 = L2_3[A0_3]
    if L2_3 then
      L3_3 = L2_3.unit_type
      L4_3 = L3_1.unit_type
      L4_3 = L4_3.hero
      if L3_3 == L4_3 then
        L3_3 = L5_1
        L4_3 = L5_2
        L5_3 = A0_3
        L3_3 = L3_3(L4_3, L5_3)
        L4_3 = L3_3
        L3_3 = L3_3.show
        L5_3 = {}
        L5_3.mute = true
        L3_3(L4_3, L5_3)
    end
    elseif L2_3 then
      L3_3 = L2_3.unit_type
      L4_3 = L3_1.unit_type
      L4_3 = L4_3.monster
      if L3_3 == L4_3 then
        L3_3 = A0_2.notification_popup
        L4_3 = L3_3
        L3_3 = L3_3.show_on_widget
        L5_3 = A1_3
        L6_3 = TRSTR
        L6_3 = L6_3["guild_boss.name"]
        L3_3(L4_3, L5_3, L6_3)
      end
    end
  end
  
  L7_2.on_unit_click = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.unit
    L13_2 = L7_1.units
    L13_2 = L13_2.by_id
    L14_2 = L12_2.id
    L13_2 = L13_2[L14_2]
    if L13_2 then
      L14_2 = L13_2.unit_type
      L15_2 = L3_1.unit_type
      L15_2 = L15_2.monster
      if L14_2 == L15_2 then
        L14_2 = L11_2.layout
        L16_2 = L14_2
        L15_2 = L14_2.findSkinWidget
        L17_2 = "hero_frame"
        L15_2 = L15_2(L16_2, L17_2)
        L15_2.colour = "#ff2400"
      end
    end
  end
end

L10_1.setup_units = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_next_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.data
  L1_2 = L1_2.log
  if L1_2 then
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
    L2_2 = ipairs
    L3_2 = L1_2.enemies
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.level
      L8_2 = A0_2.log
      L8_2 = L8_2.boss_soul
      if not L8_2 then
        L8_2 = 0
      end
      L7_2 = L7_2 + L8_2
      L6_2.level = L7_2
      L6_2.rank = 19
    end
    L2_2 = A0_2.player_data
    L1_2.hero_info = L2_2
    L2_2 = A0_2.opponent_data
    L1_2.enemy_info = L2_2
    L1_2.type = "guild_boss"
    L2_2 = A0_2.log
    L1_2.log = L2_2
    L1_2.my_log = true
    L2_2 = require
    L3_2 = "window.fight_stat.fight_stat_controller"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.show_stat_wnd
    L4_2 = L1_2
    L3_2(L4_2)
  end
end

L10_1.on_statistic_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L9_1.set_full_fields
    L10_2 = L8_2
    L11_2 = A1_2
    L12_2 = {}
    L12_2.reused = true
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  A1_2.units = L3_2
  return A1_2
end

L10_1.prepare_player_data = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.id
    L10_2.id = L11_2
    L11_2 = L9_2.stars
    if not L11_2 then
      L11_2 = 1
    end
    L10_2.stars = L11_2
    L10_2.rank = 19
    L11_2 = L9_2.level
    if not L11_2 then
      L11_2 = 1
    end
    L12_2 = A3_2 or L12_2
    if not A3_2 then
      L12_2 = 0
    end
    L11_2 = L11_2 + L12_2
    L10_2.level = L11_2
    L11_2 = L9_2.is_dead
    if not L11_2 then
      L11_2 = false
    end
    L10_2.is_dead = L11_2
    L11_2 = L9_2.exp
    if not L11_2 then
      L11_2 = 0
    end
    L10_2.exp = L11_2
    L11_2 = L9_2.hp_percent
    if not L11_2 then
      L11_2 = 0
    end
    L10_2.hp_percent = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  A1_2.units = L4_2
  L5_2 = A1_2.level
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = A3_2 or L6_2
  if not A3_2 then
    L6_2 = 0
  end
  L5_2 = L5_2 + L6_2
  A1_2.level = L5_2
  A1_2.hide_guild_name = true
  return A1_2
end

L10_1.prepare_boss_data = L12_1
return L10_1
