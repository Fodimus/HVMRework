local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.stage_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.stage_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.money_get"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.edge_show"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "scenes.base_battle_scene"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.context"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.commands"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.modifiers"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "platform.social"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.battle_lose_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.battle_end_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.campaign.hero_choose_modal"
L18_1 = L18_1(L19_1)
L19_1 = L0_1.class
L20_1 = L8_1
L19_1 = L19_1(L20_1)
L19_1.name = "StageBattleScene"
L19_1.allow_pause_battle = true
L20_1 = 1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = "campaign"
  L1_2[1] = L2_2
  A0_2.stat_mechanics = L1_2
  A0_2.profile_field = "stage_battle"
  L1_2 = L11_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.is_developer
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.layout
    L1_2 = L1_2.subitems
    if not L1_2 then
      L1_2 = A0_2.layout
      L2_2 = {}
      L1_2.subitems = L2_2
    end
    L1_2 = table
    L1_2 = L1_2.insert
    L2_2 = A0_2.layout
    L2_2 = L2_2.subitems
    L3_2 = {}
    L3_2.layout = "ui/battle/developer.layout"
    L1_2(L2_2, L3_2)
  end
end

L19_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.create
  L3_2 = A0_2.stage_id
  L4_2 = L11_1.instance
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_left_camp
  L5_2 = A0_2.heroes_data
  L3_2(L4_2, L5_2)
  L3_2 = L2_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.battle = L3_2
end

L19_1.create_battle = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.loot_collected = 0
  A0_2.gold_value = 0
  L2_2 = A1_2.stage_id
  A0_2.stage_id = L2_2
  L2_2 = A1_2.search_item
  A0_2.search_item = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_stat_mechanics
  L2_2 = L2_2(L3_2)
  A0_2.stat_mechanics = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_heroes_data
  L4_2 = A1_2.heroes
  L5_2 = A1_2.type
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L19_1.baseclass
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
  L3_2 = L7_1
  L4_2 = A0_2.stage_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "gold_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.gold_label = L3_2
  L3_2 = L7_1
  L4_2 = A0_2.stage_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "loot_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.loot_label = L3_2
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
  L4_2 = A0_2
  L3_2 = A0_2.update_stage_progress
  L3_2(L4_2)
  L3_2 = L6_1.show_drop_down
  L4_2 = A0_2.stage_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L20_1
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.show_drop_down
  L4_2 = A0_2.stage_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "gold_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L20_1
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.show_drop_down
  L4_2 = A0_2.stage_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "loot_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L20_1
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.show_drop_down
  L4_2 = A0_2.stage_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wave_dropdown"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L20_1
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L20_1
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L20_1
  L3_2(L4_2, L5_2)
end

L19_1.present = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L19_1.is_autoplay_visible = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L19_1.is_speedup_visible = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L19_1.update = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.loot_collected
  L1_2 = L1_2 + 1
  A0_2.loot_collected = L1_2
  L1_2 = A0_2.loot_label
  L2_2 = L1_2
  L1_2 = L1_2.set_value
  L3_2 = A0_2.loot_collected
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.loot_label
  L2_2 = L1_2
  L1_2 = L1_2.animate
  L1_2(L2_2)
end

L19_1.add_chest = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.object_to_ui
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L5_1.play
  L5_2 = {}
  L5_2.modal = A0_2
  L5_2.count = 1
  L5_2.object = L2_2
  L5_2.start_pos = L3_2
  L6_2 = A0_2.loot_label
  L5_2.to_icon = L6_2
  L5_2.time = 1
  L5_2.hide_time = 0.1
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.add_chest
    L0_3(L1_3)
    L0_3 = ui_event_sound
    L1_3 = "ash_poof_01"
    L0_3(L1_3)
  end
  
  L5_2.on_end = L6_2
  L4_2(L5_2)
end

