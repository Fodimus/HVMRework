local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._map = A1_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._container = L2_2
  L2_2 = {}
  A0_2._objects = L2_2
  L2_2 = {}
  A0_2._coordinates = L2_2
  L2_2 = {}
  A0_2._back_roads = L2_2
  L2_2 = {}
  A0_2.exit_roads = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.thread = L2_2
  L2_2 = A0_2._map
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2._tree = L2_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2._def
  L5_2 = L5_2.id
  L6_2 = A0_2[L5_2]
  if not L6_2 then
    L6_2 = {}
    L6_2.building = A1_2
    L7_2 = {}
    L6_2.from = L7_2
    L7_2 = {}
    L6_2.to = L7_2
    A0_2[L5_2] = L6_2
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A0_2[L5_2]
  L7_2 = L7_2[A2_2]
  L8_2 = {}
  L8_2.build = A4_2
  L8_2.road_name = A3_2
  L6_2(L7_2, L8_2)
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.road_map
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_roads_state
    L1_2(L2_2)
    return
  end
  L1_2 = {}
  L2_2 = {}
  A0_2.road_map = L2_2
  L2_2 = ipairs
  L3_2 = A0_2._map
  L3_2 = L3_2._buildings_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._point_def
    if L7_2 then
      L7_2 = A0_2._coordinates
      L8_2 = L6_2._def
      L8_2 = L8_2.id
      L9_2 = {}
      L10_2 = {}
      L11_2 = L6_2._def
      L11_2 = L11_2.position
      L11_2 = L11_2.x
      L11_2 = L11_2 - 100
      L10_2.x = L11_2
      L11_2 = L6_2._def
      L11_2 = L11_2.position
      L11_2 = L11_2.y
      L11_2 = L11_2 - 360
      L10_2.y = L11_2
      L9_2.front = L10_2
      L10_2 = {}
      L11_2 = L6_2._def
      L11_2 = L11_2.position
      L11_2 = L11_2.x
      L11_2 = L11_2 + 40
      L10_2.x = L11_2
      L11_2 = L6_2._def
      L11_2 = L11_2.position
      L11_2 = L11_2.y
      L11_2 = L11_2 - 360
      L10_2.y = L11_2
      L9_2.behind = L10_2
      L7_2[L8_2] = L9_2
      L7_2 = ipairs
      L8_2 = L6_2._point_def
      L8_2 = L8_2.def
      L8_2 = L8_2.go_to
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = A0_2._map
        L13_2 = L12_2
        L12_2 = L12_2.find_building_by_point_id
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L13_2 = "forward"
          L14_2 = L6_2._def
          L14_2 = L14_2.point_level
          L15_2 = L12_2._def
          L15_2 = L15_2.point_level
          L15_2 = L15_2 + 1
          if L14_2 == L15_2 then
            L13_2 = "up"
          else
            L14_2 = L6_2._def
            L14_2 = L14_2.point_level
            L15_2 = L12_2._def
            L15_2 = L15_2.point_level
            L15_2 = L15_2 - 1
            if L14_2 == L15_2 then
              L13_2 = "down"
            end
          end
          L14_2 = L4_1
          L15_2 = L1_2
          L16_2 = L6_2
          L17_2 = "from"
          L18_2 = L13_2
          L19_2 = L12_2
          L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
          L14_2 = L4_1
          L15_2 = L1_2
          L16_2 = L12_2
          L17_2 = "to"
          L18_2 = L13_2
          L19_2 = L6_2
          L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
        end
      end
    end
  end
  L2_2 = A0_2._map
  L3_2 = L2_2
  L2_2 = L2_2.find_building_by_point_id
  L4_2 = 1
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_fake_road
  L5_2 = L2_2
  L6_2 = 330
  L7_2 = nil
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_fake_road
  L5_2 = L2_2
  L6_2 = 730
  L7_2 = nil
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_last_roads
  L3_2(L4_2)
  L3_2 = pairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.create_roads_from
    L10_2 = L1_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_roads_state
  L3_2(L4_2)
end

