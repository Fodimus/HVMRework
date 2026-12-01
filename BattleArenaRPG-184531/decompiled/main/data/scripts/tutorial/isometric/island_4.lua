local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.isometric.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tutorial_fader"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.isometric_battle.engine"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.widgets.task_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = 4
L10_1 = L3_1.isometric_tutorial_battle_settings
L10_1 = L10_1.bridge_clear_power

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.current_scene
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.instance
  L3_2 = require
  L4_2 = "model.isometric_battle.gateway_point"
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L5_2 = Sandbox
  L5_2 = L5_2.LuaThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_tutorial_scene
    L0_3(L1_3)
    L0_3 = L2_1.current_scene
    L1_2 = L0_3
    L0_3 = nil
    L1_3 = L1_2.battle
    L1_3 = L1_3.model
    L2_3 = L1_3.enemy_battle_units
    if not L2_3 then
      L2_3 = {}
    end
    L3_3 = L9_1
    L3_3 = L2_3[L3_3]
    if not L3_3 then
      L3_3 = {}
    end
    L4_3 = L3_3[1]
    L5_3 = L2_2.model
    L5_3 = L5_3.isometric_tutorial
    L6_3 = L5_3.config
    L6_3 = L6_3.step
    L7_3 = L1_3.main_hero
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.find_elemental
    L10_3 = L1_2
    L8_3 = L8_3(L9_3, L10_3)
    if L8_3 then
      L10_3 = L8_3
      L9_3 = L8_3.make_visible
      L11_3 = {}
      L11_3.alpha = 0
      L11_3.time = 0.5
      L9_3(L10_3, L11_3)
    end
    L9_3 = L3_1.isometric_tutorial_map_config
    L9_3 = L9_3.by_id_sorted
    L9_3 = L9_3[4]
    L10_3 = L1_3.map_positions
    L10_3 = L10_3[4]
    if not L10_3 then
      L10_3 = {}
      L11_3 = 0
      L12_3 = 0
      L10_3[1] = L11_3
      L10_3[2] = L12_3
    end
    L11_3 = {}
    L12_3 = L10_3[1]
    L13_3 = L9_3.bridge_position
    L13_3 = L13_3[3]
    L12_3 = L12_3 + L13_3
    L13_3 = L10_3[2]
    L14_3 = L6_1.island_size
    L13_3 = L13_3 + L14_3
    L11_3[1] = L12_3
    L11_3[2] = L13_3
    L12_3 = L3_2
    L13_3 = L1_3
    L14_3 = {}
    L14_3.grid_position = L11_3
    L15_3 = {}
    L16_3 = 4
    L17_3 = 2
    L15_3[1] = L16_3
    L15_3[2] = L17_3
    L14_3.size = L15_3
    L12_3 = L12_3(L13_3, L14_3)
    L13_3 = L8_1.activate_task
    L14_3 = 4
    L13_3 = L13_3(L14_3)
    L1_2.lock_by_tutor_dialog = true
    if L4_3 and L6_3 < 1 then
      L4_3.tutor_progress_step = 1
      while true do
        L15_3 = L4_3
        L14_3 = L4_3.is_alive
        L14_3 = L14_3(L15_3)
        if not L14_3 then
          break
        end
        L14_3 = coroutine
        L14_3 = L14_3.yield
        L14_3()
      end
      L14_3 = L2_1.current_scene
      L1_2 = L14_3
      while true do
        L14_3 = L1_2.name
        if L14_3 == "IsometricTutorialScene" then
          break
        end
        L14_3 = coroutine
        L14_3 = L14_3.yield
        L14_3()
        L14_3 = L2_1.current_scene
        L1_2 = L14_3
      end
      L15_3 = L7_3
      L14_3 = L7_3.stop_move
      L14_3(L15_3)
    end
    if L6_3 < 2 then
      L14_3 = L1_2
      L15_3 = L14_3
      L14_3 = L14_3.pause_battle
      L14_3(L15_3)
      L15_3 = L7_3
      L14_3 = L7_3.do_idle
      L14_3(L15_3)
      L14_3 = A0_2
      L15_3 = L14_3
      L14_3 = L14_3.wait_upgrade_skills
      L16_3 = L2_2
      L14_3(L15_3, L16_3)
      while true do
        L14_3 = L1_2.top_modal
        if not L14_3 then
          break
        end
        L14_3 = coroutine
        L14_3 = L14_3.yield
        L14_3()
        L14_3 = L2_1.current_scene
        L1_2 = L14_3
      end
      L14_3 = L1_2
      L15_3 = L14_3
      L14_3 = L14_3.end_pause_battle
      L14_3(L15_3)
      L15_3 = L7_3
      L14_3 = L7_3.stop_move
      L14_3(L15_3)
      L15_3 = L1_3
      L14_3 = L1_3.get_data_to_store
      L14_3 = L14_3(L15_3)
      L0_3 = L14_3
      L0_3.step = 2
      L14_3 = A0_2
      L15_3 = L14_3
      L14_3 = L14_3.send_complete_command
      L16_3 = 0
      L17_3 = L0_3
      L14_3(L15_3, L16_3, L17_3)
    end
    L1_2.lock_by_tutor_dialog = nil
    if L6_3 < 3 then
      L14_3 = L0_1.pause
      L15_3 = 0.2
      L14_3(L15_3)
      while true do
        L14_3 = L13_3.interacted
        if L14_3 then
          break
        end
        L14_3 = coroutine
        L14_3 = L14_3.yield
        L14_3()
        L13_3 = L1_3.nearest_poi
      end
      L14_3 = L2_1.current_scene
      L1_2 = L14_3
      L15_3 = L13_3
      L14_3 = L13_3.hide
      L14_3(L15_3)
      L14_3 = L8_1.send_stat_event
      L15_3 = {}
      L15_3.k1 = "start"
      L16_3 = "isometric_tutor_elemental"
      L14_3(L15_3, L16_3)
      L14_3 = A0_2
      L15_3 = L14_3
      L14_3 = L14_3.play_dialog_with_elemental
      L16_3 = L1_2
      L14_3 = L14_3(L15_3, L16_3)
      L13_3 = L14_3
      L15_3 = L1_3
      L14_3 = L1_3.get_data_to_store
      L14_3 = L14_3(L15_3)
      L0_3 = L14_3
      L0_3.step = 3
      L14_3 = A0_2
      L15_3 = L14_3
      L14_3 = L14_3.send_complete_command
      L16_3 = 0
      L17_3 = L0_3
      L14_3(L15_3, L16_3, L17_3)
    else
      L14_3 = A0_2
      L15_3 = L14_3
      L14_3 = L14_3.start_elemental
      L16_3 = L8_3
      L14_3(L15_3, L16_3)
      L14_3 = L8_1.activate_task
      L15_3 = 5
      L14_3 = L14_3(L15_3)
      L13_3 = L14_3
    end
    L13_3.available = false
    L15_3 = L13_3
    L14_3 = L13_3.hide
    L16_3 = true
    L14_3(L15_3, L16_3)
    L14_3 = L1_3.task_points
    if not L14_3 then
      L14_3 = {}
    end
    L15_3 = L0_1.ifind
    L16_3 = L14_3
    
    function L17_3(A0_4)
      local L1_4
      L1_4 = A0_4.task_id
      L1_4 = L1_4 == 5
      return L1_4
    end
    
    L15_3, L16_3 = L15_3(L16_3, L17_3)
    if L16_3 then
      L17_3 = L16_3.position
      if L17_3 then
        goto lbl_196
      end
    end
    L17_3 = {}
    L18_3 = 4365
    L19_3 = -1620
    L17_3[1] = L18_3
    L17_3[2] = L19_3
    ::lbl_196::
    L18_3 = L7_1
    L19_3 = {}
    L20_3 = L6_1.vec_sum
    L21_3 = L17_3
    L22_3 = {}
    L23_3 = 0
    L24_3 = 200
    L22_3[1] = L23_3
    L22_3[2] = L24_3
    L20_3 = L20_3(L21_3, L22_3)
    L19_3.pos = L20_3
    L20_3 = {}
    L21_3 = 110
    L22_3 = 92
    L20_3[1] = L21_3
    L20_3[2] = L22_3
    L19_3.size = L20_3
    L20_3 = L1_2.battle
    L20_3 = L20_3.ui_scale
    if not L20_3 then
      L20_3 = 2
    end
    L19_3.scale = L20_3
    L20_3 = fonts
    L20_3 = L20_3.ng_main_17_ol
    L19_3.font = L20_3
    L20_3 = TRSTR
    L20_3 = L20_3["isometric_tutorial.island_4.fix_text"]
    L19_3.text = L20_3
    L20_3 = "0/"
    L21_3 = L10_1
    L20_3 = L20_3 .. L21_3
    L19_3.text2 = L20_3
    L20_3 = images
    L20_3 = L20_3.isometric_tutorial
    L20_3 = L20_3.bridge_task
    L19_3.image = L20_3
    L18_3 = L18_3(L19_3)
    A0_2._task_popup = L18_3
    L19_3 = L1_2.battle
    L19_3 = L19_3.scene
    L20_3 = L19_3
    L19_3 = L19_3.AddObject
    L21_3 = L18_3._root
    L19_3(L20_3, L21_3)
    L19_3 = A0_2._task_popup
    L20_3 = L19_3
    L19_3 = L19_3.do_hide
    L19_3(L20_3)
    L19_3 = A0_2._task_popup
    L20_3 = L19_3
    L19_3 = L19_3.make_visible
    L21_3 = {}
    L21_3.alpha = 1
    L21_3.time = 0.5
    L22_3 = L1_2.root_thread
    L21_3.thread = L22_3
    L19_3(L20_3, L21_3)
    L19_3 = L1_2.battle
    L19_3 = L19_3._decor
    if L19_3 then
      L19_3 = L1_2.battle
      L19_3 = L19_3._decor
      L19_3 = L19_3._cache_anim
      if L19_3 then
        goto lbl_259
      end
    end
    L19_3 = {}
    ::lbl_259::
    L20_3 = L19_3.big_light
    if L20_3 then
      L22_3 = L20_3
      L21_3 = L20_3.make_visible
      L23_3 = {}
      L23_3.alpha = 1
      L23_3.time = 0.5
      L21_3(L22_3, L23_3)
      L22_3 = L20_3
      L21_3 = L20_3.start_animation
      L23_3 = "Empty-Accumulation"
      L24_3 = false
      L21_3(L22_3, L23_3, L24_3)
      L22_3 = L20_3
      L21_3 = L20_3.add_animation
      L23_3 = "Accumulation"
      L24_3 = true
      L21_3(L22_3, L23_3, L24_3)
    end
    L21_3 = true
    L4_2 = L21_3
    L22_3 = L7_3
    L21_3 = L7_3.start_check_power_in_position
    L23_3 = L10_1
    L24_3 = L17_3
    L21_3(L22_3, L23_3, L24_3)
    L21_3 = A0_2
    L22_3 = L21_3
    L21_3 = L21_3.wait_collect_power
    L23_3 = L7_3
    L21_3(L22_3, L23_3)
    L22_3 = L7_3
    L21_3 = L7_3.end_check_power_in_position
    L21_3(L22_3)
    L21_3 = A0_2
    L22_3 = L21_3
    L21_3 = L21_3.complete_mobs_thread
    L21_3(L22_3)
    L21_3 = L2_1.current_scene
    L1_2 = L21_3
    while true do
      L21_3 = L1_2.name
      if L21_3 == "IsometricTutorialScene" then
        break
      end
      L21_3 = coroutine
      L21_3 = L21_3.yield
      L21_3()
      L21_3 = L2_1.current_scene
      L1_2 = L21_3
    end
    L21_3 = L8_1.activate_task
    L22_3 = 5
    L21_3 = L21_3(L22_3)
    L13_3 = L21_3
    L13_3.available = true
    L21_3 = L1_2.battle
    L22_3 = L21_3
    L21_3 = L21_3.destroy_ligth_road
    L21_3(L22_3)
    L21_3 = L1_2.battle
    L22_3 = L21_3
    L21_3 = L21_3.create_ligth_road
    L23_3 = L9_1
    L24_3 = {}
    L24_3.task_id = 5
    L24_3.only_battle_unit = true
    L21_3(L22_3, L23_3, L24_3)
    L21_3 = L1_2
    L22_3 = L21_3
    L21_3 = L21_3.set_pointer_visible_state
    L23_3 = false
    L21_3(L22_3, L23_3)
    if L13_3 then
      while true do
        L21_3 = L13_3.interacted
        if L21_3 then
          break
        end
        L21_3 = coroutine
        L21_3 = L21_3.yield
        L21_3()
      end
      L22_3 = L13_3
      L21_3 = L13_3.hide
      L21_3(L22_3)
    end
    L21_3 = L1_2.battle
    L22_3 = L21_3
    L21_3 = L21_3.destroy_ligth_road
    L21_3(L22_3)
    L21_3 = L8_1.send_stat_event
    L22_3 = {}
    L22_3.k1 = "1"
    L23_3 = "isometric_tutor_elemental"
    L21_3(L22_3, L23_3)
    L21_3 = A0_2
    L22_3 = L21_3
    L21_3 = L21_3.play_cleansing_cutscene
    L23_3 = L12_3
    L24_3 = L1_2
    L21_3(L22_3, L23_3, L24_3)
    L22_3 = L1_3
    L21_3 = L1_3.get_data_to_store
    L21_3 = L21_3(L22_3)
    L0_3 = L21_3
    L21_3 = A0_2
    L22_3 = L21_3
    L21_3 = L21_3.complete
    L23_3 = L0_3
    L21_3(L22_3, L23_3)
  end
  
  L5_2 = L5_2(L6_2)
  A0_2._intro_thread = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.LuaThread
  
  function L6_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = L4_2
      if L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.guide_to_power_mobs
    L2_3 = L2_1.current_scene
    L0_3(L1_3, L2_3)
  end
  
  L5_2 = L5_2(L6_2)
  A0_2._mobs_thread = L5_2
  L5_2 = application
  L5_2 = L5_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = A0_2._intro_thread
  L5_2(L6_2, L7_2)
  L5_2 = application
  L5_2 = L5_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = A0_2._mobs_thread
  L5_2(L6_2, L7_2)
