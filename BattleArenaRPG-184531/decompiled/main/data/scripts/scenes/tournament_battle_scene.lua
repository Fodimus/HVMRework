local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.unit_utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.tournament_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.player_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "scenes.base_battle_scene"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.edge_show"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.resource_label"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "battle.boss_hero_button"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.constants"
L13_1 = L13_1(L14_1)
L14_1 = 1
L15_1 = L0_1.class
L16_1 = L6_1
L15_1 = L15_1(L16_1)
L15_1.name = "TournamentBattleScene"
L16_1 = require
L17_1 = "scenes.pvp_arena_battle_scene"
L16_1 = L16_1(L17_1)
L16_1 = L16_1.on_unit_dead
L15_1.on_unit_dead = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "tournament_battle"
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle_model
  L2_2 = L2_1
  L3_2 = assert
  L4_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle = L2_2
end

L15_1.create_battle = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = A1_2.seed
  L2_2.seed = L3_2
  L3_2 = assert
  L4_2 = A1_2.opponent
  L3_2 = L3_2(L4_2)
  L2_2.opponent = L3_2
  A0_2.battle_start_data = L2_2
  L2_2 = A1_2.opponent
  L2_2 = L2_2.uid
  A0_2.opponent_uid = L2_2
  L2_2 = {}
  L3_2 = "tournament"
  L2_2[1] = L3_2
  A0_2.stat_mechanics = L2_2
  L2_2 = A1_2.battle
  A0_2.battle_model = L2_2
  L2_2 = A1_2.battle_at
  A0_2.battle_at = L2_2
  L2_2 = L7_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.tournament
  L3_2 = L3_2.get_tags_info
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  A0_2.tags_config = L3_2
  L3_2 = L15_1.baseclass
  L3_2 = L3_2.present
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "_Main"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/battle/tournament_screen.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  A0_2.battle_gui = L4_2
  L4_2 = A0_2.battle_gui
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2.width
  L7_2 = L3_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L4_2 = A0_2.battle_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "time"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.time_label = L4_2
  L4_2 = A0_2.battle_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pause"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "player_auras"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L5_2.position
  L7_2 = L7_2.left
  L7_2 = L7_2 + 45
  L8_2 = L5_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "opponent_auras"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L8_2 = L8_2 - 45
  L9_2 = L6_2.position
  L9_2 = L9_2.top
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L7_2 = L11_1
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "opponent_souls"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.opponent_souls_label = L7_2
  L7_2 = L11_1
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "player_souls"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.player_souls_label = L7_2
  L7_2 = L8_1.show_drop_up
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "heroes"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L14_1
  L7_2(L8_2, L9_2)
  L7_2 = L8_1.show_drop_up
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "heroes_bg"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L14_1
  L7_2(L8_2, L9_2)
  L8_2 = L2_2
  L7_2 = L2_2.get_me
  L7_2 = L7_2(L8_2)
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "hero_info"
  L10_2 = L0_1.tostringf
  L11_2 = L7_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L8_2 = A1_2.opponent
  L9_2 = log
  L9_2 = L9_2.info
  L10_2 = "opponent_info"
  L11_2 = L0_1.tostringf
  L12_2 = L8_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L11_2(L12_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/player_cell/player_cell.layout"
  L12_2 = ""
  L13_2 = A0_2.battle_gui
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "hero"
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L9_2[1]
  L10_2 = L5_1.fill_info
  L11_2 = L7_2
  L12_2 = L9_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.LayoutManager
  L10_2 = L10_2.getInstancePtr
  L10_2 = L10_2()
  L11_2 = L10_2
  L10_2 = L10_2.loadLayout
  L12_2 = "ui/player_cell/opponent_player_cell.layout"
  L13_2 = ""
  L14_2 = A0_2.battle_gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "opponent"
  L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2[1]
  L10_2 = L5_1.fill_info
  L11_2 = L8_2
  L12_2 = L9_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L0_1.copy
  L11_2 = L7_2
  L10_2 = L10_2(L11_2)
  A0_2.player_info = L10_2
  L10_2 = L0_1.copy
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  A0_2.opponent_info = L10_2
  L10_2 = L2_2.model
  L10_2 = L10_2.tournament
  L11_2 = A0_2.battle
  L11_2 = L11_2.model
  L11_2 = L11_2.battle_num
  L10_2 = L10_2[L11_2]
  A0_2.tournament_battle = L10_2
  L10_2 = L2_2.tournament
  L11_2 = L10_2
  L10_2 = L10_2.calc_league
  L10_2 = L10_2(L11_2)
  A0_2.tournament_league = L10_2
  L10_2 = L2_2.tournament
  L11_2 = L10_2
  L10_2 = L10_2.compare_place
  L12_2 = L8_2.place
  L10_2 = L10_2(L11_2, L12_2)
  A0_2.is_hi = L10_2
end

L15_1.present = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L15_1.is_autoplay_visible = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L15_1.is_speedup_visible = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L10_1.tournament_settings
  L2_2 = L2_2.battle_time
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.time
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.tournament_battle
  L3_2 = L3_2.calc_scores
  L4_2 = A0_2.is_hi
  L5_2 = L2_2
  L6_2 = A0_2.tournament_league
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rating"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["tournament.battle.scores"]
  L6_2.scores = L3_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L15_1.update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.autoplay
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.emmit_cast_manual_skill
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.get_target_position
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
  end
end

L15_1.on_hero_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.rewards
  if L2_2 then
    L2_2 = {}
    L3_2 = A0_2.stat_mechanics
    L3_2 = L3_2[1]
    L2_2.mechanics = L3_2
    L3_2 = L7_1.instance
    L3_2 = L3_2.tournament
    L4_2 = L3_2
    L3_2 = L3_2.get_active_id
    L3_2 = L3_2(L4_2)
    L2_2.k2 = L3_2
    L3_2 = L7_1.instance
    L3_2 = L3_2.tournament
    L4_2 = L3_2
    L3_2 = L3_2.get_current_season_id
    L3_2 = L3_2(L4_2)
    L2_2.k3 = L3_2
    L3_2 = L3_1.stat_rewards
    L4_2 = A1_2.rewards
    L5_2 = L2_2
    L6_2 = {}
    L6_2.mechanics = "tournament"
    L3_2(L4_2, L5_2, L6_2)
  end
end

L15_1.stat_rewards = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.args
  L2_2 = L2_2.log
  L3_2 = L2_2.heroes
  L3_2 = #L3_2
  L4_2 = ipairs
  L5_2 = L2_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if L9_2 then
      L3_2 = L3_2 - 1
    end
  end
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = A0_2.battle
  L6_2 = L6_2.model
  L7_2 = L6_2
  L6_2 = L6_2.get_result_status_for_stats
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A0_2.stat_mechanics
  L8_2 = L8_2[1]
  L7_2.mechanics = L8_2
  L8_2 = A0_2.opponent_uid
  L7_2.k1 = L8_2
  L8_2 = A0_2.opponent_info
  L8_2 = L8_2.scores
  L7_2.k2 = L8_2
  L8_2 = A0_2.opponent_info
  L8_2 = L8_2.level
  L7_2.k3 = L8_2
  L8_2 = L7_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.tournament
  L9_2 = L8_2
  L8_2 = L8_2.get_scores
  L8_2 = L8_2(L9_2)
  L7_2.value = L8_2
  L7_2.count = L3_2
  L8_2 = L7_1.instance
  L8_2 = L8_2.tournament
  L9_2 = L8_2
  L8_2 = L8_2.get_active_id
  L8_2 = L8_2(L9_2)
  L7_2.type = L8_2
  L8_2 = L2_2.result
  L9_2 = L13_1.battle_result_code
  L9_2 = L9_2.win
  if L8_2 == L9_2 then
    L8_2 = A0_2.battle
    L8_2 = L8_2.model
    L9_2 = L8_2
    L8_2 = L8_2.get_stars
    L8_2 = L8_2(L9_2)
    if L8_2 then
      goto lbl_59
    end
  end
  L8_2 = nil
  ::lbl_59::
  L7_2.sub_type = L8_2
  L8_2 = L7_1.instance
  L8_2 = L8_2.tournament
  L9_2 = L8_2
  L8_2 = L8_2.get_current_season_id
  L8_2 = L8_2(L9_2)
  L7_2.item = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L2_2.player_souls
  if L4_2 then
    L4_2 = L2_2.player_souls
    if 0 < L4_2 then
      L4_2 = {}
      L5_2 = A0_2.stat_mechanics
      L5_2 = L5_2[1]
      L4_2.mechanics = L5_2
      L5_2 = A1_2.args
      L5_2 = L5_2.tournament_league
      L4_2.k1 = L5_2
      L5_2 = L7_1.instance
      L5_2 = L5_2.tournament
      L6_2 = L5_2
      L5_2 = L5_2.get_current_season_id
      L5_2 = L5_2(L6_2)
      L4_2.k3 = L5_2
      L5_2 = application
      L5_2 = L5_2.stat
      L6_2 = L5_2
      L5_2 = L5_2.receive
      L7_2 = {}
      L7_2.currency = "tournament_soul"
      L8_2 = L2_2.player_souls
      L7_2.amount = L8_2
      L8_2 = L2_2.player_souls
      L7_2.value = L8_2
      L7_2.mechanics = L4_2
      L5_2(L6_2, L7_2)
    end
  end
  L4_2 = L2_2.result
  L5_2 = L13_1.battle_result_code
  L5_2 = L5_2.win
  if L4_2 == L5_2 then
    L4_2 = {}
    L5_2 = A0_2.stat_mechanics
    L5_2 = L5_2[1]
    L4_2.mechanics = L5_2
    L5_2 = L7_1.instance
    L5_2 = L5_2.tournament
    L6_2 = L5_2
    L5_2 = L5_2.get_active_id
    L5_2 = L5_2(L6_2)
    L4_2.k2 = L5_2
    L5_2 = L7_1.instance
    L5_2 = L5_2.tournament
    L6_2 = L5_2
    L5_2 = L5_2.get_current_season_id
    L5_2 = L5_2(L6_2)
    L4_2.k3 = L5_2
    L5_2 = L7_1.instance
    L5_2 = L5_2.user_id
    L6_2 = L7_1.instance
    L6_2 = L6_2.tournament
    L7_2 = L6_2
    L6_2 = L6_2.get_player
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L6_2.scores
      if L7_2 then
        goto lbl_127
      end
    end
    L7_2 = 0
    ::lbl_127::
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.receive
    L10_2 = {}
    L10_2.currency = "tournament_points"
    L11_2 = A1_2.battle_result
    L11_2 = L11_2.scores
    L10_2.amount = L11_2
    L10_2.value = L7_2
    L10_2.mechanics = L4_2
    L8_2(L9_2, L10_2)
  end
end

L15_1.stat_result = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.battle_gui
  L1_2.enabled = false
  L1_2 = L7_1.instance
  L2_2 = L9_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild_expedition.finishing"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L1_2.tournament
    L1_3 = L0_3
    L0_3 = L0_3.create_end_command
    L2_3 = {}
    L3_3 = A0_2.opponent_uid
    L2_3.opponent_uid = L3_3
    L3_3 = A0_2.battle
    L3_3 = L3_3.model
    L2_3.battle = L3_3
    L3_3 = A0_2.is_hi
    L2_3.is_hi = L3_3
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L0_3.args
    L1_3 = L1_3.log
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.exec_drop_sync_command
    L4_3 = L0_3
    
    function L5_3(A0_4)
      local L1_4, L2_4, L3_4
      if A0_4 then
        L1_4 = L1_2.tournament
        L2_4 = L1_4
        L1_4 = L1_4.process_end_command
        L3_4 = L0_3
        L1_4(L2_4, L3_4)
      end
    end
    
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3)
    L4_3 = L2_2
    L5_3 = L4_3
    L4_3 = L4_3.close
    L4_3(L5_3)
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.stat_result
    L6_3 = L0_3
    L4_3(L5_3, L6_3)
    if not L2_3 then
      L4_3 = L4_1.show
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3.ERROR
      L5_3.title = L6_3
      L6_3 = L7_1.instance
      L6_3 = L6_3.guild
      L6_3 = L6_3.format_error_message
      L7_3 = L3_3
      L8_3 = "guild_expedition.failed_finish"
      L6_3 = L6_3(L7_3, L8_3)
      L5_3.text = L6_3
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.pop_delayed
      L4_3(L5_3)
      return
    else
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.stat_rewards
      L6_3 = L0_3
      L4_3(L5_3, L6_3)
    end
    L4_3 = {}
    L4_3.log = L1_3
    L5_3 = {}
    L4_3.result = L5_3
    L5_3 = L4_3.result
    L6_3 = L1_3.result
    L5_3.code = L6_3
    L5_3 = L4_3.result
    L6_3 = A0_2.battle
    L6_3 = L6_3.model
    L7_3 = L6_3
    L6_3 = L6_3.get_stars
    L6_3 = L6_3(L7_3)
    L5_3.stars = L6_3
    L5_3 = A0_2.player_info
    L4_3.player_data = L5_3
    L5_3 = L4_3.player_data
    L6_3 = L1_3.heroes
    L5_3.units = L6_3
    L5_3 = A0_2.opponent_info
    L4_3.opponent_data = L5_3
    L5_3 = L4_3.opponent_data
    L6_3 = L1_3.enemies
    L5_3.units = L6_3
    L4_3.drop = L2_3
    L5_3 = L0_3.battle_result
    L5_3 = L5_3.scores
    L4_3.scores = L5_3
    L5_3 = require
    L6_3 = "window.tournament.battle_end_modal"
    L5_3 = L5_3(L6_3)
    L6_3 = L5_3
    L7_3 = L4_3
    L6_3 = L6_3(L7_3)
    L8_3 = L6_3
    L7_3 = L6_3.show
    L7_3(L8_3)
    L8_3 = L6_3
    L7_3 = L6_3.wait_close
    L7_3(L8_3)
    L8_3 = L6_3
    L7_3 = L6_3.get_drop_resources
    L7_3 = L7_3(L8_3)
    L8_3 = next
    L9_3 = L7_3
    L8_3 = L8_3(L9_3)
    if not L8_3 then
      L7_3 = nil
    end
    L8_3 = require
    L9_3 = "ui.scene_manager"
    L8_3 = L8_3(L9_3)
    L10_3 = L8_3
    L9_3 = L8_3.pop_current
    L11_3 = {}
    L11_3.drop_resources = L7_3
    L9_3(L10_3, L11_3)
  end
  
  L3_2(L4_2, L5_2)
