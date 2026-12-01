local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.profiler"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "scenes.base_battle_scene"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "scenes.depths_chaos_battle_scene"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "isometric_battle.battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "isometric_battle.player_controller"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.random"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.isometric_battle.battle"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.depths_chaos.scene_shadow"
L13_1 = L13_1(L14_1)
L14_1 = Sandbox
L14_1 = L14_1.Vector2f
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "TestIsometricBattleScene"
L15_1.one_on_stack = true
L15_1.is_static_scene = true
L16_1 = L5_1.setup_music
L15_1.setup_music = L16_1
L16_1 = L5_1.on_enter_to_battle_screen
L15_1.on_enter_to_battle_screen = L16_1
L16_1 = L5_1.update_auras
L15_1.update_auras = L16_1
L16_1 = L5_1.process_pause_window
L15_1.process_pause_window = L16_1
L16_1 = L5_1.create_pause_window
L15_1.create_pause_window = L16_1
L16_1 = L5_1.allow_cancel_battle
L15_1.allow_cancel_battle = L16_1
L16_1 = {}
L17_1 = "joystick"
L18_1 = "swipe"
L16_1[1] = L17_1
L16_1[2] = L18_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.on_pause
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.on_pause = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2._stat_mechanics = "battle_afk"
  L1_2 = {}
  L1_2.fullscreen = true
  L1_2.name = "ui/battle/isometric_battle_scene.layout"
  A0_2.layout = L1_2
  L1_2 = L8_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.player_controller = L1_2
  L1_2 = application
  L1_2 = L1_2.desktop_ui
  if L1_2 then
    A0_2.type_of_control = 2
  else
    A0_2.type_of_control = 1
  end
end

L15_1._init = L17_1
L17_1 = L6_1.on_mouse_down
L15_1.on_mouse_down = L17_1
L17_1 = L6_1.on_mouse_up
L15_1.on_mouse_up = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.player_controller
  if L2_2 then
    L2_2 = A0_2.player_controller
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_move
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L15_1.on_mouse_move = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = GHL
  L3_2 = L3_2.Key
  L3_2 = L3_2.KEY_MINUS
  if A1_2 == L3_2 then
    L3_2 = GHL
    L3_2 = L3_2.KeyMod
    L3_2 = L3_2.KEYMOD_CTRL
    if A2_2 ~= L3_2 then
      L3_2 = GHL
      L3_2 = L3_2.KeyMod
      L3_2 = L3_2.KEYMOD_COMMAND
      if A2_2 ~= L3_2 then
        L3_2 = A0_2.battle
        L3_2 = L3_2.root
        L4_2 = L3_2
        L3_2 = L3_2.GetTransformModificator
        L3_2 = L3_2(L4_2)
        L4_2 = L3_2.Scale
        L4_2 = L4_2 * 0.9
        L3_2.Scale = L4_2
    end
  end
  else
    L3_2 = GHL
    L3_2 = L3_2.Key
    L3_2 = L3_2.KEY_MINUS
    if A1_2 == L3_2 then
      L3_2 = GHL
      L3_2 = L3_2.KeyMod
      L3_2 = L3_2.KEYMOD_CTRL
      if A2_2 ~= L3_2 then
        L3_2 = GHL
        L3_2 = L3_2.KeyMod
        L3_2 = L3_2.KEYMOD_COMMAND
        if A2_2 ~= L3_2 then
          goto lbl_46
        end
      end
      L3_2 = A0_2.battle
      L3_2 = L3_2.root
      L4_2 = L3_2
      L3_2 = L3_2.GetTransformModificator
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2.Scale
      L4_2 = L4_2 * 1.1
      L3_2.Scale = L4_2
    end
  end
  ::lbl_46::
end

