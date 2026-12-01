local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.shared_building"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L6_1 = 700
L7_1 = 140
L8_1 = 400
L9_1 = {}
L10_1 = 0
L11_1 = 130
L12_1 = 260
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L10_1 = {}
L11_1 = -1
L12_1 = 0
L13_1 = 1
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L11_1 = 0.5
L12_1 = 1.5

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2._origin_def = A1_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2._reskin
  if not L3_2 then
    L3_2 = "common"
  end
  A0_2._reskin = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_soil_art
  L3_2(L4_2)
end

L5_1._init = L13_1

function L13_1()
  local L0_2, L1_2
  L0_2 = L6_1
  L1_2 = L8_1
  return L0_2, L1_2
end

L5_1.get_x_step_params = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = L6_1
  L4_2 = L8_1
  L5_2 = A0_2 - 1
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  L2_2.x = L3_2
  L3_2 = L7_1
  L4_2 = L9_1[A1_2]
  L3_2 = L3_2 + L4_2
  L2_2.y = L3_2
  return L2_2
end

L5_1.calc_position = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  A0_2._point_model = nil
  A0_2._point_def = nil
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._def
    L8_2 = L8_2.point_line
    L9_2 = L7_2.def
    L9_2 = L9_2.line
    if L8_2 == L9_2 then
      L8_2 = A0_2._def
      L8_2 = L8_2.point_level
      L9_2 = L7_2.def
      L9_2 = L9_2.level
      if L8_2 == L9_2 then
        L2_2 = L7_2
        break
      end
    end
  end
  if not L2_2 then
    A0_2._type = nil
    A0_2._state = nil
    L3_2 = L0_1.wraptable
    L4_2 = A0_2._def
    L5_2 = {}
    L5_2.animation = "unknow"
    L3_2 = L3_2(L4_2, L5_2)
    A0_2._def = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.destroy_old_point_visual
    L3_2(L4_2)
    return
  end
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.hero_event_enemy_map
  A0_2._point_def = L2_2
  L5_2 = L2_2.id
  L5_2 = L4_2[L5_2]
  A0_2._point_model = L5_2
  L5_2 = A0_2._type
  L6_2 = L2_2.type
  A0_2._type = L6_2
  L6_2 = L5_1.calc_position
  L7_2 = A0_2._def
  L7_2 = L7_2.point_line
  L8_2 = A0_2._def
  L8_2 = L8_2.point_level
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.x
  L7_2.x = L8_2
  L8_2 = L6_2.y
  L7_2.y = L8_2
  L8_2 = L4_2.state
  L8_2 = L8_2.generate_seed
  L9_2 = L2_2.id
  L9_2 = 500 * L9_2
  L8_2 = L8_2 + L9_2
  L9_2 = L3_1
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  A0_2.rand = L9_2
  L11_2 = L9_2
  L10_2 = L9_2.random_element
  L12_2 = L10_1
  L10_2 = L10_2(L11_2, L12_2)
  L10_2 = L10_2 * 25
  L11_2 = L6_2.x
  L11_2 = L11_2 + L10_2
  L6_2.x = L11_2
  L11_2 = L2_2.type
  if L11_2 == "common" then
    L13_2 = L9_2
    L12_2 = L9_2.random
    L14_2 = 1
    L15_2 = 3
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = "common_"
    L14_2 = L12_2
    L11_2 = L13_2 .. L14_2
  end
  L12_2 = false
  L13_2 = A0_2._type
  if L13_2 ~= "fortune" then
    L13_2 = A0_2._type
    if L13_2 ~= "recover" then
      L13_2 = A0_2._type
      if L13_2 ~= "hire" then
        goto lbl_95
      end
    end
  end
  L12_2 = true
  ::lbl_95::
  L13_2 = L0_1.wraptable
  L14_2 = A0_2._origin_def
  L15_2 = {}
  L15_2.animation = L11_2
  L15_2.position = L6_2
  L15_2.origin_position = L7_2
  L16_2 = A0_2._origin_def
  L16_2 = L16_2.id
  L16_2 = 0.2 * L16_2
  L15_2.start_time = L16_2
  L15_2.dynamic = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  A0_2._def = L13_2
  L13_2 = A0_2._type
  if L5_2 == L13_2 then
    L13_2 = A0_2._type
    if L13_2 ~= "common" then
      goto lbl_115
    end
  end
  A0_2._need_reload_visual = true
  ::lbl_115::
end