L19_1.show_drop = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.object_to_ui
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2.gold_label
  L6_2 = L5_2
  L5_2 = L5_2.get_icon_pos
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2[1]
  L7_2 = A1_2.Size
  L7_2 = L7_2.w
  L7_2 = L7_2 / 2
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 + 5
  L5_2[1] = L6_2
  L6_2 = L5_2[2]
  L6_2 = L6_2 - 6
  L5_2[2] = L6_2
  L6_2 = L5_1.play
  L7_2 = {}
  L7_2.modal = A0_2
  L7_2.count = 1
  L7_2.object = L3_2
  L7_2.start_pos = L4_2
  L7_2.end_pos = L5_2
  L7_2.time = 1
  L7_2.hide_time = 0.1
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.set_gold
    L2_3 = A0_2.gold_value
    L3_3 = A2_2
    L2_3 = L2_3 + L3_3
    L0_3(L1_3, L2_3)
    L0_3 = ui_event_sound
    L1_3 = "coin_jingle15"
    L0_3(L1_3)
  end
  
  L7_2.on_end = L8_2
  L6_2(L7_2)
end

L19_1.show_gold_drop = L21_1

function L21_1(A0_2, ...)
  local L1_2
end

L19_1.on_hide_next_wave_btn = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.gold_value = A1_2
  L2_2 = A0_2.gold_label
  L3_2 = L2_2
  L2_2 = L2_2.set_value
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.gold_label
  L3_2 = L2_2
  L2_2 = L2_2.animate
  L2_2(L3_2)
end

L19_1.set_gold = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.emmit_cast_manual_skill
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_target_position
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end

L19_1.on_hero_click = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L13_1.set_stage_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L19_1.create_command = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "number" then
    A0_2 = A0_2.stage_id
  end
  L1_2 = L3_1.stages
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = {}
    L2_2.mechanics = "campaign"
    L3_2 = L1_2.chapter_id
    L2_2.k1 = L3_2
    L3_2 = L1_2.level
    L2_2.k2 = L3_2
    L3_2 = L1_2.id
    L2_2.k3 = L3_2
    L3_2 = L11_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.team
    L3_2 = L3_2.level
    L2_2.user_level = L3_2
    L3_2 = L11_1.instance
    L3_2 = L3_2.test_group
    L2_2.test_group = L3_2
  end
  return L2_2
end

L19_1.get_stat_mechanics = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L19_1.get_stat_mechanics
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  return L1_2
end