L15_1.on_key_down = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L7_2 = nil
  L8_2 = {}
  L8_2[148] = true
  L8_2[149] = true
  L8_2[150] = true
  L8_2[151] = true
  L8_2[152] = true
  L8_2[153] = true
  L8_2[154] = true
  L8_2[1537] = true
  L8_2[1538] = true
  L8_2[1539] = true
  L9_2 = {}
  L10_2 = ipairs
  L11_2 = L9_1.units
  L11_2 = L11_2.by_id_sorted
  if not L11_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.unit_type
    L16_2 = L10_1.unit_type
    L16_2 = L16_2.monster
    if L15_2 == L16_2 then
      L15_2 = L14_2.id
      L15_2 = L8_2[L15_2]
      if not L15_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L9_2
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  L10_2 = L9_1.depths_chaos_map_configs
  L10_2 = L10_2.by_id
  L10_2 = L10_2[A0_2]
  L11_2 = {}
  A1_2.monster_packs = L11_2
  L11_2 = ipairs
  L12_2 = L10_2.packs
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A1_2.monster_packs
    L18_2 = {}
    L19_2 = {}
    L20_2 = L15_2.position
    L20_2 = L20_2[1]
    L21_2 = L15_2.position
    L21_2 = L21_2[2]
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L18_2.position = L19_2
    L18_2.radius = 400
    L18_2.patrol_radius = 200
    L19_2 = {}
    L18_2.monsters = L19_2
    L16_2(L17_2, L18_2)
  end
  L11_2 = A6_2
  L12_2 = A1_2.index
  L12_2 = L12_2 - 2
  L12_2 = L11_2 * L12_2
  L12_2 = L12_2 + 1
  L13_2 = 1
  L14_2 = 0
  L15_2 = L12_2
  L16_2 = L12_2 + L11_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = L9_2[L18_2]
    if L19_2 then
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = A1_2.monster_packs
      L21_2 = L21_2[L13_2]
      L21_2 = L21_2.monsters
      L22_2 = {}
      L23_2 = L19_2.id
      L22_2.id = L23_2
      L22_2.level = A3_2
      L22_2.stars = 1
      L22_2.money = 100
      L20_2(L21_2, L22_2)
      L14_2 = L14_2 + 1
      if L11_2 <= L14_2 then
        L14_2 = 0
        L20_2 = math
        L20_2 = L20_2.min
        L21_2 = L13_2 + 1
        L22_2 = A1_2.monster_packs
        L22_2 = #L22_2
        L20_2 = L20_2(L21_2, L22_2)
        L13_2 = L20_2
      end
    end
  end
  L15_2 = A1_2.monster_packs
  L13_2 = #L15_2
  if A2_2 then
    L15_2 = A1_2.monster_packs
    L15_2 = L15_2[L13_2]
    L16_2 = {}
    L15_2.monsters = L16_2
    L15_2 = ipairs
    L16_2 = A2_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = nil
      L21_2 = L19_2.type
      L22_2 = L10_1.unit_type
      L22_2 = L22_2.hero
      if L21_2 == L22_2 then
        L21_2 = A4_2.model
        L21_2 = L21_2.heroes
        L22_2 = L19_2.id
        L21_2 = L21_2[L22_2]
        L22_2 = L21_2
        L21_2 = L21_2.dump
        L21_2 = L21_2(L22_2)
        L20_2 = L21_2
      else
        L21_2 = L19_2.type
        L22_2 = L10_1.unit_type
        L22_2 = L22_2.pet
        if L21_2 == L22_2 then
          L21_2 = A4_2.model
          L21_2 = L21_2.pets
          L22_2 = L19_2.id
          L21_2 = L21_2[L22_2]
          L22_2 = L21_2
          L21_2 = L21_2.dump
          L21_2 = L21_2(L22_2)
          L20_2 = L21_2
        end
      end
      if L20_2 then
        L21_2 = L19_2.type
        L20_2.type = L21_2
        L20_2.selected_at = A5_2
        L21_2 = table
        L21_2 = L21_2.insert
        L22_2 = A1_2.monster_packs
        L22_2 = L22_2[L13_2]
        L22_2 = L22_2.monsters
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
      end
    end
  end
end

