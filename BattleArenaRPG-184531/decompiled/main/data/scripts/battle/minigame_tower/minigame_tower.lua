local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.minigame_tower.minigame_tower_unit"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = 0.35

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.delegate = A1_2
  L2_2 = {}
  A0_2.rooms = L2_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ThreadsMgr
  L4_2 = L4_2()
  L3_2.DropEmpty = false
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.thread = L2_2
end

L4_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.Update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = pairs
  L3_2 = A0_2.rooms
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.units
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.update
      L14_2 = A1_2
      L12_2(L13_2, L14_2)
    end
  end
end

L4_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = pairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.units
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.destroy
      L12_2(L13_2)
    end
    L7_2 = {}
    L6_2.units = L7_2
  end
end

L4_1.destroy_units = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.chest
  if L1_2 then
    L1_2 = A0_2.chest
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
    L1_2 = A0_2.chest
    L1_2 = L1_2.controller
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2.chest = nil
  end
end

L4_1.destroy_chest = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.destroy_chest
  L1_2(L2_2)
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.destroy_units
  L3_2 = A0_2.rooms
  L1_2(L2_2, L3_2)
  L1_2 = {}
  A0_2.rooms = L1_2
end

L4_1.destroy = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 - A1_2
  L5_2 = A0_2.room_size
  L5_2 = L5_2.w
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 - L5_2
  L5_2 = L2_2.TranslateY
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.Translate = L3_2
end

L4_1.set_right_offset = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.Translate
  L2_2 = {}
  L3_2 = L1_2.x
  L2_2.x = L3_2
  L3_2 = L1_2.y
  L2_2.y = L3_2
  return L2_2
end

L4_1.get_position = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.rooms
  L2_2 = A0_2.max_room_id
  L1_2 = L1_2[L2_2]
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.start_animation
    L10_2 = "Cheer"
    L11_2 = false
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L7_2
    L8_2 = L7_2.current_animation_length
    L8_2 = L8_2(L9_2)
    L2_2 = L8_2
    L9_2 = L7_2
    L8_2 = L7_2.add_animation
    L10_2 = "Idle"
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
  end
  return L2_2
end

L4_1.boss_animation = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.chest
  L1_2 = L1_2.container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.Translate
  L2_2 = A0_2.container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.Translate
  L3_2 = {}
  L4_2 = {}
  L5_2 = L2_2.x
  L6_2 = L1_2.x
  L5_2 = L5_2 + L6_2
  L6_2 = L2_2.y
  L7_2 = L1_2.y
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L4_2 = A0_2.chest
  L4_2 = L4_2.container
  L3_2.object = L4_2
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.hide_container
    L2_3 = A0_2.chest
    L2_3 = L2_3.container
    L3_3 = 0.1
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L3_2.hide = L4_2
  return L3_2
end

L4_1.chest_delegate = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetImage
  L4_2 = "gamedata/art/minigame_tower/"
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.Texture
    if L3_2 then
      L3_2 = L2_2.Texture
      L3_2.Filtered = true
    end
  end
  return L2_2
end

L4_1.get_element_img = L6_1
L6_1 = 0.7

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L8_2 = L2_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.heroes
  L8_2 = L8_2[A1_2]
  L9_2 = L8_2
  L8_2 = L8_2.dump
  L8_2 = L8_2(L9_2)
  L9_2 = L3_1
  L10_2 = L8_2
  L11_2 = {}
  L11_2.hp = A2_2
  L11_2.is_boss = A7_2
  L12_2 = A3_2 or L12_2
  if not A3_2 then
    L12_2 = L6_1
  end
  L11_2.scale = L12_2
  L11_2.pos = A5_2
  L11_2.is_player = false
  L11_2.with_plus = A6_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.put_to_scene
  L12_2 = {}
  L12_2.root = A4_2
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.start_animation
  L12_2 = "Idle"
  L13_2 = true
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2
  L10_2 = L9_2.set_dir
  L12_2 = -1
  L10_2(L11_2, L12_2)
  return L9_2
