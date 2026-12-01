local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.depths_chaos_normal_battle_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_tutorial.normal_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "isometric_battle.tutorial.normal_battle"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "tutorial.tutorial_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_label"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.edge_show"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "scenes.stage_battle_scene"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "IsometricTutorialNormalBS"
L12_1.allow_pause_battle = true
L13_1 = L11_1.show_drop
L12_1.show_drop = L13_1
L13_1 = L11_1.show_gold_drop
L12_1.show_gold_drop = L13_1
L13_1 = L11_1.set_gold
L12_1.set_gold = L13_1
L13_1 = L11_1.add_chest
L12_1.add_chest = L13_1
L13_1 = "isometric_tutorial"
L14_1 = 1
L15_1 = {}

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = L13_1
  L1_2[1] = L2_2
  A0_2.stat_mechanics = L1_2
  A0_2.profile_field = "isometric_tutorial"
end

L12_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.create
  L2_2 = A0_2._data
  L3_2 = L2_1.instance
  L4_2 = A0_2.include_tutor
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L2_2 = "bg_ch_1_st_1"
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A0_2._data
  L5_2 = L5_2.opponent
  L5_2 = L5_2.battle_def
  L5_2 = L5_2.waves
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L2_2 = L8_2.bg
    L3_2 = L8_2.anim_bg
    break
  end
  L4_2 = L5_1
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.battle = L4_2
end

L12_1.create_battle = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L2_2 = require
      L3_2 = "isometric_battle.tutorial.world_change"
      L2_2 = L2_2(L3_2)
      L3_2 = L2_2.restart
      L3_2()
      return
    end
  end
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.process_events = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.scene_type
  A0_2.scene_type = L2_2
  L2_2 = A1_2.include_tutor
  A0_2.include_tutor = L2_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "gold_label"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = A0_2.stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "loot_label"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = L10_1.show_drop_down
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "gold_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L14_1
  L2_2(L3_2, L4_2)
  L2_2 = L10_1.show_drop_down
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loot_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L14_1
  L2_2(L3_2, L4_2)
  L2_2 = L9_1
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "gold_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.gold_label = L2_2
  L2_2 = L9_1
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loot_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.loot_label = L2_2
end

L12_1.present = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2._data
  L1_2 = L1_2.opponent
  L1_2 = L1_2.battle_id
  L1_2 = 1 < L1_2
  return L1_2
end