L3_1.load = L5_1
L5_1 = {}
L6_1 = {}
L7_1 = {}
L8_1 = 0
L9_1 = 11
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.left = L6_1
L6_1 = {}
L6_1.name = "left"
L7_1 = {}
L8_1 = 0
L9_1 = 11
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.left_u = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 281
L9_1 = 14
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.right = L6_1
L6_1 = {}
L6_1.name = "right"
L7_1 = {}
L8_1 = 281
L9_1 = -118
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.right_u = L6_1
L6_1 = {}
L6_1.name = "right"
L7_1 = {}
L8_1 = 281
L9_1 = 142
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.right_d = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 80
L9_1 = 15
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_1 = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 80
L9_1 = 15
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_1_f = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 80
L9_1 = 15
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_1_u = L6_1
L6_1 = {}
L6_1.name = "_d_1_fu"
L7_1 = {}
L8_1 = 80
L9_1 = 15
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_1_fu = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 160
L9_1 = 81
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_2 = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 160
L9_1 = 81
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_2_f = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 160
L9_1 = 81
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_2_u = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 160
L9_1 = 81
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.d_2_fu = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 80
L9_1 = 10
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.f_1 = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 80
L9_1 = 10
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L6_1.order = 1
L5_1.f_1_d = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 80
L9_1 = 10
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L6_1.order = 1
L5_1.f_1_u = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 80
L9_1 = 10
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L6_1.order = 1
L5_1.f_1_ud = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 176
L9_1 = 14
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.f_2 = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 176
L9_1 = 14
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.f_2_d = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 176
L9_1 = 14
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.f_2_u = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 176
L9_1 = 14
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.f_2_ud = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 82
L9_1 = -33
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_1 = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 83
L9_1 = -33
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_1_d = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 83
L9_1 = -33
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_1_fd = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 85
L9_1 = -33
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_1_f = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 147
L9_1 = -119
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_2 = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 148
L9_1 = -117
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_2_d = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 150
L9_1 = -117
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_2_f = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = 150
L9_1 = -117
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.pos = L7_1
L5_1.u_2_fd = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2._map
  L3_2 = L3_2._reskin
  if not L3_2 then
    L3_2 = "common"
  end
  L4_2 = "gamedata/art/hero_event/"
  L5_2 = L3_2
  L6_2 = "/roads/"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Sandbox
    L10_2 = L10_2.Container
    L10_2 = L10_2()
    L12_2 = L10_2
    L11_2 = L10_2.GetTransformModificator
    L11_2 = L11_2(L12_2)
    L12_2 = L5_1[L9_2]
    L13_2 = L12_2.pos
    L14_2 = {}
    L15_2 = L13_2[1]
    L16_2 = L13_2[2]
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L11_2.Translate = L14_2
    L14_2 = L12_2.name
    if not L14_2 then
      L14_2 = L9_2
    end
    L15_2 = L4_2
    L16_2 = L14_2
    L17_2 = ".nxi"
    L15_2 = L15_2 .. L16_2 .. L17_2
    L16_2 = application
    L16_2 = L16_2.resources
    L17_2 = L16_2
    L16_2 = L16_2.GetDelayedImage
    L18_2 = L15_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L0_1.new
    L18_2 = {}
    L19_2 = Sandbox
    L19_2 = L19_2.Sprite
    L19_2 = L19_2()
    L18_2.Image = L16_2
    L18_2[1] = L19_2
    L17_2 = L17_2(L18_2)
    L19_2 = L10_2
    L18_2 = L10_2.AddObject
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = L12_2.order
    if not L18_2 then
      L18_2 = 0
    end
    L10_2.Order = L18_2
    L19_2 = A1_2
    L18_2 = A1_2.AddObject
    L20_2 = L10_2
    L18_2(L19_2, L20_2)
  end
end

