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
L5_1 = "ui.anim.edge_show"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.hero_event_battle"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "battle.hero_event_battle"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.hero_event.battle_pause_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.constants"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "HeroEventBattleScene"
L14_1.allow_pause_battle = true
L15_1 = 1
L16_1 = "hero_event"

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
  A0_2.profile_field = "he_battle"
end

L14_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.create
  L2_2 = A0_2._data
  L3_2 = L2_1.instance
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.perks_start_changes
  L2_2(L3_2)
  L2_2 = L10_1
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
  L4_2 = L4_1.show_drop_down
  L5_2 = A0_2.stage_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "timer_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.show_drop_down
  L5_2 = A0_2.stage_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "wave_dropdown"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.show_drop_up
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "heroes"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.show_drop_up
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
    L8_2 = L7_2.is_dead
    if not L8_2 then
      L8_2 = L3_1.units
      L8_2 = L8_2.by_id
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L7_2.type
      if not L9_2 then
        L9_2 = L8_2.unit_type
      end
      L7_2.type = L9_2
      L7_2.selected_at = L2_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.heroes_data
      L11_2 = L7_2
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
  L2_2 = L7_1.set_hero_event_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L14_1.create_command = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
      L9_2 = L8_2.unit_type
      L10_2 = L13_1.unit_type
      L10_2 = L10_2.pet
      if L9_2 ~= L10_2 then
        L2_2 = L2_2 + 1
      end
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
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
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
    L4_3 = L0_3.result_code
    L3_3.result_code = L4_3
    L3_3.log = L2_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.create_command
    L6_3 = L3_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L12_1.show
    L6_3 = {}
    L7_3 = TRSTR
    L7_3 = L7_3["guild_expedition.finishing"]
    L6_3.text = L7_3
    L5_3 = L5_3(L6_3)
    L6_3 = L1_2
    L7_3 = L6_3
    L6_3 = L6_3.exec_drop_sync_command
    L8_3 = L4_3
    L6_3 = L6_3(L7_3, L8_3)
    L8_3 = L5_3
    L7_3 = L5_3.close
    L7_3(L8_3)
    if not L6_3 then
      L7_3 = log
      L7_3 = L7_3.info
      L8_3 = "failed set_hero_event_battle_result"
      L7_3(L8_3)
      L7_3 = L8_1.show
      L8_3 = {}
      L9_3 = TRSTR
      L9_3 = L9_3.ERROR
      L8_3.title = L9_3
      L9_3 = TRSTR
      L9_3 = L9_3["guild_expedition.failed_finish"]
      L8_3.text = L9_3
      L7_3(L8_3)
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.pop_delayed
      L7_3(L8_3)
      return
    end
    L7_3 = L1_2
    L8_3 = L7_3
    L7_3 = L7_3.get_me
    L7_3 = L7_3(L8_3)
    L0_3.player_data = L7_3
    L7_3 = A0_2._data
    L7_3 = L7_3.opponent
    L7_3 = L7_3.user
    L0_3.opponent_data = L7_3
    L7_3 = L4_3.battle_result
    if not L7_3 then
      L7_3 = {}
    end
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.stat_result
    L10_3 = L4_3
    L11_3 = L1_3
    L8_3(L9_3, L10_3, L11_3)
    L8_3 = require
    L9_3 = "window.actions.hero_event.battle_end_modal"
    L8_3 = L8_3(L9_3)
    L9_3 = L8_3
    L10_3 = {}
    L10_3.log = L2_3
    L11_3 = L4_3.args
    L11_3 = L11_3.result_code
    L10_3.result_code = L11_3
    L10_3.drop = L6_3
    L11_3 = L0_3.player_data
    L10_3.player_data = L11_3
    L11_3 = L0_3.opponent_data
    L10_3.opponent_data = L11_3
    L10_3.battle_result = L7_3
    L11_3 = L4_3.rewards
    L10_3.rewards = L11_3
    L11_3 = L4_3.add_trophy
    L10_3.trophy = L11_3
    L11_3 = L4_3.final_boss_coins
    L10_3.final_boss_coins = L11_3
    L9_3 = L9_3(L10_3)
    L11_3 = L9_3
    L10_3 = L9_3.show
    L10_3(L11_3)
    L11_3 = L9_3
    L10_3 = L9_3.wait_close
    L10_3(L11_3)
    L11_3 = L9_3
    L10_3 = L9_3.get_drop_resources
    L10_3 = L10_3(L11_3)
    if L10_3 then
      L11_3 = L10_3[1]
      if not L11_3 then
        L10_3 = nil
      end
    end
    L12_3 = L9_3
    L11_3 = L9_3.get_drop_rewards
    L11_3 = L11_3(L12_3)
    if L11_3 then
      L12_3 = L11_3[1]
      if not L12_3 then
        L11_3 = nil
      end
    end
    L12_3 = A0_2._data
    L12_3 = L12_3.start_at
    L13_3 = L1_2.instance
    L13_3 = L13_3.hero_event
    L14_3 = L13_3
    L13_3 = L13_3.get_action_info
    L15_3 = L12_3
    L13_3 = L13_3(L14_3, L15_3)
    L14_3 = L5_1
    L15_3 = L14_3
    L14_3 = L14_3.pop_current
    L16_3 = {}
    L16_3.drop_resources = L10_3
    L16_3.drop_rewards = L11_3
    L17_3 = A0_2._data
    L17_3 = L17_3.opponent_id
    L16_3.opponent_id = L17_3
    if L13_3 then
      L17_3 = L13_3.current_season
      L17_3 = L17_3.id
      if L17_3 then
        goto lbl_131
      end
    end
    L17_3 = nil
    ::lbl_131::
    L16_3.season_id = L17_3
    L17_3 = L4_3.use_protect
    L16_3.use_protect = L17_3
    L14_3(L15_3, L16_3)
  end
  
  L2_2(L3_2, L4_2)
