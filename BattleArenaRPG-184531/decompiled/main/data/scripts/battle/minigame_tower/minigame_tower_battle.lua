local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.minigame_tower.minigame_tower_unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.minigame_tower.minigame_tower"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2)
  local L2_2
  A0_2.delegate = A1_2
  L2_2 = {}
  A0_2.units = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2.root = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.left_right_offset
  L3_2 = A0_2.tower
  L3_2 = L3_2.tower_base_y
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L7_1.hero_start_pos = L8_1
L8_1 = 1
L9_1 = 0.7

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = L8_1
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2
  L1_2 = L1_2.dump
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active_skin
  if L2_2 then
    L2_2 = L4_1.skins
    L2_2 = L2_2.by_id
    L3_2 = L1_2.active_skin
    L2_2 = L2_2[L3_2]
    if L2_2 then
      goto lbl_18
    end
  end
  L2_2 = nil
  ::lbl_18::
  L3_2 = L2_1
  L4_2 = L1_2
  L5_2 = {}
  L6_2 = A0_2.data
  L6_2 = L6_2.hero_attack_value
  L5_2.hp = L6_2
  L6_2 = L9_1
  L5_2.scale = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.hero_start_pos
  L6_2 = L6_2(L7_2)
  L5_2.pos = L6_2
  L5_2.is_player = true
  if L2_2 then
    L6_2 = L2_2.skelet
    if L6_2 then
      goto lbl_36
    end
  end
  L6_2 = nil
  ::lbl_36::
  L5_2.skelet = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.put_to_scene
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.start_animation
  L6_2 = "Idle"
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.units
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L7_1.load_hero = L10_1
L10_1 = 720

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1
  L2_2 = A0_2.bg_scale
  L1_2 = L1_2 * L2_2
  L2_2 = A0_2._background_img
  L2_2 = L2_2.Width
  L3_2 = A0_2.bg_scale
  L2_2 = L2_2 * L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / L2_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / L1_2
  A0_2.scale = L4_2
  L4_2 = A0_2.scale
  if L3_2 > L4_2 then
    A0_2.scale = L3_2
  end
  L4_2 = A0_2.root_container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.scale
  L4_2.Scale = L5_2
end

L7_1.on_resize = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L2_2 = L2_2 / L1_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2._background_img
  L4_2 = L4_2.Width
  L3_2 = L3_2 / L4_2
  if L2_2 < L3_2 then
    L2_2 = L3_2
  end
  A0_2.bg_scale = L2_2
  L4_2 = A0_2.background_container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L4_2.Scale = L2_2
  L5_2 = A0_2._background_img
  L5_2 = L5_2.Width
  L6_2 = A0_2.bg_scale
  L5_2 = L5_2 * L6_2
  L6_2 = L4_2.TranslateX
  L6_2 = L6_2 + L5_2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  if L6_2 < L7_2 then
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    L6_2 = L6_2 - L5_2
    L4_2.TranslateX = L6_2
  end
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L7_2 = A0_2._background_img
  L7_2 = L7_2.Height
  L8_2 = A0_2.bg_scale
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 - L7_2
  L4_2.TranslateY = L6_2
end

L7_1.setup_background_scale = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.create_delayed_container
  L2_2 = {}
  L3_2 = {}
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 / 2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L5_2 = L5_2 / 2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L1_2 = L1_2(L2_2)
  A0_2.background_container = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = battle
  L4_2 = L4_2.Background
  if not L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.Background
  end
  L4_2 = L4_2()
  L3_2.Fullscreen = false
  L3_2.Filtered = true
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Load
  L5_2 = A0_2._background_img
  L5_2 = L5_2.file
  L6_2 = application
  L6_2 = L6_2.resources
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_2
  L3_2 = L1_2.AddObject
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._background_img
  L3_2 = L3_2.Width
  if not L3_2 then
    L3_2 = A0_2._background_img
    L4_2 = L2_2.Width
    L3_2.Width = L4_2
    L3_2 = A0_2._background_img
    L4_2 = L2_2.Height
    L3_2.Height = L4_2
  end
  L3_2 = A0_2.background_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_background_scale
  L3_2(L4_2)
end

