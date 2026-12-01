local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.scroll_map"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.objects_map"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = pairs
L8_1 = L2_1
L7_1, L8_1, L9_1 = L7_1(L8_1)
for L10_1, L11_1 in L7_1, L8_1, L9_1 do
  L6_1[L10_1] = L11_1
end

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2._active_actions = L1_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_active_actions
  L1_2(L2_2)
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._buildings_container
  L1_2(L2_2, L3_2)
end

L6_1.present = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.discard = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L4_1.instance
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
  end
  L4_2 = A0_2._active_actions
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L3_2 + 600
  L6_2 = L2_2.model
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get_action_name_list
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L2_2.model
    L12_2 = L12_2.actions
    L13_2 = L12_2
    L12_2 = L12_2.get
    L14_2 = L11_2
    L15_2 = L3_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L12_2.active
    if not L13_2 then
      L4_2[L11_2] = nil
      L13_2 = L12_2.start_at
      if L13_2 then
        L13_2 = L12_2.start_at
        if L3_2 < L13_2 then
          L13_2 = L12_2.start_at
          if L5_2 > L13_2 then
            L5_2 = L12_2.start_at
          end
        end
      end
    else
      L4_2[L11_2] = L12_2
      L13_2 = L12_2.end_at
      if L13_2 then
        L13_2 = L12_2.end_at
        if L3_2 < L13_2 then
          L13_2 = L12_2.end_at
          if L5_2 > L13_2 then
            L5_2 = L12_2.end_at
          end
        end
      end
    end
  end
  A0_2._active_actions = L4_2
  A0_2.next_actions_update_at = L5_2
end

L6_1.update_active_actions = L7_1

function L7_1(A0_2, A1_2)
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
  L5_2 = L5_2.width
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 - L5_2
  L3_2.y = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_pos
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  return L2_2
end

L6_1.move_to_building = L7_1
L7_1 = L0_1.class
L8_1 = L3_1.updater
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = 0
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  A0_2.start = nil
  A0_2.finish = nil
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = math
  L2_2 = L2_2.sin
  L3_2 = A0_2.value
  L3_2 = A1_2 / L3_2
  L3_2 = L3_2 - 0.5
  L4_2 = math
  L4_2 = L4_2.pi
  L3_2 = L3_2 * L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = 1 + L2_2
  L3_2 = 0.5 * L3_2
  L4_2 = A0_2.object
  L5_2 = A0_2.prop
  L6_2 = A0_2.start
  L7_2 = 1 - L3_2
  L6_2 = L6_2 * L7_2
  L7_2 = A0_2.finish
  L7_2 = L7_2 * L3_2
  L6_2 = L6_2 + L7_2
  L4_2[L5_2] = L6_2
end

L7_1.set = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.start = A1_2
  A0_2.finish = A2_2
  A0_2.current = 0
  L3_2 = A2_2 - A1_2
  L4_2 = L3_2
  L3_2 = L3_2.length
  L3_2 = L3_2(L4_2)
  A0_2.value = L3_2
end

L7_1.start = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current
  L2_2 = A0_2.value
  L1_2 = L1_2 == L2_2
  return L1_2
end

L7_1.complete = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.Reset
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.find_building
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._container
  L4_2 = L4_2.ViewPos
  L6_2 = L3_2
  L5_2 = L3_2.get_center
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._buildings_container
  L7_2 = L6_2
  L6_2 = L6_2.LocalToGlobal
  L8_2 = {}
  L9_2 = L5_2.x
  L10_2 = L5_2.y
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2 = L6_2(L7_2, L8_2)
  if not A2_2 then
    L7_2 = Sandbox
    L7_2 = L7_2.Vector2f
    L8_2 = application
    L8_2 = L8_2.size
    L8_2 = L8_2.width
    L8_2 = L8_2 / 2
    L9_2 = application
    L9_2 = L9_2.size
    L9_2 = L9_2.height
    L9_2 = L9_2 / 2
    L7_2 = L7_2(L8_2, L9_2)
    A2_2 = L7_2
  end
  L7_2 = L6_2 - A2_2
  L8_2 = L4_2 + L7_2
  L9_2 = L4_2.y
  L8_2.y = L9_2
  L9_2 = L8_2.x
  if L9_2 < 0 then
    L8_2.x = 0
  end
  L9_2 = L7_1
  L10_2 = A0_2._container
  L11_2 = "ViewPos"
  L12_2 = 400
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.start
  L12_2 = L4_2
  L13_2 = L8_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L9_2.value
  L10_2 = L10_2 * 400
  L10_2 = L10_2 / 480
  L9_2.speed = L10_2
  while true do
    L11_2 = L9_2
    L10_2 = L9_2.complete
    L10_2 = L10_2(L11_2)
    if L10_2 then
      break
    end
    L11_2 = L9_2
    L10_2 = L9_2.update
    L12_2 = coroutine
    L12_2 = L12_2.yield
    L12_2, L13_2 = L12_2()
    L10_2(L11_2, L12_2, L13_2)
  end