end

L4_1.load_hero = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.Translate
  L3_2 = A0_2.rooms
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.Translate
  L5_2 = L2_2.x
  L6_2 = L4_2.x
  L5_2 = L5_2 + L6_2
  L6_2 = L2_2.y
  L7_2 = L4_2.y
  L6_2 = L6_2 + L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntRect
  L8_2 = L5_2
  L9_2 = L6_2
  L10_2 = A0_2.room_size
  L10_2 = L10_2.w
  L10_2 = L5_2 + L10_2
  L11_2 = A0_2.room_size
  L11_2 = L11_2.h
  L11_2 = L6_2 + L11_2
  return L7_2(L8_2, L9_2, L10_2, L11_2)
end

L4_1.room_rect = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.room_size
  L1_2 = L1_2.h
  L1_2 = L1_2 * 0.92
  return L1_2
end

L4_1.unit_top = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.container
  L3_2 = A0_2.rooms
  L4_2 = {}
  A0_2.rooms = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.load
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.hide_container
  L6_2 = L2_2
  L7_2 = 0.3
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.destroy_units
    L2_3 = L3_2
    L0_3(L1_3, L2_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = L2_2
  L6_2 = L2_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.TranslateX
  L7_2 = L4_2.TranslateY
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Translate = L5_2
  L5_2 = 0
  L6_2 = pairs
  L7_2 = A0_2.rooms
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.container
    L12_2 = L11_2
    L11_2 = L11_2.GetTransformModificator
    L11_2 = L11_2(L12_2)
    L4_2 = L11_2
    L11_2 = {}
    L12_2 = L4_2.TranslateX
    L13_2 = L4_2.TranslateY
    L14_2 = A0_2.room_size
    L14_2 = L14_2.h
    L13_2 = L13_2 - L14_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L4_2.Translate = L11_2
    L5_2 = L5_2 + 1
  end
  L7_2 = A0_2
  L6_2 = A0_2.drop_rooms
  L8_2 = 0
  L9_2 = nil
  L10_2 = A1_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L0_1.pause
    L1_3 = L5_1
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.dust_effect
    L2_3 = {}
    L3_3 = A0_2.room_size
    L3_3 = L3_3.w
    L3_3 = L3_3 * 0.5
    L4_3 = A0_2.room_size
    L4_3 = L4_3.h
    L5_3 = L5_2
    L5_3 = L5_3 + 0.7
    L4_3 = L4_3 * L5_3
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L1_1.build_sequency
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.ControllerAlpha
  L11_2 = A0_2.container
  L12_2 = L11_2
  L11_2 = L11_2.GetColorModificator
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L9_2.Begin = 0
  L9_2.End = 1
  L9_2[1] = L10_2
  L8_2.time = 0.3
  L8_2[1] = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.Start
  L7_2(L8_2)
end

L4_1.reload_tower = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.get_rooms_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = A0_2.rooms
    L6_2 = L6_2[L5_2]
    if not L6_2 then
      L6_2 = true
      return L6_2
    end
  end
end

L4_1.need_reload = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.get_rooms_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = next
  L3_2 = A0_2.rooms
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.unit_top
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = A0_2.room_size
  L4_2 = L4_2.w
  L4_2 = L4_2 * 0.5
  L5_2 = A0_2.room_size
  L5_2 = L5_2.w
  L5_2 = L5_2 * 0.76
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = pairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.rooms
    L9_2 = L9_2[L7_2]
    L10_2 = L9_2.container
    L11_2 = L9_2.units
    L11_2 = #L11_2
    L12_2 = #L8_2
    L13_2 = {}
    if L11_2 <= 0 then
      L14_2 = A0_2.max_room_id
      L14_2 = L14_2 == L7_2
      L15_2 = ipairs
      L16_2 = L8_2
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L20_2 = L18_2 ~= 1
        L22_2 = A0_2
        L21_2 = A0_2.load_hero
        L23_2 = L19_2.visual
        L24_2 = L19_2.hp
        L25_2 = L19_2.scale
        L26_2 = L10_2
        L27_2 = {}
        L28_2 = L3_2[L18_2]
        L29_2 = L2_2
        L27_2[1] = L28_2
        L27_2[2] = L29_2
        L28_2 = L20_2
        L29_2 = L14_2
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
        L22_2 = table
        L22_2 = L22_2.insert
        L23_2 = L13_2
        L24_2 = L21_2
        L22_2(L23_2, L24_2)
      end
    elseif L11_2 == 1 and L12_2 == 2 then
      L14_2 = L9_2.units
      L14_2 = L14_2[1]
      L16_2 = L14_2
      L15_2 = L14_2.update_hp_info
      L17_2 = {}
      L18_2 = L8_2[1]
      L18_2 = L18_2.hp
      L17_2.hp = L18_2
      L15_2(L16_2, L17_2)
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L13_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
      L15_2 = L8_2[2]
      L17_2 = A0_2
      L16_2 = A0_2.load_hero
      L18_2 = L15_2.visual
      L19_2 = L15_2.hp
      L20_2 = L15_2.scale
      L21_2 = L10_2
      L22_2 = {}
      L23_2 = L3_2[2]
      L24_2 = L2_2
      L22_2[1] = L23_2
      L22_2[2] = L24_2
      L23_2 = true
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L14_2 = L16_2
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L13_2
      L18_2 = L14_2
      L16_2(L17_2, L18_2)
      L17_2 = L14_2
      L16_2 = L14_2.appear_animation
      L16_2(L17_2)
    elseif L11_2 == 2 and L12_2 == 2 then
      L14_2 = L9_2.units
      L14_2 = L14_2[2]
      L16_2 = L14_2
      L15_2 = L14_2.update_hp_info
      L17_2 = {}
      L18_2 = L8_2[1]
      L18_2 = L18_2.hp
      L17_2.hp = L18_2
      L15_2(L16_2, L17_2)
      L16_2 = L14_2
      L15_2 = L14_2.move
      L17_2 = L3_2[1]
      L18_2 = L2_2
      L15_2(L16_2, L17_2, L18_2)
      L16_2 = L14_2
      L15_2 = L14_2.add_animation
      L17_2 = "Idle"
      L18_2 = true
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L13_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
      L15_2 = L8_2[2]
      L17_2 = A0_2
      L16_2 = A0_2.load_hero
      L18_2 = L15_2.visual
      L19_2 = L15_2.hp
      L20_2 = L15_2.scale
      L21_2 = L10_2
      L22_2 = {}
      L23_2 = L3_2[2]
      L24_2 = L2_2
      L22_2[1] = L23_2
      L22_2[2] = L24_2
      L23_2 = true
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L14_2 = L16_2
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L13_2
      L18_2 = L14_2
      L16_2(L17_2, L18_2)
      L17_2 = L14_2
      L16_2 = L14_2.appear_animation
      L16_2(L17_2)
      L16_2 = L9_2.units
      L14_2 = L16_2[1]
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L13_2
      L18_2 = L14_2
      L16_2(L17_2, L18_2)
      L17_2 = L14_2
      L16_2 = L14_2.set_visible
      L18_2 = false
      
      function L19_2()
        local L0_3, L1_3
        L0_3 = L14_2
        L1_3 = L0_3
        L0_3 = L0_3.destroy
        L0_3(L1_3)
        L13_2[3] = nil
      end
      
      L16_2(L17_2, L18_2, L19_2)
    else
      L13_2 = L9_2.units
    end
    L9_2.units = L13_2
  end
end

L4_1.update_enemies = L7_1
L7_1 = 5
L8_1 = 3.2
L9_1 = 0.8333333333333334
L10_1 = {}
L11_1 = 1
L12_1 = 2
L13_1 = 1
L14_1 = 2
L15_1 = 3
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L10_1[4] = L14_1
L10_1[5] = L15_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L7_1
  return L1_2
end

L4_1.get_chest_room = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L4_1.get_room_visuals = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L8_1
  return L1_2
end

L4_1.get_stages_visible = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_element_img
  L3_2 = "room_visual1"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_stages_visible
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L4_2 = L9_1
  L3_2 = L3_2 * L4_2
  L4_2 = L1_2.Height
  L4_2 = L4_2 * L2_2
  L3_2 = L3_2 / L4_2
  L4_2 = A0_2.room_size
  if not L4_2 then
    L4_2 = {}
    L5_2 = L1_2.Width
    L5_2 = L5_2 * L3_2
    L4_2.w = L5_2
    L5_2 = L1_2.Height
    L5_2 = L5_2 * L3_2
    L4_2.h = L5_2
    A0_2.room_size = L4_2
  end
  A0_2.assets_scale = L3_2
end

L4_1.setup_room_size = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.load_skeleton_animation
  L2_2 = {}
  L2_2.skelet = "/images/animations/minigame_tower_chest.nxa"
  L3_2 = A0_2.assets_scale
  L2_2.scale = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = L1_2.controller
  L2_2(L3_2, L4_2)
  L2_2 = L1_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = "animation"
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
  return L1_2
end

L4_1.create_chest = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2.delegate
  L1_2 = L1_2.root
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_rooms_data
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_room_size
  L3_2(L4_2)
  L3_2 = A0_2.assets_scale
  L5_2 = A0_2
  L4_2 = A0_2.get_stages_visible
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.room_size
  L5_2 = L5_2.h
  L5_2 = L4_2 * L5_2
  A0_2.tower_base_y = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L7_2 = L1_2
  L6_2 = L1_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  A0_2.container = L5_2
  L7_2 = L5_2
  L6_2 = L5_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  if L2_2 then
    L7_2 = next
    L8_2 = L2_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_44
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.create_chest
  L7_2 = L7_2(L8_2)
  A0_2.chest = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.AddObject
  L9_2 = A0_2.chest
  L9_2 = L9_2.container
  L7_2(L8_2, L9_2)
  L7_2 = {}
  L8_2 = 0
  L9_2 = A0_2.tower_base_y
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Translate = L7_2
  do return end
  ::lbl_44::
  L7_2 = Sandbox
  L7_2 = L7_2.Container
  L7_2 = L7_2()
  A0_2.break_room_layer = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.AddObject
  L9_2 = A0_2.break_room_layer
  L7_2(L8_2, L9_2)
  L7_2 = 0
  L9_2 = A0_2
  L8_2 = A0_2.get_element_img
  L10_2 = "tower_roof"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.SetSize
  L11_2 = L8_2.Width
  L11_2 = L11_2 * L3_2
  L12_2 = L8_2.Height
  L12_2 = L12_2 * L3_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L8_2.Height
  L10_2 = 26 * L3_2
  L9_2 = L9_2 - L10_2
  L7_2 = L7_2 + L9_2
  L10_2 = Sandbox
  L10_2 = L10_2.Container
  L10_2 = L10_2()
  L12_2 = L5_2
  L11_2 = L5_2.AddObject
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  A0_2.shadow_container = L10_2
  L12_2 = A0_2
  L11_2 = A0_2.get_element_img
  L13_2 = "tower_shadow"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L10_2
  L12_2 = L10_2.AddObject
  L14_2 = L0_1.new
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.Sprite
  L16_2 = L16_2()
  L15_2.Image = L11_2
  L15_2[1] = L16_2
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L14_2(L15_2)
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
  L13_2 = L11_2
  L12_2 = L11_2.SetSize
  L14_2 = L11_2.Width
  L14_2 = L14_2 * L3_2
  L15_2 = L11_2.Height
  L15_2 = L15_2 * L3_2
  L12_2(L13_2, L14_2, L15_2)
  A0_2.max_room_id = 0
  L12_2 = {}
  L13_2 = pairs
  L14_2 = L2_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L12_2
    L20_2 = {}
    L20_2.id = L16_2
    L20_2.enemies = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = math
    L18_2 = L18_2.max
    L19_2 = A0_2.max_room_id
    L20_2 = L16_2
    L18_2 = L18_2(L19_2, L20_2)
    A0_2.max_room_id = L18_2
  end
  L13_2 = table
  L13_2 = L13_2.sort
  L14_2 = L12_2
  
  function L15_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L13_2(L14_2, L15_2)
  L14_2 = A0_2
  L13_2 = A0_2.get_chest_room
  L13_2 = L13_2(L14_2)
  L15_2 = A0_2
  L14_2 = A0_2.get_room_visuals
  L14_2 = L14_2(L15_2)
  L15_2 = pairs
  L16_2 = L12_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = {}
    L21_2 = {}
    L20_2.units = L21_2
    L22_2 = A0_2
    L21_2 = A0_2.get_element_img
    L23_2 = "room_visual"
    L24_2 = L19_2.id
    L24_2 = L14_2[L24_2]
    L23_2 = L23_2 .. L24_2
    L21_2 = L21_2(L22_2, L23_2)
    L23_2 = L21_2
    L22_2 = L21_2.SetSize
    L24_2 = L21_2.Width
    L24_2 = L24_2 * L3_2
    L25_2 = L21_2.Height
    L25_2 = L25_2 * L3_2
    L22_2(L23_2, L24_2, L25_2)
    L22_2 = Sandbox
    L22_2 = L22_2.Container
    L22_2 = L22_2()
    L24_2 = L22_2
    L23_2 = L22_2.AddObject
    L25_2 = L0_1.new
    L26_2 = {}
    L27_2 = Sandbox
    L27_2 = L27_2.Sprite
    L27_2 = L27_2()
    L26_2.Image = L21_2
    L26_2[1] = L27_2
    L25_2, L26_2, L27_2 = L25_2(L26_2)
    L23_2(L24_2, L25_2, L26_2, L27_2)
    L24_2 = L5_2
    L23_2 = L5_2.AddObject
    L25_2 = L22_2
    L23_2(L24_2, L25_2)
    L24_2 = L22_2
    L23_2 = L22_2.GetTransformModificator
    L23_2 = L23_2(L24_2)
    L24_2 = {}
    L25_2 = 0
    L26_2 = L7_2
    L24_2[1] = L25_2
    L24_2[2] = L26_2
    L23_2.Translate = L24_2
    L23_2 = A0_2.room_size
    L23_2 = L23_2.h
    L7_2 = L7_2 + L23_2
    L23_2 = next
    L24_2 = A0_2.rooms
    L23_2 = L23_2(L24_2)
    if not L23_2 then
      L24_2 = L22_2
      L23_2 = L22_2.AddObject
      L25_2 = L0_1.new
      L26_2 = {}
      L27_2 = Sandbox
      L27_2 = L27_2.Sprite
      L27_2 = L27_2()
      L26_2.Image = L8_2
      L26_2[1] = L27_2
      L25_2, L26_2, L27_2 = L25_2(L26_2)
      L23_2(L24_2, L25_2, L26_2, L27_2)
      L23_2 = {}
      L24_2 = A0_2.room_size
      L24_2 = L24_2.w
      L25_2 = L8_2.Width
      L24_2 = L24_2 - L25_2
      L24_2 = 0.5 * L24_2
      L24_2 = L24_2 - 1
      L24_2 = -L24_2
      L24_2 = L24_2 / L3_2
      L25_2 = math
      L25_2 = L25_2.floor
      L26_2 = L9_2 / L3_2
      L25_2, L26_2, L27_2 = L25_2(L26_2)
      L23_2[1] = L24_2
      L23_2[2] = L25_2
      L23_2[3] = L26_2
      L23_2[4] = L27_2
      L8_2.Hotspot = L23_2
    end
    L20_2.container = L22_2
    L23_2 = A0_2.rooms
    L24_2 = L19_2.id
    L23_2[L24_2] = L20_2
    L23_2 = L19_2.id
    if L13_2 == L23_2 then
      L24_2 = A0_2
      L23_2 = A0_2.create_chest
      L23_2 = L23_2(L24_2)
      A0_2.chest = L23_2
      L23_2 = A0_2.chest
      L23_2 = L23_2.container
      L24_2 = L23_2
      L23_2 = L23_2.GetTransformModificator
      L23_2 = L23_2(L24_2)
      L24_2 = {}
      L25_2 = A0_2.room_size
      L25_2 = L25_2.w
      L25_2 = L25_2 * 0.76
      L26_2 = A0_2.room_size
      L26_2 = L26_2.h
      L26_2 = L26_2 * 0.8
      L24_2[1] = L25_2
      L24_2[2] = L26_2
      L23_2.Translate = L24_2
      L24_2 = L22_2
      L23_2 = L22_2.AddObject
      L25_2 = A0_2.chest
      L25_2 = L25_2.container
      L23_2(L24_2, L25_2)
    end
  end
  L16_2 = L10_2
  L15_2 = L10_2.GetTransformModificator
  L15_2 = L15_2(L16_2)
  L16_2 = {}
  L17_2 = A0_2.room_size
  L17_2 = L17_2.w
  L18_2 = L11_2.Width
  L17_2 = L17_2 - L18_2
  L17_2 = 0.5 * L17_2
  L18_2 = L11_2.Height
  L18_2 = L18_2 * 0.5
  L18_2 = L7_2 - L18_2
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L15_2.Translate = L16_2
  L15_2 = {}
  L16_2 = 0
  L17_2 = A0_2.tower_base_y
  L17_2 = L17_2 - L7_2
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L6_2.Translate = L15_2
  L16_2 = A0_2
  L15_2 = A0_2.update_enemies
  L15_2(L16_2)
end

L4_1.load = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A0_2.rooms
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.container
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.Translate
  L6_2 = A0_2.container
  L7_2 = L6_2
  L6_2 = L6_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.Translate
  L7_2 = {}
  L8_2 = L5_2.x
  L9_2 = L6_2.x
  L8_2 = L8_2 + L9_2
  L7_2.x = L8_2
  L8_2 = L5_2.y
  L9_2 = L6_2.y
  L8_2 = L8_2 + L9_2
  L7_2.y = L8_2
  L8_2 = ipairs
  L9_2 = A0_2.rooms
  L9_2 = L9_2[A1_2]
  L9_2 = L9_2.units
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L12_2
    L13_2 = L12_2.bonus_animation
    L15_2 = A0_2.delegate
    L16_2 = L7_2
    L17_2 = A2_2
    L18_2 = A3_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    A3_2 = nil
  end
end

L4_1.mobs_bonus_animation = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = ipairs
  L4_2 = A0_2.rooms
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.attack
    L10_2 = {}
    L10_2.win = A2_2
    L8_2(L9_2, L10_2)
  end
end

L4_1.mobs_agro = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = ui_event_sound
  L6_2 = "snd_throw_projectile_weapons_3"
  L5_2(L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.build_sequency
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.ControllerTranslate
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L11_2 = L5_2.Translate
  L9_2.Begin = L11_2
  L11_2 = {}
  L12_2 = L5_2.TranslateX
  L13_2 = L5_2.TranslateY
  L13_2 = L13_2 + A2_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2.End = L11_2
  L9_2[1] = L10_2
  L10_2 = L5_1
  L8_2.time = L10_2
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = ui_event_sound
    L1_3 = "snd_weak_explosion_2"
    L0_3(L1_3)
    L0_3 = A3_2
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.shake_animation
      L2_3 = A1_2
      L3_3 = A3_2
      L0_3(L1_3, L2_3, L3_3)
    end
    L0_3 = A4_2
    if L0_3 then
      L0_3 = A4_2
      L0_3()
    end
  end
  
  L8_2.on_end = L10_2
  L8_2[1] = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.Start
  L7_2(L8_2)
end

L4_1.drop_container = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.play_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/animations/minigame_tower_dust.nxa"
  L4_2 = A0_2.assets_scale
  L3_2.scale = L4_2
  L3_2.mix = 0
  L4_2 = A0_2.container
  L3_2.container = L4_2
  L4_2 = A0_2.thread
  L3_2.thread = L4_2
  L4_2 = {}
  L3_2.play = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = "Start"
  L6_2 = 1
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_2.container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L3_2.Translate = A1_2
end

L4_1.dust_effect = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A2_2 * 0.8
  L3_2 = 0.2 + L3_2
  L4_2 = A2_2 % 2
  if L4_2 == 0 then
    L4_2 = 1
    if L4_2 then
      goto lbl_10
    end
  end
  L4_2 = -1
  ::lbl_10::
  L5_2 = L3_2 * L4_2
  L7_2 = A1_2
  L6_2 = A1_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = A0_2.room_size
  L8_2 = L8_2.w
  L8_2 = L8_2 * 0.5
  L9_2 = A0_2.room_size
  L9_2 = L9_2.h
  L9_2 = L9_2 * 0.9
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Origin = L7_2
  L7_2 = L1_1.build_sequency
  L8_2 = {}
  L9_2 = {}
  L10_2 = {}
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.ControllerTranslate
  L13_2 = L6_2
  L12_2 = L12_2(L13_2)
  L13_2 = L6_2.Translate
  L11_2.Begin = L13_2
  L13_2 = {}
  L14_2 = L6_2.Translate
  L14_2 = L14_2.x
  L15_2 = L5_2 * 2
  L14_2 = L14_2 + L15_2
  L15_2 = L6_2.Translate
  L15_2 = L15_2.y
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.End = L13_2
  L11_2[1] = L12_2
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerAngle
  L14_2 = L6_2
  L13_2 = L13_2(L14_2)
  L12_2.Begin = 0
  L14_2 = math
  L14_2 = L14_2.pi
  L14_2 = L5_2 * L14_2
  L14_2 = L14_2 / 128
  L12_2.End = L14_2
  L12_2[1] = L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.time = 0.15
  L9_2[1] = L10_2
  L10_2 = {}
  L11_2 = {}
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerTranslate
  L14_2 = L6_2
  L13_2 = L13_2(L14_2)
  L14_2 = {}
  L15_2 = L6_2.Translate
  L15_2 = L15_2.x
  L16_2 = L5_2 * 2
  L15_2 = L15_2 + L16_2
  L16_2 = L6_2.Translate
  L16_2 = L16_2.y
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L12_2.Begin = L14_2
  L14_2 = {}
  L15_2 = L6_2.Translate
  L15_2 = L15_2.x
  L16_2 = L5_2 * 1
  L15_2 = L15_2 - L16_2
  L16_2 = L6_2.Translate
  L16_2 = L16_2.y
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L12_2.End = L14_2
  L12_2[1] = L13_2
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.ControllerAngle
  L15_2 = L6_2
  L14_2 = L14_2(L15_2)
  L15_2 = math
  L15_2 = L15_2.pi
  L15_2 = L5_2 * L15_2
  L15_2 = L15_2 / 128
  L13_2.Begin = L15_2
  L15_2 = math
  L15_2 = L15_2.pi
  L15_2 = -L15_2
  L15_2 = L5_2 * L15_2
  L15_2 = L15_2 / 194
  L13_2.End = L15_2
  L13_2[1] = L14_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.time = 0.2
  L10_2[1] = L11_2
  L11_2 = {}
  L12_2 = {}
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.ControllerElastic
  L15_2 = L0_1.new
  L16_2 = {}
  L17_2 = Sandbox
  L17_2 = L17_2.ControllerTranslate
  L18_2 = L6_2
  L17_2 = L17_2(L18_2)
  L18_2 = {}
  L19_2 = L6_2.Translate
  L19_2 = L19_2.x
  L20_2 = L5_2 * 1
  L19_2 = L19_2 - L20_2
  L20_2 = L6_2.Translate
  L20_2 = L20_2.y
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L16_2.Begin = L18_2
  L18_2 = L6_2.Translate
  L16_2.End = L18_2
  L16_2[1] = L17_2
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L15_2(L16_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L13_2.Phases = 1
  L13_2.Hard = 6
  L13_2[1] = L14_2
  L14_2 = {}
  L15_2 = Sandbox
  L15_2 = L15_2.ControllerAngle
  L16_2 = L6_2
  L15_2 = L15_2(L16_2)
  L16_2 = -L5_2
  L17_2 = math
  L17_2 = L17_2.pi
  L16_2 = L16_2 * L17_2
  L16_2 = L16_2 / 194
  L14_2.Begin = L16_2
  L14_2.End = 0
  L14_2[1] = L15_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.time = 0.15
  L11_2[1] = L12_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.Start
  L8_2(L9_2)
end

L4_1.shake_animation = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L1_1.build_sequency
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L9_2 = A1_2
  L8_2 = A1_2.GetColorModificator
  L8_2, L9_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.Begin = 1
  L6_2.End = 0
  L6_2[1] = L7_2
  L5_2.time = A2_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.RemoveFromScene
    L0_3(L1_3)
  end
  
  L5_2.on_end = L7_2
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
end

L4_1.hide_container = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  if not A2_2 then
    A2_2 = 0
  end
  L4_2 = A0_2.room_size
  L4_2 = L4_2.h
  L5_2 = false
  L6_2 = 0.05
  L7_2 = 0
  L8_2 = 1
  L9_2 = A0_2.max_room_id
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = A0_2.rooms
    L12_2 = L12_2[L11_2]
    if L12_2 and L11_2 > A2_2 then
      L13_2 = L0_1.call_delayed
      L14_2 = A0_2.thread
      L15_2 = L7_2 * L6_2
      L15_2 = A1_2 + L15_2
      L16_2 = L4_1.drop_container
      L17_2 = A0_2
      L18_2 = L12_2.container
      L19_2 = L4_2
      L20_2 = L7_2
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L7_2 = L7_2 + 1
    elseif L12_2 and L11_2 < A2_2 then
      if L5_2 then
        L13_2 = L0_1.call_delayed
        L14_2 = A0_2.thread
        L15_2 = L5_1
        L15_2 = A1_2 + L15_2
        L16_2 = L4_1.shake_animation
        L17_2 = A0_2
        L18_2 = L12_2.container
        L19_2 = L7_2
        L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      else
        L5_2 = true
      end
    end
  end
  if A3_2 then
    L8_2 = L0_1.call_delayed
    L9_2 = A0_2.thread
    L10_2 = L5_1
    L10_2 = L10_2 + A1_2
    L11_2 = L7_2 * L6_2
    L10_2 = L10_2 + L11_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L4_1.drop_rooms = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.rooms
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.container
  L4_2 = A0_2.rooms
  L4_2[A1_2] = nil
  L4_2 = next
  L5_2 = A0_2.rooms
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.container
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = A0_2.chest
    L6_2 = L6_2.container
    L4_2(L5_2, L6_2)
    L5_2 = L3_2
    L4_2 = L3_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.chest
    L5_2 = L5_2.container
    L6_2 = L5_2
    L5_2 = L5_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L4_2.TranslateX
    L8_2 = L5_2.TranslateX
    L7_2 = L7_2 + L8_2
    L8_2 = L4_2.TranslateY
    L9_2 = L5_2.TranslateY
    L8_2 = L8_2 + L9_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.Translate = L6_2
    L6_2 = A2_2
    L6_2()
    return
  end
  L4_2 = 0.5
  L5_2 = A0_2.break_room_layer
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = L0_1.call_delayed
  L6_2 = A0_2.thread
  L7_2 = L4_2
  L8_2 = L4_1.hide_container
  L9_2 = A0_2
  L10_2 = L3_2
  L11_2 = L5_1
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = A0_2
  L5_2 = A0_2.drop_rooms
  L7_2 = L4_2
  L8_2 = A1_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L4_1.break_room = L11_1
return L4_1