L7_1.load_background = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2.tower
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.update = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.root_container = A1_2
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = "gamedata/art/backgrounds/bg_minigame_tower"
  L3_2 = L3_2(L4_2)
  L2_2.file = L3_2
  A0_2._background_img = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_background
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_resize
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.AddObject
  L4_2 = A0_2.background_container
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.AddObject
  L4_2 = A0_2.root
  L2_2(L3_2, L4_2)
  L2_2 = L3_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.tower = L2_2
  L2_2 = A0_2.tower
  L3_2 = L2_2
  L2_2 = L2_2.load
  L4_2 = A0_2.root
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_hero
  L2_2 = L2_2(L3_2)
  A0_2.hero = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.align_objects
  L2_2(L3_2)
end

L7_1.present = L11_1
L11_1 = 250

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = application
  L1_2 = L1_2.size
  L1_2 = L1_2.width
  L2_2 = L11_1
  L1_2 = L1_2 - L2_2
  L1_2 = 0.5 * L1_2
  A0_2.left_right_offset = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.hero_start_pos
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.hero
  L4_2 = L3_2
  L3_2 = L3_2.set_pos
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.tower
  L4_2 = L3_2
  L3_2 = L3_2.set_right_offset
  L5_2 = A0_2.left_right_offset
  L3_2(L4_2, L5_2)
end

L7_1.align_objects = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_data
  L1_2 = L1_2(L2_2)
  A0_2.data = L1_2
end

L7_1.update_battle_data = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.data
  if L1_2 then
    L1_2 = A0_2.data
    L1_2 = L1_2.rooms
  end
  return L1_2
end

L7_1.get_rooms_data = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A2_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.on_finish_attack_room
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A0_2.hero
  L4_2 = L3_2
  L3_2 = L3_2.start_animation
  L5_2 = "Idle"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_rooms_data
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.hero_start_pos
      L4_2 = L4_2(L5_2)
      L5_2 = {}
      L6_2 = A0_2.hero
      L6_2 = L6_2.position
      L6_2 = L6_2.x
      L7_2 = A0_2.hero
      L7_2 = L7_2.position
      L7_2 = L7_2.y
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L7_2 = A0_2
      L6_2 = A0_2.go_through_portal
      L8_2 = L5_2
      L9_2 = L4_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  L4_2 = A0_2.tower
  L5_2 = L4_2
  L4_2 = L4_2.break_room
  L6_2 = A1_2
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.tower
    L1_3 = L0_3
    L0_3 = L0_3.update_enemies
    L0_3(L1_3)
    L0_3 = A0_2.delegate
    L1_3 = L0_3
    L0_3 = L0_3.on_finish_attack_room
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2, L7_2)
end

L7_1.on_finish_attack_room = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.hero_start_pos
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.hero
  L4_2 = L3_2
  L3_2 = L3_2.set_visible
  L5_2 = false
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.hero
    L1_3 = L0_3
    L0_3 = L0_3.set_visible
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.hero
    L1_3 = L0_3
    L0_3 = L0_3.set_pos
    L2_3 = L2_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.hero
    L1_3 = L0_3
    L0_3 = L0_3.start_animation
    L2_3 = "Idle"
    L3_3 = true
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2.hero
    L1_3 = L0_3
    L0_3 = L0_3.update_hp_info
    L2_3 = {}
    L3_3 = A0_2.data
    L3_3 = L3_3.hero_attack_value
    L2_3.hp = L3_3
    L0_3(L1_3, L2_3)
  end
  
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.tower
  L4_2 = L3_2
  L3_2 = L3_2.need_reload
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.tower
    L4_2 = L3_2
    L3_2 = L3_2.reload_tower
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A1_2
    L4_2 = true
    L3_2(L4_2)
  end
end