L5_1.attach_point_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._point_def
  if L2_2 then
    A0_2.check_line = A1_2
    L2_2 = A0_2._point_def
    L2_2 = L2_2.def
    L2_2 = L2_2.line
    if A1_2 < L2_2 then
      L2_2 = "hide"
      if L2_2 then
        goto lbl_14
      end
    end
    L2_2 = nil
    ::lbl_14::
    A0_2._hide_by_line = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_point_state
    L2_2(L3_2)
  end
end

L5_1.update_line_state = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2 = L1_2(L2_2)
  A0_2._state = L1_2
end

L5_1.update_point_state = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._point_def
  if not L2_2 then
    return
  end
  if A1_2 then
    L2_2 = L1_1.instance
    L3_2 = L2_2.model
    L3_2 = L3_2.hero_event_enemy_map
    L4_2 = A0_2._point_def
    L4_2 = L4_2.id
    L4_2 = L3_2[L4_2]
    A0_2._point_model = L4_2
  end
  L2_2 = A0_2._point_model
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  A0_2._point_def = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_point_state
  L2_2(L3_2)
end

L5_1.update_point_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2._need_reload_visual = nil
  L2_2 = A0_2
  L1_2 = A0_2.destroy_old_point_visual
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_position
  L1_2(L2_2)
  L1_2 = A0_2._container
  L3_2 = A0_2
  L2_2 = A0_2.get_order
  L2_2 = L2_2(L3_2)
  L1_2.Order = L2_2
  L1_2 = A0_2._def
  L1_2 = L1_2.animation
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.animation
    if L1_2 ~= "" then
      L2_2 = A0_2
      L1_2 = A0_2.load_animation
      L3_2 = A0_2._def
      L3_2 = L3_2.animation
      L4_2 = A0_2._def
      L4_2 = L4_2.scale
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      A0_2._skeleton = L1_2
      L1_2 = A0_2._skeleton
      if L1_2 then
        L1_2 = A0_2._skeleton
        L1_2 = L1_2.data
        if L1_2 then
          L1_2 = A0_2._skeleton
          L1_2 = L1_2.data
          L2_2 = L1_2
          L1_2 = L1_2.GetSlotImage
          L3_2 = "main"
          L1_2 = L1_2(L2_2, L3_2)
          A0_2._image = L1_2
          L2_2 = A0_2
          L1_2 = A0_2.add_grass
          L1_2(L2_2)
        end
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_crop_rect
  L1_2(L2_2)
end

L5_1.load_visual = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._point_def
  if not L1_2 then
    L1_2 = A0_2._container
    L1_2.Visible = false
    return
  end
  L1_2 = A0_2._need_reload_visual
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.load_visual
    L1_2(L2_2)
  end
  L1_2 = A0_2._container
  L1_2.Visible = true
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.update_visual = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._point_def
  if not L1_2 then
    L1_2 = "none"
    return L1_2
  end
  L1_2 = A0_2._hide_by_line
  if L1_2 then
    L1_2 = "hide"
    return L1_2
  else
    L1_2 = A0_2._point_def
    L1_2 = L1_2.is_completed
    if L1_2 then
      L1_2 = "completed"
      return L1_2
    else
      L1_2 = A0_2._point_def
      L1_2 = L1_2.is_available
      if L1_2 then
        L1_2 = "ready"
        return L1_2
      else
        L1_2 = "locked"
        return L1_2
      end
    end
  end
end

L5_1.update_state = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.lbl
  if L1_2 then
    return
  end
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.add_label
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.lbl_bg
  L1_2.Visible = false
  L1_2 = A0_2._label
  L1_2.Visible = false
end

L5_1.add_label = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_animation_for_state
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L1_2
  L2_2[1] = L3_2
  return L2_2
end