L19_1.get_stat_data = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = L3_2
  L3_2 = L3_2.is_win
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = "battle_win"
    L6_2 = L0_1.merge
    L7_2 = L19_1.get_stat_data
    L8_2 = A1_2.stage_id
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = A0_2.battle
    L9_2 = L9_2.model
    L10_2 = L9_2
    L9_2 = L9_2.get_player_alive_count
    L9_2 = L9_2(L10_2)
    L8_2.count = L9_2
    L9_2 = math
    L9_2 = L9_2.max
    L10_2 = 1
    L11_2 = A1_2.dead_heroes
    L11_2 = 3 - L11_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.sub_type = L9_2
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L3_2 = L17_1
    L4_2 = "stage"
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.wait_close
    L4_2(L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.get_drop_resources
    L4_2 = L4_2(L5_2)
    L5_2 = next
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L4_2 = nil
    end
    L6_2 = A0_2
    L5_2 = A0_2.pop
    L7_2 = {}
    L9_2 = L3_2
    L8_2 = L3_2.get_stars
    L8_2 = L8_2(L9_2)
    L7_2.stars = L8_2
    L9_2 = L3_2
    L8_2 = L3_2.get_drop_rewards
    L8_2 = L8_2(L9_2)
    L7_2.drop_rewards = L8_2
    L7_2.drop_resources = L4_2
    L8_2 = A0_2.stage_id
    L7_2.stage_id = L8_2
    L7_2.show_current_stage = true
    L7_2.battle_type = "campaign"
    L5_2(L6_2, L7_2)
    L5_2 = L11_1.instance
    L5_2 = L5_2.tutorial
    L6_2 = L5_2
    L5_2 = L5_2.check
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = L11_1.instance
      L6_2 = L5_2
      L5_2 = L5_2.force_checker
      L7_2 = "new_hero"
      L5_2(L6_2, L7_2)
    end
  else
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = A0_2.battle
    L5_2 = L5_2.model
    L6_2 = L5_2
    L5_2 = L5_2.get_result_status_for_stats
    L7_2 = false
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.merge
    L7_2 = L19_1.get_stat_data
    L8_2 = A1_2.stage_id
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = A0_2.battle
    L9_2 = L9_2.model
    L10_2 = L9_2
    L9_2 = L9_2.get_player_alive_count
    L9_2 = L9_2(L10_2)
    L8_2.count = L9_2
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = A2_2
    L3_2 = A2_2.free
    L3_2(L4_2)
    L3_2 = true
    while L3_2 do
      L3_2 = false
      L4_2 = L16_1
      L5_2 = "stage"
      L6_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.show
      L5_2(L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.wait_close
      L5_2(L6_2)
      L5_2 = L4_2.retry
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.check_and_restart
        L5_2 = L5_2(L6_2)
        L3_2 = L5_2
      else
        L6_2 = A0_2
        L5_2 = A0_2.pop
        L5_2(L6_2)
        L5_2 = L4_2.callback
        if L5_2 then
          L5_2 = L4_2.callback
          L5_2()
        end
        L5_2 = L11_1.instance
        L5_2 = L5_2.tutorial
        L6_2 = L5_2
        L5_2 = L5_2.check
        L5_2(L6_2)
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_after_complete
  L3_2(L4_2)
end

L19_1.show_final_window = L21_1

function L21_1(A0_2)
  local L1_2
end

L19_1.check_after_complete = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "battle_start"
  L4_2 = L0_1.merge
  L5_2 = L19_1.get_stat_data
  L6_2 = A0_2.args
  L6_2 = L6_2.stage_id
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L7_2 = #L7_2
  L6_2.count = L7_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = A0_2.spent_energy
  if L1_2 then
    L1_2 = A0_2.spent_energy
    if 0 < L1_2 then
      L1_2 = application
      L1_2 = L1_2.stat
      L2_2 = L1_2
      L1_2 = L1_2.spent
      L3_2 = {}
      L3_2.currency = "energy"
      L4_2 = A0_2.spent_energy
      L3_2.amount = L4_2
      L4_2 = L19_1.get_stat_mechanics
      L5_2 = A0_2.args
      L5_2 = L5_2.stage_id
      L4_2 = L4_2(L5_2)
      L3_2.mechanics = L4_2
      L4_2 = L11_1.instance
      L4_2 = L4_2.model
      L4_2 = L4_2.user
      L4_2 = L4_2.resources
      L4_2 = L4_2.energy
      L3_2.value = L4_2
      L1_2(L2_2, L3_2)
    end
  end
end

L19_1.send_start_stat = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L11_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.stages
  L2_2 = A0_2.stage_id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_energy_cost
  L2_2 = L2_2(L3_2)
  L3_2 = L11_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L11_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_energy
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 <= L4_2 then
    L5_2 = L18_1
    L6_2 = "campaign"
    L7_2 = {}
    L8_2 = A0_2.stage_id
    L7_2.stage_id = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.wait_close
    L6_2(L7_2)
    L6_2 = L5_2.accepted
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.get_selected_list
      L6_2 = L6_2(L7_2)
      L7_2 = L13_1.start_stage_battle
      L8_2 = {}
      L9_2 = A0_2.stage_id
      L8_2.stage_id = L9_2
      L8_2.heroes = L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = L11_1.instance
      L9_2 = L8_2
      L8_2 = L8_2.execute
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = L19_1.send_start_stat
        L9_2 = L7_2
        L8_2(L9_2)
        L9_2 = A0_2
        L8_2 = A0_2.pop
        L8_2(L9_2)
        L8_2 = L9_1
        L9_2 = L8_2
        L8_2 = L8_2.present
        L10_2 = "StageBattleScene"
        L11_2 = {}
        L12_2 = A0_2.stage_id
        L11_2.stage_id = L12_2
        L11_2.heroes = L6_2
        L11_2.type = "campaign"
        L12_2 = A0_2.search_item
        L11_2.search_item = L12_2
        L8_2(L9_2, L10_2, L11_2)
        return
      else
        L8_2 = log
        L8_2 = L8_2.info
        L9_2 = "failed start stage"
        L8_2(L9_2)
      end
    else
      L6_2 = L5_2.back_pressed
      if L6_2 then
        L6_2 = true
        return L6_2
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.pop
    L6_2(L7_2)
  else
    L5_2 = L0_1.create_signal
    L5_2 = L5_2()
    L6_2 = L4_1.add_energy
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2.not_enough_energy_to_retry
    L7_2.text = L8_2
    
    function L8_2()
      local L0_3, L1_3
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.Emmit
      L0_3(L1_3)
    end
    
    L7_2.wait_callback = L8_2
    
    function L8_2()
      local L0_3, L1_3
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.Emmit
      L0_3(L1_3)
    end
    
    L7_2.fail_callback = L8_2
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.Wait
    L6_2(L7_2)
    L6_2 = true
    return L6_2
  end
end

L19_1.check_and_restart = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_log
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.copy
  L4_2 = L2_2.heroes
  L3_2 = L3_2(L4_2)
  A1_2.heroes = L3_2
  A1_2.log = L2_2
  A1_2.dead_heroes = 0
  L3_2 = ipairs
  L4_2 = A1_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_unit_model
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.exp
    L7_2.old_exp = L9_2
    L9_2 = L8_2.level
    L7_2.old_level = L9_2
    L9_2 = L7_2.is_dead
    if L9_2 then
      L9_2 = A1_2.dead_heroes
      L9_2 = L9_2 + 1
      A1_2.dead_heroes = L9_2
    end
  end
end

L19_1.fill_heroes = L21_1

function L21_1(A0_2, A1_2, A2_2)
end

L19_1.fill_end_battle_data = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = L11_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gold
  A1_2.old_gold = L2_2
  L2_2 = L11_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  A1_2.old_level = L2_2
  L2_2 = L11_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.exp
  A1_2.old_exp = L2_2
end

L19_1.fill_end_battle_prev_data = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2.type
  L4_2 = L10_1.unit_type
  L4_2 = L4_2.hero
  if L3_2 == L4_2 then
    L3_2 = L3_1.hero_levels
    L3_2 = L3_2.by_level
    L3_2 = L3_2[A2_2]
    L3_2 = L3_2.exp
    return L3_2
  else
    L3_2 = A1_2.type
    L4_2 = L10_1.unit_type
    L4_2 = L4_2.pet
    if L3_2 == L4_2 then
      L3_2 = L3_1.pets_levels
      L3_2 = L3_2.by_level
      L3_2 = L3_2[A2_2]
      L3_2 = L3_2.exp
      return L3_2
    end
  end
end

L19_1.get_unit_exp = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = {}
  L2_2 = {}
  L1_2.heroes = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_end_battle_prev_data
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_heroes
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = L1_2.log
  L3_2 = {}
  L4_2 = L2_2.seed
  L3_2.seed = L4_2
  L4_2 = A0_2.stage_id
  L3_2.stage_id = L4_2
  L3_2.log = L2_2
  L4_2 = L2_2.result
  L3_2.result_code = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.create_command
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L11_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
  else
    L6_2 = _G
    L6_2 = L6_2.log
    L6_2 = L6_2.info
    L7_2 = "failed set_stage_battle_result"
    L6_2(L7_2)
  end
  L6_2 = L11_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L1_2.level = L6_2
  L6_2 = L11_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.exp
  L1_2.exp = L6_2
  L6_2 = L11_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gold
  L1_2.gold = L6_2
  L6_2 = L4_2.collected_money
  if not L6_2 then
    L6_2 = 0
  end
  L1_2.add_gold = L6_2
  L6_2 = L1_2.level
  L7_2 = L1_2.old_level
  L6_2 = L6_2 - L7_2
  L1_2.add_level = L6_2
  L6_2 = L4_2.add_exp
  if not L6_2 then
    L6_2 = 0
  end
  L1_2.add_exp = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.fill_end_battle_data
  L8_2 = L1_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = L1_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    if L11_2 ~= nil then
      L11_2 = L10_2.type
      L12_2 = L10_1.unit_type
      L12_2 = L12_2.mercenary
      if L11_2 == L12_2 then
        goto lbl_114
      end
    end
    L12_2 = A0_2
    L11_2 = A0_2.get_unit_model
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2.exp
    L13_2 = L10_2.old_exp
    L12_2 = L12_2 - L13_2
    L10_2.add_exp = L12_2
    L12_2 = L11_2.level
    L13_2 = L10_2.old_level
    L12_2 = L12_2 - L13_2
    L10_2.add_level = L12_2
    L12_2 = L11_2.level
    L10_2.level = L12_2
    L12_2 = L10_2.add_level
    if 0 < L12_2 then
      L12_2 = L10_2.old_level
      L13_2 = L10_2.level
      L13_2 = L13_2 - 1
      L14_2 = 1
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = L10_2.add_exp
        L18_2 = A0_2
        L17_2 = A0_2.get_unit_exp
        L19_2 = L10_2
        L20_2 = L15_2
        L17_2 = L17_2(L18_2, L19_2, L20_2)
        L16_2 = L16_2 + L17_2
        L10_2.add_exp = L16_2
      end
    end
    L12_2 = L11_2.exp
    L10_2.exp = L12_2
    goto lbl_116
    ::lbl_114::
    L10_2.add_exp = 0
    L10_2.add_level = 0
    ::lbl_116::
  end
  L6_2 = L12_1.combine_rewards
  L7_2 = {}
  L8_2 = L4_2.collected_loot
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L1_2.loot = L6_2
  L6_2 = L2_2.result
  L7_2 = L10_1.battle_result_code
  L7_2 = L7_2.win
  if L6_2 == L7_2 then
    L6_2 = _G
    L6_2 = L6_2.log
    L6_2 = L6_2.debug
    L7_2 = "loot:"
    L8_2 = L1_2.loot
    L6_2(L7_2, L8_2)
    L6_2 = L1_2.add_gold
    if 0 < L6_2 then
      L6_2 = application
      L6_2 = L6_2.stat
      L7_2 = L6_2
      L6_2 = L6_2.receive
      L8_2 = {}
      L8_2.currency = "gold"
      L9_2 = L1_2.add_gold
      L8_2.amount = L9_2
      L9_2 = A0_2.stat_mechanics
      L8_2.mechanics = L9_2
      L9_2 = L11_1.instance
      L9_2 = L9_2.model
      L9_2 = L9_2.user
      L9_2 = L9_2.resources
      L9_2 = L9_2.gold
      L8_2.value = L9_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = L1_2.add_exp
    if 0 < L6_2 then
      L6_2 = application
      L6_2 = L6_2.stat
      L7_2 = L6_2
      L6_2 = L6_2.receive
      L8_2 = {}
      L8_2.currency = "exp"
      L9_2 = L1_2.add_exp
      L8_2.amount = L9_2
      L9_2 = A0_2.stat_mechanics
      L8_2.mechanics = L9_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = L12_1.stat_rewards
    L7_2 = L1_2.loot
    L8_2 = A0_2.stat_mechanics
    L6_2(L7_2, L8_2)
  end
  L1_2.log = L2_2
  L6_2 = A0_2.stage_id
  L1_2.stage_id = L6_2
  L6_2 = A0_2.search_item
  L1_2.search_item = L6_2
  L6_2 = L14_1.has_modifier
  L7_2 = L11_1.instance
  L8_2 = "campaign_exp"
  L9_2 = L11_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L9_2(L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L1_2.exp_modifiers = L6_2
  L6_2 = L15_1.send_gameplay_event
  if L6_2 then
    L6_2 = L15_1.send_gameplay_event
    L7_2 = "stop"
    L6_2(L7_2)
  end
  L6_2 = application
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L2_2.result
    L1_3 = L10_1.battle_result_code
    L1_3 = L1_3.cancel
    if L0_3 ~= L1_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_final_window
      L2_3 = L1_2
      L3_3 = L5_2
      L0_3(L1_3, L2_3, L3_3)
    else
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.send_stat_cancel
      L2_3 = L1_2
      L0_3(L1_3, L2_3)
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.free
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.pop
      L0_3(L1_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L19_1.on_complete = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "battle_backtrack"
  L5_2 = L0_1.merge
  L6_2 = L19_1.get_stat_data
  L7_2 = A1_2.stage_id
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L9_2 = L8_2
  L8_2 = L8_2.get_player_alive_count
  L8_2 = L8_2(L9_2)
  L7_2.count = L8_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end

L19_1.send_stat_cancel = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.settings
  L1_2 = L1_2.auto_start_available
  if not L1_2 then
    L1_2 = L11_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.check_area_unlock
    L3_2 = "autoplay"
    L1_2 = L1_2(L2_2, L3_2)
  end
  return L1_2
end

L19_1.is_autoplay_available = L21_1
return L19_1