L7_1.get_ready_to_attack = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.tower
  L4_2 = L3_2
  L3_2 = L3_2.mobs_agro
  L5_2 = A1_2
  L6_2 = not A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero
  L4_2 = L3_2
  L3_2 = L3_2.attack
  L5_2 = {}
  L5_2.win = A2_2
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.delegate
    L1_3 = L0_3
    L0_3 = L0_3.complete_room
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_finish_attack_room
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L5_2.on_end = L6_2
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A2_2
    if not L0_3 then
      return
    end
    L0_3 = A0_2.hero
    L1_3 = L0_3
    L0_3 = L0_3.hp_bar_pos
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.tower
    L2_3 = L1_3
    L1_3 = L1_3.mobs_bonus_animation
    L3_3 = A1_2
    L4_3 = L0_3
    
    function L5_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_2.delegate
      L1_4 = L0_4
      L0_4 = L0_4.complete_room
      L2_4 = A1_2
      L0_4(L1_4, L2_4)
      L0_4 = A0_2.hero
      L1_4 = L0_4
      L0_4 = L0_4.update_hp_info
      L2_4 = {}
      L3_4 = A0_2.data
      L3_4 = L3_4.hero_attack_value
      L2_4.hp = L3_4
      L0_4(L1_4, L2_4)
    end
    
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_rooms_data
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L2_3 = next
      L3_3 = L1_3
      L2_3 = L2_3(L3_3)
      if L2_3 then
        goto lbl_27
      end
    end
    L2_3 = A0_2.delegate
    L3_3 = L2_3
    L2_3 = L2_3.on_last_hero_win_animation_started
    L2_3(L3_3)
    ::lbl_27::
  end
  
  L5_2.on_last_animation = L6_2
  L3_2(L4_2, L5_2)
end

L7_1.on_hero_enter = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.play_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/scenes/dungeon/map/portal_anim.nxa"
  L3_2.scale = 0.03
  L4_2 = application
  L4_2 = L4_2.thread
  L3_2.thread = L4_2
  L4_2 = A0_2.root_container
  L3_2.container = L4_2
  L4_2 = {}
  L3_2.play = L4_2
  L3_2.shared = true
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.transform
  L3_2.Translate = A1_2
  L4_2 = L2_2
  L3_2 = L2_2.play
  L5_2 = "Start"
  L3_2(L4_2, L5_2)
  return L2_2
end

L7_1.open_portal = L12_1
L12_1 = 0.3
L13_1 = 0.3

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = ui_event_sound
  L5_2 = "snd_karma_ability_2"
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.open_portal
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.hero
  L6_2 = L5_2
  L5_2 = L5_2.set_pos
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.hero
  L6_2 = L5_2
  L5_2 = L5_2.set_visible
  L7_2 = false
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L5_1.fade_out
    L1_3 = L4_2.container
    L2_3 = L13_1
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = application
    L1_3 = L1_3.thread
    L2_3 = L1_3
    L1_3 = L1_3.AddThread
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.open_portal
    L3_3 = A2_2
    L1_3 = L1_3(L2_3, L3_3)
    L4_2 = L1_3
    L1_3 = A0_2.hero
    L2_3 = L1_3
    L1_3 = L1_3.set_pos
    L3_3 = A2_2
    L1_3(L2_3, L3_3)
    L1_3 = A0_2.hero
    L2_3 = L1_3
    L1_3 = L1_3.set_visible
    L3_3 = true
    
    function L4_3()
      local L0_4, L1_4, L2_4
      L0_4 = L5_1.fade_out
      L1_4 = L4_2.container
      L2_4 = L13_1
      L0_4 = L0_4(L1_4, L2_4)
      L0_3 = L0_4
      L0_4 = application
      L0_4 = L0_4.thread
      L1_4 = L0_4
      L0_4 = L0_4.AddThread
      L2_4 = L0_3
      L0_4(L1_4, L2_4)
      L0_4 = A3_2
      if L0_4 then
        L0_4 = A3_2
        L0_4()
      end
    end
    
    L5_3 = L12_1
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L9_2 = L12_1
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L7_1.go_through_portal = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.tower
  L4_2 = L3_2
  L3_2 = L3_2.room_rect
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.hero_start_pos
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L3_2.left
  L7_2 = A0_2.tower
  L7_2 = L7_2.room_size
  L7_2 = L7_2.w
  L7_2 = L7_2 * 0.18
  L6_2 = L6_2 + L7_2
  L7_2 = L3_2.top
  L8_2 = A0_2.tower
  L9_2 = L8_2
  L8_2 = L8_2.unit_top
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.go_through_portal
  L8_2 = L4_2
  L9_2 = L5_2
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_enter
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L7_1.attack_room = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.hero
  L2_2 = L1_2
  L1_2 = L1_2.destroy
  L1_2(L2_2)
  L1_2 = A0_2.tower
  L2_2 = L1_2
  L1_2 = L1_2.destroy
  L1_2(L2_2)
end

L7_1.discard = L14_1
return L7_1