L3_1.load_road = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = "_off"
  L4_2 = A2_2._point_def
  L4_2 = L4_2.is_available
  if L4_2 then
    L4_2 = A1_2._point_def
    L4_2 = L4_2.is_completed
    if L4_2 then
      L3_2 = "_on"
  end
  else
    L4_2 = A2_2._point_def
    L4_2 = L4_2.is_completed
    if L4_2 then
      L4_2 = A1_2._point_def
      L4_2 = L4_2.is_completed
      if L4_2 then
        L3_2 = "_on"
    end
    else
      L4_2 = A2_2._point_def
      L4_2 = L4_2.is_completed
      if not L4_2 then
        L4_2 = A2_2._point_def
        L4_2 = L4_2.is_locked
        if L4_2 then
          L3_2 = "_off"
      end
      else
        L4_2 = A1_2._point_def
        L4_2 = L4_2.is_completed
        if not L4_2 then
          L4_2 = A1_2._point_def
          L4_2 = L4_2.is_locked
          if L4_2 then
            L3_2 = "_off"
          end
        end
      end
    end
  end
  L4_2 = L3_2 == "_off"
  return L4_2
end

L3_1.road_is_locked = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2._def
  L4_2 = L4_2.origin_position
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L6_2 = L1_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = L5_2
  L7_2(L8_2, L9_2)
  L5_2.Order = 1
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = A0_2._objects
  L9_2 = L5_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L9_2 = A1_2
  L8_2 = A1_2.get_road_offset_y
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L10_2 = L4_2.x
  L10_2 = L10_2 - A2_2
  L11_2 = L4_2.y
  L11_2 = L11_2 - L8_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Translate = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.load_road
  L11_2 = L6_2
  L12_2 = {}
  L13_2 = "left"
  L14_2 = "f_1"
  L15_2 = "f_2"
  L16_2 = "right"
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L9_2(L10_2, L11_2, L12_2)
  if A3_2 then
    L10_2 = L5_2
    L9_2 = L5_2.GetColorModificator
    L9_2 = L9_2(L10_2)
    L9_2.Color = "#969696"
  end
  L9_2 = A0_2._coordinates
  L9_2 = L9_2[0]
  if not L9_2 then
    L9_2 = A0_2._coordinates
    L10_2 = {}
    L11_2 = {}
    L12_2 = A1_2._def
    L12_2 = L12_2.position
    L12_2 = L12_2.x
    L12_2 = L12_2 - 400
    L11_2.x = L12_2
    L12_2 = A1_2._def
    L12_2 = L12_2.position
    L12_2 = L12_2.y
    L12_2 = L12_2 - 360
    L11_2.y = L12_2
    L10_2.front = L11_2
    L11_2 = {}
    L12_2 = A1_2._def
    L12_2 = L12_2.position
    L12_2 = L12_2.x
    L12_2 = L12_2 - 400
    L11_2.x = L12_2
    L12_2 = A1_2._def
    L12_2 = L12_2.position
    L12_2 = L12_2.y
    L12_2 = L12_2 - 360
    L11_2.y = L12_2
    L10_2.behind = L11_2
    L9_2[0] = L10_2
    L9_2 = A0_2._back_roads
    L10_2 = {}
    L9_2[0] = L10_2
    L9_2 = A0_2._back_roads
    L9_2 = L9_2[0]
    L10_2 = {}
    L11_2 = L7_2.Translate
    L11_2 = L11_2.x
    L12_2 = L7_2.Translate
    L12_2 = L12_2.y
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.forward = L10_2
    L9_2 = A0_2._back_roads
    L10_2 = {}
    L9_2[1] = L10_2
    L9_2 = A0_2._back_roads
    L9_2 = L9_2[1]
    L10_2 = {}
    L11_2 = L7_2.Translate
    L11_2 = L11_2.x
    L12_2 = L7_2.Translate
    L12_2 = L12_2.y
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.forward = L10_2
    L9_2 = A0_2._tree
    L10_2 = {}
    L11_2 = {}
    L12_2 = L7_2.Translate
    L11_2.tr = L12_2
    L10_2[1] = L11_2
    L9_2[0] = L10_2
  end
  return L5_2
end

L3_1.create_fake_road = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.AddObject
  L4_2 = A0_2._container
  L2_2(L3_2, L4_2)
end

L3_1.put_to_scene = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load
  L1_2(L2_2)
end

L3_1.on_map_reload = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.load
  L1_2(L2_2)
end

L3_1.on_map_update = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._objects
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.Clear
    L6_2(L7_2)
  end
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = {}
  A0_2._coordinates = L1_2
  L1_2 = {}
  A0_2._back_roads = L1_2
  L1_2 = {}
  A0_2._tree = L1_2
  A0_2.road_map = nil