L12_1.is_autoplay_visible = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L12_1.is_speedup_visible = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.heroes
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L2_2[L6_2] = L8_2
  end
  L3_2 = {}
  L4_2 = A0_2._data
  L4_2 = L4_2.parent_battle
  if L4_2 then
    L4_2 = A0_2._data
    L4_2 = L4_2.parent_battle
    L4_2 = L4_2.model
    if L4_2 then
      L4_2 = A0_2._data
      L4_2 = L4_2.parent_battle
      L4_2 = L4_2.model
      L5_2 = L4_2
      L4_2 = L4_2.get_data_to_store
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
    end
  end
  L4_2 = A1_2.result_code
  L5_2 = L6_1.battle_result_code
  L5_2 = L5_2.win
  L4_2 = L4_2 == L5_2
  L5_2 = A0_2._data
  L5_2 = L5_2.opponent
  L5_2 = L5_2.battle_unit
  L6_2 = nil
  if L4_2 and L5_2 then
    L7_2 = L5_2.proto
    L7_2 = L7_2.island_id
    if L7_2 then
      L7_2 = L5_2.proto
      L7_2 = L7_2.island_id
      L8_2 = nil
      L9_2 = ipairs
      L10_2 = L3_2.killed_battle_monsters
      if not L10_2 then
        L10_2 = {}
      end
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L13_2.island_id
        if L14_2 == L7_2 then
          L8_2 = L13_2.units
        end
      end
      if not L8_2 then
        L9_2 = L3_2.killed_battle_monsters
        if not L9_2 then
          L9_2 = {}
          L3_2.killed_battle_monsters = L9_2
        end
        L9_2 = {}
        L8_2 = L9_2
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2.killed_battle_monsters
        L11_2 = {}
        L11_2.island_id = L7_2
        L11_2.units = L8_2
        L9_2(L10_2, L11_2)
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L8_2
      L11_2 = L5_2.proto
      L11_2 = L11_2.config_id
      L9_2(L10_2, L11_2)
      L6_2 = L5_2.opponent_unit
      if L6_2 then
        L9_2 = L6_2.proto
        L9_2 = L9_2.config_id
        if L9_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L8_2
          L11_2 = L6_2.proto
          L11_2 = L11_2.config_id
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  L7_2 = {}
  L7_2.type = "normal_battle_complete"
  L8_2 = A1_2.battle_id
  L7_2.battle_id = L8_2
  L8_2 = A1_2.result_code
  L7_2.result_code = L8_2
  L8_2 = L3_2.hp
  L7_2.hp = L8_2
  L7_2.heroes = L2_2
  L8_2 = L3_2.killed_monsters
  L7_2.killed_monsters = L8_2
  L8_2 = L3_2.killed_battle_monsters
  L7_2.killed_battle_monsters = L8_2
  L8_2 = L3_2.chests_collected
  L7_2.chests_collected = L8_2
  L8_2 = A1_2.include_tutor
  L8_2 = L8_2 == "tutor_pack"
  L7_2.tutor_pack = L8_2
  L8_2 = A1_2.include_tutor
  L8_2 = L8_2 == "tutor_quest"
  L7_2.tutor_quest = L8_2
  if L4_2 and L5_2 then
    L8_2 = L5_2.tutor_progress_step
    if L8_2 then
      L8_2 = L5_2.tutor_progress_step
      L7_2.step = L8_2
    end
  end
  L8_2 = nil
  L9_2 = A0_2.scene_type
  if L9_2 == "isometric_quest" then
    L9_2 = L5_2.config
    L9_2 = L9_2.quest_id
    if L9_2 then
      L9_2 = {}
      L10_2 = L5_2.config
      L10_2 = L10_2.quest_id
      L9_2.id = L10_2
      L10_2 = L5_2.config
      L10_2 = L10_2.quest_progress
      L9_2.progress = L10_2
      L7_2.attach_quest = L9_2
    end
    L9_2 = L2_1.instance
    L9_2 = L9_2.isometric_tutorial
    L10_2 = L9_2
    L9_2 = L9_2.create_quest_battle_end_command
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  else
    L9_2 = L2_1.instance
    L9_2 = L9_2.isometric_tutorial
    L10_2 = L9_2
    L9_2 = L9_2.create_normal_battle_end_command
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  end
  return L8_2
end

L12_1.create_complete_command = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L2_1.instance
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_log
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.copy
  L5_2 = L3_2.heroes
  L4_2 = L4_2(L5_2)
  A1_2.heroes = L4_2
  L4_2 = L3_2.result
  A1_2.result_code = L4_2
  L4_2 = A0_2.battle
  L4_2 = L4_2.model
  L4_2 = L4_2.battle_id
  A1_2.battle_id = L4_2
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_team_level
  L4_2 = L4_2(L5_2)
  A1_2.level = L4_2
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_exp
  L4_2 = L4_2(L5_2)
  A1_2.exp = L4_2
  L4_2 = A0_2.battle
  L4_2 = L4_2.model
  L4_2 = L4_2.include_tutor
  A1_2.include_tutor = L4_2
  A1_2.dead_heroes = 0
  L4_2 = ipairs
  L5_2 = A1_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_unit_model
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.type
    if L10_2 then
      L10_2 = L8_2.type
      L11_2 = L6_1.unit_type
      L11_2 = L11_2.mercenary
      if L10_2 == L11_2 then
        L10_2 = L8_2.exp
        L8_2.old_exp = L10_2
        L10_2 = L8_2.level
        L8_2.old_level = L10_2
        L8_2.is_max_exp = true
    end
    else
      L10_2 = L9_2.exp
      L8_2.old_exp = L10_2
      L10_2 = L9_2.level
      L8_2.old_level = L10_2
    end
    L10_2 = L8_2.is_dead
    if L10_2 then
      L10_2 = A1_2.dead_heroes
      L10_2 = L10_2 + 1
      A1_2.dead_heroes = L10_2
    end
  end
  L4_2 = A0_2._data
  L4_2 = L4_2.parent_battle
  if L4_2 then
    L5_2 = L4_2.main_unit
    if L5_2 then
      L5_2 = L4_2.main_unit
      L5_2 = L5_2.sp
      A1_2.main_hp = L5_2
    end
  end