end

L6_1.scroll_to_building = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.move_to_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.Reset
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_center
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._buildings_container
  L5_2 = L4_2
  L4_2 = L4_2.LocalToGlobal
  L6_2 = {}
  L7_2 = L3_2.x
  L8_2 = L3_2.y
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_rect
  L5_2 = L5_2(L6_2)
  A0_2.fader = true
  L6_2 = L4_1.instance
  L6_2 = L6_2.advisor
  L7_2 = L6_2
  L6_2 = L6_2.make_rect_advice
  L8_2 = {}
  L9_2 = L4_2.x
  L10_2 = L5_2.width
  L10_2 = L10_2 / 2
  L11_2 = A0_2.scale
  L10_2 = L10_2 * L11_2
  L9_2 = L9_2 - L10_2
  L9_2 = L9_2 - 20
  L10_2 = L4_2.y
  L11_2 = L5_2.height
  L11_2 = L11_2 / 2
  L12_2 = A0_2.scale
  L11_2 = L11_2 * L12_2
  L10_2 = L10_2 - L11_2
  L10_2 = L10_2 - 20
  L11_2 = L5_2.width
  L12_2 = A0_2.scale
  L11_2 = L11_2 * L12_2
  L11_2 = L11_2 + 40
  L12_2 = L5_2.height
  L13_2 = A0_2.scale
  L12_2 = L12_2 * L13_2
  L12_2 = L12_2 + 40
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L6_2(L7_2, L8_2)
  A0_2.id = A1_2
  return L2_2
end

L6_1.move_to_building_with_fade = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.x
  L3_2 = A0_2.bounds
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.scale
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2._container
  L3_2 = L3_2.ViewPos
  L3_2 = L3_2.x
  L2_2 = L2_2 - L3_2
  A1_2.x = L2_2
  L2_2 = A1_2.y
  L3_2 = A0_2.scale
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2._container
  L3_2 = L3_2.ViewPos
  L3_2 = L3_2.y
  L2_2 = L2_2 - L3_2
  A1_2.y = L2_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A1_2.x
  L2_2 = L2_2(L3_2)
  A1_2.x = L2_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A1_2.y
  L2_2 = L2_2(L3_2)
  A1_2.y = L2_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A1_2.width
  L4_2 = A0_2.scale
  L3_2 = L3_2 * L4_2
  L2_2 = L2_2(L3_2)
  A1_2.width = L2_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A1_2.height
  L4_2 = A0_2.scale
  L3_2 = L3_2 * L4_2
  L2_2 = L2_2(L3_2)
  A1_2.height = L2_2
  return A1_2
end

L6_1.building_rect_to_screen_rect = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_rect
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.building_rect_to_screen_rect
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L6_1.get_building_rect = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = A0_2._handler
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._hover
    if L2_2 then
      L2_2 = A0_2._hover
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = L1_1.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.next_actions_update_at
  if L2_2 then
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.next_actions_update_at
    if L2_2 > L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_active_actions
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L6_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.on_mouse_lost_focus
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.on_mouse_lost_focus
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.on_mouse_lost_focus = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.fader
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.move_to_building_with_fade
    L3_2 = A0_2.id
    L1_2(L2_2, L3_2)
  end
end

L6_1.on_screen_resize = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedSprite
  L5_2 = L5_2()
  L4_2.Image = A1_2
  L4_2.Pos = A2_2
  L4_2[1] = L5_2
  return L3_2(L4_2)
end

L6_1.create_mask_sprite = L8_1
return L6_1
