local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.map_base"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "clanwar_map"
L3_1.images_prefix = "images/scenes/clanwar/map/"
L3_1.background_name = "background"
L3_1.clouds_intensivity = 1
L4_1 = 1
L5_1 = 800

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 and A1_2 ~= "" then
    L2_2 = A0_2.background_name
    L3_2 = A1_2
    L2_2 = L2_2 .. L3_2
    A0_2.background_name = L2_2
  end
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
end

L3_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_pos
  L3_2 = {}
  L3_2.x = 0
  L3_2.y = 0
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.do_load_buildings
  L1_2(L2_2)
end

L3_1.present = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L1_1.clanwar_map
  L3_2 = L3_2.by_id_sorted
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_environment_buildings
  L1_2(L2_2)
end

L3_1.do_load_buildings = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L1_2.id = 101
  L1_2.name = "start"
  L1_2.animation = "start"
  L1_2.class = "model.map.city_game_building"
  L1_2.visual = "map.environment_building"
  L2_2 = {}
  L2_2.x = 324
  L2_2.y = 313
  L1_2.position = L2_2
  L1_2.order = -11
  L2_2 = {}
  L2_2.id = 102
  L2_2.name = "spaceship"
  L2_2.animation = "spaceship"
  L2_2.class = "model.map.city_game_building"
  L2_2.visual = "map.environment_building"
  L3_2 = {}
  L3_2.x = 342
  L3_2.y = 506
  L2_2.position = L3_2
  L2_2.scale = 0.5
  L2_2.order = -11
  L3_2 = {}
  L3_2.id = 103
  L3_2.name = "waterfall"
  L3_2.animation = "waterfall"
  L3_2.class = "model.map.city_game_building"
  L3_2.visual = "map.environment_building"
  L4_2 = {}
  L4_2.x = 1872
  L4_2.y = 518
  L3_2.position = L4_2
  L3_2.order = -11
  L4_2 = ipairs
  L5_2 = {}
  L6_2 = L1_2
  L7_2 = L2_2
  L8_2 = L3_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.create_building
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2._buildings
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.load_visual
    L10_2(L11_2)
    L10_2 = A0_2._buildings_container
    L11_2 = L10_2
    L10_2 = L10_2.AddObject
    L12_2 = L9_2._container
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.update_crop_rect
    L10_2(L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.update_visual
    L10_2(L11_2)
  end
end

L3_1.load_environment_buildings = L6_1

function L6_1(A0_2)
  local L1_2
end

L3_1.update_active_actions = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.update = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L3_1.discard = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_visual
    L6_2(L7_2)
  end
end

L3_1.update_map = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_map
  L2_2(L3_2)
end

L3_1.process_events = L6_1

function L6_1(A0_2)
  local L1_2
end

L3_1.update_notification = L6_1

function L6_1(A0_2)
  local L1_2
end

L3_1.set_disabled = L6_1

function L6_1(A0_2, A1_2)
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
  L5_2 = A0_2
  L4_2 = A0_2.path_center_for_popup
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.scroll_to_zone
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L3_1.move_to_zone = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = {}
    L2_2.x = 0
    L2_2.y = 0
    A1_2 = L2_2
  end
  L2_2 = 70
  L3_2 = A1_2.x
  L4_2 = A0_2.bounds
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2.scale
  L3_2 = L3_2 * L4_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 * 0.5
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 + L2_2
  A1_2.x = L3_2
  L3_2 = A1_2.y
  L4_2 = A0_2.scale
  L3_2 = L3_2 * L4_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 * 0.5
  L3_2 = L3_2 - L4_2
  A1_2.y = L3_2
end

L3_1.path_center_for_popup = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2._scroll_thread
  if L2_2 then
    L2_2 = A0_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.RemoveThread
    L4_2 = A0_2._scroll_thread
    L2_2(L3_2, L4_2)
    A0_2._scroll_thread = nil
  end
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = A0_3 * A2_3
    L4_3 = A1_3 * A2_3
    L4_3 = L4_3 * A2_3
    L4_3 = L4_3 * 0.5
    L3_3 = L3_3 + L4_3
    return L3_3
  end
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3
    L3_3 = A1_3 * A2_3
    L3_3 = A0_3 + L3_3
    return L3_3
  end
  
  L5_2 = A0_2
  L4_2 = A0_2.get_pos
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.x
  L5_2 = A1_2.x
  L6_2 = 1
  if L4_2 > L5_2 then
    L6_2 = -1
  end
  L7_2 = L5_2 - L4_2
  L7_2 = L7_2 * L6_2
  L8_2 = L7_2 * 0.5
  L9_2 = L4_1
  L9_2 = L9_2 / 2
  L10_2 = 2 * L8_2
  L11_2 = L9_2 * L9_2
  L10_2 = L10_2 / L11_2
  L11_2 = L10_2 * L9_2
  L12_2 = L5_1
  if L11_2 > L12_2 then
    L12_2 = L5_1
    L12_2 = L11_2 / L12_2
    L11_2 = L5_1
    L9_2 = L9_2 * L12_2
    L13_2 = 2 * L8_2
    L14_2 = L9_2 * L9_2
    L10_2 = L13_2 / L14_2
  end
  L12_2 = L4_2
  L13_2 = 0
  L14_2 = 0
  L15_2 = 0
  L16_2 = Sandbox
  L16_2 = L16_2.LuaThread
  
  function L17_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    while true do
      L0_3 = L7_2
      if not (0 < L0_3) then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3 = L0_3()
      L1_3 = L13_2
      L1_3 = L1_3 + L0_3
      L13_2 = L1_3
      L1_3 = L2_2
      L2_3 = L14_2
      L3_3 = L10_2
      L4_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      L2_3 = L3_2
      L3_3 = L14_2
      L4_3 = L10_2
      L5_3 = L0_3
      L2_3 = L2_3(L3_3, L4_3, L5_3)
      L14_2 = L2_3
      L2_3 = L12_2
      L3_3 = L6_2
      L3_3 = L1_3 * L3_3
      L2_3 = L2_3 + L3_3
      L12_2 = L2_3
      L2_3 = L5_2
      L3_3 = L12_2
      L2_3 = L2_3 - L3_3
      L3_3 = L6_2
      L2_3 = L2_3 * L3_3
      L7_2 = L2_3
      L2_3 = L7_2
      if L2_3 < 0 then
        L2_3 = L5_2
        L12_2 = L2_3
      end
      L2_3 = {}
      L3_3 = L12_2
      L2_3.x = L3_3
      L3_3 = A1_2.y
      L2_3.y = L3_3
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.set_pos
      L5_3 = L2_3
      L3_3(L4_3, L5_3)
      L3_3 = L7_2
      L4_3 = L8_2
      if L3_3 <= L4_3 then
        L3_3 = L10_2
        if 0 < L3_3 then
          L3_3 = L10_2
          L3_3 = -L3_3
          L10_2 = L3_3
        end
      end
    end
    A0_2._scroll_thread = nil
  end
  
  L16_2 = L16_2(L17_2)
  A0_2._scroll_thread = L16_2
  L16_2 = A0_2.thread
  L17_2 = L16_2
  L16_2 = L16_2.AddThread
  L18_2 = A0_2._scroll_thread
  L16_2(L17_2, L18_2)
end

L3_1.scroll_to_zone = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_center
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = {}
  L3_2.x = 0
  L3_2.y = 0
  ::lbl_13::
  L4_2 = {}
  L5_2 = L3_2.x
  L4_2.x = L5_2
  L5_2 = L3_2.y
  L4_2.y = L5_2
  A0_2.start_mouse_pos = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.path_center_for_popup
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_pos
  L6_2 = {}
  L7_2 = L3_2.x
  L6_2.x = L7_2
  L7_2 = L3_2.y
  L6_2.y = L7_2
  L4_2(L5_2, L6_2)
end

L3_1.set_zone_pos = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_selected
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.skip_full_anim
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      A0_2._selected = L2_2
      L4_2 = L2_2
      L3_2 = L2_2.set_selected
      L5_2 = true
      L3_2(L4_2, L5_2)
    end
  end
end

L3_1.set_selected = L6_1

function L6_1(A0_2)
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

L3_1.reset_selected = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_zone_model
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.get_zone_model = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  A0_2.object_ctr = L2_2
  L2_2 = A0_2.object_ctr
  L2_2.Order = -1
  L2_2 = A0_2._buildings_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.object_ctr
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.object_ctr
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A1_2._guild_image_sprite
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.object_ctr
  L3_2 = {}
  L4_2 = 374
  L5_2 = 369
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.Translate = L3_2
  L2_2 = A0_2.object_ctr
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A1_2.lbl
  L2_2(L3_2, L4_2)
end

L3_1.add_guild_badge = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.show_final_boss
  return L1_2(L2_2)
end

L3_1.need_show_final_boss = L6_1
return L3_1
