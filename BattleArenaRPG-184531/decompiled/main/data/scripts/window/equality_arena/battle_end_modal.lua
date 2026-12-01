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
L12_1 = "client.units_controller"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.defs"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.chest"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "clanwar_battle_end"
L15_1 = require
L16_1 = "window.battle_end_modal"
L15_1 = L15_1(L16_1)
L16_1 = L15_1.show_stars
L14_1.show_stars = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/battle_end/spaceport_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "reward_container"
  L3_2.layout = "ui/battle_end/arena_rewards.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = A1_2.log
  L2_2 = L2_2.league
  A0_2.league = L2_2
  L2_2 = A1_2.result
  A0_2.result = L2_2
  L2_2 = A1_2.result
  L2_2 = L2_2.stars
  A0_2.stars_amount = L2_2
  L2_2 = A1_2.battle_result
  if not L2_2 then
    L2_2 = {}
  end
  A0_2.battle_result = L2_2
  L2_2 = {}
  A0_2.dead_enemy_positions = L2_2
  L2_2 = A1_2.chest_id
  A0_2.chest_id = L2_2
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
end

L14_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L14_1.get_drop_resources = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L12_1.eq_arena_leagues
  L3_2 = L3_2.by_id
  L4_2 = A0_2.league
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A1_2.units
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L11_1.set_full_fields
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
    L14_2 = L12_1.units
    L14_2 = L14_2.by_id
    L15_2 = L10_2.id
    L14_2 = L14_2[L15_2]
    L15_2 = 0
    L16_2 = L14_2.unit_type
    L17_2 = L3_1.unit_type
    L17_2 = L17_2.pet
    if L16_2 == L17_2 then
      L16_2 = L2_1.instance
      L16_2 = L16_2.equality_arena
      L17_2 = L16_2
      L16_2 = L16_2.get_pet_max_gs_lv
      L18_2 = L10_2.id
      L19_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L15_2 = L16_2
    else
      L16_2 = L2_1.instance
      L16_2 = L16_2.equality_arena
      L17_2 = L16_2
      L16_2 = L16_2.get_hero_max_gs_lv
      L18_2 = L10_2.id
      L19_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L15_2 = L16_2
    end
    L5_2 = L5_2 + L15_2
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
    L7_2 = -L6_2
    A1_2.rating_diff = L7_2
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
  L7_2 = A0_2.player_data
  L7_2 = L7_2.win
  L8_2 = A0_2.log
  L8_2 = L8_2.player_power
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
  L6_2 = A0_2.result
  L6_2 = L6_2.code
  L7_2 = L3_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.opponent_data
  L7_2 = L7_2.win
  L8_2 = A0_2.log
  L8_2 = L8_2.enemy_power
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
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
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "player_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "units_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.position
  L3_2 = L3_2.left
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L4_2 = L4_2 - 4
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.position = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "opponent_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "units_block"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2 = L2_2
  L2_2 = {}
  L3_2 = L1_2.position
  L3_2 = L3_2.left
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L4_2 = L4_2 - 4
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.position = L2_2
  L2_2 = A0_2.result
  L2_2 = L2_2.code
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_win_window
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.setup_lose_window
    L2_2(L3_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "share"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = false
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.move_down
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2.result
  L2_2 = L2_2.code
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.timeout
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.result
    L2_2 = L2_2.code
    L3_2 = L3_1.battle_result_code
    L3_2 = L3_2.draw
    if L2_2 ~= L3_2 then
      goto lbl_38
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_green"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = "ng_header_green_label"
  L3_2(L4_2, L5_2)
  L3_2 = TRSTR
  L3_2 = L3_2.DRAW
  L2_2.caption = L3_2
  goto lbl_55
  ::lbl_38::
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_blue"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = "ng_header_blue_label"
  L3_2(L4_2, L5_2)
  L3_2 = TRSTR
  L3_2 = L3_2.FAILED
  L2_2.caption = L3_2
  ::lbl_55::
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "star_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
  end
end

L14_1.setup_lose_window = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = nil
  L3_2 = A0_2.chest_id
  if L3_2 then
    L3_2 = assert
    L4_2 = L12_1.pvp_arena_chest_types
    L4_2 = L4_2.by_id
    L5_2 = A0_2.chest_id
    L4_2 = L4_2[L5_2]
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L3_2 = assert
    L4_2 = L12_1.pvp_arena_chest_types
    L4_2 = L4_2.by_id
    L4_2 = L4_2[2]
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = L2_2.chest_type_name
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L13_1
  L5_2 = L5_2()
  L7_2 = L5_2
  L6_2 = L5_2.load
  L8_2 = {}
  L8_2.type = L3_2
  L8_2.widget = L4_2
  L9_2 = {}
  L10_2 = L4_2.width
  L10_2 = L10_2 / 2
  L11_2 = L4_2.height
  L11_2 = L11_2 * 0.75
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.pos = L9_2
  L8_2.scale = 0.45
  L9_2 = A0_2.thread
  L8_2.thread = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "league_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.bonus_cards
  L8_2 = L7_2
  L7_2 = L7_2.is_active
  L9_2 = "arena_chests"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = "#67ef54"
    if L7_2 then
      goto lbl_57
    end
  end
  L7_2 = "#ffffff"
  ::lbl_57::
  L8_2 = A0_2.chest_id
  if L8_2 then
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["pvp_arena.chest_descr"]
    L11_2 = L7_2
    L12_2 = TRSTR
    L13_2 = "chest."
    L14_2 = L3_2
    L15_2 = ".name"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2 = L12_2[L13_2]
    L13_2 = "#ffffff"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2.chest_type = L11_2
    L11_2 = L2_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L11_2 = L11_2.pvp_arena
    L12_2 = L11_2
    L11_2 = L11_2.get_current_league
    L11_2 = L11_2(L12_2)
    L9_2.chest_level = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L6_2.caption = L8_2
    L9_2 = L5_2
    L8_2 = L5_2.play
    L10_2 = "static"
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
  else
    L8_2 = TRSTR
    L8_2 = L8_2["pvp_arena.no_reward"]
    L6_2.caption = L8_2
    L6_2.enabled = false
    L9_2 = L5_2
    L8_2 = L5_2.play
    L10_2 = "disable"
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = A0_2.drop
  if L8_2 then
    L8_2 = A0_2.drop
    L8_2 = L8_2.get_locker
    if L8_2 then
      L8_2 = A0_2.drop
      L9_2 = L8_2
      L8_2 = L8_2.get_locker
      L10_2 = "exp"
      L8_2 = L8_2(L9_2, L10_2)
    end
  end
  if L8_2 then
    L10_2 = L8_2
    L9_2 = L8_2.get_diff
    L9_2 = L9_2(L10_2)
    if L9_2 then
      goto lbl_115
    end
  end
  L9_2 = 0
  ::lbl_115::
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "exp_container"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "coins_container"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.visible = false
  if L9_2 == 0 then
    L10_2.enabled = false
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "exp_coins_unavailable"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = true
    L10_2.visible = true
  end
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
    L0_3 = L9_2
    if 0 < L0_3 then
      L10_2.visible = true
      L0_3 = L5_1.setup_exp_color
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "exp_label"
      L1_3, L2_3, L3_3, L4_3, L5_3, L6_3 = L1_3(L2_3, L3_3)
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      L0_3 = L6_1.animate_widget
      L1_3 = L10_2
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
      L2_3 = L7_1.int_to_string_plus
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = L9_2
      L0_3(L1_3, L2_3)
      L0_3 = table
      L0_3 = L0_3.insert
      L1_3 = A0_2.drop_resources
      L2_3 = {}
      L3_3 = L8_2
      L2_3.locker = L3_3
      L3_3 = L5_1.absolute_center
      L4_3 = A0_2.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "exp_label"
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L2_3.start_pos = L3_3
      L3_3 = L9_2
      L2_3.count = L3_3
      L0_3(L1_3, L2_3)
      L0_3 = L8_2
      if L0_3 then
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.remove_locker
        L2_3 = L8_2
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

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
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
    L11_2 = 4
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2.position = L9_2
  else
    L9_2 = {}
    L10_2 = 6
    L11_2 = 4
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2.position = L9_2
  end
  L9_2 = L9_1.fill_info
  L10_2 = A3_2
  L11_2 = L7_2
  L12_2 = A5_2
  L9_2(L10_2, L11_2, L12_2)
  if A6_2 then
    L9_2 = A3_2.is_opponent
    if L9_2 then
      L9_2 = "opponent_power"
      if L9_2 then
        goto lbl_52
      end
    end
    L9_2 = "player_power"
    ::lbl_52::
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = A6_2 + 0.5
    L11_2 = L11_2(L12_2)
    L12_2 = TRSTR
    L12_2 = L12_2.icon_power
    L11_2 = L11_2 .. L12_2
    L10_2.caption = L11_2
    L10_2 = L5_1.setup_power_percent
    L11_2 = {}
    L11_2.gs = A6_2
    L12_2 = A3_2.max_gs
    L11_2.max_gs = L12_2
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "power_percent"
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.label = L12_2
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "power_progress"
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.progress_w = L12_2
    L10_2(L11_2)
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "souls_panel"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = true
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "souls_label"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A3_2.souls
  if not L10_2 then
    L10_2 = 0
  end
  L9_2.caption = L10_2
  L10_2 = A0_2
  L9_2 = A0_2.setup_units
  L11_2 = A1_2
  L12_2 = A3_2.units
  L13_2 = L8_2
  L14_2 = A3_2.is_opponent
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L14_1.setup_bonus_atk_info
  L10_2 = A1_2
  L11_2 = A0_2.log
  L12_2 = nil
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "rating"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.battle_result
  L10_2 = L10_2.league
  if L10_2 == 1 then
    L9_2.visible = true
    L10_2 = L7_1.int_to_string
    L11_2 = A3_2.rating
    if not L11_2 then
      L11_2 = 0
    end
    L10_2 = L10_2(L11_2)
    L11_2 = A3_2.is_opponent
    if not L11_2 then
      L11_2 = A3_2.rating_diff
      if L11_2 then
        L11_2 = A3_2.rating_diff
        if L11_2 ~= 0 then
          L11_2 = A3_2.rating_diff
          if L11_2 < 0 then
            L11_2 = L10_2
            L12_2 = "#ff4c4c"
            L13_2 = A3_2.rating_diff
            L10_2 = L11_2 .. L12_2 .. L13_2
          else
            L11_2 = L10_2
            L12_2 = "#67ef54+"
            L13_2 = A3_2.rating_diff
            L10_2 = L11_2 .. L12_2 .. L13_2
          end
        end
      end
    end
    L11_2 = TRSTR
    L11_2 = L11_2["stat.rating"]
    L12_2 = L10_2
    L13_2 = "#ffffff"
    L14_2 = TRSTR
    L14_2 = L14_2.icon_sword
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    L9_2.caption = L11_2
  else
    L9_2.visible = false
  end
end

L14_1.setup_player = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = L11_1.filter_heroes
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
  L8_2 = L14_1.setup_unit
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
  L6_2 = L6_2(L7_2)
  if A4_2 then
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.unit
      L12_2 = L12_2.is_dead
      if L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A0_2.dead_enemy_positions
        L14_2 = L5_1.absolute_center
        L15_2 = L11_2.layout
        L14_2, L15_2 = L14_2(L15_2)
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = L11_2.layout
        L13_2 = L12_2
        L12_2 = L12_2.findWidget
        L14_2 = "soul"
        L12_2 = L12_2(L13_2, L14_2)
        L12_2.visible = true
      end
    end
  end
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
  L3_2 = A1_2.is_dead
  if not L3_2 then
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

L14_1.setup_unit = L16_1

function L16_1(A0_2)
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
  L4_2 = L2_2.rating
  L2_2.start_rating = L4_2
  L4_2 = A0_2.player_data
  L4_2 = L4_2.rating
  L5_2 = A0_2.player_data
  L5_2 = L5_2.rating_diff
  L4_2 = L4_2 + L5_2
  L2_2.rating = L4_2
  L4_2 = A0_2.result
  L4_2 = L4_2.stars
  L3_2.stars = L4_2
  L4_2 = L3_2.rating
  L3_2.start_rating = L4_2
  L1_2.hero_info = L2_2
  L1_2.enemy_info = L3_2
  L1_2.type = "eq_arena"
  L4_2 = A0_2.log
  L1_2.log = L4_2
  L1_2.my_log = true
  L4_2 = require
  L5_2 = "window.fight_stat.fight_stat_controller"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.show_stat_wnd
  L6_2 = L1_2
  L5_2(L6_2)
end

L14_1.on_statistic_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_next_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = require
  L4_2 = "model.battle.unit"
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "bonus_atk_block"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  if not L4_2 or not A1_2 then
    return
  end
  if A2_2 then
    L5_2 = "enemies_battle_options"
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = "heroes_battle_options"
  ::lbl_19::
  L6_2 = A1_2[L5_2]
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L6_2.team
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L7_2.potential
  if not L8_2 then
    L8_2 = 0
  end
  if 0 < L8_2 then
    L4_2.visible = true
    L9_2 = L3_2.calc_potential_proc
    L10_2 = L8_2
    L9_2, L10_2 = L9_2(L10_2)
    L9_2 = L9_2 * 100
    L12_2 = L4_2
    L11_2 = L4_2.findWidget
    L13_2 = "bonus_atk_label"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = TRSTR
    L12_2 = L12_2.icon_bonus_atk
    L13_2 = "#ffe21d "
    L14_2 = L7_1.float_to_string2
    L15_2 = L9_2
    L14_2 = L14_2(L15_2)
    L15_2 = "%"
    L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
    L11_2.caption = L12_2
  end
end

L14_1.setup_bonus_atk_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "["
    L4_2 = A0_2.name
    L5_2 = "] not found chest_widget for get_chest_pos"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2(L3_2)
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_2.object
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.Translate
  L4_2 = {}
  L5_2 = L1_2.absolutePosition
  L5_2 = L5_2.left
  L6_2 = L3_2.x
  L5_2 = L5_2 + L6_2
  L6_2 = L1_2.absolutePosition
  L6_2 = L6_2.top
  L7_2 = L3_2.y
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

L14_1.get_chest_pos = L16_1
return L14_1