end

L3_1.clear = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = ipairs
  L2_2 = A0_2.exit_roads
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.Clear
    L6_2(L7_2)
  end
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_enemy_map
  L3_2 = L1_2
  L2_2 = L1_2.get_next_map_level
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = {}
    A0_2.exit_roads = L3_2
    L4_2 = L1_2
    L3_2 = L1_2.get_last_point
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2._map
    L5_2 = L4_2
    L4_2 = L4_2.find_building_by_point_id
    L6_2 = tonumber
    L7_2 = L3_2.key
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    if L4_2 then
      L5_2 = L4_2._point_def
      L5_2 = L5_2.is_completed
      L5_2 = not L5_2
      L7_2 = A0_2
      L6_2 = A0_2.create_fake_road
      L8_2 = L4_2
      L9_2 = -60
      L10_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L8_2 = L6_2
      L7_2 = L6_2.GetTransformModificator
      L7_2 = L7_2(L8_2)
      L7_2 = L7_2.Translate
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.exit_roads
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      L8_2 = A0_2._tree
      L9_2 = {}
      L10_2 = {}
      L10_2.tr = L7_2
      L9_2[1] = L10_2
      L8_2[-1] = L9_2
      L9_2 = A0_2
      L8_2 = A0_2.create_fake_road
      L10_2 = L4_2
      L11_2 = -460
      L12_2 = L5_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      L6_2 = L8_2
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.exit_roads
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      L9_2 = L6_2
      L8_2 = L6_2.GetTransformModificator
      L8_2 = L8_2(L9_2)
      L7_2 = L8_2.Translate
      L8_2 = A0_2._back_roads
      L9_2 = {}
      L8_2[-1] = L9_2
      L8_2 = A0_2._back_roads
      L8_2 = L8_2[-1]
      L9_2 = {}
      L10_2 = L7_2.x
      L11_2 = L7_2.y
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L8_2.forward = L9_2
    end
  end
end

L3_1.create_last_roads = L6_1

function L6_1()
  local L0_2, L1_2
  L0_2 = L5_1
  return L0_2
end

