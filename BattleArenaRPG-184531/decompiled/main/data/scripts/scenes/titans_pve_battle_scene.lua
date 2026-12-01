local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.base_battle_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.titans_pve_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.titans_pve_battle"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.edge_show"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.commands"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.message_box"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "battle.titan_button"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "battle.hero_button"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "TitansPveBattleScene"
L14_1.allow_pause_battle = true
L15_1 = 1
L16_1 = "titans_pve"

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = L16_1
  L1_2[1] = L2_2
  A0_2.stat_mechanics = L1_2
  A0_2.profile_field = "stage_battle"
end

L14_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.create
  L2_2 = A0_2._data
  L3_2 = L2_1.instance
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L2_2 = L5_1
  L3_2 = L1_2
  L4_2 = A0_2._data
  L4_2 = L4_2.opponent
  L4_2 = L4_2.bg
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle = L2_2
end

L14_1.create_battle = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = A1_2.battle_id
  L2_2.battle_id = L3_2
  L3_2 = A1_2.complexity
  L2_2.complexity = L3_2
  L3_2 = A1_2.opponent_id
  L2_2.opponent_id = L3_2
  L3_2 = A1_2.opponent
  L2_2.opponent = L3_2
  L3_2 = A1_2.start_at
  L2_2.start_at = L3_2
  A0_2._data = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_heroes_data
  L4_2 = A1_2.units
  L2_2(L3_2, L4_2)
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/battle/stage_screen_updated.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.stage_gui = L3_2
  L3_2 = A0_2.stage_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "gold_label"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loot_label"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pause"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_pause
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.left
  L6_2 = 0
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_stage_progress
  L4_2(L5_2)
  L4_2 = L7_1.show_drop_down
  L5_2 = A0_2.stage_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "timer_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L7_1.show_drop_down
  L5_2 = A0_2.stage_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "wave_dropdown"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L7_1.show_drop_up
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "heroes"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L7_1.show_drop_up
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "heroes_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
end

L14_1.present = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  A0_2.heroes_data = L2_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.titans_pve_heroes
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = L8_2
    L8_2 = L8_2.dump
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_2.type
      L8_2.type = L9_2
      L8_2.selected_at = L2_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.heroes_data
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

L14_1.load_heroes_data = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L14_1.is_autoplay_visible = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L14_1.is_speedup_visible = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.heroes_buttons
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_stage_progress
  L1_2(L2_2)
end

L14_1.show_next_wave = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.emmit_cast_manual_skill
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_target_position
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_hero_click = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.set_titans_pve_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L14_1.create_command = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_log
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.copy
  L5_2 = L3_2.heroes
  L4_2 = L4_2(L5_2)
  A1_2.heroes = L4_2
  L4_2 = L3_2.seed
  A1_2.battle_id = L4_2
  L4_2 = L3_2.opponent_id
  A1_2.opponent_id = L4_2
  L4_2 = L3_2.complexity
  A1_2.complexity = L4_2
  A1_2.log = L3_2
  A1_2.dead_heroes = 0
  L4_2 = L3_2.result
  A1_2.result_code = L4_2
  L4_2 = ipairs
  L5_2 = A1_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if L9_2 then
      L9_2 = A1_2.dead_heroes
      L9_2 = L9_2 + 1
      A1_2.dead_heroes = L9_2
    else
      L2_2 = L2_2 + 1
    end
  end
  return L2_2
end