L5_1.get_start_animations = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._skeleton
  if L2_2 then
    L2_2 = A0_2._state
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.get_animation_for_state
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2._skeleton
      L3_2 = L3_2.controller
      L4_2 = L3_2
      L3_2 = L3_2.StartAnimation
      L5_2 = L2_2
      L6_2 = 0
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = A0_2._skeleton
      L3_2 = L3_2.controller
      L4_2 = L3_2
      L3_2 = L3_2.SetTime
      L5_2 = A0_2._def
      L5_2 = L5_2.start_time
      if not L5_2 then
        L5_2 = 0
      end
      L3_2(L4_2, L5_2)
      L3_2 = A0_2._state
      if L3_2 == "ready" then
        L3_2 = A0_2._label
        L4_2 = L3_2
        L3_2 = L3_2.GetColorModificator
        L3_2 = L3_2(L4_2)
        L3_2.Color = "#ffffff"
      else
        L3_2 = A0_2._label
        L4_2 = L3_2
        L3_2 = L3_2.GetColorModificator
        L3_2 = L3_2(L4_2)
        L3_2.Color = "#969696"
      end
      if L2_2 == "idle" then
        L3_2 = A0_2._soil_container
        L4_2 = L3_2
        L3_2 = L3_2.GetColorModificator
        L3_2 = L3_2(L4_2)
        L3_2.Color = "#ffffff"
      else
        L3_2 = A0_2._soil_container
        L4_2 = L3_2
        L3_2 = L3_2.GetColorModificator
        L3_2 = L3_2(L4_2)
        L3_2.Color = "#999999"
      end
    end
  end
end

L5_1.update_animation = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  if L1_2 then
    L1_2 = A0_2._state
    if L1_2 == "completed" then
      L1_2 = "idle"
      return L1_2
  end
  else
    L1_2 = A0_2._state
    if L1_2 then
      L1_2 = A0_2._state
      if L1_2 == "ready" then
        L1_2 = "idle"
        return L1_2
    end
    else
      L1_2 = "idle_off"
      return L1_2
    end
  end
end

L5_1.get_animation_for_state = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._point_def
  if L2_2 then
    L3_2 = TRSTR
    L4_2 = "building.he_point_"
    L5_2 = L2_2.type
    L6_2 = ".name"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L3_2 = L3_2[L4_2]
    return L3_2
  else
    L3_2 = "none"
    return L3_2
  end
end

L5_1.get_name = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = -40
  return L1_2
end

L5_1.get_road_offset_y = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._soil_container
  if not L1_2 then
    L1_2 = A0_2.map
    L1_2 = L1_2._reskin
    if not L1_2 then
      L1_2 = "common"
    end
    L2_2 = "gamedata/art/hero_event/"
    L3_2 = L1_2
    L4_2 = "/roads/"
    L2_2 = L2_2 .. L3_2 .. L4_2
    L3_2 = L4_1.create_delayed_container
    L4_2 = {}
    L5_2 = {}
    L6_2 = 0
    L7_2 = 0
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.pos = L5_2
    L3_2 = L3_2(L4_2)
    A0_2._soil_container = L3_2
    L3_2 = A0_2._soil_container
    L3_2.Order = -1
    L3_2 = A0_2._container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = A0_2._soil_container
    L3_2(L4_2, L5_2)
    L3_2 = L2_2
    L4_2 = "base.nxi"
    L3_2 = L3_2 .. L4_2
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.new
    L6_2 = {}
    L7_2 = Sandbox
    L7_2 = L7_2.Sprite
    L7_2 = L7_2()
    L6_2.Image = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2._soil_container
    L7_2 = L6_2
    L6_2 = L6_2.AddObject
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A0_2._soil_container
    L7_2 = L6_2
    L6_2 = L6_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L8_2 = -20
    L9_2 = 60
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.Translate = L7_2
  end
end