end

L12_1.fill_heroes = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.stage_gui
  L1_2.enabled = false
  L1_2 = L2_1.instance
  L2_2 = A0_2._data
  L2_2 = L2_2.parent_battle
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L0_3 = {}
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_heroes
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = nil
    L2_3 = nil
    L3_3 = L0_3.result_code
    if L3_3 then
      L3_3 = L6_1.battle_result_code
      L3_3 = L3_3._tostring
      L4_3 = L0_3.result_code
      L3_3 = L3_3[L4_3]
      if L3_3 then
        goto lbl_17
      end
    end
    L3_3 = "cancel"
    ::lbl_17::
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.create_complete_command
    L6_3 = L0_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L1_2
    L6_3 = L5_3
    L5_3 = L5_3.execute_drop
    L7_3 = L4_3
    L5_3 = L5_3(L6_3, L7_3)
    if L5_3 then
      L6_3 = L4_3.battle_result
      if L6_3 then
        L6_3 = {}
        L0_3.loot = L6_3
        L6_3 = ipairs
        L7_3 = L4_3.battle_result
        L7_3 = L7_3.loot
        if not L7_3 then
          L7_3 = {}
        end
        L6_3, L7_3, L8_3 = L6_3(L7_3)
        for L9_3, L10_3 in L6_3, L7_3, L8_3 do
          L11_3 = L0_3.loot
          L12_3 = {}
          L13_3 = L10_3.id
          L12_3.id = L13_3
          L13_3 = L10_3.type
          L12_3.type = L13_3
          L13_3 = L10_3.amount
          L12_3.amount = L13_3
          L11_3[L9_3] = L12_3
        end
        L6_3 = {}
        L7_3 = A0_2._data
        L7_3 = L7_3.opponent
        L7_3 = L7_3.battle_unit
        L6_3.unit_to_kill = L7_3
        L7_3 = L4_3.attach_quest
        L6_3.attach_quest = L7_3
        L1_3 = L6_3
        L6_3 = {}
        L7_3 = A0_2._data
        L7_3 = L7_3.opponent
        L7_3 = L7_3.battle_unit
        L6_3.unit = L7_3
        L6_3.drop = L5_3
        L7_3 = L0_3.loot
        L6_3.loot = L7_3
        L2_3 = L6_3
      else
        L6_3 = {}
        L7_3 = A0_2._data
        L7_3 = L7_3.opponent
        L7_3 = L7_3.battle_unit
        L6_3.unit_to_win = L7_3
        L1_3 = L6_3
      end
    else
      L6_3 = {}
      L7_3 = A0_2._data
      L7_3 = L7_3.opponent
      L7_3 = L7_3.battle_unit
      L6_3.unit_to_win = L7_3
      L1_3 = L6_3
    end
    L6_3 = require
    L7_3 = "tutorial.isometric.base"
    L6_3 = L6_3(L7_3)
    L7_3 = A0_2._data
    L7_3 = L7_3.opponent
    L7_3 = L7_3.battle_unit
    L8_3 = L7_3.proto
    L8_3 = L8_3.island_id
    L9_3 = A0_2.scene_type
    if L9_3 == "isometric_quest" then
      L9_3 = "battle_"
      L10_3 = L3_3
      L9_3 = L9_3 .. L10_3
      L10_3 = L7_3.config
      L10_3 = L10_3.quest_id
      if L10_3 then
        L10_3 = application
        L10_3 = L10_3.stat
        L11_3 = L10_3
        L10_3 = L10_3.send_event
        L12_3 = L9_3
        L13_3 = {}
        L14_3 = "star_quest"
        L15_3 = L7_3.config
        L15_3 = L15_3.quest_progress
        L13_3.k1 = L15_3
        L13_3[1] = L14_3
        L10_3(L11_3, L12_3, L13_3)
      else
        L10_3 = application
        L10_3 = L10_3.stat
        L11_3 = L10_3
        L10_3 = L10_3.send_event
        L12_3 = L9_3
        L13_3 = {}
        L14_3 = "isometric_quest"
        L15_3 = tostring
        L16_3 = L8_3
        L15_3 = L15_3(L16_3)
        L13_3.k1 = L15_3
        L13_3[1] = L14_3
        L10_3(L11_3, L12_3, L13_3)
      end
    else
      L9_3 = L7_3.plot_battle
      if L9_3 then
        L9_3 = L6_3.send_stat_event
        L10_3 = {}
        L11_3 = tostring
        L12_3 = L8_3
        L11_3 = L11_3(L12_3)
        L10_3.k1 = L11_3
        L10_3.k2 = L3_3
        L9_3(L10_3)
      else
        L9_3 = tostring
        L10_3 = L8_3
        L9_3 = L9_3(L10_3)
        L10_3 = "_1"
        L9_3 = L9_3 .. L10_3
        L10_3 = L6_3.send_stat_event
        L11_3 = {}
        L11_3.k1 = L9_3
        L11_3.k2 = L3_3
        L10_3(L11_3)
      end
    end
    L9_3 = L3_1
    L10_3 = L9_3
    L9_3 = L9_3.pop_current
    L11_3 = {}
    L12_3 = A0_2._data
    L12_3 = L12_3.point_id
    L11_3.point_id = L12_3
    L12_3 = L2_2
    L11_3.battle = L12_3
    L11_3.apply_result = L1_3
    L11_3.battle_drop_rewards = L2_3
    L9_3(L10_3, L11_3)
    L9_3 = L0_3.result_code
    L10_3 = L6_1.battle_result_code
    L10_3 = L10_3.lose
    if L9_3 == L10_3 then
      L9_3 = L2_2
      if L9_3 then
        L9_3 = require
        L10_3 = "tutorial.isometric.base"
        L9_3 = L9_3(L10_3)
        L10_3 = L9_3.show_upgrade_hint_after_loss
        L11_3 = L2_2
        L12_3 = L3_1
        L10_3(L11_3, L12_3)
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L12_1.on_complete = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2.type
  L4_2 = L6_1.unit_type
  L4_2 = L4_2.hero
  if L3_2 == L4_2 then
    L3_2 = L7_1.hero_levels
    L3_2 = L3_2.by_level
    L3_2 = L3_2[A2_2]
    L3_2 = L3_2.exp
    return L3_2
  else
    L3_2 = A1_2.type
    L4_2 = L6_1.unit_type
    L4_2 = L4_2.pet
    if L3_2 == L4_2 then
      L3_2 = L7_1.pets_levels
      L3_2 = L3_2.by_level
      L3_2 = L3_2[A2_2]
      L3_2 = L3_2.exp
      return L3_2
    end
  end
