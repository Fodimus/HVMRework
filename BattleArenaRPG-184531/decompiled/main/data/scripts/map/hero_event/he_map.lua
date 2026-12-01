local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.map_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.pvp_battle"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.hero_event.unit"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.actions.hero_event.pet_unit"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "map.hero_event.he_roads"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.actions.hero_event.clouds_layer"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.animation"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.random"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L3_1
L13_1 = L13_1(L14_1)
L13_1.name = "hero_event_map"
L13_1.images_prefix = "images/scenes/hero_event/map/"
L13_1.background_name = "background"
L13_1.clouds_intensivity = 1
L14_1 = 1
L15_1 = 3000
L16_1 = 0.95
L17_1 = 18
L18_1 = {}
L19_1 = 1
L20_1 = 2
L21_1 = 3
L22_1 = 3
L23_1 = 3
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L18_1[4] = L22_1
L18_1[5] = L23_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.units = L1_2
  L1_2 = {}
  A0_2.old_units = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  A0_2._clouds_container = L1_2
  L1_2 = L9_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2._roads = L1_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.units_offset = L1_2
end

L13_1._init = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_action_info
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.current_season
  if L4_2 then
    L4_2 = L3_2.current_season
    L4_2 = L4_2.reskin
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = "common"
  ::lbl_13::
  A0_2._reskin = L4_2
  L4_2 = A0_2._reskin
  if L4_2 == "winter" then
    L4_2 = "winter/"
    if L4_2 then
      goto lbl_21
    end
  end
  L4_2 = "common/"
  ::lbl_21::
  L5_2 = "images/scenes/hero_event/map/"
  L6_2 = L4_2
  L5_2 = L5_2 .. L6_2
  L13_1.images_prefix = L5_2
  L5_2 = L1_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.hero_event_enemy_map
  L6_2 = L5_2
  L5_2 = L5_2.get_current_level
  L5_2 = L5_2(L6_2)
  L6_2 = L18_1[L5_2]
  if not L6_2 then
    L6_2 = 3
  end
  L7_2 = {}
  L8_2 = application
  L8_2 = L8_2.background_file
  L9_2 = "gamedata/art/hero_event/backgrounds/"
  L10_2 = A0_2._reskin
  L11_2 = "_background_"
  L12_2 = L6_2
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2)
  L7_2.file = L8_2
  L7_2.Width = 1273
  L7_2.Height = 720
  A0_2._background_img = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.load_background
  L7_2(L8_2)
  L7_2 = A0_2.root_container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = A0_2._container
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = A0_2.background_container
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._scroll_bar
  if L7_2 then
    L7_2 = A0_2._scroll_bar
    L8_2 = L7_2
    L7_2 = L7_2.put_to_scene
    L9_2 = A0_2.root_container
    L7_2(L8_2, L9_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.init_scroll
  L9_2 = A0_2._background_img
  L9_2 = L9_2.AllWidth
  L10_2 = A0_2._background_img
  L10_2 = L10_2.Height
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2._roads
  L8_2 = L7_2
  L7_2 = L7_2.put_to_scene
  L9_2 = A0_2._container
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = A0_2._buildings_container
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.do_load_buildings
  L7_2(L8_2)
  L7_2 = A0_2._roads
  L8_2 = L7_2
  L7_2 = L7_2.load
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.load_trees
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.create_fog_layer
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.show_last_point
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.create_command
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
end

L13_1.present = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.background_container
  if not L1_2 then
    L1_2 = L8_1.create_delayed_container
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
  end
  A0_2.background_container = L1_2
  L1_2 = A0_2._background_img
  L1_2 = L1_2.Width
  L2_2 = L17_1
  L2_2 = L2_2 * 400
  L2_2 = 850 + L2_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = L2_2 / L1_2
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = Sandbox
    L8_2 = L8_2.Container
    L8_2 = L8_2()
    L9_2 = L0_1.new
    L10_2 = {}
    L11_2 = battle
    L11_2 = L11_2.Background
    if not L11_2 then
      L11_2 = Sandbox
      L11_2 = L11_2.Background
    end
    L11_2 = L11_2()
    L10_2.Fullscreen = false
    L10_2.Filtered = true
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L11_2 = L9_2
    L10_2 = L9_2.Load
    L12_2 = A0_2._background_img
    L12_2 = L12_2.file
    L13_2 = application
    L13_2 = L13_2.resources
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L8_2
    L10_2 = L8_2.AddObject
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.GetTransformModificator
    L10_2 = L10_2(L11_2)
    L11_2 = L7_2 - 1
    L11_2 = L1_2 * L11_2
    L10_2.TranslateX = L11_2
    L10_2 = A0_2.background_container
    L11_2 = L10_2
    L10_2 = L10_2.AddObject
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  L4_2 = A0_2._background_img
  L4_2.AllWidth = L2_2
  L4_2 = A0_2._shadow_container
  if not L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.ContainerBlend
    L4_2 = L4_2()
    A0_2._shadow_container = L4_2
    L4_2 = A0_2.background_container
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = A0_2._shadow_container
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    L6_2 = Sandbox
    L6_2 = L6_2.LuaThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
      L0_3 = application
      L0_3 = L0_3.resources
      L1_3 = L0_3
      L0_3 = L0_3.GetDelayedImage
      L2_3 = "gamedata/art/hero_event/"
      L3_3 = A0_2._reskin
      L4_3 = "/map_shadow.nxi"
      L2_3 = L2_3 .. L3_3 .. L4_3
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = A0_2.delegate
      L2_3 = L1_3
      L1_3 = L1_3.use_delayed_widget
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.isTypeOf
      L4_3 = "DelayedImageWidget"
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L2_3 = coroutine
        L2_3 = L2_3.yield
        L2_3()
        while true do
          L3_3 = L1_3
          L2_3 = L1_3.IsBusy
          L2_3 = L2_3(L3_3)
          if not L2_3 then
            break
          end
          L2_3 = coroutine
          L2_3 = L2_3.yield
          L2_3()
        end
      end
      L2_3 = L2_2
      L3_3 = A0_2._background_img
      L3_3 = L3_3.Height
      L4_3 = {}
      L5_3 = {}
      L5_3.x = 0
      L5_3.y = 0
      L5_3.X = 0
      L5_3.Y = 0
      L5_3.w = 80
      L5_3.h = 80
      L5_3.W = 80
      L5_3.H = 80
      L6_3 = {}
      L6_3.x = 0
      L6_3.y = 80
      L6_3.X = 0
      L6_3.Y = 80
      L6_3.w = 80
      L6_3.h = 96
      L6_3.W = 80
      L7_3 = L3_3 - 80
      L7_3 = L7_3 - 80
      L6_3.H = L7_3
      L7_3 = {}
      L7_3.x = 0
      L7_3.y = 176
      L7_3.X = 0
      L8_3 = L3_3 - 80
      L7_3.Y = L8_3
      L7_3.w = 80
      L7_3.h = 80
      L7_3.W = 80
      L7_3.H = 80
      L8_3 = {}
      L8_3.x = 80
      L8_3.y = 0
      L8_3.X = 80
      L8_3.Y = 0
      L8_3.w = 96
      L8_3.h = 80
      L9_3 = L2_3 - 80
      L9_3 = L9_3 - 80
      L8_3.W = L9_3
      L8_3.H = 80
      L9_3 = {}
      L9_3.x = 80
      L9_3.y = 80
      L9_3.X = 80
      L9_3.Y = 80
      L9_3.w = 96
      L9_3.h = 96
      L10_3 = L2_3 - 80
      L10_3 = L10_3 - 80
      L9_3.W = L10_3
      L10_3 = L3_3 - 80
      L10_3 = L10_3 - 80
      L9_3.H = L10_3
      L10_3 = {}
      L10_3.x = 80
      L10_3.y = 176
      L10_3.X = 80
      L11_3 = L3_3 - 80
      L10_3.Y = L11_3
      L10_3.w = 80
      L10_3.h = 80
      L11_3 = L2_3 - 80
      L11_3 = L11_3 - 80
      L10_3.W = L11_3
      L10_3.H = 80
      L11_3 = {}
      L11_3.x = 176
      L11_3.y = 0
      L12_3 = L2_3 - 80
      L11_3.X = L12_3
      L11_3.Y = 0
      L11_3.w = 80
      L11_3.h = 80
      L11_3.W = 80
      L11_3.H = 80
      L12_3 = {}
      L12_3.x = 176
      L12_3.y = 80
      L13_3 = L2_3 - 80
      L12_3.X = L13_3
      L12_3.Y = 80
      L12_3.w = 80
      L12_3.h = 96
      L12_3.W = 80
      L13_3 = L3_3 - 80
      L13_3 = L13_3 - 80
      L12_3.H = L13_3
      L13_3 = {}
      L13_3.x = 176
      L13_3.y = 176
      L14_3 = L2_3 - 80
      L13_3.X = L14_3
      L14_3 = L3_3 - 80
      L13_3.Y = L14_3
      L13_3.w = 80
      L13_3.h = 80
      L13_3.W = 80
      L13_3.H = 80
      L4_3[1] = L5_3
      L4_3[2] = L6_3
      L4_3[3] = L7_3
      L4_3[4] = L8_3
      L4_3[5] = L9_3
      L4_3[6] = L10_3
      L4_3[7] = L11_3
      L4_3[8] = L12_3
      L4_3[9] = L13_3
      L5_3 = ipairs
      L6_3 = L4_3
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L11_3 = L0_3
        L10_3 = L0_3.Clone
        L10_3 = L10_3(L11_3)
        L11_3 = L10_3.Texture
        L11_3.Filtered = true
        L12_3 = L10_3
        L11_3 = L10_3.SetTextureRect
        L13_3 = L9_3.x
        L14_3 = L9_3.y
        L15_3 = L9_3.w
        L16_3 = L9_3.h
        L11_3(L12_3, L13_3, L14_3, L15_3, L16_3)
        L12_3 = L10_3
        L11_3 = L10_3.SetSize
        L13_3 = L9_3.W
        L14_3 = L9_3.H
        L11_3(L12_3, L13_3, L14_3)
        L11_3 = Sandbox
        L11_3 = L11_3.Sprite
        L11_3 = L11_3()
        L11_3.Image = L10_3
        L12_3 = {}
        L13_3 = L9_3.X
        L14_3 = L9_3.Y
        L12_3[1] = L13_3
        L12_3[2] = L14_3
        L11_3.Pos = L12_3
        L12_3 = A0_2._shadow_container
        L13_3 = L12_3
        L12_3 = L12_3.AddObject
        L14_3 = L11_3
        L12_3(L13_3, L14_3)
      end
    end
    
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L13_1.load_background = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2.background_container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_enemy_map
  L2_2 = L1_2
  L1_2 = L1_2.get_current_level
  L1_2 = L1_2(L2_2)
  L2_2 = L18_1[L1_2]
  if not L2_2 then
    L2_2 = 3
  end
  L3_2 = {}
  L4_2 = application
  L4_2 = L4_2.background_file
  L5_2 = "gamedata/art/hero_event/backgrounds/"
  L6_2 = A0_2._reskin
  L7_2 = "_background_"
  L8_2 = L2_2
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2)
  L3_2.file = L4_2
  L3_2.Width = 1273
  L3_2.Height = 720
  A0_2._background_img = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_background
  L3_2(L4_2)
  L3_2 = A0_2.background_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._shadow_container
  L3_2(L4_2, L5_2)
