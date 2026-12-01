local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.isometric.quests.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.isometric_battle.engine"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.quest_def
  L2_2 = A0_2._quest_model
  L2_2 = L2_2.step
  L3_2 = L1_2.line_quest
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    A0_2._active = false
  end
  if not L3_2 then
    A0_2._active = false
  end
  L4_2 = {}
  L5_2 = L1_2.person_id
  L4_2.id = L5_2
  L5_2 = L1_2.person_island
  L4_2.island_id = L5_2
  L5_2 = L1_2.person_position
  L4_2.position = L5_2
  L5_2 = L1_2.person_size_mod
  L4_2.size_mod = L5_2
  L4_2.is_quest_person = true
  A0_2.person = L4_2
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_extra_data
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    A0_2._active = false
    return
  end
  L5_2 = {}
  L6_2 = L4_2.unit_id
  L5_2.id = L6_2
  L6_2 = L3_2.target_island
  L5_2.island_id = L6_2
  L6_2 = L3_2.target_position
  L5_2.position = L6_2
  L5_2.quest = A0_2
  L6_2 = L4_2.runes
  L5_2.runes = L6_2
  A0_2.target = L5_2
  L5_2 = {}
  A0_2.runes = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_runes_data
  L5_2(L6_2)
end

L6_1.preload_quest_data = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._active
  if not L1_2 then
    return
  end
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3
    L0_3 = L6_1.wait_quest_scene
    L0_3()
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_quest_scene
    L2_3 = L2_1.current_scene
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.runes_data
    L0_3 = L0_3.win
    if L0_3 == 0 then
      while true do
        L0_3 = A0_2.runes_data
        L0_3 = L0_3.win
        if not (L0_3 < 1) then
          break
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
      end
      L0_3 = L0_1.pause
      L1_3 = 0.5
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.play_battle_dialog
      L0_3(L1_3)
    end
    while true do
      L0_3 = A0_2.runes
      L0_3 = #L0_3
      if not (L0_3 < 1) then
        L0_3 = A0_2.runes_data
        L0_3 = L0_3.win
        L1_3 = A0_2.runes
        L1_3 = #L1_3
        if not (L0_3 < L1_3) then
          break
        end
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    while true do
      L0_3 = A0_2._quest_model
      L0_3 = L0_3.state
      L1_3 = L4_1.quest_state
      L1_3 = L1_3.taken
      if L0_3 == L1_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = L6_1.wait_quest_scene
    L0_3()
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.play_complete_dialog
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.complete
    L0_3(L1_3)
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._play_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._play_thread
  L1_2(L2_2, L3_2)
end

L6_1.start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.battle
  if L2_2 then
    L3_2 = L2_2.model
    if L3_2 then
      L3_2 = 7
      L4_2 = L2_2.model
      L5_2 = L4_2
      L4_2 = L4_2.add_battle_task_point
      L6_2 = {}
      L6_2.island_id = L3_2
      L7_2 = {}
      L8_2 = 10
      L9_2 = 22
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2.position = L7_2
      L6_2.size_mod = 1.5
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = TRSTR
      L5_2 = L5_2["isometric_quest.star_end_task.descr"]
      L4_2._descr_key = L5_2
      L6_2 = L2_2
      L5_2 = L2_2.add_battle_task_point
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L5_2 = L6_1.activate_task
      L6_2 = L4_2
      L5_2(L6_2)
      L6_2 = L2_2
      L5_2 = L2_2.destroy_ligth_road
      L5_2(L6_2)
      L6_2 = L2_2
      L5_2 = L2_2.create_ligth_road
      L7_2 = L3_2
      L8_2 = {}
      L8_2.only_battle_unit = true
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L6_1.show_exit_task = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.add_quest_icon
  L2_2(L3_2)
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.load_quest_scene
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.battle
  L3_2 = L2_2.model
  L4_2 = A0_2.target
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.add_battle_ally_unit
    L6_2 = A0_2.target
    L4_2 = L4_2(L5_2, L6_2)
    A0_2._ally_unit = L4_2
    L6_2 = L4_2
    L5_2 = L4_2.add_effect
    L7_2 = {}
    L8_2 = L3_1.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.TitanBones_funnel
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
    L4_2._attach_quest = A0_2
    L4_2.lock_watching = true
  end
  L4_2 = L2_2.objects_map_cnt
  if L4_2 then
    L4_2 = L2_2.objects_map_cnt
    L5_2 = L4_2
    L4_2 = L4_2.init_buildings_list
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.load_runes
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_task
  L4_2(L5_2)
end