end

L12_1.get_unit_exp = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2._data
  L1_2 = L1_2.opponent
  L1_2 = L1_2.battle_id
  L1_2 = 1 < L1_2
  return L1_2
end

L12_1.is_autoplay_available = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L12_1.allow_cancel_battle = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup_bottom
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/tutorial/use_skill_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.gui
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup_bottom = L3_2
    L3_2 = A0_2.popup_bottom
    L3_2 = L3_2.widget
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "descr"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.setProperty
    L6_2 = "WordWrap"
    L7_2 = "true"
    L4_2(L5_2, L6_2, L7_2)
  end
  L3_2 = assert
  L5_2 = A0_2
  L4_2 = A0_2.find_hero_button
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "not found button "
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2._layout
  L4_2 = A0_2.popup_bottom
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = L3_2
  L7_2 = L0_1.format
  L8_2 = A1_2
  L7_2, L8_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.popup_bottom
  A0_2.active_popup = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L3_2.absoluteRect
    return L0_3
  end
  
  A0_2.active_popup_align = L4_2
end

L12_1.show_popup_bottom = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.popup_bottom
  if not L4_2 then
    L4_2 = L8_1
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/tutorial/use_skill_popup.layout"
    L8_2 = ""
    L9_2 = A0_2.gui
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L4_2 = L4_2(L5_2)
    A0_2.popup_bottom = L4_2
    L4_2 = A0_2.popup_bottom
    L4_2 = L4_2.widget
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.setProperty
    L7_2 = "WordWrap"
    L8_2 = "true"
    L5_2(L6_2, L7_2, L8_2)
  end
  L4_2 = A0_2.popup_bottom
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = L3_2
  L7_2 = L0_1.format
  L8_2 = A1_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = A0_2.popup_bottom
  A0_2.active_popup = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L3_2.absoluteRect
    return L0_3
  end
  
  A0_2.active_popup_align = L4_2
  return L3_2
