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
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.depths_chaos_normal_battle"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "battle.depths_chaos_normal_battle"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "battle.boss_hero_button"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.depths_chaos.normal_battle_pause_modal"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "DepthsChaosNormalBS"
L14_1.allow_pause_battle = true
L15_1 = 1
L16_1 = "depths_chaos"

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
  A0_2.profile_field = "depths_chaos"
end

L14_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.create
  L2_2 = A0_2._data
  L3_2 = L2_1.instance
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L2_2 = L9_1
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
  L3_2 = A1_2.parent_battle
  L2_2.parent_battle = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.point_id
  L2_2.point_id = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.room_id
  L2_2.room_id = L3_2
  L3_2 = A1_2.opponent
  L2_2.opponent = L3_2
  L3_2 = A1_2.start_at
  L2_2.start_at = L3_2
  L3_2 = A1_2.active_buffs
  L2_2.active_buffs = L3_2
  L3_2 = A1_2.active_debuffs
  L2_2.active_debuffs = L3_2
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
  L5_2 = "ui/battle/stage_screen.layout"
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
  L7_2 = "wave_container"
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
    L9_2 = L7_2.is_dead
    if L9_2 then
      L7_2.hp_percent = 0
      L7_2.mp_percent = 0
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.stages_count
  if not L1_2 then
    L1_2 = 0
  end
  L2_2 = A0_2.battle
  L2_2 = L2_2.stage_current
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "stage"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = tostring
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = "/"
  L6_2 = tostring
  L7_2 = L1_2
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
end

L14_1.update_stage_progress = L17_1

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

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_stage_progress
  L1_2(L2_2)
end

L14_1.show_next_wave = L17_1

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
      L10_2 = L11_1.unit_type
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
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = {}
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_heroes
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = L6_1.set_depths_chaos_normal_battle_result
    L2_3 = {}
    L3_3 = A0_2._data
    L3_3 = L3_3.opponent
    L3_3 = L3_3.point_id
    L2_3.point_id = L3_3
    L3_3 = A0_2._data
    L3_3 = L3_3.opponent
    L3_3 = L3_3.room_id
    L2_3.room_id = L3_3
    L3_3 = L0_3.result_code
    L2_3.result_code = L3_3
    L3_3 = L0_3.log
    L2_3.log = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = L10_1.show
    L3_3 = {}
    L4_3 = TRSTR
    L4_3 = L4_3["guild_expedition.finishing"]
    L3_3.text = L4_3
    L2_3 = L2_3(L3_3)
    L3_3 = L1_2
    L4_3 = L3_3
    L3_3 = L3_3.exec_drop_sync_command
    L5_3 = L1_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L2_3
    L4_3 = L2_3.close
    L4_3(L5_3)
    if not L3_3 then
      L4_3 = log
      L4_3 = L4_3.info
      L5_3 = "failed set_depths_chaos_normal_battle_result"
      L4_3(L5_3)
      L4_3 = L7_1.show
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3.ERROR
      L5_3.title = L6_3
      L6_3 = TRSTR
      L6_3 = L6_3["guild_expedition.failed_finish"]
      L5_3.text = L6_3
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.pop_delayed
      L4_3(L5_3)
      return
    end
    L4_3 = L1_2
    L5_3 = L4_3
    L4_3 = L4_3.get_me
    L4_3 = L4_3(L5_3)
    L0_3.player_data = L4_3
    L4_3 = A0_2._data
    L4_3 = L4_3.opponent
    L4_3 = L4_3.user
    L0_3.opponent_data = L4_3
    L4_3 = require
    L5_3 = "window.actions.depths_chaos.battle_end_modal"
    L4_3 = L4_3(L5_3)
    L5_3 = L4_3
    L6_3 = {}
    L7_3 = L0_3.log
    L6_3.log = L7_3
    L6_3.drop = L3_3
    L7_3 = L0_3.player_data
    L6_3.player_data = L7_3
    L7_3 = L0_3.opponent_data
    L6_3.opponent_data = L7_3
    L7_3 = L1_3.depths_chaos_top_points
    L6_3.top_points = L7_3
    L7_3 = L1_3.final_boss_coins
    L6_3.final_boss_coins = L7_3
    L5_3 = L5_3(L6_3)
    L7_3 = L5_3
    L6_3 = L5_3.show
    L6_3(L7_3)
    L7_3 = L5_3
    L6_3 = L5_3.wait_close
    L6_3(L7_3)
    L7_3 = L5_3
    L6_3 = L5_3.get_drop_resources
    L6_3 = L6_3(L7_3)
    if L6_3 then
      L7_3 = L6_3[1]
      if not L7_3 then
        L6_3 = nil
      end
    end
    L7_3 = L5_1
    L8_3 = L7_3
    L7_3 = L7_3.pop_current
    L9_3 = {}
    L9_3.drop_resources = L6_3
    L10_3 = A0_2._data
    L10_3 = L10_3.point_id
    L9_3.point_id = L10_3
    L10_3 = A0_2._data
    L10_3 = L10_3.parent_battle
    L9_3.battle = L10_3
    L7_3(L8_3, L9_3)
  end
  
  L2_2(L3_2, L4_2)
end

L14_1.on_complete = L17_1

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

L14_1.setup_heroes_buttons = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L14_1.baseclass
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
    L4_2 = images
    L4_2 = L4_2.icons
    L4_2 = L4_2.depths_chaos_season_hero
    L3_2.image = L4_2
    L4_2 = A2_2.model
    L4_2 = L4_2.proto
    L4_2 = L4_2.is_season
    L4_2 = not L4_2
    L4_2 = not L4_2
    L3_2.visible = L4_2
  end
end

L14_1.update_hero_widget = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L5_2 = A0_2
  L4_2 = A0_2.allow_cancel_battle
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L14_1.create_pause_window = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2
end

L14_1.find_hero_bnt_class = L17_1
return L14_1