L6_1.load_quest_scene = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = nil
  L5_2 = A0_2.runes_data
  L5_2 = L5_2.battle
  if L5_2 then
    L5_2 = A0_2.runes
    L6_2 = A0_2.runes_data
    L6_2 = L6_2.battle
    L5_2 = L5_2[L6_2]
    L7_2 = L3_2
    L6_2 = L3_2.add_battle_task_point
    L8_2 = {}
    L9_2 = A0_2.target
    L9_2 = L9_2.island_id
    L8_2.island_id = L9_2
    L9_2 = L5_2.def
    L9_2 = L9_2.grid
    L8_2.position = L9_2
    L8_2.size_mod = 0.5
    L6_2 = L6_2(L7_2, L8_2)
    L4_2 = L6_2
    L6_2 = TRSTR
    L6_2 = L6_2["isometric_quest.line_star.battle_descr"]
    L4_2._descr_key = L6_2
  end
  if L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.add_battle_task_point
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = L6_1.activate_task
    L6_2 = L4_2
    L5_2(L6_2)
    A0_2.active_task = L4_2
  else
    L5_2 = L6_1.deactivate_task
    L5_2()
    A0_2.active_task = nil
    L6_2 = L1_2
    L5_2 = L1_2.set_pointer_visible_state
    L7_2 = false
    L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.update_light_road
  L5_2(L6_2)
end

L6_1.load_task = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L4_2 = L2_2
  L3_2 = L2_2.destroy_ligth_road
  L3_2(L4_2)
  L3_2 = A0_2._quest_model
  L4_2 = L3_2
  L3_2 = L3_2.is_complete
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.create_ligth_road
    L5_2 = A0_2.target
    L5_2 = L5_2.island_id
    L6_2 = {}
    L7_2 = A0_2.runes
    L6_2.runes = L7_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L6_1.update_light_road = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  A0_2.runes_data = L1_2
  L1_2 = A0_2.runes_data
  L1_2.win = 0
  L1_2 = A0_2.runes_data
  L2_2 = A0_2._quest_model
  L3_2 = L2_2
  L2_2 = L2_2.load_progress_data
  L2_2 = L2_2(L3_2)
  L1_2.progress = L2_2
  L1_2 = 1
  L2_2 = 3
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.runes_data
    L5_2 = L5_2.progress
    L5_2 = L5_2[L4_2]
    if L5_2 and L5_2 == "battle" then
      L6_2 = A0_2.runes_data
      L6_2 = L6_2.battle
      if not L6_2 then
        L6_2 = A0_2.runes_data
        L6_2.battle = L4_2
      end
      L6_2 = A0_2.runes_data
      L7_2 = A0_2.runes_data
      L7_2 = L7_2.win
      L7_2 = L7_2 + 1
      L6_2.win = L7_2
    elseif L5_2 and L5_2 == "complete" then
      L6_2 = A0_2.runes_data
      L7_2 = A0_2.runes_data
      L7_2 = L7_2.win
      L7_2 = L7_2 + 1
      L6_2.win = L7_2
    end
  end
end

L6_1.update_runes_data = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = A0_2.target
  if L4_2 then
    L4_2 = A0_2.target
    L4_2 = L4_2.runes
    L5_2 = A0_2._quest_model
    L6_2 = L5_2
    L5_2 = L5_2.is_complete
    L5_2 = L5_2(L6_2)
    L6_2 = 1
    L7_2 = 3
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L11_2 = L3_2
      L10_2 = L3_2.add_battle_rune
      L12_2 = {}
      L12_2.id = L9_2
      L13_2 = A0_2.target
      L13_2 = L13_2.island_id
      L12_2.island_id = L13_2
      L13_2 = L4_2[L9_2]
      L12_2.position = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L10_2._attach_quest = A0_2
      L12_2 = L2_2
      L11_2 = L2_2.add_battle_rune
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L11_2 = A0_2.runes
      L11_2[L9_2] = L10_2
      L11_2 = A0_2.runes_data
      L11_2 = L11_2.progress
      L11_2 = L11_2[L9_2]
      if not L11_2 then
        L11_2 = "active"
      end
      L13_2 = L10_2
      L12_2 = L10_2.set_state
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      if L11_2 == "battle" then
        L13_2 = L10_2
        L12_2 = L10_2.battle_mod_on
        L14_2 = true
        L12_2(L13_2, L14_2)
      else
        if L11_2 == "active" and L5_2 then
          L12_2 = A0_2.runes_data
          L12_2 = L12_2.battle
          if not L12_2 then
            L13_2 = L10_2
            L12_2 = L10_2.set_available
            L14_2 = L11_2
            L12_2(L13_2, L14_2)
        end
        elseif L11_2 == "complete" then
        end
      end
    end
  end
end