L18_1 = 1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = {}
  L5_2.waves = L6_2
  L6_2 = 10
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L10_2
    L12_2 = L11_1
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L13_2 = L5_2.waves
    L14_2 = {}
    L13_2[L10_2] = L14_2
    L13_2 = L5_2.waves
    L13_2 = L13_2[L10_2]
    L14_2 = A0_2.map_config
    L13_2.map_config = L14_2
    L13_2.index = L10_2
    L14_2 = L9_1.depths_chaos_map_configs
    L14_2 = L14_2.by_type
    L14_2 = L14_2.common
    if 1 < L10_2 and L10_2 ~= L6_2 then
      L16_2 = L12_2
      L15_2 = L12_2.random
      L17_2 = 1
      L18_2 = #L14_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      L13_2.map_config = L15_2
      L15_2 = L17_1
      L16_2 = L13_2.map_config
      L17_2 = L13_2
      L18_2 = nil
      L19_2 = A0_2.enemies_level
      L20_2 = L3_2
      L21_2 = L4_2
      L22_2 = A0_2.monsters_count
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    elseif L10_2 == L6_2 then
      L16_2 = L12_2
      L15_2 = L12_2.random
      L17_2 = 1
      L18_2 = #L14_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      L13_2.map_config = L15_2
      L15_2 = L17_1
      L16_2 = L13_2.map_config
      L17_2 = L13_2
      L18_2 = A0_2.enemies
      L19_2 = A0_2.enemies_level
      L20_2 = L3_2
      L21_2 = L4_2
      L22_2 = A0_2.monsters_count
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    end
  end
  L7_2 = L12_1.create
  L8_2 = L3_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.init_left_camp
  L10_2 = A0_2.heroes_data
  L8_2(L9_2, L10_2)
  L8_2 = L7_1
  L9_2 = L7_2
  L10_2 = A0_2.reskin
  L11_2 = A0_2.player_controller
  L12_2 = A0_2.point_id
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  A0_2.battle = L8_2
end