end

L12_1.show_button_popup = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.active_popup
  if L1_2 then
    L1_2 = A0_2.active_popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
    A0_2.active_popup = nil
  end
end

L12_1.hide_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.heroes_buttons
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 then
      L6_2 = L5_2._hero
      if L6_2 then
        L6_2 = L5_2._hero
        L6_2 = L6_2.model
        if L6_2 then
          L6_2 = L5_2._state
          if L6_2 == "can_cast" then
            L6_2 = L5_2._hero
            L6_2 = L6_2.model
            return L6_2
          end
        end
      end
    end
  end
  L1_2 = nil
  return L1_2
end

L12_1.find_unit_for_ult_cast = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.battle
  L4_2 = L4_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.model
    L8_2 = L8_2.self_camp
    if L8_2 == A1_2 then
      L8_2 = L7_2.model
      L9_2 = L8_2
      L8_2 = L8_2.is_pet
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = L7_2.model
        L8_2 = L8_2.proto
        L8_2 = L8_2.is_hidden
        if not L8_2 then
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L2_2
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.def
    L2_3 = L2_3.basic_skill
    L2_3 = L2_3.max_range
    L3_3 = A1_3.def
    L3_3 = L3_3.basic_skill
    L3_3 = L3_3.max_range
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L12_1.get_sorted_heroes = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.heroes_buttons
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.heroes_buttons
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.destroy
      L6_2(L7_2)
    end
  end
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.setup_heroes_buttons
  L3_2 = A0_2
  L2_2(L3_2)
end

L12_1.setup_heroes_buttons = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.top
  L15_1.heroes = L3_2
  L3_2 = L2_2.top
  L15_1.heroes_bg = L3_2
  L3_2 = L10_1.hide_down
  L4_2 = L1_2
  L5_2 = L14_1
  L3_2(L4_2, L5_2)
  L3_2 = L10_1.hide_down
  L4_2 = L2_2
  L5_2 = L14_1
  L3_2(L4_2, L5_2)
  L3_2 = L0_1.pause
  L4_2 = L14_1
  L3_2(L4_2)
end

L12_1.drop_down_heroes = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L15_1
  if L3_2 then
    L3_2 = L15_1.heroes
    if L3_2 then
      L3_2 = MyGUI
      L3_2 = L3_2.IntPoint
      L4_2 = L1_2.left
      L5_2 = L15_1.heroes
      L3_2 = L3_2(L4_2, L5_2)
      L1_2.position = L3_2
    end
  end
  L3_2 = L15_1
  if L3_2 then
    L3_2 = L15_1.heroes_bg
    if L3_2 then
      L3_2 = MyGUI
      L3_2 = L3_2.IntPoint
      L4_2 = L2_2.left
      L5_2 = L15_1.heroes_bg
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.position = L3_2
    end
  end
  L3_2 = {}
  L15_1 = L3_2
  L3_2 = L10_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L14_1
  L3_2(L4_2, L5_2)
  L3_2 = L10_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L14_1
  L3_2(L4_2, L5_2)
end

L12_1.drop_up_heroes = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.active_popup_align
  if L1_2 then
    L1_2 = A0_2.active_popup
    if L1_2 then
      L1_2 = A0_2.active_popup
      L2_2 = L1_2
      L1_2 = L1_2.realign
      L3_2 = A0_2.active_popup_align
      L3_2 = L3_2()
      L1_2(L2_2, L3_2)
    end
  end
end

L12_1.on_screen_resize = L16_1
return L12_1