end

L13_1.reload_background = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = L1_2.model
  L3_2 = L3_2.hero_event_squad
  L4_2 = L3_2
  L3_2 = L3_2.get_squad
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[1]
  L4_2 = not L4_2
  L4_2 = not L4_2
  L6_2 = L2_2
  L5_2 = L2_2.find_ready_point
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2[L5_2]
  L7_2 = A0_2.show_line
  if L4_2 then
    L8_2 = L6_2.line
    L8_2 = L8_2 + 1
    if L8_2 then
      goto lbl_22
    end
  end
  L8_2 = 2
  ::lbl_22::
  A0_2.show_line = L8_2
  if L7_2 then
    L8_2 = A0_2.show_line
    if L7_2 ~= L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.update_fog_layer
      L8_2(L9_2)
    end
  end
end

L13_1.set_available_line = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.set_available_line
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L4_2 = L2_2
  L3_2 = L2_2.get_all
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L2_1.hero_event_buildings
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.create_building
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A0_2._buildings
    L10_2[L7_2] = L9_2
    L11_2 = L9_2
    L10_2 = L9_2.attach_point_data
    L12_2 = L3_2
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.update_line_state
    L12_2 = A0_2.show_line
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.load_visual
    L10_2(L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.add_label
    L10_2(L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.update_visual
    L10_2(L11_2)
    L10_2 = A0_2._buildings_container
    L11_2 = L10_2
    L10_2 = L10_2.AddObject
    L12_2 = L9_2._container
    L10_2(L11_2, L12_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.sort_buildings
  L4_2(L5_2)
end

L13_1.do_load_buildings = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.reset_selected
  L1_2(L2_2)
  A0_2.show_line = 0
  L2_2 = A0_2
  L1_2 = A0_2.set_available_line
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L4_2 = L2_2
  L3_2 = L2_2.get_all
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A0_2._buildings_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.attach_point_data
    L11_2 = L3_2
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.update_line_state
    L11_2 = A0_2.show_line
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.update_visual
    L9_2(L10_2)
  end
  L4_2 = A0_2._roads
  L5_2 = L4_2
  L4_2 = L4_2.on_map_reload
  L4_2(L5_2)
end

L13_1.reload_map = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.set_available_line
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_point_data
    L8_2 = nil
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.update_line_state
    L8_2 = A0_2.show_line
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.update_visual
    L6_2(L7_2)
  end
  A0_2.last_building = nil
  L2_2 = A0_2
  L1_2 = A0_2.update_command
  L3_2 = {}
  L3_2.portal = true
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._roads
  L2_2 = L1_2
  L1_2 = L1_2.on_map_update
  L1_2(L2_2)
end

L13_1.update_map = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = ipairs
  L3_2 = A0_2.old_units
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L13_1.update = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
  L1_2 = A0_2._clouds_container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
end

L13_1.discard = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.reset_selected
  L3_2(L4_2)
  L3_2 = nil
  if A1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.find_building
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  elseif A2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.find_building_by_point_id
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  if L3_2 then
    A0_2._selected = L3_2
    L5_2 = L3_2
    L4_2 = L3_2.set_selected
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
end

L13_1.set_selected = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._selected
  if L1_2 then
    L1_2 = A0_2._selected
    L2_2 = L1_2
    L1_2 = L1_2.set_selected
    L3_2 = false
    L1_2(L2_2, L3_2)
    A0_2._selected = nil
  end
end

L13_1.reset_selected = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building_by_point_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_center
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_selected
  L6_2 = L2_2._def
  L6_2 = L6_2.id
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.path_center_for_popup
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.scroll_to_zone
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L13_1.move_to_zone = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A1_2 then
    L2_2 = {}
    L2_2.x = 0
    L2_2.y = 0
    A1_2 = L2_2
  end
  L2_2 = A1_2.x
  L3_2 = A0_2.bounds
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.scale
  L2_2 = L2_2 * L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 * 0.5
  L2_2 = L2_2 - L3_2
  A1_2.x = L2_2
  L2_2 = A1_2.y
  L3_2 = A0_2.bounds
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.scale
  L2_2 = L2_2 * L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L3_2 = L3_2 * 0.5
  L2_2 = L2_2 - L3_2
  A1_2.y = L2_2
end

L13_1.path_center_for_popup = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L3_2 = A0_2._scroll_thread
  if L3_2 then
    L3_2 = A0_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.RemoveThread
    L5_2 = A0_2._scroll_thread
    L3_2(L4_2, L5_2)
    A0_2._scroll_thread = nil
  end
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = A0_3 * A2_3
    L4_3 = A1_3 * A2_3
    L4_3 = L4_3 * A2_3
    L4_3 = L4_3 * 0.5
    L3_3 = L3_3 + L4_3
    return L3_3
  end
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3
    L3_3 = A1_3 * A2_3
    L3_3 = A0_3 + L3_3
    return L3_3
  end
  
  L6_2 = A0_2
  L5_2 = A0_2.get_pos
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.x
  L7_2 = A1_2.x
  L8_2 = L5_2.y
  L9_2 = A1_2.y
  L10_2 = 1
  L11_2 = 1
  if L6_2 > L7_2 then
    L10_2 = -1
  end
  if L8_2 > L9_2 then
    L11_2 = -1
  end
  L12_2 = L7_2 - L6_2
  L12_2 = L12_2 * L10_2
  L13_2 = L9_2 - L8_2
  L13_2 = L13_2 * L11_2
  L14_2 = L12_2 * 0.5
  L15_2 = L13_2 * 0.5
  L16_2 = L14_1
  L16_2 = L16_2 / 2
  L17_2 = 2 * L14_2
  L18_2 = L16_2 * L16_2
  L17_2 = L17_2 / L18_2
  L18_2 = 2 * L15_2
  L19_2 = L16_2 * L16_2
  L18_2 = L18_2 / L19_2
  L19_2 = math
  L19_2 = L19_2.max
  L20_2 = L17_2 * L16_2
  L21_2 = L18_2 * L16_2
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = L15_1
  if L19_2 > L20_2 then
    L20_2 = L15_1
    L20_2 = L19_2 / L20_2
    L16_2 = L16_2 * L20_2
    L21_2 = 2 * L14_2
    L22_2 = L16_2 * L16_2
    L17_2 = L21_2 / L22_2
    L21_2 = 2 * L15_2
    L22_2 = L16_2 * L16_2
    L18_2 = L21_2 / L22_2
  end
  L20_2 = L6_2
  L21_2 = L8_2
  L22_2 = 0
  L23_2 = 0
  L24_2 = 0
  L25_2 = Sandbox
  L25_2 = L25_2.LuaThread
  
  function L26_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    while true do
      L0_3 = L12_2
      if not (0 < L0_3) then
        L0_3 = L13_2
        if not (0 < L0_3) then
          break
        end
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3 = L0_3()
      L1_3 = L22_2
      L1_3 = L1_3 + L0_3
      L22_2 = L1_3
      L1_3 = L3_2
      L2_3 = L23_2
      L3_3 = L17_2
      L4_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      L2_3 = L3_2
      L3_3 = L24_2
      L4_3 = L18_2
      L5_3 = L0_3
      L2_3 = L2_3(L3_3, L4_3, L5_3)
      L3_3 = L4_2
      L4_3 = L23_2
      L5_3 = L17_2
      L6_3 = L0_3
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L23_2 = L3_3
      L3_3 = L4_2
      L4_3 = L24_2
      L5_3 = L18_2
      L6_3 = L0_3
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L24_2 = L3_3
      L3_3 = L20_2
      L4_3 = L10_2
      L4_3 = L1_3 * L4_3
      L3_3 = L3_3 + L4_3
      L20_2 = L3_3
      L3_3 = L21_2
      L4_3 = L11_2
      L4_3 = L2_3 * L4_3
      L3_3 = L3_3 + L4_3
      L21_2 = L3_3
      L3_3 = L7_2
      L4_3 = L20_2
      L3_3 = L3_3 - L4_3
      L4_3 = L10_2
      L3_3 = L3_3 * L4_3
      L12_2 = L3_3
      L3_3 = L9_2
      L4_3 = L21_2
      L3_3 = L3_3 - L4_3
      L4_3 = L11_2
      L3_3 = L3_3 * L4_3
      L13_2 = L3_3
      L3_3 = L12_2
      if L3_3 < 0 then
        L3_3 = L7_2
        L20_2 = L3_3
        L3_3 = 0
        L17_2 = L3_3
      end
      L3_3 = L13_2
      if L3_3 < 0 then
        L3_3 = L9_2
        L21_2 = L3_3
        L3_3 = 0
        L18_2 = L3_3
      end
      L3_3 = {}
      L4_3 = L20_2
      L3_3.x = L4_3
      L4_3 = L21_2
      L3_3.y = L4_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.set_pos
      L6_3 = L3_3
      L4_3(L5_3, L6_3)
      L4_3 = L12_2
      L5_3 = L14_2
      if L4_3 <= L5_3 then
        L4_3 = L17_2
        if 0 < L4_3 then
          L4_3 = L17_2
          L4_3 = -L4_3
          L17_2 = L4_3
        end
      end
    end
    A0_2._scroll_thread = nil
  end
  
  L25_2 = L25_2(L26_2)
  A0_2._scroll_thread = L25_2
  L25_2 = A0_2.thread
  L26_2 = L25_2
  L25_2 = L25_2.AddThread
  L27_2 = A0_2._scroll_thread
  L25_2(L26_2, L27_2)
end

L13_1.scroll_to_zone = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_selected
  L2_2(L3_2)
  A0_2.last_building = nil
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L4_2 = L2_2
  L3_2 = L2_2.find_ready_point
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  L5_2 = nil
  if not L3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.find_building_by_point_id
    L8_2 = 1
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L4_2 = L7_2
    L5_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.find_building_by_point_id
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L4_2 = L7_2
    L5_2 = L6_2
  end
  if L4_2 and L5_2 then
    if A1_2 then
      L7_2 = A0_2
      L6_2 = A0_2.move_to_zone
      L8_2 = L3_2
      L6_2(L7_2, L8_2)
    else
      L7_2 = A0_2
      L6_2 = A0_2.move_to_next_building
      L8_2 = L4_2
      L6_2(L7_2, L8_2)
    end
  end
end

L13_1.show_last_point = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2._buildings
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._point_def
    if L7_2 then
      L7_2 = L6_2._point_def
      L7_2 = L7_2.id
      if L7_2 then
        L7_2 = L6_2._point_def
        L7_2 = L7_2.id
        if L7_2 == A1_2 then
          L7_2 = L6_2
          L8_2 = L6_2._def
          L8_2 = L8_2.id
          return L7_2, L8_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L13_1.find_building_by_point_id = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_center
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.x
  L5_2 = A0_2.bounds
  L4_2 = L4_2 - L5_2
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 - L5_2
  L3_2.x = L4_2
  L4_2 = L3_2.y
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 - L5_2
  L3_2.y = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_pos
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L13_1.move_to_next_building = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  if A2_2 then
    L3_2 = A2_2.use_protect
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = nil
  ::lbl_7::
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  A0_2.have_pet = nil
  L5_2 = L1_1.instance
  L6_2 = L5_2.hero_event
  L7_2 = L6_2
  L6_2 = L6_2.get_user_used_squad
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.hero_event
  L8_2 = L7_2
  L7_2 = L7_2.get_all_units_in_squad
  L7_2 = L7_2(L8_2)
  L8_2 = pairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = nil
    L14_2 = ipairs
    L15_2 = L6_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.id
      if L19_2 == L11_2 then
        L13_2 = true
        break
      end
    end
    if not L13_2 then
      L14_2 = ipairs
      L15_2 = L7_2
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = L18_2.id
        if L19_2 == L11_2 then
          L19_2 = L18_2.unit_type
          L20_2 = L4_1.unit_type
          L20_2 = L20_2.hero
          if L19_2 == L20_2 then
            L19_2 = table
            L19_2 = L19_2.insert
            L20_2 = L6_2
            L21_2 = L18_2
            L19_2(L20_2, L21_2)
            break
          end
        end
      end
    end
  end
  L8_2 = L5_1.sort_hero_list
  L9_2 = L6_2
  L8_2(L9_2)
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.is_dead
    if L13_2 then
      L13_2 = L12_2.id
      L13_2 = L4_2[L13_2]
      if not L13_2 then
        goto lbl_76
      end
    end
    L14_2 = A0_2
    L13_2 = A0_2.add_unit
    L15_2 = L12_2
    L16_2 = L3_2
    L13_2(L14_2, L15_2, L16_2)
    ::lbl_76::
  end
end

L13_1.create_command = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  A0_2.units_offset = L3_2
  L3_2 = L2_2.new_taem
  if L3_2 then
    L3_2 = {}
    A0_2.units = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.create_command
    L5_2 = nil
    L3_2(L4_2, L5_2)
    L3_2 = ipairs
    L4_2 = A0_2.units
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.cm
      L8_2.Alpha = 0
      L9_2 = L7_2
      L8_2 = L7_2.make_visible
      L10_2 = {}
      L10_2.alpha = 1
      L10_2.time = 1
      L8_2(L9_2, L10_2)
    end
  else
    L3_2 = L2_2.portal
    if L3_2 then
      L3_2 = ipairs
      L4_2 = A0_2.units
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2.old_units
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L8_2 = L7_2.proto
        L8_2 = L8_2.is_dead
        if not L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.hide_with_teleport
          L8_2(L9_2)
        end
      end
      L3_2 = {}
      A0_2.units = L3_2
      L4_2 = A0_2
      L3_2 = A0_2.create_command
      L5_2 = nil
      L3_2(L4_2, L5_2)
      L3_2 = ipairs
      L4_2 = A0_2.units
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.add_portal_anim
        L8_2(L9_2)
        L8_2 = L7_2.cm
        L8_2.Alpha = 0
      end
      L3_2 = L0_1.pause
      L4_2 = 0.5
      L3_2(L4_2)
      L3_2 = ipairs
      L4_2 = A0_2.old_units
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.proto
        L8_2 = L8_2.is_dead
        if not L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.destroy
          L8_2(L9_2)
        end
      end
      L3_2 = ipairs
      L4_2 = A0_2.units
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.show_from_teleport
        L8_2(L9_2)
      end
      L3_2 = {}
      A0_2.old_units = L3_2
    else
      L3_2 = {}
      L4_2 = 0
      L5_2 = 0
      L3_2[1] = L4_2
      L3_2[2] = L5_2
      L4_2 = nil
      L5_2 = ipairs
      L6_2 = A0_2.units
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = {}
        L11_2 = L9_2.position
        L11_2 = L11_2.x
        L12_2 = L9_2._start_pos
        L12_2 = L12_2[1]
        L11_2 = L11_2 - L12_2
        L12_2 = L9_2.position
        L12_2 = L12_2.y
        L13_2 = L9_2._start_pos
        L13_2 = L13_2[2]
        L12_2 = L12_2 - L13_2
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L3_2 = L10_2
        L10_2 = L9_2.move_target
        L4_2 = L10_2 or L4_2
        if not L10_2 then
        end
        L11_2 = L9_2
        L10_2 = L9_2.destroy
        L10_2(L11_2)
      end
      L5_2 = L2_2.save_position
      if L5_2 then
        A0_2.units_offset = L3_2
        L5_2 = A0_2.units_offset
        L5_2[3] = L4_2
      end
      L5_2 = {}
      A0_2.units = L5_2
      L6_2 = A0_2
      L5_2 = A0_2.create_command
      L7_2 = nil
      L5_2(L6_2, L7_2)
    end
  end
end

L13_1.update_command = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.units
  L3_2 = #L3_2
  L3_2 = L3_2 + 1
  L5_2 = A0_2
  L4_2 = A0_2.create_unit_object
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.units_offset
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.set_pos
    L7_2 = {}
    L8_2 = L4_2._start_pos
    L8_2 = L8_2[1]
    L9_2 = A0_2.units_offset
    L9_2 = L9_2[1]
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2._start_pos
    L9_2 = L9_2[2]
    L10_2 = A0_2.units_offset
    L10_2 = L10_2[2]
    L9_2 = L9_2 + L10_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L5_2 = L4_2.update_order
    L5_2(L6_2)
    L5_2 = A0_2.units_offset
    L5_2 = L5_2[3]
    L4_2.move_target = L5_2
  end
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.units
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.put_to_scene
  L7_2 = A0_2._buildings_container
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.update_order
  L5_2(L6_2)
  L5_2 = A1_2.is_dead
  if L5_2 then
    L5_2 = Sandbox
    L5_2 = L5_2.LuaThread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L0_1.pause
      L1_3 = 0.5
      L0_3(L1_3)
      L0_3 = L2_1
      L1_3 = L0_3
      L0_3 = L0_3.get_animations_info
      L2_3 = L4_2.def
      L2_3 = L2_3.skelet
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L4_2
      L2_3 = L1_3
      L1_3 = L1_3.do_action
      L3_3 = "Death"
      L4_3 = false
      L1_3(L2_3, L3_3, L4_3)
      if L0_3 then
        L1_3 = L0_3.anim
        L1_3 = L1_3.Death
        L1_3 = L1_3.duration
        if L1_3 then
          goto lbl_22
        end
      end
      L1_3 = 1
      ::lbl_22::
      L2_3 = L0_1.pause
      L3_3 = L1_3 + 0.5
      L2_3(L3_3)
      L2_3 = L4_2
      L3_3 = L2_3
      L2_3 = L2_3.disapear
      L4_3 = L4_2.thread
      L2_3(L3_3, L4_3)
    end
    
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.AddThread
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  elseif A2_2 then
    L6_2 = L4_2
    L5_2 = L4_2.show_protect
    L5_2(L6_2)
  end
end

L13_1.add_unit = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.unit_type
    L5_2 = L4_1.unit_type
    L5_2 = L5_2.pet
    if L4_2 == L5_2 then
      L4_2 = L7_1
      L5_2 = A1_2
      L6_2 = A0_2
      L7_2 = A2_2
      return L4_2(L5_2, L6_2, L7_2)
    end
  end
  L4_2 = L6_1
  L5_2 = A1_2
  L6_2 = A0_2
  L7_2 = A2_2
  return L4_2(L5_2, L6_2, L7_2)
end

L13_1.create_unit_object = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L16_1
  return L1_2
end

L13_1.get_unit_scale = L19_1
L19_1 = {}
L20_1 = {}
L21_1 = 80
L22_1 = 90
L20_1[1] = L21_1
L20_1[2] = L22_1
L21_1 = {}
L22_1 = 35
L23_1 = 80
L21_1[1] = L22_1
L21_1[2] = L23_1
L22_1 = {}
L23_1 = 45
L24_1 = 110
L22_1[1] = L23_1
L22_1[2] = L24_1
L23_1 = {}
L24_1 = -5
L25_1 = 70
L23_1[1] = L24_1
L23_1[2] = L25_1
L24_1 = {}
L25_1 = 5
L26_1 = 120
L24_1[1] = L25_1
L24_1[2] = L26_1
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1
L19_1[5] = L24_1
L20_1 = {}
L21_1 = 60
L22_1 = 10
L20_1[1] = L21_1
L20_1[2] = L22_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = A0_2.have_pet
  if L3_2 then
    L3_2 = 1
    if L3_2 then
      goto lbl_9
    end
  end
  L3_2 = 0
  ::lbl_9::
  L3_2 = A1_2 - L3_2
  L4_2 = L19_1[L3_2]
  L6_2 = A0_2
  L5_2 = A0_2.get_unit_offset
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2[1]
  L7_2 = L5_2.x
  L6_2 = L6_2 + L7_2
  L2_2[1] = L6_2
  L6_2 = L4_2[2]
  L7_2 = L5_2.y
  L6_2 = L6_2 + L7_2
  L2_2[2] = L6_2
  return L2_2
end

L13_1.get_start_unit_pos = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_unit_offset
  L2_2 = L2_2(L3_2)
  L3_2 = L20_1
  L4_2 = L3_2[1]
  L5_2 = L2_2.x
  L4_2 = L4_2 + L5_2
  L1_2[1] = L4_2
  L4_2 = L3_2[2]
  L5_2 = L2_2.y
  L4_2 = L4_2 + L5_2
  L1_2[2] = L4_2
  A0_2.have_pet = true
  return L1_2
end

L13_1.get_start_pet_pos = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = A0_2.have_pet
  if L4_2 then
    L4_2 = 1
    if L4_2 then
      goto lbl_9
    end
  end
  L4_2 = 0
  ::lbl_9::
  L4_2 = A1_2 - L4_2
  L5_2 = L19_1[L4_2]
  if not L5_2 then
    L5_2 = L20_1
  end
  L6_2 = L5_2[1]
  L7_2 = A2_2.x
  L6_2 = L6_2 + L7_2
  L3_2[1] = L6_2
  L6_2 = L5_2[2]
  L7_2 = A2_2.y
  L6_2 = L6_2 + L7_2
  L3_2[2] = L6_2
  L6_2 = L3_2
  L7_2 = L5_2[2]
  return L6_2, L7_2
end

L13_1.get_unit_target_pos = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.last_building
  if L1_2 then
    L1_2 = A0_2._roads
    L1_2 = L1_2._coordinates
    L2_2 = A0_2.last_building
    L2_2 = L2_2._def
    L2_2 = L2_2.id
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L2_2 = L1_2.behind
      return L2_2
    end
  end
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_enemy_map
  L3_2 = L1_2
  L2_2 = L1_2.find_last_win_point
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 0
  end
  L4_2 = A0_2
  L3_2 = A0_2.find_building_by_point_id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    A0_2.last_building = L3_2
    L4_2 = A0_2._roads
    L4_2 = L4_2._coordinates
    L5_2 = L3_2._def
    L5_2 = L5_2.id
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = L4_2.behind
      return L5_2
    end
  end
  L4_2 = A0_2._roads
  L4_2 = L4_2._coordinates
  L4_2 = L4_2[0]
  L5_2 = L4_2.behind
  L6_2 = {}
  L7_2 = {}
  L7_2.id = 0
  L6_2._def = L7_2
  A0_2.last_building = L6_2
  return L5_2
end

L13_1.get_unit_offset = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.proto
    L7_2 = L7_2.is_dead
    if not L7_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.id
      L1_2[L7_2] = true
    end
  end
  return L1_2
end

L13_1.cache_units = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.set_available_line
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._point_def
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.update_point_data
      L8_2 = nil
      L6_2(L7_2, L8_2)
      L7_2 = L5_2
      L6_2 = L5_2.update_line_state
      L8_2 = A0_2.show_line
      L6_2(L7_2, L8_2)
      L7_2 = L5_2
      L6_2 = L5_2.update_visual
      L6_2(L7_2)
    end
  end
end

L13_1.check_lock_points = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._clouds_container
  L1_2.Visible = false
end

L13_1.hide_fog = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._clouds_container
  L1_2.Visible = true
end

L13_1.show_fog = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  A0_2.fogs = L1_2
  L1_2 = A0_2._clouds_container
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L2_2 = Sandbox
  L2_2 = L2_2.Color
  L3_2 = "#BCBCBC"
  L2_2 = L2_2(L3_2)
  L1_2.Color = L2_2
  L2_2 = A0_2._buildings_list
  L2_2 = L2_2[1]
  L3_2 = L2_2.get_x_step_params
  L3_2, L4_2 = L3_2()
  L5_2 = ipairs
  L6_2 = A0_2._buildings_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2._def
    L10_2 = L10_2.point_line
    L11_2 = A0_2.fogs
    L11_2 = L11_2[L10_2]
    if not L11_2 then
      L11_2 = L9_2.calc_position
      L12_2 = L10_2
      L13_2 = 1
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = A0_2
      L12_2 = A0_2.create_fog_cont
      L14_2 = L10_2
      L15_2 = L11_2.x
      L16_2 = L4_2 * 0.5
      L15_2 = L15_2 - L16_2
      L16_2 = L4_2
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = A0_2.show_line
      if 0 < L13_2 then
        L13_2 = A0_2.show_line
        L14_2 = L17_1
        if L13_2 == L14_2 then
          L12_2.Visible = false
        else
          L13_2 = A0_2.show_line
          L13_2 = L10_2 > L13_2
          L12_2.Visible = L13_2
        end
      else
        L12_2.Visible = true
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.create_fog_cont
  L7_2 = -1
  L8_2 = L4_2 * 0.5
  L9_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2.Visible = false
  L7_2 = A0_2
  L6_2 = A0_2.create_fog_cont
  L8_2 = -2
  L9_2 = -L4_2
  L9_2 = L9_2 * 0.5
  L10_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2.Visible = false
  L7_2 = A0_2._container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = A0_2._clouds_container
  L7_2(L8_2, L9_2)
end

L13_1.create_fog_layer = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = 1.2
  L5_2 = {}
  L6_2 = {}
  L6_2.idx = 3
  L6_2.cloud_scale = 1.5
  L7_2 = A3_2 * 3.5
  L6_2.view_width = L7_2
  L7_2 = A0_2._background_img
  L7_2 = L7_2.Height
  L7_2 = L7_2 * L4_2
  L6_2.view_height = L7_2
  L7_2 = {}
  L7_2.idx = 2
  L7_2.cloud_scale = 1
  L8_2 = A3_2 * 3
  L7_2.view_width = L8_2
  L8_2 = A0_2._background_img
  L8_2 = L8_2.Height
  L8_2 = L8_2 * L4_2
  L7_2.view_height = L8_2
  L8_2 = {}
  L8_2.idx = 1
  L8_2.cloud_scale = 0.5
  L9_2 = A3_2 * 2.5
  L8_2.view_width = L9_2
  L9_2 = A0_2._background_img
  L9_2 = L9_2.Height
  L9_2 = L9_2 * L4_2
  L8_2.view_height = L9_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L7_2.TranslateX = A2_2
  L8_2 = {}
  L8_2.root = L6_2
  L9_2 = {}
  L8_2.clouds = L9_2
  L9_2 = A0_2.fogs
  L9_2[A1_2] = L8_2
  L9_2 = A0_2._clouds_container
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = L6_2
  L9_2(L10_2, L11_2)
  L9_2 = ipairs
  L10_2 = L5_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L10_1
    L15_2 = L13_2
    L16_2 = A1_2
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L14_2
    L15_2 = L14_2.present
    L17_2 = L6_2
    L15_2(L16_2, L17_2)
    L15_2 = L8_2.clouds
    L16_2 = L13_2.idx
    L15_2[L16_2] = L14_2
  end
  return L6_2
end

L13_1.create_fog_cont = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = pairs
  L2_2 = A0_2.fogs
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.root
    L6_2 = L6_2.Visible
    L7_2 = false
    L8_2 = A0_2.show_line
    if 0 < L8_2 then
      L8_2 = A0_2.show_line
      L9_2 = L17_1
      if L8_2 == L9_2 then
        L7_2 = false
      else
        L8_2 = A0_2.show_line
        L7_2 = L4_2 > L8_2
      end
    else
      L7_2 = true
    end
    if L7_2 and not L6_2 then
      L8_2 = L5_2.root
      L8_2.Visible = L7_2
    elseif L6_2 and not L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.animated_hide_clouds
      L10_2 = L5_2.root
      L8_2(L9_2, L10_2)
    end
  end
end

L13_1.update_fog_layer = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L11_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerAlpha
  L8_2 = A1_2
  L7_2 = A1_2.GetColorModificator
  L7_2, L8_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.Begin = 1
  L5_2.End = 0
  L5_2[1] = L6_2
  L4_2.time = 0.8
  
  function L6_2()
    local L0_3, L1_3
    A1_2.Visible = false
  end
  
  L4_2.on_end = L6_2
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L13_1.animated_hide_clouds = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A1_2.Visible = true
  L3_2 = A1_2
  L2_2 = A1_2.GetColorModificator
  L2_2 = L2_2(L3_2)
  L2_2.Alpha = 0
  L2_2 = L11_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerAlpha
  L8_2 = A1_2
  L7_2 = A1_2.GetColorModificator
  L7_2, L8_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.Begin = 0
  L5_2.End = 1
  L5_2[1] = L6_2
  L4_2.time = 0.8
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L13_1.animated_show_clouds = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.fogs
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.root
    L6_2 = L6_2.Visible
    if not L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.animated_show_clouds
      L8_2 = L5_2.root
      L6_2(L7_2, L8_2)
    end
  end
  L1_2 = L0_1.pause
  L2_2 = 2
  L1_2(L2_2)
end

L13_1.hide_map_by_clouds = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2._roads
  L2_2 = L2_2._coordinates
  L3_2 = A1_2._def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  if L2_2 then
    L3_2 = L2_2.front
    L6_2 = ipairs
    L7_2 = A0_2.units
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.proto
      L11_2 = L11_2.is_dead
      if not L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.get_unit_target_pos
        L13_2 = L10_2._idx
        L14_2 = L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = L10_2
        L12_2 = L10_2.move_to_point
        L14_2 = L11_2
        L15_2 = A1_2._def
        L15_2 = L15_2.id
        L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
        L5_2 = L13_2
        L4_2 = L12_2
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L13_1.on_building_click = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = ipairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.proto
    L6_2 = L6_2.is_dead
    if not L6_2 then
      L6_2 = L5_2._start_pos
      L7_2 = {}
      L8_2 = L6_2[1]
      L8_2 = L8_2 + 300
      L9_2 = L6_2[2]
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L9_2 = L5_2
      L8_2 = L5_2.move_to_point
      L10_2 = L7_2
      L11_2 = -1
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L13_1.move_units_to_out = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = ipairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.proto
    L6_2 = L6_2.is_dead
    if not L6_2 then
      L6_2 = L5_2._start_pos
      L7_2 = {}
      L8_2 = L6_2[1]
      L9_2 = L6_2[2]
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L9_2 = L5_2
      L8_2 = L5_2.set_pos
      L10_2 = {}
      L11_2 = L6_2[1]
      L11_2 = L11_2 - 200
      L12_2 = L6_2[2]
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L8_2(L9_2, L10_2)
      L9_2 = L5_2
      L8_2 = L5_2.move_to_point
      L10_2 = L7_2
      L11_2 = 0
      L12_2 = true
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L13_1.move_units_from_out = L21_1

function L21_1()
  local L0_2, L1_2
  L0_2 = L9_1.get_roads_list
  return L0_2()
end

L13_1.get_roads_list = L21_1

function L21_1()
  local L0_2, L1_2
  L0_2 = L19_1
  return L0_2
end

L13_1.get_units_start_pos = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.have_pet
  if L2_2 then
    L2_2 = 1
    if L2_2 then
      goto lbl_8
    end
  end
  L2_2 = 0
  ::lbl_8::
  L2_2 = A1_2 - L2_2
  L3_2 = L19_1[L2_2]
  return L3_2
end

L13_1.get_start_unit_offset = L21_1
L21_1 = {}
L22_1 = {}
L23_1 = {}
L24_1 = -25
L25_1 = 10
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_1 = L23_1
L23_1 = {}
L24_1 = 0
L25_1 = 0
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_2 = L23_1
L23_1 = {}
L24_1 = -10
L25_1 = 0
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_3 = L23_1
L23_1 = {}
L24_1 = -30
L25_1 = -20
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_4 = L23_1
L23_1 = {}
L24_1 = -10
L25_1 = -10
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_5 = L23_1
L23_1 = {}
L24_1 = 0
L25_1 = -30
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_6 = L23_1
L23_1 = {}
L24_1 = -20
L25_1 = 20
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_9 = L23_1
L23_1 = {}
L24_1 = -30
L25_1 = -30
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_8 = L23_1
L21_1.halloween = L22_1
L22_1 = {}
L23_1 = {}
L24_1 = -40
L25_1 = 0
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_1 = L23_1
L23_1 = {}
L24_1 = 0
L25_1 = 40
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_2 = L23_1
L23_1 = {}
L24_1 = 0
L25_1 = 0
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_3 = L23_1
L23_1 = {}
L24_1 = -15
L25_1 = -10
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_4 = L23_1
L23_1 = {}
L24_1 = 0
L25_1 = 35
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_5 = L23_1
L23_1 = {}
L24_1 = 0
L25_1 = 10
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_6 = L23_1
L23_1 = {}
L24_1 = -5
L25_1 = 10
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_9 = L23_1
L23_1 = {}
L24_1 = -30
L25_1 = 40
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.tree_8 = L23_1
L21_1.winter = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2._reskin
  L1_2 = L21_1[L1_2]
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = {}
  L3_2 = -1
  L4_2 = 0
  L5_2 = 1
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L3_2 = A0_2._roads
  L3_2 = L3_2._tree
  L4_2 = L1_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.hero_event_enemy_map
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = 7
    L12_2 = L5_2.state
    L12_2 = L12_2.generate_seed
    L13_2 = 100500 * L9_2
    L12_2 = L12_2 + L13_2
    L13_2 = L12_1
    L14_2 = L12_2
    L13_2 = L13_2(L14_2)
    L15_2 = L13_2
    L14_2 = L13_2.random_element
    L16_2 = L10_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L14_2.tr
    L16_2 = {}
    L17_2 = "tree_1"
    L18_2 = "tree_2"
    L19_2 = "tree_3"
    L20_2 = "tree_4"
    L21_2 = "tree_5"
    L22_2 = "tree_6"
    L23_2 = "tree_9"
    L24_2 = "tree_8"
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L16_2[3] = L19_2
    L16_2[4] = L20_2
    L16_2[5] = L21_2
    L16_2[6] = L22_2
    L16_2[7] = L23_2
    L16_2[8] = L24_2
    L17_2 = L14_2.offset
    if L17_2 then
      L17_2 = {}
      L18_2 = "tree_2"
      L19_2 = "tree_4"
      L20_2 = "tree_5"
      L21_2 = "tree_6"
      L22_2 = "tree_9"
      L23_2 = "tree_8"
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L17_2[3] = L20_2
      L17_2[4] = L21_2
      L17_2[5] = L22_2
      L17_2[6] = L23_2
      L16_2 = L17_2
    end
    L17_2 = A0_2.last_tree
    if L17_2 then
      L17_2 = L0_1.filter
      L18_2 = L16_2
      
      function L19_2(A0_3)
        local L1_3
        L1_3 = A0_2.last_tree
        L1_3 = A0_3 ~= L1_3
        return L1_3
      end
      
      L17_2(L18_2, L19_2)
    end
    L17_2 = L14_2.offset
    if not L17_2 then
      L18_2 = L13_2
      L17_2 = L13_2.random_element
      L19_2 = L2_2
      L17_2 = L17_2(L18_2, L19_2)
      L17_2 = L17_2 * 25
    end
    L19_2 = L13_2
    L18_2 = L13_2.random_element
    L20_2 = L16_2
    L18_2 = L18_2(L19_2, L20_2)
    A0_2.last_tree = L18_2
    L19_2 = "gamedata/art/hero_event/"
    L20_2 = A0_2._reskin
    L21_2 = "/decor/"
    L22_2 = L18_2
    L23_2 = ".nxi"
    L19_2 = L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2
    L20_2 = application
    L20_2 = L20_2.resources
    L21_2 = L20_2
    L20_2 = L20_2.GetDelayedImage
    L22_2 = L19_2
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = L8_1.create_delayed_container
    L22_2 = {}
    L23_2 = {}
    L24_2 = 0
    L25_2 = 0
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L22_2.pos = L23_2
    L21_2 = L21_2(L22_2)
    L23_2 = L21_2
    L22_2 = L21_2.GetTransformModificator
    L22_2 = L22_2(L23_2)
    L23_2 = L1_2[L18_2]
    if not L23_2 then
      L23_2 = {}
      L24_2 = 0
      L25_2 = 0
      L23_2[1] = L24_2
      L23_2[2] = L25_2
    end
    L24_2 = {}
    L25_2 = L15_2.x
    L25_2 = L25_2 + 80
    L25_2 = L25_2 + L17_2
    L26_2 = L23_2[1]
    L25_2 = L25_2 + L26_2
    L26_2 = L15_2.y
    L26_2 = L26_2 - 90
    L27_2 = L23_2[2]
    L26_2 = L26_2 + L27_2
    L24_2[1] = L25_2
    L24_2[2] = L26_2
    L22_2.Translate = L24_2
    L24_2 = L0_1.new
    L25_2 = {}
    L26_2 = Sandbox
    L26_2 = L26_2.Sprite
    L26_2 = L26_2()
    L25_2.Image = L20_2
    L25_2[1] = L26_2
    L24_2 = L24_2(L25_2)
    L26_2 = L21_2
    L25_2 = L21_2.AddObject
    L27_2 = L24_2
    L25_2(L26_2, L27_2)
    L25_2 = L15_2.y
    if 400 < L25_2 then
      L11_2 = 21
    else
      L25_2 = L15_2.y
      if 300 < L25_2 then
        L11_2 = 14
      end
    end
    L21_2.Order = L11_2
    L25_2 = A0_2._buildings_container
    L26_2 = L25_2
    L25_2 = L25_2.AddObject
    L27_2 = L21_2
    L25_2(L26_2, L27_2)
  end
end

L13_1.load_trees = L22_1
return L13_1