L6_1.load_runes = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.current_scene
  L2_2 = L6_1.is_dialog_scene
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.nearest_poi
  if L4_2 then
    L4_2 = L3_2.nearest_poi
    L5_2 = L4_2
    L4_2 = L4_2.deactivate
    L4_2(L5_2)
  end
  L4_2 = L3_2.main_hero
  L5_2 = A0_2._quest_person
  if L5_2 then
    L5_2 = A0_2._ally_unit
    if L5_2 and L4_2 then
      goto lbl_26
    end
  end
  do return end
  ::lbl_26::
  L6_2 = A0_2
  L5_2 = A0_2.start_dialog
  L7_2 = L1_2
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.stop_move
    L0_3(L1_3)
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.do_idle
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = 1
    L0_3(L1_3)
    L0_3 = L1_2.top_modal
    if L0_3 then
      L0_3 = L1_2.top_modal
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    while true do
      L0_3 = A0_2.aproved_hero
      if L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.hide_user_gui
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.set_pointer_visible_state
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = L1_2.npc_battle_dialog
    L0_3 = L0_3._top_panel
    L0_3.visible = false
    L0_3 = ipairs
    L1_3 = A0_2.runes
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L6_3 = L4_3
      L5_3 = L4_3.hide
      L5_3(L6_3)
    end
    L0_3 = L0_1.pause
    L1_3 = 1
    L0_3(L1_3)
    L2_2.tutorial_move = true
    L0_3 = L1_2.battle
    L1_3 = L0_3
    L0_3 = L0_3.move_camera_to
    L2_3 = A0_2._ally_unit
    L2_3 = L2_3.position
    L3_3 = 0.5
    L4_3 = L6_1.ease_in_out
    L0_3(L1_3, L2_3, L3_3, L4_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_target_unit_modal
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2._ally_unit
    L2_3 = L1_3
    L1_3 = L1_3.remove_all_effects
    L1_3(L2_3)
    L1_3 = L0_1.pause
    L2_3 = 1
    L1_3(L2_3)
    L1_3 = L1_2.npc_popup
    L2_3 = A0_2._ally_unit
    L1_2.speeker = L2_3
    L3_3 = L1_3
    L2_3 = L1_3.set_align
    L4_3 = "left"
    L2_3(L3_3, L4_3)
    L2_3 = L1_2.speeker
    L3_3 = L2_3
    L2_3 = L2_3.show_tutor_popup
    L4_3 = L1_3
    L5_3 = TRSTR
    L5_3 = L5_3["isometric_quest.line_star.dialog_3"]
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L0_1.pause
    L3_3 = 2.5
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.hide
    L2_3(L3_3)
    L2_3 = L4_2
    L1_2.speeker = L2_3
    L3_3 = L1_3
    L2_3 = L1_3.set_align
    L4_3 = "right"
    L2_3(L3_3, L4_3)
    L2_3 = L1_2.speeker
    L3_3 = L2_3
    L2_3 = L2_3.show_tutor_popup
    L4_3 = L1_3
    L5_3 = TRSTR
    L5_3 = L5_3["isometric_quest.line_star.dialog_4"]
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L0_1.pause
    L3_3 = 2.5
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.hide
    L2_3(L3_3)
    L2_3 = A0_2._ally_unit
    L1_2.speeker = L2_3
    L3_3 = L1_3
    L2_3 = L1_3.set_align
    L4_3 = "left"
    L2_3(L3_3, L4_3)
    L2_3 = L1_2.speeker
    L3_3 = L2_3
    L2_3 = L2_3.show_tutor_popup
    L4_3 = L1_3
    L5_3 = TRSTR
    L5_3 = L5_3["isometric_quest.line_star.dialog_5"]
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L0_1.pause
    L3_3 = 2.5
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.hide
    L2_3(L3_3)
    L2_3 = L4_2
    L1_2.speeker = L2_3
    L3_3 = L1_3
    L2_3 = L1_3.set_align
    L4_3 = "right"
    L2_3(L3_3, L4_3)
    L2_3 = L1_2.speeker
    L3_3 = L2_3
    L2_3 = L2_3.show_tutor_popup
    L4_3 = L1_3
    L5_3 = TRSTR
    L5_3 = L5_3["isometric_quest.line_star.dialog_6"]
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L0_1.pause
    L3_3 = 2.5
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.hide
    L2_3(L3_3)
    L2_3 = A0_2.had_aproved_hero
    if not L2_3 then
      L2_3 = require
      L3_3 = "window.new_hero_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = require
      L4_3 = "client.context"
      L3_3 = L3_3(L4_3)
      L3_3 = L3_3.instance
      L4_3 = L3_3.model
      L4_3 = L4_3.heroes
      L5_3 = A0_2.aproved_hero
      L4_3 = L4_3[L5_3]
      L5_3 = L4_3
      L4_3 = L4_3.dump
      L4_3 = L4_3(L5_3)
      L5_3 = L2_3
      L6_3 = L4_3
      L7_3 = true
      L5_3 = L5_3(L6_3, L7_3)
      L7_3 = L5_3
      L6_3 = L5_3.show
      L6_3(L7_3)
      L7_3 = L5_3
      L6_3 = L5_3.wait_close
      L6_3(L7_3)
    end
    L2_3 = A0_2.cmd_rewards
    if L2_3 then
      L2_3 = A0_2.cmd_rewards
      L2_3 = L2_3[1]
      if L2_3 then
        L2_3 = {}
        L3_3 = application
        L3_3 = L3_3.size
        L3_3 = L3_3.rect
        L3_3 = L3_3.w
        L3_3 = L3_3 * 0.5
        L4_3 = application
        L4_3 = L4_3.size
        L4_3 = L4_3.rect
        L4_3 = L4_3.h
        L4_3 = L4_3 * 0.5
        L2_3[1] = L3_3
        L2_3[2] = L4_3
        L3_3 = {}
        L3_3.scale = 0.5
        L3_3.chest_pos = L2_3
        L3_3.type = "legend"
        L3_3.resource_name = ""
        L3_3.league = 1
        L4_3 = "gold"
        L5_3 = 0
        L6_3 = ipairs
        L7_3 = A0_2.cmd_rewards
        L6_3, L7_3, L8_3 = L6_3(L7_3)
        for L9_3, L10_3 in L6_3, L7_3, L8_3 do
          L11_3 = L10_3.type
          L12_3 = L4_1.reward_type
          L12_3 = L12_3.money
          if L11_3 == L12_3 then
            L5_3 = L10_3.amount
          end
        end
        L6_3 = A0_2._ctx
        L6_3 = L6_3.resources
        L7_3 = L6_3
        L6_3 = L6_3.tutor_drop
        L8_3 = L4_3
        L9_3 = L5_3
        L6_3 = L6_3(L7_3, L8_3, L9_3)
        L7_3 = A0_2.cmd_rewards
        L8_3 = require
        L9_3 = "window.isometric_tutor.pack_chest_opening_modal"
        L8_3 = L8_3(L9_3)
        L9_3 = L8_3
        L10_3 = L3_3
        L11_3 = {}
        L12_3 = L7_3
        L11_3[1] = L12_3
        L12_3 = L6_3
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L11_3 = L9_3
        L10_3 = L9_3.show
        L10_3(L11_3)
        L11_3 = L9_3
        L10_3 = L9_3.wait_close
        L10_3(L11_3)
        L11_3 = L6_3
        L10_3 = L6_3.free
        L10_3(L11_3)
      end
    end
    L2_3 = L1_2.battle
    L3_3 = L2_3
    L2_3 = L2_3.move_camera_to
    L4_3 = L4_2.position
    L5_3 = 0.5
    L6_3 = L6_1.ease_in_out
    L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = A0_2._ally_unit
    L2_3 = L2_3.delegate
    L3_3 = L2_3
    L2_3 = L2_3.make_visible
    L4_3 = {}
    L4_3.alpha = 0
    L4_3.time = 0.5
    L2_3(L3_3, L4_3)
    L2_2.tutorial_move = nil
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.show_user_gui
    L2_3(L3_3)
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.set_pointer_visible_state
    L4_3 = true
    L2_3(L3_3, L4_3)
    L2_3 = L4_2
    L3_3 = L2_3
    L2_3 = L2_3.stop_move
    L2_3(L3_3)
    L2_3 = L6_1.deactivate_task
    L2_3()
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_exit_task
    L4_3 = L1_2
    L2_3(L3_3, L4_3)
  end
  
  L9_2 = true
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L6_1.play_complete_dialog = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2._on_animate_stage
  if not L2_2 then
    L2_2 = A0_2._quest_model
    L3_2 = L2_2
    L2_2 = L2_2.is_accepted
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2._quest_model
      L3_2 = L2_2
      L2_2 = L2_2.is_taken
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        goto lbl_15
      end
    end
  end
  do return end
  ::lbl_15::
  L2_2 = A0_2._quest_model
  L3_2 = L2_2
  L2_2 = L2_2.is_complete
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_target_unit_modal
    L2_2(L3_2)
    return
  end
  L2_2 = A1_2.battle
  L2_2 = L2_2.main_hero
  if not L2_2 then
    return
  end
  L3_2 = A0_2.runes
  L4_2 = A0_2.runes_data
  L4_2 = L4_2.battle
  if not L4_2 then
    L4_2 = 0
  end
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = nil
    L5_2 = nil
    L6_2 = ipairs
    L7_2 = A0_2.runes
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.available
      if L11_2 then
        L11_2 = L10_2.state
        if L11_2 == "active" then
          L11_2 = L5_1.calc_distance_sq
          L12_2 = L2_2.position
          L13_2 = L10_2.position
          L11_2 = L11_2(L12_2, L13_2)
          if not L5_2 or L5_2 > L11_2 then
            L12_2 = L10_2
            L5_2 = L11_2
            L4_2 = L12_2
          end
        end
      end
    end
    if L4_2 then
      L7_2 = L4_2
      L6_2 = L4_2.interact
      L8_2 = true
      L6_2(L7_2, L8_2)
      L6_2 = A0_2.runes
      L7_2 = A0_2.runes_data
      L7_2 = L7_2.battle
      L3_2 = L6_2[L7_2]
    end
  end
  if L3_2 then
    L4_2 = L3_2.position
    L2_2.destination_priority = L4_2
  end
end

L6_1.on_quest_target_click = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.task_label_click
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 1
  A0_2.task_label_click = L1_2
  L1_2 = A0_2.task_label_click
  if 3 < L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.show_helper_anim
    L1_2(L2_2)
  end
end

L6_1.on_task_label_click = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._on_animate_stage
  if L1_2 then
    return
  end
  L1_2 = L2_1.current_scene
  L2_2 = L6_1.is_dialog_scene
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.main_hero
  L5_2 = A0_2._quest_person
  if not L5_2 or not L4_2 then
    return
  end
  L5_2 = nil
  L6_2 = A0_2._quest_model
  L7_2 = L6_2
  L6_2 = L6_2.is_accepted
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    return
  else
    L6_2 = A0_2._quest_model
    L7_2 = L6_2
    L6_2 = L6_2.is_active
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = TRSTR
      L5_2 = L6_2["isometric_quest.line_star.helper_text"]
    else
      L6_2 = A0_2._quest_model
      L7_2 = L6_2
      L6_2 = L6_2.is_complete
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = A0_2.runes_data
        L6_2 = L6_2.battle
        if L6_2 then
          L6_2 = TRSTR
          L5_2 = L6_2["isometric_quest.line_star.battle_text"]
        else
          L6_2 = TRSTR
          L5_2 = L6_2["isometric_quest.line_star.complete_text"]
        end
      end
    end
  end
  if not L5_2 then
    A0_2.task_label_click = 0
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.start_dialog
  L8_2 = L1_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.stop_move
    L0_3(L1_3)
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.do_idle
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.set_pointer_visible_state
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = L1_2.npc_battle_dialog
    L0_3 = L0_3._top_panel
    L0_3.visible = false
    L2_2.tutorial_move = true
    L0_3 = L1_2.battle
    L1_3 = L0_3
    L0_3 = L0_3.move_camera_to
    L2_3 = A0_2._quest_person
    L2_3 = L2_3.position
    L3_3 = 0.5
    L4_3 = L6_1.ease_in_out
    L0_3(L1_3, L2_3, L3_3, L4_3)
    L0_3 = L1_2.npc_popup
    L1_3 = A0_2._quest_person
    L1_2.speeker = L1_3
    L2_3 = L0_3
    L1_3 = L0_3.set_align
    L3_3 = "right"
    L1_3(L2_3, L3_3)
    L1_3 = L1_2.speeker
    L2_3 = L1_3
    L1_3 = L1_3.show_tutor_popup
    L3_3 = L0_3
    L4_3 = L5_2
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L0_1.pause
    L2_3 = 2.5
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.hide
    L1_3(L2_3)
    L1_3 = L1_2.battle
    L2_3 = L1_3
    L1_3 = L1_3.move_camera_to
    L3_3 = L4_2.position
    L4_3 = 0.5
    L5_3 = L6_1.ease_in_out
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L2_2.tutorial_move = nil
    L1_3 = L1_2
    L2_3 = L1_3
    L1_3 = L1_3.set_pointer_visible_state
    L3_3 = true
    L1_3(L2_3, L3_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.stop_move
    L1_3(L2_3)
    A0_2.task_label_click = 0
  end
  
  L6_2(L7_2, L8_2, L9_2)
end

L6_1.show_helper_anim = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.runes_data
  L3_2 = L3_2.battle
  if not L3_2 then
    L3_2 = A0_2._quest_model
    L4_2 = L3_2
    L3_2 = L3_2.is_complete
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.state
      if L3_2 == "active" then
        goto lbl_14
      end
    end
  end
  do return end
  ::lbl_14::
  L3_2 = ipairs
  L4_2 = A0_2.runes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.lock
    L8_2(L9_2)
  end
  L3_2 = A0_2.runes_data
  L3_2 = L3_2.win
  L3_2 = L3_2 < 1
  L4_2 = L2_1.current_scene
  L5_2 = L4_2.battle
  L5_2 = L5_2.model
  L7_2 = L5_2
  L6_2 = L5_2.get_data_to_store
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = A0_2.quest_id
  L7_2.quest_id = L8_2
  L8_2 = A1_2.id
  L7_2.rune_id = L8_2
  L6_2.do_quest_step = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.send_complete_command
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_runes_data
  L7_2(L8_2)
  L7_2 = A0_2.runes_data
  L7_2 = L7_2.battle
  L8_2 = A1_2.id
  if L7_2 ~= L8_2 then
    L7_2 = A0_2.runes_data
    L7_2 = L7_2.battle
    if not L7_2 then
      L7_2 = A0_2._quest_model
      L8_2 = L7_2
      L7_2 = L7_2.is_complete
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = ipairs
        L8_2 = A0_2.runes
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.state
          if L12_2 == "active" then
            L13_2 = L11_2
            L12_2 = L11_2.set_available
            L12_2(L13_2)
          end
        end
      end
    end
    return
  end
  L7_2 = L4_2.top_modal
  if L7_2 then
    L7_2 = L4_2.top_modal
    L8_2 = L7_2
    L7_2 = L7_2.close
    L7_2(L8_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.set_state
  L9_2 = "battle"
  L7_2(L8_2, L9_2)
  L8_2 = A1_2
  L7_2 = A1_2.battle_mod_on
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  if L3_2 then
    A0_2._walk_to_first_rune = A2_2
  else
    L8_2 = A0_2
    L7_2 = A0_2.load_task
    L7_2(L8_2)
  end
end

L6_1.on_rune_interact = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._quest_model
  L1_2 = L1_2.step
  L2_2 = A0_2.quest_def
  L2_2 = L2_2.line_quest
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.get_extra_data
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 528
  L5_2 = 265
  L6_2 = L3_1.isometric_tutorial_battles
  L6_2 = L6_2.by_id
  L7_2 = L3_2.battle_id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.waves
  L8_2 = L6_2.waves
  L8_2 = #L8_2
  L7_2 = L7_2[L8_2]
  L8_2 = ipairs
  L9_2 = L7_2.monsters
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_2.boss_position
    if L13_2 == L11_2 then
      L4_2 = L12_2.id
      L5_2 = L12_2.skin_id
      break
    end
  end
  L8_2 = {}
  L9_2 = L3_2.battle_id
  L8_2.battle_id = L9_2
  L8_2.id = L4_2
  L8_2.active_skin = L5_2
  L8_2.size_mod = 1
  L9_2 = A0_2.quest_id
  L8_2.quest_id = L9_2
  return L8_2
end

L6_1.get_oponent_config = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  while true do
    L1_2 = A0_2._on_animate_stage
    if not L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
  L1_2 = L2_1.current_scene
  L2_2 = L6_1.is_dialog_scene
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.nearest_poi
  if L4_2 then
    L4_2 = L3_2.nearest_poi
    L5_2 = L4_2
    L4_2 = L4_2.deactivate
    L4_2(L5_2)
  end
  L4_2 = L3_2.main_hero
  L5_2 = A0_2._quest_person
  if L5_2 then
    L5_2 = A0_2._ally_unit
    if L5_2 and L4_2 then
      goto lbl_33
    end
  end
  do return end
  ::lbl_33::
  L5_2 = A0_2.runes
  L6_2 = A0_2.runes_data
  L6_2 = L6_2.battle
  L5_2 = L5_2[L6_2]
  if L5_2 then
    L6_2 = L5_2._opponent
    if L6_2 then
      goto lbl_43
    end
  end
  do return end
  ::lbl_43::
  L7_2 = A0_2
  L6_2 = A0_2.start_dialog
  L8_2 = L1_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.stop_move
    L0_3(L1_3)
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.do_idle
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.hide_user_gui
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.set_pointer_visible_state
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = L1_2.npc_battle_dialog
    L0_3 = L0_3._top_panel
    L0_3.visible = false
    L2_2.tutorial_move = true
    L0_3 = L5_2._opponent
    L1_3 = L1_2.battle
    L2_3 = L1_3
    L1_3 = L1_3.move_camera_to
    L3_3 = L0_3.position
    L4_3 = 0.5
    L5_3 = L6_1.ease_in_out
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = L1_2.npc_popup
    L1_2.speeker = L0_3
    L3_3 = L1_3
    L2_3 = L1_3.set_align
    L4_3 = "left"
    L2_3(L3_3, L4_3)
    L2_3 = L1_2.speeker
    L3_3 = L2_3
    L2_3 = L2_3.show_tutor_popup
    L4_3 = L1_3
    L5_3 = TRSTR
    L5_3 = L5_3["isometric_quest.line_star.dialog_1"]
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L0_1.pause
    L3_3 = 2.5
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.hide
    L2_3(L3_3)
    L2_3 = L1_2.battle
    L3_3 = L2_3
    L2_3 = L2_3.move_camera_to
    L4_3 = A0_2._quest_person
    L4_3 = L4_3.position
    L5_3 = 0.5
    L6_3 = L6_1.ease_in_out
    L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L0_1.pause
    L3_3 = 0.5
    L2_3(L3_3)
    L2_3 = A0_2._quest_person
    L1_2.speeker = L2_3
    L3_3 = L1_3
    L2_3 = L1_3.set_align
    L4_3 = "right"
    L2_3(L3_3, L4_3)
    L2_3 = L1_2.speeker
    L3_3 = L2_3
    L2_3 = L2_3.show_tutor_popup
    L4_3 = L1_3
    L5_3 = TRSTR
    L5_3 = L5_3["isometric_quest.line_star.dialog_2"]
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L0_1.pause
    L3_3 = 2.5
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.hide
    L2_3(L3_3)
    L2_3 = L1_2.battle
    L3_3 = L2_3
    L2_3 = L2_3.move_camera_to
    L4_3 = L4_2.position
    L5_3 = 0.5
    L6_3 = L6_1.ease_in_out
    L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_2.tutorial_move = nil
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.load_task
    L2_3(L3_3)
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.show_user_gui
    L2_3(L3_3)
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.set_pointer_visible_state
    L4_3 = true
    L2_3(L3_3, L4_3)
    L2_3 = L4_2
    L3_3 = L2_3
    L2_3 = L2_3.stop_move
    L2_3(L3_3)
    L2_3 = A0_2._walk_to_first_rune
    if L2_3 then
      L2_3 = {}
      L3_3 = {}
      L4_3 = L5_2.position
      L4_3 = L4_3[1]
      L5_3 = L5_2.position
      L5_3 = L5_3[2]
      L3_3[1] = L4_3
      L3_3[2] = L5_3
      L2_3.position = L3_3
      L4_2.destination = L2_3
      A0_2._walk_to_first_rune = nil
    end
  end
  
  L10_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L6_1.play_battle_dialog = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._on_animate_stage
  if L1_2 then
    return
  end
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.npc_popup
  L4_2 = L2_2
  L3_2 = L2_2.is_visible
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2._quest_person
    if L3_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L3_2 = nil
  L4_2 = A0_2.runes_data
  L4_2 = L4_2.battle
  if L4_2 then
    L4_2 = TRSTR
    L3_2 = L4_2["isometric_quest.line_star.battle_text"]
  else
    L4_2 = TRSTR
    L3_2 = L4_2["isometric_quest.line_star.complete_text"]
  end
  L4_2 = A0_2._quest_person
  L1_2.speeker = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.set_align
  L6_2 = "right"
  L4_2(L5_2, L6_2)
  L2_2._show_timer = 2
  L4_2 = A0_2._quest_person
  L4_2 = L4_2.delegate
  L2_2.stable_speeker = L4_2
  L4_2 = L1_2.speeker
  L5_2 = L4_2
  L4_2 = L4_2.show_tutor_popup
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L6_1.on_complete_person_click = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.progress
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "quest_complete"
  L6_2 = {}
  L7_2 = "star_quest"
  L8_2 = tostring
  L9_2 = L2_2
  L8_2 = L8_2(L9_2)
  L6_2.k1 = L8_2
  L6_2[1] = L7_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.complete_show = nil
  L3_2 = A1_2.aproved_hero
  A0_2.aproved_hero = L3_2
  L3_2 = A1_2.had_aproved_hero
  A0_2.had_aproved_hero = L3_2
  L3_2 = A1_2.rewards
  A0_2.cmd_rewards = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_runes_data
  L3_2(L4_2)
  L3_2 = A0_2._quest_model
  L4_2 = L3_2
  L3_2 = L3_2.is_complete
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A0_2.runes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.runes_data
    L9_2 = L9_2.progress
    L9_2 = L9_2[L7_2]
    if not L9_2 then
      L9_2 = "active"
    end
    L11_2 = L8_2
    L10_2 = L8_2.set_state
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    if L9_2 == "active" and L3_2 then
      L10_2 = A0_2.runes_data
      L10_2 = L10_2.battle
      if not L10_2 then
        L11_2 = L8_2
        L10_2 = L8_2.set_available
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.load_task
  L4_2(L5_2)
  L4_2 = A0_2.runes_data
  L4_2 = L4_2.win
  L5_2 = A0_2.runes
  L5_2 = #L5_2
  if L4_2 < L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.play_battle_win_dialog
    L4_2(L5_2)
  end
end

L6_1.on_battle_win = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.isometric_tutor.quests.quest_star_target_wnd"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L3_2 = A0_2._quest_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  return L2_2
end

L6_1.show_target_unit_modal = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.add_tutor_quest
  if L2_2 then
    L2_2 = "isometric_tutorial/quest_star_icon.nxi"
    L3_2 = A0_2._quest_model
    L4_2 = L3_2
    L3_2 = L3_2.dump
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.def
    L4_2 = L4_2.line_time
    if L4_2 then
      L4_2 = L3_2.started_at
      L5_2 = L3_2.def
      L5_2 = L5_2.line_time
      L4_2 = L4_2 + L5_2
      if L4_2 then
        goto lbl_20
      end
    end
    L4_2 = nil
    ::lbl_20::
    L6_2 = L1_2
    L5_2 = L1_2.add_tutor_quest
    L7_2 = A0_2
    L8_2 = L2_2
    L9_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L6_1.add_quest_icon = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_target_unit_modal
  L1_2(L2_2)
end

L6_1.on_gui_btn_click = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._quest_model
  L2_2 = L1_2
  L1_2 = L1_2.is_visible
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._quest_model
    L2_2 = L1_2
    L1_2 = L1_2.is_complete
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = {}
      L2_2 = 10
      L3_2 = 7
      L1_2[1] = L2_2
      L1_2[2] = L3_2
      if L1_2 then
        goto lbl_21
      end
    end
    L1_2 = {}
    L2_2 = 7
    L3_2 = 11
    L1_2[1] = L2_2
    L1_2[2] = L3_2
    ::lbl_21::
    return L1_2
  end
end

L6_1.get_start_position = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.current_scene
  L2_2 = L6_1.is_dialog_scene
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.nearest_poi
  if L4_2 then
    L4_2 = L3_2.nearest_poi
    L5_2 = L4_2
    L4_2 = L4_2.deactivate
    L4_2(L5_2)
  end
  L4_2 = L3_2.main_hero
  L5_2 = A0_2._quest_person
  if L5_2 then
    L5_2 = A0_2._ally_unit
    if L5_2 and L4_2 then
      goto lbl_26
    end
  end
  do return end
  ::lbl_26::
  L6_2 = A0_2
  L5_2 = A0_2.start_dialog
  L7_2 = L1_2
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.stop_move
    L0_3(L1_3)
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.do_idle
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.set_pointer_visible_state
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = L1_2.npc_battle_dialog
    L0_3 = L0_3._top_panel
    L0_3.visible = false
    L2_2.tutorial_move = true
    L0_3 = L1_2.battle
    L1_3 = L0_3
    L0_3 = L0_3.move_camera_to
    L2_3 = A0_2._quest_person
    L2_3 = L2_3.position
    L3_3 = 0.5
    L4_3 = L6_1.ease_in_out
    L0_3(L1_3, L2_3, L3_3, L4_3)
    L0_3 = L1_2.npc_popup
    L1_3 = A0_2._quest_person
    L1_2.speeker = L1_3
    L2_3 = L0_3
    L1_3 = L0_3.set_align
    L3_3 = "right"
    L1_3(L2_3, L3_3)
    L1_3 = L1_2.speeker
    L2_3 = L1_3
    L1_3 = L1_3.show_tutor_popup
    L3_3 = L0_3
    L4_3 = TRSTR
    L4_3 = L4_3["isometric_quest.line_star.battle_win_dialog"]
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L0_1.pause
    L2_3 = 4
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.hide
    L1_3(L2_3)
    L1_3 = L1_2.battle
    L2_3 = L1_3
    L1_3 = L1_3.move_camera_to
    L3_3 = L4_2.position
    L4_3 = 0.5
    L5_3 = L6_1.ease_in_out
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L2_2.tutorial_move = nil
    L1_3 = L1_2
    L2_3 = L1_3
    L1_3 = L1_3.set_pointer_visible_state
    L3_3 = true
    L1_3(L2_3, L3_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.load_task
    L1_3(L2_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.stop_move
    L1_3(L2_3)
  end
  
  L5_2(L6_2, L7_2, L8_2)
end

L6_1.play_battle_win_dialog = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = require
  L3_2 = "ui.anim.icon"
  L2_2 = L2_2(L3_2)
  if A1_2 then
    L3_2 = A1_2._layout
    if L3_2 then
      L3_2 = A1_2._layout
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "animate_root"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L2_2.animate_widget
      L5_2 = L3_2
      L6_2 = nil
      L7_2 = 1.2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L6_1.on_campaign_stage_end = L7_1
return L6_1
