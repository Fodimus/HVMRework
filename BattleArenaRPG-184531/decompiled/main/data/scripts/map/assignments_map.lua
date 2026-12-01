local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L3_1
L7_1 = L7_1(L8_1)
L7_1.name = "assignments_map"
L7_1.images_prefix = "images/scenes/assignments/map/"
L7_1.background_name = "background"
L7_1.clouds_intensivity = 1
L8_1 = 10

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.locked_update = L1_2
  A0_2._point_timer = 3
  L1_2 = L5_1
  L1_2 = L1_2()
  A0_2.rand = L1_2
end

L7_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L2_1.assignments_map
  L3_2 = L3_2.by_id
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.sort_buildings
  L1_2(L2_2)
end

L7_1.do_load_buildings = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.assignments
  return L1_2
end

L7_1.get_model = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.dump_tasks
  L2_2 = L2_2(L3_2)
  A0_2.tasks = L2_2
end

L7_1.load_tasks = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.max_width
  L2_2 = A0_2.bounds
  L2_2 = L2_2 * 2
  L1_2 = L1_2 - L2_2
  L2_2 = A0_2.scale
  L1_2 = L1_2 * L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_pos
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L1_2 - L5_2
  L5_2 = L5_2 / 2
  L4_2.x = L5_2
  L4_2.y = 0
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_tasks
  L2_2(L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  A0_2._anim_container = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_bg_anim
  L4_2 = A0_2._anim_container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_load_buildings
  L2_2(L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._top_container = L2_2
  L2_2 = ipairs
  L3_2 = A0_2._buildings_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.place_on_top
    if L7_2 then
      L7_2 = A0_2._top_container
      L8_2 = L7_2
      L7_2 = L7_2.AddObject
      L9_2 = L6_2._container
      L7_2(L8_2, L9_2)
    end
    L7_2 = L6_2._top_container
    if L7_2 then
      L7_2 = A0_2._top_container
      L8_2 = L7_2
      L7_2 = L7_2.AddObject
      L9_2 = L6_2._top_container
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._highligt_container = L2_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._highligt_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._anim_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._top_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._top_container
  L2_2.Order = 100500
end

L7_1.present = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L4_1.play_skeleton_animation
  L3_2 = {}
  L4_2 = "/"
  L5_2 = A0_2.images_prefix
  L6_2 = "smoke"
  L7_2 = ".nxa"
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2.skelet = L4_2
  L3_2.scale = 1
  L3_2.container = A1_2
  L4_2 = A0_2.thread
  L3_2.thread = L4_2
  L4_2 = {}
  L5_2 = "Loop"
  L4_2[1] = L5_2
  L3_2.play = L4_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L2_2.TranslateX = 508
  L2_2.TranslateY = 38
end

L7_1.load_bg_anim = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = pairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.create_building
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2._buildings
    L8_2[L5_2] = L7_2
    L8_2 = L7_2._def
    L8_2 = L8_2.place_id
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.attach_task
      L10_2 = A0_2.tasks
      L8_2(L9_2, L10_2)
    end
    L9_2 = L7_2
    L8_2 = L7_2.load_visual
    L8_2(L9_2)
    L8_2 = L7_2.is_slot_building
    if not L8_2 then
      L8_2 = A0_2._buildings_container
      L9_2 = L8_2
      L8_2 = L8_2.AddObject
      L10_2 = L7_2._container
      L8_2(L9_2, L10_2)
    end
    L9_2 = L7_2
    L8_2 = L7_2.update_crop_rect
    L8_2(L9_2)
  end
end

L7_1.load_buildings = L9_1

function L9_1(A0_2)
  local L1_2
end

L7_1.update_active_actions = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.is_slot_building
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.attach_to_slot
      L6_2(L7_2)
    end
  end
end

L7_1.attach_slots = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = pairs
  L3_2 = A0_2._buildings
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.task
    if L7_2 then
      L7_2 = A0_2._handler
      if L6_2 ~= L7_2 then
        L7_2 = A0_2._hover
        if L6_2 ~= L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.update
          L9_2 = A1_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  L2_2 = A0_2._lost_update_tasks_map
  if L2_2 then
    L2_2 = A0_2._anim_thread
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_tasks_map
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2._point_timer
  L2_2 = L2_2 - A1_2
  A0_2._point_timer = L2_2
  L2_2 = A0_2._point_timer
  if L2_2 <= 0 then
    L2_2 = A0_2._point_timer
    L3_2 = L8_1
    L2_2 = L2_2 + L3_2
    A0_2._point_timer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.show_point_anim
    L2_2(L3_2)
  end
end

L7_1.update = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = A0_2._locked_to
    if L2_2 then
      L2_2 = A0_2._locked_to
      if A1_2 ~= L2_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L7_1.block_building_click = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.discard = L9_1

function L9_1(A0_2)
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

L7_1.update_map = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_map
  L2_2(L3_2)
end

L7_1.process_events = L9_1

function L9_1(A0_2)
  local L1_2
end

L7_1.update_notification = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.delete_task
  L4_2 = A1_2.task
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.delete_task
  L2_2(L3_2)
end

L7_1.hide_building = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A1_2 then
    L2_2 = ipairs
    L3_2 = A0_2.tasks
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.task_id
      L8_2 = A1_2.key
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.remove
        L8_2 = A0_2.tasks
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
        break
      end
    end
  end
end

L7_1.delete_task = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._lost_update_tasks_map = nil
  L1_2 = A0_2.tasks
  if not L1_2 then
    return
  end
  L1_2 = A0_2._anim_thread
  if L1_2 then
    A0_2._lost_update_tasks_map = true
    return
  end
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    while true do
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_is_lock
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_model
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.dump_tasks
    L1_3 = L1_3(L2_3)
    
    function L2_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
      L2_4 = ipairs
      L3_4 = A0_4
      L2_4, L3_4, L4_4 = L2_4(L3_4)
      for L5_4, L6_4 in L2_4, L3_4, L4_4 do
        L7_4 = A1_4.task_id
        L8_4 = L6_4.task_id
        if L7_4 == L8_4 then
          L7_4 = A1_4.generate_at
          L8_4 = L6_4.generate_at
          if L7_4 == L8_4 then
            L7_4 = true
            return L7_4
          end
        end
      end
      L2_4 = false
      return L2_4
    end
    
    L3_3 = A0_2.tasks
    if L3_3 ~= L1_3 then
      L3_3 = {}
      L4_3 = {}
      L5_3 = ipairs
      L6_3 = A0_2.tasks
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = L2_3
        L11_3 = L1_3
        L12_3 = L9_3
        L10_3 = L10_3(L11_3, L12_3)
        if not L10_3 then
          L10_3 = table
          L10_3 = L10_3.insert
          L11_3 = L3_3
          L12_3 = L9_3
          L10_3(L11_3, L12_3)
        end
      end
      L5_3 = ipairs
      L6_3 = L1_3
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = L2_3
        L11_3 = A0_2.tasks
        L12_3 = L9_3
        L10_3 = L10_3(L11_3, L12_3)
        if not L10_3 then
          L10_3 = table
          L10_3 = L10_3.insert
          L11_3 = L4_3
          L12_3 = L9_3
          L10_3(L11_3, L12_3)
        end
      end
      L5_3 = ipairs
      L6_3 = L3_3
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = A0_2
        L11_3 = L10_3
        L10_3 = L10_3.find_building_by_place
        L12_3 = L9_3.place
        L10_3 = L10_3(L11_3, L12_3)
        L12_3 = L10_3
        L11_3 = L10_3.hide
        L11_3(L12_3)
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.hide_building
        L13_3 = L10_3
        L11_3(L12_3, L13_3)
      end
      while true do
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.update_is_lock
        L5_3 = L5_3(L6_3)
        if not L5_3 then
          break
        end
        L5_3 = coroutine
        L5_3 = L5_3.yield
        L5_3()
      end
      L5_3 = ipairs
      L6_3 = L4_3
      L5_3, L6_3, L7_3 = L5_3(L6_3)
      for L8_3, L9_3 in L5_3, L6_3, L7_3 do
        L10_3 = A0_2
        L11_3 = L10_3
        L10_3 = L10_3.find_building_by_place
        L12_3 = L9_3.place
        L10_3 = L10_3(L11_3, L12_3)
        L12_3 = L10_3
        L11_3 = L10_3.attach_task
        L13_3 = L4_3
        L11_3(L12_3, L13_3)
        L12_3 = L10_3
        L11_3 = L10_3.update_visual
        L11_3(L12_3)
        L12_3 = L10_3
        L11_3 = L10_3.show
        L11_3(L12_3)
      end
      A0_2.tasks = L1_3
    end
    A0_2._anim_thread = nil
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._anim_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._anim_thread
  L1_2(L2_2, L3_2)
end

L7_1.update_tasks_map = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.locked_update
  L3_2 = A1_2._def
  L3_2 = L3_2.id
  L2_2[L3_2] = true
end

L7_1.lock_update = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.locked_update
  L3_2 = A1_2._def
  L3_2 = L3_2.id
  L2_2[L3_2] = nil
end

L7_1.unlock_update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = next
  L2_2 = A0_2.locked_update
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L7_1.update_is_lock = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2._buildings
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._def
    if L7_2 then
      L7_2 = L6_2._def
      L7_2 = L7_2.place_id
      if L7_2 then
        L7_2 = L6_2._def
        L7_2 = L7_2.place_id
        if L7_2 == A1_2 then
          return L6_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L7_1.find_building_by_place = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._showed_point_anim
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A0_2._buildings_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2._task_state
    if L9_2 then
      L9_2 = L8_2._task_state
      L10_2 = L6_1.assignments_state
      L10_2 = L10_2.generated
      if L9_2 == L10_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L8_2._def
        L11_2 = L11_2.place_id
        L9_2(L10_2, L11_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = L8_2._def
        L11_2 = L11_2.place_id
        L9_2(L10_2, L11_2)
      end
    end
  end
  L4_2 = next
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = {}
    A0_2._showed_point_anim = L4_2
    return
  end
  L4_2 = #L3_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L0_1.is_element_in_table
    L10_2 = L1_2
    L11_2 = L3_2[L8_2]
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.remove
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L5_2 = nil
  L6_2 = nil
  L7_2 = next
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = next
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = {}
      L1_2 = L7_2
      L6_2 = L2_2
  end
  else
    L6_2 = L3_2
  end
  L7_2 = A0_2.rand
  L8_2 = L7_2
  L7_2 = L7_2.random
  L9_2 = 1
  L10_2 = #L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2[L7_2]
  L10_2 = A0_2
  L9_2 = A0_2.find_building_by_place
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L5_2 = L9_2
  if L5_2 then
    L10_2 = L5_2
    L9_2 = L5_2.show_point_anim
    L9_2(L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L1_2
    L11_2 = L5_2._def
    L11_2 = L11_2.place_id
    L9_2(L10_2, L11_2)
  end
  A0_2._showed_point_anim = L1_2
end

L7_1.show_point_anim = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.is_active
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.is_active
      L6_2 = L6_2(L7_2)
      if L6_2 then
        return L5_2
      end
    end
  end
end

L7_1.find_active_task = L9_1
return L7_1