L5_1.load_soil_art = L13_1
L13_1 = {}
L14_1 = {}
L15_1 = {}
L16_1 = -20
L17_1 = 85
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_1 = L15_1
L15_1 = {}
L16_1 = -20
L17_1 = 90
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_2 = L15_1
L15_1 = {}
L16_1 = -30
L17_1 = 95
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_3 = L15_1
L15_1 = {}
L16_1 = -20
L17_1 = 85
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_4 = L15_1
L15_1 = {}
L16_1 = -25
L17_1 = 85
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_5 = L15_1
L15_1 = {}
L16_1 = -20
L17_1 = 95
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_6 = L15_1
L13_1.common = L14_1
L14_1 = {}
L15_1 = {}
L16_1 = -20
L17_1 = 95
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_1 = L15_1
L15_1 = {}
L16_1 = -40
L17_1 = 95
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_2 = L15_1
L15_1 = {}
L16_1 = -20
L17_1 = 90
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_3 = L15_1
L15_1 = {}
L16_1 = -30
L17_1 = 90
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_4 = L15_1
L15_1 = {}
L16_1 = -30
L17_1 = 90
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_5 = L15_1
L15_1 = {}
L16_1 = -20
L17_1 = 85
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.grass_6 = L15_1
L13_1.halloween = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = L4_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.AddObject
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.rand
  if L3_2 then
    L3_2 = A0_2.rand
    L4_2 = L3_2
    L3_2 = L3_2.random_element
    L5_2 = {}
    L6_2 = "grass_1"
    L7_2 = "grass_2"
    L8_2 = "grass_3"
    L9_2 = "grass_4"
    L10_2 = "grass_5"
    L11_2 = "grass_6"
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L5_2[3] = L8_2
    L5_2[4] = L9_2
    L5_2[5] = L10_2
    L5_2[6] = L11_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_36
    end
  end
  L3_2 = "grass_1"
  ::lbl_36::
  L4_2 = "gamedata/art/hero_event/"
  L5_2 = A0_2._reskin
  L6_2 = "/decor/"
  L7_2 = L3_2
  L8_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Sprite
  L8_2 = L8_2()
  L7_2.Image = L5_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L2_2
  L7_2 = L2_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2._reskin
  L8_2 = L13_1[L8_2]
  if not L8_2 then
    L8_2 = {}
  end
  L9_2 = L8_2[L3_2]
  if not L9_2 then
    L9_2 = {}
    L10_2 = -20
    L11_2 = 85
    L9_2[1] = L10_2
    L9_2[2] = L11_2
  end
  L10_2 = {}
  L11_2 = L9_2[1]
  L12_2 = L9_2[2]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  translate = L10_2
  L10_2 = A0_2._type
  if L10_2 == "hire" then
    L10_2 = translate
    L11_2 = translate
    L11_2 = L11_2[1]
    L11_2 = L11_2 - 5
    L10_2[1] = L11_2
    L10_2 = translate
    L11_2 = translate
    L11_2 = L11_2[2]
    L11_2 = L11_2 + 5
    L10_2[2] = L11_2
  end
  L10_2 = translate
  L7_2.Translate = L10_2
  L7_2.Scale = 0.9
end