end

L15_1.on_complete = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
end

L15_1.send_start_stat = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L15_1.get_stat_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_autoplay_visible
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L1_2.size
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.w
    L2_2.width = L3_2
    L1_2.size = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_heroes_buttons_impl
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_sorted_heroes
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L7_2 = L7_2.player_camp
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.heroes = L5_2
  L4_2.container = L1_2
  L5_2 = tonumber
  L7_2 = L1_2
  L6_2 = L1_2.getUserString
  L8_2 = "HeroSpace"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.hero_space = L5_2
  L4_2.button_layout = "ui/guild/guild_boss_battle_hero.layout"
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_buttons = L2_2
end

L15_1.setup_heroes_buttons = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L15_1.baseclass
  L3_2 = L3_2.update_hero_widget
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "arrow"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
    L4_2 = ipairs
    L5_2 = A2_2.model
    L5_2 = L5_2.def
    L5_2 = L5_2.tags
    if not L5_2 then
      L5_2 = {}
    end
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.tags_config
      L9_2 = L9_2.negative_tag
      if L8_2 == L9_2 then
        L3_2.visible = true
        L9_2 = images
        L9_2 = L9_2.icons
        L9_2 = L9_2.arrow_down
        L3_2.image = L9_2
        break
      else
        L9_2 = A0_2.tags_config
        L9_2 = L9_2.positive_tag
        if L8_2 == L9_2 then
          L3_2.visible = true
          L9_2 = images
          L9_2 = L9_2.icons
          L9_2 = L9_2.arrow_up_new
          L3_2.image = L9_2
          break
        end
      end
    end
  end
end

L15_1.update_hero_widget = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2
end

L15_1.find_hero_bnt_class = L16_1
return L15_1