end

L8_1.start = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.anchor_cache
  L5_2 = L9_1
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.island_monsters
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = ipairs
  L6_2 = {}
  L7_2 = 10
  L8_2 = 11
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.ifind
    L11_2 = L3_2.task_points
    
    function L12_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.task_id
      L2_3 = L9_2
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if L11_2 then
      L12_2 = L0_1.ifind
      L13_2 = L4_2
      
      function L14_2(A0_3)
        local L1_3, L2_3
        L1_3 = A0_3.proto
        L1_3 = L1_3.grid_pos
        L1_3 = L1_3[1]
        L2_3 = L11_2.art_def
        L2_3 = L2_3.grid_pos
        L2_3 = L2_3[1]
        L1_3 = L1_3 == L2_3
        return L1_3
      end
      
      L12_2, L13_2 = L12_2(L13_2, L14_2)
      if L13_2 then
        L15_2 = L13_2
        L14_2 = L13_2.is_alive
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L14_2 = L8_1.activate_task
          L15_2 = L9_2
          L14_2(L15_2)
          L15_2 = L2_2
          L14_2 = L2_2.destroy_ligth_road
          L14_2(L15_2)
          L15_2 = L2_2
          L14_2 = L2_2.create_ligth_road
          L16_2 = L9_1
          L17_2 = {}
          L17_2.task_id = L9_2
          L17_2.only_battle_unit = true
          L14_2(L15_2, L16_2, L17_2)
          ::lbl_44::
          L15_2 = L13_2
          L14_2 = L13_2.is_alive
          L14_2 = L14_2(L15_2)
          if L14_2 then
            L14_2 = coroutine
            L14_2 = L14_2.yield
            L14_2()
            goto lbl_44
          end
        end
      end
    end
  end
  L6_2 = L2_2
  L5_2 = L2_2.destroy_ligth_road
  L5_2(L6_2)