L5_1.add_grass = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.map
  L2_2 = L2_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.active_test_mod
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2._state
    if L2_2 == "hide" then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.check_touch
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L5_1.check_touch = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.map
  L1_2 = L1_2.delegate
  L3_2 = L1_2
  L2_2 = L1_2.is_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = L1_1.instance
  L3_2 = L2_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_wait_battle_buffs_for_choose
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2.map
    L4_2 = L4_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = L2_2
      L1_3 = L0_3
      L0_3 = L0_3.force_checker
      L2_3 = "he_choose_buffs"
      L0_3(L1_3, L2_3)
    end
    
    L4_2(L5_2, L6_2)
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[he point] wait battle buffs"
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2._point_def
  if L4_2 then
    L4_2 = A0_2.map
    L4_2 = L4_2.show_line
    if L4_2 then
      goto lbl_32
    end
  end
  do return end
  ::lbl_32::
  L4_2 = A0_2.map
  L5_2 = L4_2
  L4_2 = L4_2.set_selected
  L6_2 = A0_2._def
  L6_2 = L6_2.id
  L4_2(L5_2, L6_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.hero_event_squad
  L5_2 = L4_2
  L4_2 = L4_2.get_squad
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[1]
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = TRSTR
    L7_2 = L7_2["hero_event.lock_point_popup_text"]
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = A0_2._state
  if L5_2 == "hide" then
    return
  end
  L5_2 = A0_2.map
  L5_2 = L5_2.show_line
  L5_2 = L5_2 - 1
  L6_2 = A0_2._point_def
  L6_2 = L6_2.def
  L6_2 = L6_2.line
  if L5_2 < L6_2 then
    L6_2 = A0_2._point_def
    L6_2 = L6_2.is_locked
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.show_popup
      L8_2 = TRSTR
      L8_2 = L8_2["hero_event.lock_point_popup_text_other_way"]
      L6_2(L7_2, L8_2)
    else
      L7_2 = A0_2
      L6_2 = A0_2.show_popup
      L8_2 = TRSTR
      L8_2 = L8_2["hero_event.lock_point_popup_text"]
      L6_2(L7_2, L8_2)
    end
    return
  else
    L6_2 = A0_2._point_def
    L6_2 = L6_2.def
    L6_2 = L6_2.line
    if L5_2 > L6_2 then
      L6_2 = A0_2._point_def
      L6_2 = L6_2.is_completed
      if L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.show_popup
        L8_2 = TRSTR
        L8_2 = L8_2["he_point.popup.state_complete"]
        L9_2 = {}
        L9_2.hide_button = true
        L6_2(L7_2, L8_2, L9_2)
      else
        L7_2 = A0_2
        L6_2 = A0_2.show_popup
        L8_2 = TRSTR
        L8_2 = L8_2["he_point.popup.state_lock"]
        L9_2 = {}
        L9_2.hide_button = true
        L6_2(L7_2, L8_2, L9_2)
      end
      return
    else
      L6_2 = A0_2._point_def
      L6_2 = L6_2.is_locked
      if L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.show_popup
        L8_2 = TRSTR
        L8_2 = L8_2["hero_event.lock_point_popup_text_other_way"]
        L9_2 = {}
        L9_2.hide_button = true
        L6_2(L7_2, L8_2, L9_2)
        return
      end
    end
  end
  L7_2 = L1_2
  L6_2 = L1_2.start_thread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._point_def
    L0_3 = L0_3.is_available
    if L0_3 then
      L0_3 = A0_2.map
      L1_3 = L0_3
      L0_3 = L0_3.on_building_click
      L2_3 = A0_2
      L0_3, L1_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L2_3 = L1_2
        L3_3 = L2_3
        L2_3 = L2_3.lock
        L2_3(L3_3)
        L2_3 = L0_1.pause
        if L1_3 then
          L3_3 = L12_1
          if L3_3 then
            goto lbl_21
          end
        end
        L3_3 = L11_1
        ::lbl_21::
        L2_3(L3_3)
        L2_3 = L1_2
        L3_3 = L2_3
        L2_3 = L2_3.unlock
        L2_3(L3_3)
      end
    end
    L0_3 = A0_2._point_def
    L0_3 = L0_3.type
    if L0_3 == "hire" then
      L0_3 = L1_2
      L1_3 = L0_3
      L0_3 = L0_3.on_hire_clicked
      L2_3 = A0_2
      L0_3(L1_3, L2_3)
    else
      L0_3 = A0_2._point_def
      L0_3 = L0_3.type
      if L0_3 == "recover" then
        L0_3 = L1_2
        L1_3 = L0_3
        L0_3 = L0_3.on_recover_clicked
        L2_3 = A0_2
        L0_3(L1_3, L2_3)
      else
        L0_3 = A0_2._point_def
        L0_3 = L0_3.type
        if L0_3 == "fortune" then
          L0_3 = L1_2
          L1_3 = L0_3
          L0_3 = L0_3.on_fortune_clicked
          L2_3 = A0_2
          L0_3(L1_3, L2_3)
        else
          L0_3 = L1_2
          L1_3 = L0_3
          L0_3 = L0_3.on_battle_opponent_clicked
          L2_3 = A0_2
          L0_3(L1_3, L2_3)
        end
      end
    end
  end
  
  L6_2(L7_2, L8_2)
end

L5_1.on_click = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Sandbox
  L1_2 = L1_2.Vector2f
  L2_2 = A0_2._def
  L2_2 = L2_2.position
  L2_2 = L2_2.x
  L3_2 = A0_2._def
  L3_2 = L3_2.position
  L3_2 = L3_2.y
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.map
  L2_2 = L2_2._container
  L3_2 = L2_2
  L2_2 = L2_2.LocalToGlobal
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L5_1.get_popup_positions = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_popup_positions
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.map
  L4_2 = L4_2.delegate
  L5_2 = L4_2
  L4_2 = L4_2.show_point_popup
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = A0_2._point_def
  L8_2 = L8_2.id
  L9_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L5_1.show_popup = L14_1
L14_1 = {}
L14_1[1] = 3
L14_1[2] = 10
L14_1[3] = 17

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2._def
  L1_2 = L1_2.point_level
  L1_2 = L14_1[L1_2]
  return L1_2
end

L5_1.get_order = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._selected = A1_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.on_down
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.on_up
    L2_2(L3_2)
  end
end

L5_1.set_selected = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._outline_builder
  if L1_2 then
    L1_2 = A0_2._outline_builder
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2._outline_builder = nil
  end
  L1_2 = A0_2._outline
  if L1_2 then
    L1_2 = A0_2._outline
    L1_2.Texture = nil
    A0_2._outline = nil
  end
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    L1_2 = A0_2._delay_container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._skeleton = nil
    A0_2._image = nil
  end
  L1_2 = A0_2._image
  if L1_2 then
    L1_2 = A0_2._image
    L1_2.Texture = nil
    A0_2._image = nil
  end
  L1_2 = A0_2._container_select
  if L1_2 then
    L1_2 = A0_2._container_select
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
  A0_2._outline_showed = false
end

L5_1.destroy_old_point_visual = L15_1
return L5_1
