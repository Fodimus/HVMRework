local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.background"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = {}
  A0_2._buildings = L1_2
  L1_2 = {}
  A0_2._buildings_list = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  A0_2._buildings_container = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.ThreadsMgr
  L1_2 = L1_2()
  A0_2.thread = L1_2
  L1_2 = A0_2.thread
  L1_2.DropEmpty = false
  L2_2 = A0_2
  L1_2 = A0_2.init_background
  L1_2(L2_2)
  L1_2 = {}
  A0_2._active_actions = L1_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.new
  L2_2 = {}
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.create
  L3_2 = L3_2(L4_2)
  L2_2.Fullscreen = false
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._background = L1_2
end

L3_1.init_background = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = A0_2.images_prefix
  L3_2 = A0_2.background_name
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.load
  L4_2 = A0_2._background
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._background
  L2_2.Filtered = true
end

L3_1.present = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.visual
  if not L2_2 or L2_2 == "" then
    L2_2 = "map.building_base"
  end
  L3_2 = require
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L3_1.create_building = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = A0_2._buildings
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.discard
    L6_2(L7_2)
  end
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
end

L3_1.discard = L4_1

function L4_1(A0_2, A1_2)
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
    L9_2 = L7_2
    L8_2 = L7_2.load_visual
    L8_2(L9_2)
    L8_2 = A0_2._buildings_container
    L9_2 = L8_2
    L8_2 = L8_2.AddObject
    L10_2 = L7_2._container
    L8_2(L9_2, L10_2)
    L9_2 = L7_2
    L8_2 = L7_2.update_crop_rect
    L8_2(L9_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.sort_buildings
  L2_2(L3_2)
end

L3_1.load_buildings = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  A0_2._buildings_list = L1_2
  L1_2 = pairs
  L2_2 = A0_2._buildings
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2._buildings_list
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2._buildings_list
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L3_3 = A0_3
    L2_3 = A0_3.get_order
    L2_3 = L2_3(L3_3)
    L4_3 = A1_3
    L3_3 = A1_3.get_order
    L3_3 = L3_3(L4_3)
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L1_2(L2_2, L3_2)
end

L3_1.sort_buildings = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = A0_2._buildings
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = pairs
  L3_2 = A0_2._buildings
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._def
    if L7_2 then
      L7_2 = L6_2._def
      L7_2 = L7_2.name
      if L7_2 then
        L7_2 = L6_2._def
        L7_2 = L7_2.name
        if L7_2 == A1_2 then
          return L6_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L3_1.find_building = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.on_down
  L3_2(L4_2)
  A0_2._handler = L2_2
end

L3_1.select_building = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._handler
  if L1_2 then
    L1_2 = A0_2._handler
    L2_2 = L1_2
    L1_2 = L1_2.on_up
    L1_2(L2_2)
  end
  A0_2._handler = nil
end

L3_1.reset_selection = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L3_2 = A1_2.x
  L2_2.x = L3_2
  L3_2 = A1_2.y
  L2_2.y = L3_2
  A0_2.start_mouse_pos = L2_2
  L2_2 = A0_2._buildings_list
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2._buildings_list
    L6_2 = L6_2[L5_2]
    L8_2 = L6_2
    L7_2 = L6_2.check_touch
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.on_down
      L7_2(L8_2)
      A0_2._handler = L6_2
      break
    end
  end
end

L3_1.check_touch = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = application
  L2_2 = L2_2.desktop_ui
  if not L2_2 then
    return
  end
  L2_2 = nil
  L3_2 = A0_2._buildings_list
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2._buildings_list
    L7_2 = L7_2[L6_2]
    L9_2 = L7_2
    L8_2 = L7_2.check_touch
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L2_2 = L7_2
      break
    end
  end
  if L2_2 then
    L3_2 = A0_2._hover
    if not L3_2 then
      L3_2 = GHL
      L3_2 = L3_2.SystemCursor
      if L3_2 then
        L3_2 = application
        L3_2 = L3_2.app
        L4_2 = GHL
        L4_2 = L4_2.SystemCursor
        L4_2 = L4_2.SYSTEM_CURSOR_HAND
        L3_2.Cursor = L4_2
      end
  end
  elseif not L2_2 then
    L3_2 = A0_2._hover
    if L3_2 then
      L3_2 = GHL
      L3_2 = L3_2.SystemCursor
      if L3_2 then
        L3_2 = application
        L3_2 = L3_2.app
        L4_2 = GHL
        L4_2 = L4_2.SystemCursor
        L4_2 = L4_2.SYSTEM_CURSOR_DEFAULT
        L3_2.Cursor = L4_2
      end
    end
  end
  L3_2 = A0_2._hover
  if L3_2 ~= L2_2 then
    L3_2 = A0_2._hover
    if L3_2 then
      L3_2 = A0_2._hover
      L4_2 = L3_2
      L3_2 = L3_2.clear_hover
      L3_2(L4_2)
    end
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.set_hover
      L3_2(L4_2)
    end
  end
  A0_2._hover = L2_2
end

L3_1.check_hover = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._hover
  if L1_2 then
    L1_2 = A0_2._hover
    L2_2 = L1_2
    L1_2 = L1_2.clear_hover
    L1_2(L2_2)
    A0_2._hover = nil
  end
end

L3_1.reset_hover = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = math
    L2_2 = L2_2.abs
    L3_2 = A1_2.x
    L4_2 = A0_2.start_mouse_pos
    L4_2 = L4_2.x
    L3_2 = L3_2 - L4_2
    L2_2 = L2_2(L3_2)
    if L2_2 < 15 then
      L2_2 = math
      L2_2 = L2_2.abs
      L3_2 = A1_2.y
      L4_2 = A0_2.start_mouse_pos
      L4_2 = L4_2.y
      L3_2 = L3_2 - L4_2
      L2_2 = L2_2(L3_2)
      if L2_2 < 15 then
        L2_2 = true
        return L2_2
    end
  end
  else
    L2_2 = {}
    L3_2 = A1_2.x
    L2_2.x = L3_2
    L3_2 = A1_2.y
    L2_2.y = L3_2
    A0_2.start_mouse_pos = L2_2
    L2_2 = A0_2._handler
    if L2_2 then
      L2_2 = A0_2._handler
      L3_2 = L2_2
      L2_2 = L2_2.on_up
      L2_2(L3_2)
    end
    A0_2._handler = nil
    L2_2 = A0_2.fader
    if L2_2 then
      A0_2.fader = nil
      L2_2 = L2_1.instance
      L2_2 = L2_2.advisor
      L3_2 = L2_2
      L2_2 = L2_2.close
      L2_2(L3_2)
    end
  end
end

L3_1.check_move = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = A0_2._handler
    L3_2 = L2_2
    L2_2 = L2_2.on_up
    L2_2(L3_2)
    L2_2 = A0_2._handler
    L3_2 = L2_2
    L2_2 = L2_2.check_touch
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2._handler
      L3_2 = L2_2
      L2_2 = L2_2.on_click
      L2_2(L3_2)
    end
    A0_2._handler = nil
  end
  L2_2 = A0_2.fader
  if L2_2 then
    A0_2.fader = nil
    L2_2 = L2_1.instance
    L2_2 = L2_2.advisor
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
  end
end

L3_1.check_up = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.reset_selection
  L1_2(L2_2)
end

L3_1.on_mouse_lost_focus = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2._buildings
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_crop_rect
    L6_2(L7_2)
  end
end

L3_1.on_screen_resize = L4_1
return L3_1