L15_1.create_battle = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = A1_2.point_id
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 1
  ::lbl_7::
  A0_2.point_id = L2_2
  L2_2 = L4_1.instrumentation_region_begin
  L3_2 = L18_1
  L2_2(L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.checkers_queue
  L3_2 = L2_2
  L2_2 = L2_2.lock
  L2_2(L3_2)
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.pause = false
  L2_2 = A0_2.reskin
  if not L2_2 then
    L2_2 = A1_2.reskin
  end
  A0_2.reskin = L2_2
  L2_2 = A1_2.map_config
  if not L2_2 then
    L2_2 = 1
  end
  A0_2.map_config = L2_2
  L2_2 = A1_2.monsters_count
  if not L2_2 then
    L2_2 = 4
  end
  A0_2.monsters_count = L2_2
  L2_2 = A1_2.battle
  if L2_2 then
    L2_2 = A1_2.battle
    A0_2.battle = L2_2
    L2_2 = A1_2.battle
    L2_2 = L2_2.model
    L2_2 = L2_2.enemy_level
    A0_2.enemies_level = L2_2
    L2_2 = A0_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.restart_after_normal_battle
    L2_2(L3_2)
  else
    L2_2 = A1_2.heroes
    A0_2.heroes = L2_2
    L2_2 = A1_2.enemies
    A0_2.enemies = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.load_heroes_data
    L4_2 = A1_2.heroes
    L5_2 = A1_2.type
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A1_2.enemy_level
    if not L2_2 then
      L2_2 = 60
    end
    A0_2.enemies_level = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.create_battle
    L4_2 = A0_2.enemies
    L5_2 = A1_2.enemy_level
    if not L5_2 then
      L5_2 = 60
    end
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.start
    L2_2(L3_2)
  end
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.battle
  L4_2 = L4_2.screen_scene
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.battle
  L4_2 = L4_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle
  L2_2.ui = A0_2
  L2_2 = collectgarbage
  L3_2 = "collect"
  L2_2(L3_2)
  L2_2 = application
  L2_2 = L2_2.app
  L2_2.FrameInterval = 1
  L2_2 = application
  L2_2 = L2_2.app
  L2_2.ScreenKeepOn = true
  L3_2 = A0_2
  L2_2 = A0_2.setup_music
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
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
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2.left
  L5_2 = L5_2 + 45
  L6_2 = L3_2.position
  L6_2 = L6_2.top
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L3_2.visible = false
  L4_2 = A0_2.player_controller
  L5_2 = L4_2
  L4_2 = L4_2.add_listener
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.type_of_control
    L2_3 = L16_1[L2_3]
    if L2_3 == "swipe" then
      L2_3 = A0_2.battle
      if L2_3 then
        L2_3 = A1_3.x
        if L2_3 ~= 0 then
          L2_3 = A0_2.battle
          L3_3 = L2_3
          L2_3 = L2_3.set_main_hero_destination_point
          L4_3 = A1_3
          L2_3(L3_3, L4_3)
        end
      end
    end
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.is_developer
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "surrender_btn"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2.visible = true
      L6_2 = L4_2
      L5_2 = L4_2.eventMouseButtonClick
      
      function L7_2(A0_3, A1_3, A2_3, A3_3)
        local L4_3, L5_3
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.surrender
        L4_3(L5_3)
      end
      
      L5_2(L6_2, L7_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.on_enter_to_battle_screen
  L4_2(L5_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "level_label"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.level_label_w = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_level_label
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_shadow
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_joystick
  L4_2(L5_2)
  L4_2 = L4_1.instrumentation_region_end
  L5_2 = L18_1
  L4_2(L5_2)
end

L15_1.present = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.scene_shadow
  if L1_2 then
    L1_2 = A0_2.scene_shadow
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  L1_2 = L13_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.scene_shadow = L1_2
  L1_2 = A0_2.scene_shadow
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L15_1.setup_shadow = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  A0_2.heroes_data = L2_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if not L8_2 then
      L8_2 = L9_1.units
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

L15_1.load_heroes_data = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.player_controller
  if L2_2 then
    L2_2 = A0_2.player_controller
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.scene_shadow
  if L2_2 then
    L2_2 = A0_2.scene_shadow
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L15_1.update = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L1_2 = A0_2.scene_shadow
  if L1_2 then
    L1_2 = A0_2.scene_shadow
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L1_2 = A0_2.virtual_joystick
  if L1_2 then
    L1_2 = A0_2.virtual_joystick
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.realign_hero_buttons
  L1_2(L2_2)
end

L15_1.on_screen_resize = L19_1
L19_1 = L5_1.realign_hero_buttons
L15_1.realign_hero_buttons = L19_1
L19_1 = L6_1.setup_joystick
L15_1.setup_joystick = L19_1
L19_1 = L6_1.enable_joystick_root
L15_1.enable_joystick_root = L19_1
L19_1 = L6_1.set_enable_state_heroes_buttons
L15_1.set_enable_state_heroes_buttons = L19_1

function L19_1(A0_2)
  local L1_2
end

L15_1.realign_heroes_buttons_impl = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type_of_control
  L1_2 = L1_2 + 1
  A0_2.type_of_control = L1_2
  L1_2 = A0_2.type_of_control
  L2_2 = L16_1
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    A0_2.type_of_control = 1
  end
  L2_2 = A0_2
  L1_2 = A0_2.enable_joystick_root
  L1_2(L2_2)
end

L15_1.on_next_control_type_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.enemies
  if L1_2 then
    L1_2 = A0_2.heroes
    if L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = require
  L2_2 = "window.campaign.hero_choose_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L3_2 = "campaign"
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = L2_2
      L1_3 = L0_3
      L0_3 = L0_3.get_selected_list
      L0_3 = L0_3(L1_3)
      L1_3 = {}
      L2_3 = L3_1.instance
      L3_3 = L2_3
      L2_3 = L2_3.server_time
      L2_3 = L2_3(L3_3)
      L3_3 = ipairs
      L4_3 = L0_3
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L8_3 = nil
        L9_3 = L7_3.type
        L10_3 = L10_1.unit_type
        L10_3 = L10_3.hero
        if L9_3 == L10_3 then
          L9_3 = L3_1.instance
          L9_3 = L9_3.model
          L9_3 = L9_3.heroes
          L10_3 = L7_3.id
          L9_3 = L9_3[L10_3]
          L10_3 = L9_3
          L9_3 = L9_3.dump
          L9_3 = L9_3(L10_3)
          L8_3 = L9_3
        else
          L9_3 = L7_3.type
          L10_3 = L10_1.unit_type
          L10_3 = L10_3.pet
          if L9_3 == L10_3 then
            L9_3 = L3_1.instance
            L9_3 = L9_3.model
            L9_3 = L9_3.pets
            L10_3 = L7_3.id
            L9_3 = L9_3[L10_3]
            L10_3 = L9_3
            L9_3 = L9_3.dump
            L9_3 = L9_3(L10_3)
            L8_3 = L9_3
          end
        end
        if L8_3 then
          L9_3 = L7_3.type
          L8_3.type = L9_3
          L8_3.selected_at = L2_3
          L9_3 = table
          L9_3 = L9_3.insert
          L10_3 = L1_3
          L11_3 = L8_3
          L9_3(L10_3, L11_3)
        end
      end
      A0_2.heroes = L1_3
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.show_scene
      L5_3 = "TestIsometricBattleScene"
      L6_3 = {}
      L6_3.heroes = L1_3
      L6_3.point_id = "test"
      L6_3.type = "campaign"
      L7_3 = A0_2.enemies
      L6_3.enemies = L7_3
      L7_3 = A0_2.enemies_level
      L6_3.enemy_level = L7_3
      L7_3 = A0_2.map_config
      L6_3.map_config = L7_3
      L7_3 = A0_2.monsters_count
      L6_3.monsters_count = L7_3
      L3_3(L4_3, L5_3, L6_3)
    else
      L0_3 = L2_2.background
      if L0_3 then
        L0_3 = A0_2.battle
        L1_3 = L0_3
        L0_3 = L0_3.load_background
        L0_3(L1_3)
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L15_1.on_Select_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.heroes
  if not L1_2 then
    return
  end
  L1_2 = require
  L2_2 = "window.campaign.hero_choose_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L3_2 = "campaign"
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = L2_2
      L1_3 = L0_3
      L0_3 = L0_3.get_selected_list
      L0_3 = L0_3(L1_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_scene
      L3_3 = "TestIsometricBattleScene"
      L4_3 = {}
      L5_3 = A0_2.heroes
      L4_3.heroes = L5_3
      L4_3.point_id = "test"
      L4_3.type = "campaign"
      L4_3.enemies = L0_3
      L5_3 = A0_2.enemies_level
      L4_3.enemy_level = L5_3
      L5_3 = A0_2.map_config
      L4_3.map_config = L5_3
      L5_3 = A0_2.monsters_count
      L4_3.monsters_count = L5_3
      L1_3(L2_3, L3_3, L4_3)
    else
      L0_3 = L2_2.background
      if L0_3 then
        L0_3 = A0_2.battle
        L1_3 = L0_3
        L0_3 = L0_3.load_background
        L0_3(L1_3)
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L15_1.on_Enemy_Select_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level_label_w
  if L1_2 then
    L1_2 = A0_2.level_label_w
    L2_2 = A0_2.enemies_level
    L1_2.caption = L2_2
  end
end

L15_1.update_level_label = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.enemies_level
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 1
  A0_2.enemies_level = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_level_label
  L1_2(L2_2)
end

L15_1.on_plus_one_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.enemies_level
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 10
  A0_2.enemies_level = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_level_label
  L1_2(L2_2)
end

L15_1.on_plus_ten_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.enemies_level
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 - 1
  A0_2.enemies_level = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_level_label
  L1_2(L2_2)
end

L15_1.on_minus_one_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.enemies_level
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 - 10
  A0_2.enemies_level = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_level_label
  L1_2(L2_2)
end

L15_1.on_minus_ten_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.map_config
  L2_2 = L2_2 + 1
  A0_2.map_config = L2_2
  L2_2 = A0_2.map_config
  L3_2 = L9_1.depths_chaos_map_configs
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  if L2_2 > L3_2 then
    A0_2.map_config = 1
  end
  L2_2 = A0_2.map_config
  A1_2.caption = L2_2
end

L15_1.on_select_level_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.monsters_count
  L2_2 = L2_2 + 1
  A0_2.monsters_count = L2_2
  L2_2 = A0_2.monsters_count
  if 10 < L2_2 then
    A0_2.monsters_count = 1
  end
  L2_2 = "monsters count:"
  L3_2 = A0_2.monsters_count
  L2_2 = L2_2 .. L3_2
  A1_2.caption = L2_2
end

L15_1.on_monsters_count_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.pop_current
  L1_2(L2_2)
end

L15_1.on_back_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = A0_2.battle
  L3_2 = L3_2.thread
  L1_2(L2_2, L3_2)
  L1_2 = require
  L2_2 = "window.shop.shop_market_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2.root_thread
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    L2_3 = A0_2.battle
    L2_3 = L2_3.thread
    L0_3(L1_3, L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.open_shop = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L15_1.allow_cancel_battle = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.scene_shadow
  if L1_2 then
    L1_2 = A0_2.scene_shadow
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
    A0_2.scene_shadow = nil
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L15_1.discard = L19_1
return L15_1