end

L8_1.guide_to_power_mobs = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = false
  L3_2 = 1
  L4_2 = 2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L3_1.initial_world_heroes
    L7_2 = L7_2.by_no
    L7_2 = L7_2[L6_2]
    L8_2 = A1_2.model
    L8_2 = L8_2.heroes
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = A1_2.available
    L10_2 = L9_2
    L9_2 = L9_2.has_skill_upgrade_for_hero
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L2_2 = true
      break
    end
  end
  if not L2_2 then
    return
  end
  L3_2 = require
  L4_2 = "window.isometric_tutor.heroes_info_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "window.hero_info.hero_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.current_scene
  L7_2 = L5_2
  L6_2 = L5_2.lock_buttons
  L8_2 = "heroes_info"
  L6_2(L7_2, L8_2)
  L6_2 = L5_2.on_mouse_down
  
  function L7_2()
    local L0_3, L1_3
  end
  
  L5_2.on_mouse_down = L7_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_buttons
    L0_3(L1_3)
    L0_3 = L6_2
    L5_2.on_mouse_down = L0_3
  end
  
  L8_2 = A0_2.fader
  if not L8_2 then
    L8_2 = L4_1
    L8_2 = L8_2()
    A0_2.fader = L8_2
  end
  L8_2 = A0_2.fader
  L5_2.tutor_fader = L8_2
  L9_2 = L0_1.pause
  L10_2 = 0.5
  L9_2(L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L11_2 = L5_2.gui
  L12_2 = "heroes_info"
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L8_2
  L9_2 = L8_2.show_popup
  L11_2 = TRSTR
  L11_2 = L11_2["tutorial.skill_upgrade.open_heroes"]
  L12_2 = "top"
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L8_1.send_stat_event
  L10_2 = {}
  L10_2.k1 = "start"
  L11_2 = "improve_skill"
  L9_2(L10_2, L11_2)
  L9_2 = L8_1.wait_window
  L10_2 = L3_2
  L9_2 = L9_2(L10_2)
  L10_2 = L8_1.send_stat_event
  L11_2 = {}
  L11_2.k1 = "1"
  L12_2 = "improve_skill"
  L10_2(L11_2, L12_2)
  L11_2 = L8_2
  L10_2 = L8_2.hide
  L10_2(L11_2)
  L10_2 = L7_2
  L10_2()
  L11_2 = L9_2
  L10_2 = L9_2.set_manual_scroll
  L12_2 = false
  L10_2(L11_2, L12_2)
  L10_2 = L9_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWindowButtonWidget
  L12_2 = "close"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.enabled = false
  L11_2 = L9_2
  L10_2 = L9_2.get_ready_for_upgrade_skill_hero_widget
  L10_2 = L10_2(L11_2)
  while not L10_2 do
    L11_2 = coroutine
    L11_2 = L11_2.yield
    L11_2()
    L12_2 = L9_2
    L11_2 = L9_2.get_ready_for_upgrade_skill_hero_widget
    L11_2 = L11_2(L12_2)
    L10_2 = L11_2
  end
  L12_2 = L8_2
  L11_2 = L8_2.show
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L11_2 = L8_1.wait_window
  L12_2 = L4_2
  L11_2 = L11_2(L12_2)
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = 1
    L2_3 = 6
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L5_1.get_view
      L6_3 = L11_2.root
      L7_3 = "equip_"
      L8_3 = L4_3
      L7_3 = L7_3 .. L8_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_3 or L6_3
      L6_3 = A0_3 and L4_3 == A0_3
      L5_3.needMouse = L6_3
    end
  end
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = 1
    L1_3 = 6
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = L5_1.get_view
      L5_3 = L11_2.root
      L6_3 = "equip_"
      L7_3 = L3_3
      L6_3 = L6_3 .. L7_3
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.needMouse = true
    end
  end
  
  L15_2 = L11_2
  L14_2 = L11_2.set_change_hero_enabled
  L16_2 = false
  L14_2(L15_2, L16_2)
  L14_2 = L11_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWindowButtonWidget
  L16_2 = "close"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.enabled = false
  L14_2 = L11_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "getexp"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.needMouse = false
  L14_2 = L11_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "get_herostone"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.needMouse = false
  L14_2 = L11_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "evolution"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.needMouse = false
  L14_2 = L11_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "upgrade"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.needMouse = false
  L14_2 = L11_2.show_skill_popup
  L15_2 = L11_2.show_error_popup
  
  function L16_2()
    local L0_3, L1_3
  end
  
  L11_2.show_skill_popup = L16_2
  
  function L16_2()
    local L0_3, L1_3
  end
  
  L11_2.show_error_popup = L16_2
  L16_2 = L11_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "goto_skills"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2.needMouse = false
  L16_2 = L11_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "goto_info"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2.needMouse = false
  L16_2 = L12_2
  L16_2()
  
  function L16_2()
    local L0_3, L1_3, L2_3
    L0_3 = L11_2
    L1_3 = L0_3
    L0_3 = L0_3.set_change_hero_enabled
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = L11_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWindowButtonWidget
    L2_3 = "close"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = true
    L0_3 = L11_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "getexp"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.needMouse = true
    L0_3 = L11_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "get_herostone"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.needMouse = true
    L0_3 = L11_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "evolution"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.needMouse = true
    L0_3 = L11_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "upgrade"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.needMouse = true
    L0_3 = L14_2
    L11_2.show_skill_popup = L0_3
    L0_3 = L15_2
    L11_2.show_error_popup = L0_3
    L0_3 = L13_2
    L0_3()
    L0_3 = L11_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "goto_skills"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.needMouse = true
    L0_3 = L11_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "goto_info"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.needMouse = true
    L0_3 = L11_2
    L1_3 = L0_3
    L0_3 = L0_3.set_skill_list_scroll
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = L9_2
    L1_3 = L0_3
    L0_3 = L0_3.set_manual_scroll
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = L9_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWindowButtonWidget
    L2_3 = "close"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = true
  end
  
  L17_2 = L8_1.send_stat_event
  L18_2 = {}
  L18_2.k1 = "2"
  L19_2 = "improve_skill"
  L17_2(L18_2, L19_2)
  L18_2 = L8_2
  L17_2 = L8_2.hide
  L17_2(L18_2)
  L18_2 = L11_2
  L17_2 = L11_2.get_hero_model
  L17_2 = L17_2(L18_2)
  L19_2 = L17_2
  L18_2 = L17_2.has_skill_for_upgrade
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  L22_2 = L17_2
  L21_2 = L17_2.get_skill_level_by_id
  L23_2 = L20_2
  L21_2 = L21_2(L22_2, L23_2)
  if not L20_2 then
    L22_2 = L16_2
    L22_2()
    L23_2 = L8_2
    L22_2 = L8_2.close
    L22_2(L23_2)
    return
  end
  L23_2 = L11_2
  L22_2 = L11_2.set_skill_list_scroll
  L24_2 = false
  L22_2(L23_2, L24_2)
  L23_2 = L11_2
  L22_2 = L11_2.get_skill_widget
  L24_2 = L20_2
  L22_2 = L22_2(L23_2, L24_2)
  L10_2 = L22_2
  while not L10_2 do
    L22_2 = coroutine
    L22_2 = L22_2.yield
    L22_2()
    L23_2 = L11_2
    L22_2 = L11_2.get_skill_widget
    L24_2 = L20_2
    L22_2 = L22_2(L23_2, L24_2)
    L10_2 = L22_2
  end
  L23_2 = L8_2
  L22_2 = L8_2.show
  L25_2 = L10_2
  L24_2 = L10_2.findWidget
  L26_2 = "add"
  L24_2, L25_2, L26_2 = L24_2(L25_2, L26_2)
  L22_2(L23_2, L24_2, L25_2, L26_2)
  L23_2 = L8_2
  L22_2 = L8_2.show_popup
  L24_2 = TRSTR
  L24_2 = L24_2["tutorial.skill_upgrade.choose_skill"]
  L25_2 = "bottom"
  L22_2(L23_2, L24_2, L25_2)
  while true do
    L23_2 = L17_2
    L22_2 = L17_2.get_skill_level_by_id
    L24_2 = L20_2
    L22_2 = L22_2(L23_2, L24_2)
    if L22_2 ~= L21_2 then
      break
    end
    L22_2 = coroutine
    L22_2 = L22_2.yield
    L22_2()
  end
  L22_2 = L8_1.send_stat_event
  L23_2 = {}
  L23_2.k1 = "3"
  L24_2 = "improve_skill"
  L22_2(L23_2, L24_2)
  L22_2 = L16_2
  L22_2()
  L23_2 = L8_2
  L22_2 = L8_2.hide
  L22_2(L23_2)
  L23_2 = L8_2
  L22_2 = L8_2.close
  L22_2(L23_2)
  L5_2.tutor_fader = nil
end

L8_1.wait_upgrade_skills = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.pause_battle
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.hide_user_gui
  L2_2(L3_2)
  L2_2 = L0_1.pause
  L3_2 = 0.5
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.find_elemental
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.main_hero
  if L2_2 then
    L4_2 = A1_2.npc_popup
    L6_2 = A1_2
    L5_2 = A1_2.set_pointer_visible_state
    L7_2 = false
    L5_2(L6_2, L7_2)
    L6_2 = L3_2
    L5_2 = L3_2.stop_move
    L5_2(L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.do_idle
    L5_2(L6_2)
    L5_2 = A1_2.battle
    L5_2.tutorial_move = true
    A1_2.speeker = L3_2
    L6_2 = L4_2
    L5_2 = L4_2.set_align
    L7_2 = "right"
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.speeker
    L6_2 = L5_2
    L5_2 = L5_2.show_tutor_popup
    L7_2 = L4_2
    L8_2 = TRSTR
    L8_2 = L8_2["isometric_tutor.island_4.dialog_1"]
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L0_1.pause
    L6_2 = 2
    L5_2(L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.hide
    L5_2(L6_2)
    L5_2 = L0_1.pause
    L6_2 = 0.5
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.start_elemental
    L7_2 = L2_2
    L5_2(L6_2, L7_2)
    L5_2 = L2_2.position
    if L5_2 then
      L5_2 = {}
      L6_2 = L2_2.position
      L6_2 = L6_2[1]
      L7_2 = L2_2.position
      L7_2 = L7_2[2]
      L7_2 = L7_2 - 450
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L6_2 = A1_2.battle
      L7_2 = L6_2
      L6_2 = L6_2.move_camera_to
      L8_2 = L5_2
      L9_2 = 1
      L10_2 = L8_1.ease_in_out
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L0_1.pause
      L7_2 = 0.5
      L6_2(L7_2)
    end
    A1_2.speeker = L2_2
    L6_2 = L4_2
    L5_2 = L4_2.set_align
    L7_2 = "left"
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.speeker
    L6_2 = L5_2
    L5_2 = L5_2.show_tutor_popup
    L7_2 = L4_2
    L8_2 = TRSTR
    L8_2 = L8_2["isometric_tutor.island_4.dialog_2"]
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = L2_2
    L5_2 = L2_2.start_animation
    L7_2 = "Speak"
    L8_2 = false
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = L2_2
    L5_2 = L2_2.add_animation
    L7_2 = "Idle"
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L0_1.pause
    L6_2 = 3.5
    L5_2(L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.hide
    L5_2(L6_2)
    L5_2 = L0_1.pause
    L6_2 = 0.5
    L5_2(L6_2)
    L5_2 = A1_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.move_camera_to
    L7_2 = L3_2.position
    L8_2 = 1
    L9_2 = L8_1.ease_in_out
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = A1_2.battle
    L5_2.tutorial_move = nil
  end
  L4_2 = L8_1.activate_task
  L5_2 = 5
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.set_pointer_visible_state
  L7_2 = true
  L5_2(L6_2, L7_2)
  A1_2.speeker = nil
  L6_2 = A1_2
  L5_2 = A1_2.show_user_gui
  L5_2(L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.end_pause_battle
  L5_2(L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.stop_move
  L5_2(L6_2)
  return L4_2
end

L8_1.play_dialog_with_elemental = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.01
    L2_2(L3_2, L4_2)
    L3_2 = A1_2
    L2_2 = A1_2.start_animation
    L4_2 = "Start"
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
    L3_2 = A1_2
    L2_2 = A1_2.add_animation
    L4_2 = "Idle"
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
end

L8_1.start_elemental = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  while true do
    L2_2 = A1_2.sp
    L3_2 = L10_1
    if not (L2_2 < L3_2) then
      break
    end
    L2_2 = coroutine
    L2_2 = L2_2.yield
    L2_2()
  end
end

L8_1.wait_collect_power = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2.battle
  L3_2 = L3_2._decor
  if L3_2 then
    L3_2 = A2_2.battle
    L3_2 = L3_2._decor
    L3_2 = L3_2._cache_anim
    if L3_2 then
      goto lbl_11
    end
  end
  L3_2 = {}
  ::lbl_11::
  L4_2 = L3_2.big_light
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.start_animation
    L7_2 = "Accumulation-Full"
    L8_2 = false
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = L4_2
    L5_2 = L4_2.add_animation
    L7_2 = "Full"
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = A2_2.battle
  L5_2 = L5_2.model
  L5_2 = L5_2.main_hero
  L7_2 = A0_2
  L6_2 = A0_2.find_elemental
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L8_2 = A2_2
  L7_2 = A2_2.pause_battle
  L7_2(L8_2)
  L8_2 = A2_2
  L7_2 = A2_2.hide_user_gui
  L7_2(L8_2)
  L8_2 = A2_2
  L7_2 = A2_2.set_pointer_visible_state
  L9_2 = false
  L7_2(L8_2, L9_2)
  L7_2 = A2_2.battle
  L7_2.tutorial_move = true
  L8_2 = L5_2
  L7_2 = L5_2.stop_move
  L7_2(L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.do_idle
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_bridge_position
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = {}
    L9_2 = L6_2.position
    L9_2 = L9_2[1]
    L10_2 = L7_2[1]
    L9_2 = L9_2 + L10_2
    L9_2 = L9_2 / 2
    L10_2 = L6_2.position
    L10_2 = L10_2[2]
    L10_2 = L10_2 - 450
    L11_2 = L7_2[2]
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 / 2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = A2_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.move_camera_to
    L11_2 = L8_2
    L12_2 = 1
    L13_2 = L8_1.ease_in_out
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L8_2 = L0_1.pause
  L9_2 = 1
  L8_2(L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.change_sp
  L10_2 = L10_1
  L10_2 = -L10_2
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  if L4_2 and L5_2 then
    L8_2 = {}
    L8_2.delegate = L4_2
    L9_2 = {}
    L10_2 = L4_2.position
    L10_2 = L10_2.x
    L11_2 = L4_2.position
    L11_2 = L11_2.y
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.position = L9_2
    L9_2 = A2_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.create_light_effect
    L11_2 = L5_2
    L12_2 = L8_2
    L13_2 = true
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L8_2 = A0_2._task_popup
  L9_2 = L8_2
  L8_2 = L8_2.change_progress
  L10_2 = L10_1
  L8_2(L9_2, L10_2)
  L8_2 = A0_2._task_popup
  L9_2 = L8_2
  L8_2 = L8_2.destroy
  L8_2(L9_2)
  L8_2 = L0_1.pause
  L9_2 = 0.25
  L8_2(L9_2)
  if L6_2 then
    L9_2 = L6_2
    L8_2 = L6_2.start_animation
    L10_2 = "Skill"
    L11_2 = false
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L6_2
    L8_2 = L6_2.add_animation
    L10_2 = "Idle"
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = L0_1.pause
  L9_2 = 0.5
  L8_2(L9_2)
  if L7_2 then
    L8_2 = {}
    L9_2 = L6_2.position
    L9_2 = L9_2[1]
    L10_2 = L7_2[1]
    L9_2 = L9_2 + L10_2
    L9_2 = L9_2 / 2
    L9_2 = L9_2 + 10
    L10_2 = L6_2.position
    L10_2 = L10_2[2]
    L11_2 = L7_2[2]
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 / 2
    L10_2 = L10_2 - 100
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = A2_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.move_camera_to
    L11_2 = L8_2
    L12_2 = 1
    L13_2 = L8_1.ease_in_out
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L8_2 = L0_1.pause
  L9_2 = 0.5
  L8_2(L9_2)
  L8_2 = A2_2.battle
  L8_2 = L8_2.dark_bridge
  if L8_2 then
    L10_2 = L8_2
    L9_2 = L8_2.start_animation
    L11_2 = "End"
    L9_2(L10_2, L11_2)
    L9_2 = L0_1.pause
    L10_2 = 2.5
    L9_2(L10_2)
    L10_2 = A1_2
    L9_2 = A1_2.open
    L9_2(L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.make_visible
    L11_2 = {}
    L11_2.alpha = 0
    L11_2.time = 0.5
    L9_2(L10_2, L11_2)
    L9_2 = L0_1.pause
    L10_2 = 2
    L9_2(L10_2)
  end
  if L5_2 then
    L9_2 = L5_2.delegate
    if L9_2 then
      L9_2 = A2_2.battle
      L10_2 = L9_2
      L9_2 = L9_2.move_camera_to
      L11_2 = L5_2.position
      L12_2 = 1
      L13_2 = L8_1.ease_in_out
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
  if L4_2 then
    L10_2 = L4_2
    L9_2 = L4_2.make_visible
    L11_2 = {}
    L11_2.alpha = 0
    L11_2.time = 0.5
    L9_2(L10_2, L11_2)
  end
  L9_2 = L0_1.pause
  L10_2 = 1
  L9_2(L10_2)
  L9_2 = A2_2.battle
  L9_2.tutorial_move = nil
  L10_2 = A2_2
  L9_2 = A2_2.show_user_gui
  L9_2(L10_2)
  L10_2 = A2_2
  L9_2 = A2_2.end_pause_battle
  L9_2(L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.stop_move
  L9_2(L10_2)
  L9_2 = L8_1.activate_task
  L10_2 = 6
  L9_2(L10_2)
  L10_2 = A2_2
  L9_2 = A2_2.set_pointer_visible_state
  L11_2 = true
  L9_2(L10_2, L11_2)
  A2_2.speeker = L5_2
  L9_2 = A2_2.npc_popup
  L11_2 = L9_2
  L10_2 = L9_2.set_align
  L12_2 = "left"
  L10_2(L11_2, L12_2)
  L9_2._show_timer = 3
  L10_2 = A2_2.speeker
  L11_2 = L10_2
  L10_2 = L10_2.show_tutor_popup
  L12_2 = L9_2
  L13_2 = TRSTR
  L13_2 = L13_2["isometric_tutor.island_4.dialog_3"]
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L0_1.pause
  L11_2 = 0.2
  L10_2(L11_2)
end

L8_1.play_cleansing_cutscene = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.battle
  L2_2 = L2_2.lava_elemental
  return L2_2
end

L8_1.find_elemental = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.battle
  L2_2 = L2_2.model
  L3_2 = L3_1.isometric_tutorial_map_config
  L3_2 = L3_2.by_id_sorted
  L3_2 = L3_2[5]
  L4_2 = L2_2.map_positions
  L4_2 = L4_2[4]
  if not L4_2 then
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
  end
  L5_2 = L6_1.grid_to_iso
  L6_2 = L4_2[1]
  L7_2 = L3_2.bridge_position
  L7_2 = L7_2[3]
  L6_2 = L6_2 + L7_2
  L7_2 = L6_1.tutor_bridge_size
  L7_2 = L7_2[2]
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = L4_2[2]
  L8_2 = L6_1.island_size
  L7_2 = L7_2 + L8_2
  L8_2 = L6_1.tutor_bridge_size
  L8_2 = L8_2[1]
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  return L5_2(L6_2, L7_2)
end

L8_1.get_bridge_position = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L3_2 = L9_1
  L2_2.island_id = L3_2
  return L2_2
end

L8_1.get_progress_data = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.complete_mobs_thread
  L2_2(L3_2)
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.complete
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.complete = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._mobs_thread
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._mobs_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._mobs_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._mobs_thread = nil
  end
end

L8_1.complete_mobs_thread = L11_1
return L8_1