L14_1.fill_heroes = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.stage_gui
  L1_2.enabled = false
  L1_2 = L2_1.instance
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L0_3 = {}
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_heroes
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L0_3.log
    L3_3 = {}
    L4_3 = L0_3.battle_id
    L3_3.battle_id = L4_3
    L4_3 = L0_3.opponent_id
    L3_3.opponent_id = L4_3
    L4_3 = L0_3.complexity
    L3_3.complexity = L4_3
    L4_3 = L0_3.result_code
    L3_3.result_code = L4_3
    L3_3.log = L2_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.create_command
    L6_3 = L3_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L1_2
    L6_3 = L5_3
    L5_3 = L5_3.execute_drop
    L7_3 = L4_3
    L5_3 = L5_3(L6_3, L7_3)
    if not L5_3 then
      L6_3 = log
      L6_3 = L6_3.info
      L7_3 = "failed set_titans_pve_battle_result"
      L6_3(L7_3)
      L6_3 = L11_1.show
      L7_3 = {}
      L8_3 = TRSTR
      L8_3 = L8_3.ERROR
      L7_3.title = L8_3
      L8_3 = TRSTR
      L8_3 = L8_3["tournament.repeats.failed"]
      L7_3.text = L8_3
      L6_3(L7_3)
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.pop_delayed
      L8_3 = {}
      L9_3 = L0_3.complexity
      L8_3.complexity = L9_3
      L6_3(L7_3, L8_3)
      return
    end
    L6_3 = L1_2
    L7_3 = L6_3
    L6_3 = L6_3.get_me
    L6_3 = L6_3(L7_3)
    L0_3.player_data = L6_3
    L6_3 = A0_2._data
    L6_3 = L6_3.opponent
    L6_3 = L6_3.user
    L0_3.opponent_data = L6_3
    L6_3 = L4_3.battle_result
    if not L6_3 then
      L6_3 = {}
    end
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.stat_result
    L9_3 = L4_3
    L10_3 = L1_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = nil
    L8_3 = A0_2._data
    L8_3 = L8_3.opponent
    L8_3 = L8_3.type
    L9_3 = L6_1.titans_map_point_type
    L9_3 = L9_3.titans
    if L8_3 == L9_3 then
      L8_3 = require
      L9_3 = "window.titans.pve.battle_end_modal_titans"
      L8_3 = L8_3(L9_3)
      L7_3 = L8_3
    else
      L8_3 = A0_2._data
      L8_3 = L8_3.opponent
      L8_3 = L8_3.type
      L9_3 = L6_1.titans_map_point_type
      L9_3 = L9_3.main_boss
      if L8_3 == L9_3 then
        L8_3 = require
        L9_3 = "window.titans.pve.battle_end_modal_titans"
        L8_3 = L8_3(L9_3)
        L7_3 = L8_3
      else
        L8_3 = require
        L9_3 = "window.titans.pve.battle_end_modal"
        L8_3 = L8_3(L9_3)
        L7_3 = L8_3
      end
    end
    L8_3 = L7_3
    L9_3 = {}
    L9_3.log = L2_3
    L10_3 = L4_3.args
    L10_3 = L10_3.result_code
    L9_3.result_code = L10_3
    L9_3.drop = L5_3
    L10_3 = L0_3.player_data
    L9_3.player_data = L10_3
    L10_3 = L0_3.opponent_data
    L9_3.opponent_data = L10_3
    L9_3.battle_result = L6_3
    L10_3 = L4_3.rewards
    L9_3.rewards = L10_3
    L8_3 = L8_3(L9_3)
    L10_3 = L8_3
    L9_3 = L8_3.show
    L9_3(L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.wait_close
    L9_3(L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.get_drop_resources
    L9_3 = L9_3(L10_3)
    if L9_3 then
      L10_3 = L9_3[1]
      if not L10_3 then
        L9_3 = nil
      end
    end
    L11_3 = L8_3
    L10_3 = L8_3.get_drop_rewards
    L10_3 = L10_3(L11_3)
    if L10_3 then
      L11_3 = L10_3[1]
      if not L11_3 then
        L10_3 = nil
      end
    end
    L11_3 = A0_2._data
    L11_3 = L11_3.start_at
    L12_3 = L1_2.model
    L12_3 = L12_3.actions
    L13_3 = L12_3
    L12_3 = L12_3.get
    L14_3 = "titans_pve"
    L15_3 = L11_3
    L12_3 = L12_3(L13_3, L14_3, L15_3)
    L13_3 = L8_1
    L14_3 = L13_3
    L13_3 = L13_3.pop_current
    L15_3 = {}
    L15_3.drop_resources = L9_3
    L15_3.drop_rewards = L10_3
    L16_3 = L0_3.complexity
    L15_3.complexity = L16_3
    L16_3 = A0_2._data
    L16_3 = L16_3.opponent_id
    L15_3.opponent_id = L16_3
    if L12_3 then
      L16_3 = L12_3.current_season
      L16_3 = L16_3.id
      if L16_3 then
        goto lbl_153
      end
    end
    L16_3 = nil
    ::lbl_153::
    L15_3.season_id = L16_3
    L13_3(L14_3, L15_3)
  end
  
  L2_2(L3_2, L4_2)
end

L14_1.on_complete = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L2_1.instance
  L4_2 = A0_2.battle
  L4_2 = L4_2.model
  L5_2 = L4_2
  L4_2 = L4_2.get_result_status_for_stats
  L6_2 = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.args
  L6_2 = L14_1.get_stat_mechanics
  L7_2 = A1_2.args
  L7_2 = L7_2.opponent_id
  L6_2 = L6_2(L7_2)
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.send_event
  L9_2 = L4_2
  L10_2 = L0_1.merge
  L11_2 = L6_2
  L12_2 = {}
  L13_2 = A1_2.args
  L13_2 = L13_2.complexity
  L12_2.k1 = L13_2
  L12_2.count = A2_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = {}
  L7_2.mechanics = "titans_pve"
  L8_2 = L9_1.stat_rewards
  L9_2 = A1_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.battle_result
  if not L8_2 then
    L8_2 = {}
  end
  L9_2 = L8_2.scores
  if L9_2 then
    L9_2 = L8_2.scores
    if 0 < L9_2 then
      L9_2 = application
      L9_2 = L9_2.stat
      L10_2 = L9_2
      L9_2 = L9_2.send_event
      L11_2 = "gain"
      L12_2 = {}
      L13_2 = "titans_pve_season"
      L12_2.type = "titans_pve_points"
      L14_2 = L8_2.scores
      L12_2.count = L14_2
      L14_2 = L3_2.model
      L14_2 = L14_2.titans_pve
      L15_2 = L14_2
      L14_2 = L14_2.get_current_league
      L14_2 = L14_2(L15_2)
      L12_2.k4 = L14_2
      L12_2[1] = L13_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L9_2 = A1_2.spend_currency
  if L9_2 then
    L9_2 = A1_2.spend_price
    if L9_2 then
      L9_2 = A1_2.spend_price
      if 0 < L9_2 then
        L9_2 = application
        L9_2 = L9_2.stat
        L10_2 = L9_2
        L9_2 = L9_2.spent
        L11_2 = {}
        L11_2.mechanics = "titans_pve"
        L12_2 = A1_2.args
        L12_2 = L12_2.complexity
        L11_2.k1 = L12_2
        L12_2 = L6_2.k2
        L11_2.k2 = L12_2
        L12_2 = L3_2.model
        L12_2 = L12_2.titans_pve
        L13_2 = L12_2
        L12_2 = L12_2.get_current_league
        L12_2 = L12_2(L13_2)
        L11_2.k4 = L12_2
        L12_2 = A1_2.spend_currency
        L11_2.currency = L12_2
        L12_2 = A1_2.spend_price
        L11_2.amount = L12_2
        L12_2 = L9_1.value_by_currency
        L13_2 = A1_2.spend_currency
        L12_2 = L12_2(L13_2)
        L11_2.value = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L14_1.stat_result = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.settings
  L1_2 = L1_2.auto_start_available
  if not L1_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.check_area_unlock
    L3_2 = "autoplay"
    L1_2 = L1_2(L2_2, L3_2)
  end
  return L1_2
end

L14_1.is_autoplay_available = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L14_1.allow_cancel_battle = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L2_1.instance
  L2_2 = A0_2.battle_data
  L3_2 = L14_1.get_stat_mechanics
  L4_2 = L2_2.battle_opponent_id
  L3_2 = L3_2(L4_2)
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "battle_start"
  L7_2 = L0_1.merge
  L8_2 = L3_2
  L9_2 = {}
  L10_2 = L2_2.battle_complexity
  L9_2.k1 = L10_2
  L10_2 = A0_2.args
  L10_2 = L10_2.heroes
  L10_2 = #L10_2
  L9_2.count = L10_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = ipairs
  L5_2 = A0_2.args
  L5_2 = L5_2.heroes
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L6_1.unit_type
    L10_2 = L10_2.titan
    if L9_2 == L10_2 then
      L9_2 = application
      L9_2 = L9_2.stat
      L10_2 = L9_2
      L9_2 = L9_2.send_event
      L11_2 = "battle_titans"
      L12_2 = {}
      L12_2.mechanics = "titans_pve"
      L13_2 = L8_2.id
      L12_2.type = L13_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L4_2 = A0_2.spend_currency
  if L4_2 then
    L4_2 = A0_2.spend_price
    if L4_2 then
      L4_2 = A0_2.spend_price
      if 0 < L4_2 then
        L4_2 = application
        L4_2 = L4_2.stat
        L5_2 = L4_2
        L4_2 = L4_2.spent
        L6_2 = {}
        L6_2.mechanics = "titans_pve"
        L7_2 = L2_2.battle_complexity
        L6_2.k1 = L7_2
        L7_2 = L3_2.k2
        L6_2.k2 = L7_2
        L7_2 = L1_2.model
        L7_2 = L7_2.titans_pve
        L8_2 = L7_2
        L7_2 = L7_2.get_current_league
        L7_2 = L7_2(L8_2)
        L6_2.k4 = L7_2
        L7_2 = A0_2.spend_currency
        L6_2.currency = L7_2
        L7_2 = A0_2.spend_price
        L6_2.amount = L7_2
        L7_2 = L9_1.value_by_currency
        L8_2 = A0_2.spend_currency
        L7_2 = L7_2(L8_2)
        L6_2.value = L7_2
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L14_1.send_start_stat = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L3_1.titans_map
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = {}
    L4_2 = L16_1
    L3_2.mechanics = L4_2
    L4_2 = L6_1.titans_map_point_type
    L4_2 = L4_2._tostring
    L5_2 = L2_2.type
    L4_2 = L4_2[L5_2]
    L3_2.k2 = L4_2
    L4_2 = L2_2.lock_all
    if L4_2 then
      L4_2 = 1
      if L4_2 then
        goto lbl_22
      end
    end
    L4_2 = 0
    ::lbl_22::
    L3_2.k3 = L4_2
    L4_2 = L2_2.id
    L3_2.item = L4_2
    L4_2 = L1_2.model
    L4_2 = L4_2.titans_pve
    L5_2 = L4_2
    L4_2 = L4_2.get_current_league
    L4_2 = L4_2(L5_2)
    L3_2.k4 = L4_2
  end
  return L3_2
end

L14_1.get_stat_mechanics = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.model
  L2_2 = L2_2.def
  L3_2 = L2_2.unit_type
  L4_2 = L6_1.unit_type
  L4_2 = L4_2.titan
  if L3_2 == L4_2 then
    L3_2 = L12_1
    return L3_2
  else
    L3_2 = L13_1
    return L3_2
  end
end

L14_1.find_hero_bnt_class = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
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
  L2_2 = "ui/hero_cell/battle_hero.layout"
  L3_2 = A0_2._data
  L3_2 = L3_2.opponent
  L3_2 = L3_2.type
  L4_2 = L6_1.titans_map_point_type
  L4_2 = L4_2.titans
  if L3_2 == L4_2 then
    L2_2 = "ui/hero_cell/battle_titan.layout"
  end
  L4_2 = A0_2
  L3_2 = A0_2.setup_heroes_buttons_impl
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_sorted_heroes
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.heroes = L6_2
  L5_2.container = L1_2
  L6_2 = tonumber
  L8_2 = L1_2
  L7_2 = L1_2.getUserString
  L9_2 = "HeroSpace"
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2.hero_space = L6_2
  L5_2.button_layout = L2_2
  L6_2 = A0_2._start_heroes_align
  L5_2.start_align = L6_2
  L6_2 = A0_2._next_heroes_align
  L5_2.next_align = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.heroes_buttons = L3_2
end

L14_1.setup_heroes_buttons = L17_1
return L14_1