L3_1.get_roads_list = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = {}
L9_1 = {}
L10_1 = 0
L11_1 = 0
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.from = L9_1
L9_1 = {}
L10_1 = 400
L11_1 = 0
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.to = L9_1
L7_1[1] = L8_1
L6_1.forward = L7_1
L7_1 = {}
L8_1 = {}
L9_1 = {}
L10_1 = 0
L11_1 = 0
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.from = L9_1
L9_1 = {}
L10_1 = 130
L11_1 = 0
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.to = L9_1
L9_1 = {}
L10_1 = {}
L11_1 = 130
L12_1 = 0
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.from = L10_1
L10_1 = {}
L11_1 = 270
L12_1 = 130
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.to = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 270
L13_1 = 130
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.from = L11_1
L11_1 = {}
L12_1 = 400
L13_1 = 130
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.to = L11_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L6_1.down = L7_1
L7_1 = {}
L8_1 = {}
L9_1 = {}
L10_1 = 0
L11_1 = 0
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.from = L9_1
L9_1 = {}
L10_1 = 130
L11_1 = 0
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.to = L9_1
L9_1 = {}
L10_1 = {}
L11_1 = 130
L12_1 = 0
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.from = L10_1
L10_1 = {}
L11_1 = 270
L12_1 = -130
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.to = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 270
L13_1 = -130
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.from = L11_1
L11_1 = {}
L12_1 = 400
L13_1 = -130
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.to = L11_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L6_1.up = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = "forward"
  L5_2 = A1_2[2]
  L6_2 = A2_2[2]
  if L5_2 < L6_2 then
    L4_2 = "down"
  else
    L5_2 = A1_2[2]
    L6_2 = A2_2[2]
    if L5_2 > L6_2 then
      L4_2 = "up"
    end
  end
  L5_2 = A0_2._back_roads
  L5_2 = L5_2[A3_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L6_1[L4_2]
  L7_2 = L5_2[L4_2]
  if not L7_2 then
    L7_2 = {}
    L8_2 = 0
    L9_2 = 0
    L7_2[1] = L8_2
    L7_2[2] = L9_2
  end
  return L6_2, L7_2
end

L3_1.get_road_way_config = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L3_2 = A2_2.building
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A2_2.from
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.road_name
    L4_2[L10_2] = true
  end
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = A2_2.from
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Sandbox
    L11_2 = L11_2.Container
    L11_2 = L11_2()
    L12_2 = L10_2.build
    L13_2 = L12_2._def
    L13_2 = L13_2.id
    L13_2 = A1_2[L13_2]
    L14_2 = {}
    if L13_2 then
      L15_2 = ipairs
      L16_2 = L13_2.to
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L20_2 = L19_2.road_name
        L14_2[L20_2] = true
      end
    end
    L15_2 = {}
    L16_2 = L10_2.road_name
    if L16_2 == "up" then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = "left_u"
      L17_2(L18_2, L19_2)
      L17_2 = L4_2.forward
      if L17_2 then
        L17_2 = L4_2.down
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "u_1_fd"
          L17_2(L18_2, L19_2)
      end
      else
        L17_2 = L4_2.down
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "u_1_d"
          L17_2(L18_2, L19_2)
        else
          L17_2 = L4_2.forward
          if L17_2 then
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "u_1_f"
            L17_2(L18_2, L19_2)
          else
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "u_1"
            L17_2(L18_2, L19_2)
          end
        end
      end
      L17_2 = L14_2.forward
      if L17_2 then
        L17_2 = L14_2.down
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "u_2_fd"
          L17_2(L18_2, L19_2)
      end
      else
        L17_2 = L14_2.forward
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "u_2_f"
          L17_2(L18_2, L19_2)
        else
          L17_2 = L14_2.down
          if L17_2 then
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "u_2_d"
            L17_2(L18_2, L19_2)
          else
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "u_2"
            L17_2(L18_2, L19_2)
          end
        end
      end
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = "right_u"
      L17_2(L18_2, L19_2)
    elseif L16_2 == "down" then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = "left"
      L17_2(L18_2, L19_2)
      L17_2 = L4_2.up
      if L17_2 then
        L17_2 = L4_2.forward
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "d_1_fu"
          L17_2(L18_2, L19_2)
      end
      else
        L17_2 = L4_2.up
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "d_1_u"
          L17_2(L18_2, L19_2)
        else
          L17_2 = L4_2.forward
          if L17_2 then
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "d_1_f"
            L17_2(L18_2, L19_2)
          else
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "d_1"
            L17_2(L18_2, L19_2)
          end
        end
      end
      L17_2 = L14_2.forward
      if L17_2 then
        L17_2 = L14_2.up
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "d_2_fu"
          L17_2(L18_2, L19_2)
      end
      else
        L17_2 = L14_2.forward
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "d_2_f"
          L17_2(L18_2, L19_2)
        else
          L17_2 = L14_2.up
          if L17_2 then
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "d_2_u"
            L17_2(L18_2, L19_2)
          else
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "d_2"
            L17_2(L18_2, L19_2)
          end
        end
      end
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = "right_d"
      L17_2(L18_2, L19_2)
    elseif L16_2 == "forward" then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = "left"
      L17_2(L18_2, L19_2)
      L17_2 = L4_2.up
      if L17_2 then
        L17_2 = L4_2.down
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "f_1_ud"
          L17_2(L18_2, L19_2)
      end
      else
        L17_2 = L4_2.up
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "f_1_u"
          L17_2(L18_2, L19_2)
        else
          L17_2 = L4_2.down
          if L17_2 then
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "f_1_d"
            L17_2(L18_2, L19_2)
          else
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "f_1"
            L17_2(L18_2, L19_2)
          end
        end
      end
      L17_2 = L14_2.up
      if L17_2 then
        L17_2 = L14_2.down
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "f_2_ud"
          L17_2(L18_2, L19_2)
      end
      else
        L17_2 = L14_2.up
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L15_2
          L19_2 = "f_2_u"
          L17_2(L18_2, L19_2)
        else
          L17_2 = L14_2.down
          if L17_2 then
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "f_2_d"
            L17_2(L18_2, L19_2)
          else
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L15_2
            L19_2 = "f_2"
            L17_2(L18_2, L19_2)
          end
        end
      end
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = "right"
      L17_2(L18_2, L19_2)
      L5_2 = true
    end
    L18_2 = A0_2
    L17_2 = A0_2.load_road
    L19_2 = L11_2
    L20_2 = L15_2
    L17_2(L18_2, L19_2, L20_2)
    L18_2 = L11_2
    L17_2 = L11_2.GetTransformModificator
    L17_2 = L17_2(L18_2)
    L19_2 = L3_2
    L18_2 = L3_2.get_road_offset_y
    L18_2 = L18_2(L19_2)
    L19_2 = L3_2._def
    L19_2 = L19_2.origin_position
    L20_2 = {}
    L21_2 = L19_2.x
    L21_2 = L21_2 + 70
    L22_2 = L19_2.y
    L22_2 = L22_2 - L18_2
    L20_2[1] = L21_2
    L20_2[2] = L22_2
    L17_2.Translate = L20_2
    L20_2 = A0_2._container
    L21_2 = L20_2
    L20_2 = L20_2.AddObject
    L22_2 = L11_2
    L20_2(L21_2, L22_2)
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = A0_2._objects
    L22_2 = L11_2
    L20_2(L21_2, L22_2)
    L20_2 = {}
    L21_2 = L3_2._def
    L21_2 = L21_2.id
    L22_2 = L12_2._def
    L22_2 = L22_2.id
    L20_2[1] = L21_2
    L20_2[2] = L22_2
    L21_2 = A0_2.road_map
    L21_2[L20_2] = L11_2
    L21_2 = A0_2._back_roads
    L22_2 = L12_2._def
    L22_2 = L22_2.id
    L21_2 = L21_2[L22_2]
    if not L21_2 then
      L21_2 = A0_2._back_roads
      L22_2 = L12_2._def
      L22_2 = L22_2.id
      L23_2 = {}
      L21_2[L22_2] = L23_2
    end
    L21_2 = A0_2._back_roads
    L22_2 = L12_2._def
    L22_2 = L22_2.id
    L21_2 = L21_2[L22_2]
    L22_2 = {}
    L23_2 = L17_2.Translate
    L23_2 = L23_2.x
    L24_2 = L17_2.Translate
    L24_2 = L24_2.y
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L21_2[L16_2] = L22_2
    if L5_2 then
      L21_2 = L3_2._def
      L21_2 = L21_2.point_line
      L22_2 = A0_2._tree
      L22_2 = L22_2[L21_2]
      if not L22_2 then
        L22_2 = A0_2._tree
        L23_2 = {}
        L22_2[L21_2] = L23_2
      end
      L22_2 = L4_2.down
      if not L22_2 then
        L22_2 = L14_2.up
      end
      L23_2 = table
      L23_2 = L23_2.insert
      L24_2 = A0_2._tree
      L24_2 = L24_2[L21_2]
      L25_2 = {}
      L26_2 = L17_2.Translate
      L25_2.tr = L26_2
      if L22_2 then
        L26_2 = -70
        if L26_2 then
          goto lbl_369
        end
      end
      L26_2 = nil
      ::lbl_369::
      L25_2.offset = L26_2
      L23_2(L24_2, L25_2)
    end
  end
end

L3_1.create_roads_from = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = pairs
  L2_2 = A0_2.road_map
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2[1]
    L7_2 = L4_2[2]
    L8_2 = A0_2._map
    L9_2 = L8_2
    L8_2 = L8_2.find_building
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2._map
    L10_2 = L9_2
    L9_2 = L9_2.find_building
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = A0_2
    L10_2 = A0_2.road_is_locked
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = 0
    if L10_2 then
      L13_2 = L5_2
      L12_2 = L5_2.GetColorModificator
      L12_2 = L12_2(L13_2)
      L12_2.Color = "#999999"
    else
      L13_2 = L5_2
      L12_2 = L5_2.GetColorModificator
      L12_2 = L12_2(L13_2)
      L12_2.Color = "#ffffff"
      L11_2 = 3
    end
    L5_2.Order = L11_2
  end
end

L3_1.update_roads_state = L7_1
return L3_1