end

L14_1.on_complete = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_result_status_for_stats
  L5_2 = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.args
  L5_2 = L14_1.get_stat_mechanics
  L6_2 = L4_2.opponent_id
  L5_2 = L5_2(L6_2)
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.hero_event_enemy_map
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.send_event
  L9_2 = L3_2
  L10_2 = L0_1.merge
  L11_2 = L5_2
  L12_2 = {}
  L12_2.count = A2_2
  L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = L5_2.item
  L5_2.k3 = L7_2
  L5_2.item = nil
  L7_2 = A1_2.battle_result
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L7_2.scores
  if L8_2 then
    L8_2 = L7_2.scores
    if 0 < L8_2 then
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.send_event
      L10_2 = "gain"
      L11_2 = L0_1.merge
      L12_2 = L5_2
      L13_2 = {}
      L13_2.type = "hero_event_points"
      L14_2 = L7_2.scores
      L13_2.count = L14_2
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
  L5_2.k4 = nil
  L5_2.k5 = nil
  L8_2 = L6_1.stat_rewards
  L9_2 = A1_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.battle_data
  L2_2 = L14_1.get_stat_mechanics
  L3_2 = L1_2.battle_opponent_id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.hero_event_enemy_map
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "battle_start"
  L7_2 = L0_1.merge
  L8_2 = L2_2
  L9_2 = {}
  L10_2 = L1_2.hero_count
  L9_2.count = L10_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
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
        L7_2 = L0_1.merge
        L8_2 = L2_2
        L9_2 = {}
        L10_2 = L2_2.item
        L9_2.k3 = L10_2
        L9_2.item = ""
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.mechanics = L7_2
        L7_2 = A0_2.spend_currency
        L6_2.currency = L7_2
        L7_2 = A0_2.spend_price
        L6_2.amount = L7_2
        L7_2 = L6_1.value_by_currency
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = L2_2[A0_2]
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_league_info
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = {}
  L8_2 = L2_2
  L7_2 = L2_2.get_current_level
  L7_2 = L7_2(L8_2)
  L6_2.k1 = L7_2
  L7_2 = L16_1
  L6_2.mechanics = L7_2
  L7_2 = L3_2.type
  L6_2.k2 = L7_2
  L7_2 = L3_2.def
  L7_2 = L7_2.line
  L6_2.item = L7_2
  L6_2.k4 = L4_2
  L6_2.k5 = L5_2
  return L6_2
end

L14_1.get_stat_mechanics = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = false
  return L2_2(L3_2, L4_2)
end

L14_1.create_pause_window = L17_1
return L14_1
