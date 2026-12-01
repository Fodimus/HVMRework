local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.building_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._top_container = L3_2
  L3_2 = A0_2._top_container
  L4_2 = L3_2
  L3_2 = L3_2.SetTransformModificator
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._top_container
  L4_2 = L3_2
  L3_2 = L3_2.SetColorModificator
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.GetColorModificator
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._top_container
  A0_2._labels_container = L3_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._top_container
  if L1_2 then
    L1_2 = A0_2._top_container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._top_container = nil
  end
  L1_2 = A0_2.lock_image
  if L1_2 then
    L1_2 = A0_2.lock_image
    L1_2.Image = nil
    A0_2.lock_image = nil
  end
  L1_2 = A0_2.lock_container
  if L1_2 then
    L1_2 = A0_2.lock_container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    lock_container = nil
  end
  L1_2 = A0_2._fade_mask
  if L1_2 then
    A0_2._fade_mask = nil
  end
  L1_2 = A0_2._fade_cont
  if L1_2 then
    L1_2 = A0_2._fade_cont
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._fade_cont = nil
  end
end

L6_1.discard = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.on_chapter_selected
  L3_2 = A0_2._def
  L3_2 = L3_2.id
  return L1_2(L2_2, L3_2)
end

L6_1.on_click = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L6_1.get_order = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Sandbox
  L1_2 = L1_2.Sprite
  L1_2 = L1_2()
  L2_2 = images
  L2_2 = L2_2.scenes
  L2_2 = L2_2.ui
  L2_2 = L2_2.lock
  L1_2.Image = L2_2
  A0_2.lock_image = L1_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2.lock_container = L3_2
  L3_2 = A0_2.lock_container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = A0_2._def
  L5_2 = L5_2.origin
  L5_2 = L5_2.x
  L6_2 = A0_2._def
  L6_2 = L6_2.origin
  L6_2 = L6_2.y
  L6_2 = L6_2 - 40
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
  L3_2 = A0_2.lock_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._labels_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.lock_container
  L3_2(L4_2, L5_2)
end

L6_1.load_lock_sprite = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.create_mask
  L1_2 = L1_2(L2_2)
  A0_2._fade_mask = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._fade_cont = L1_2
  L1_2 = A0_2._fade_cont
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._fade_mask
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._fade_cont
  L1_2.Color = "#000000"
end

L6_1.create_fade_container = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_lock_sprite
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_fade_container
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_visual
  L1_2(L2_2)
end

L6_1.load_visual = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._image
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.create_mask_sprite
    L3_2 = A0_2._image
    L4_2 = {}
    L5_2 = A0_2._def
    L5_2 = L5_2.position
    L5_2 = L5_2.x
    L6_2 = A0_2._def
    L6_2 = L6_2.position
    L6_2 = L6_2.y
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    return L1_2(L2_2, L3_2, L4_2)
  end
end

L6_1.create_mask = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.build_outline
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._outline
  if L1_2 then
    L1_2 = A0_2._fade_mask
    if L1_2 then
      L1_2 = A0_2._fade_mask
      L3_2 = A0_2
      L2_2 = A0_2.get_outline_image
      L2_2 = L2_2(L3_2)
      L1_2.Image = L2_2
    end
  end
end

L6_1.build_outline = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  return L1_2(L2_2)
end

L6_1.get_show_image = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  return L1_2
end

L6_1.get_show_lock = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.set_object_image_visible
  L4_2 = A0_2
  L3_2 = A0_2.get_show_image
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._fade_cont
  L1_2 = L1_2.Visible
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._fade_cont
    L2_2.Visible = true
  else
    L2_2 = A0_2._fade_cont
    L2_2.Visible = false
  end
  L2_2 = A0_2._fade_cont
  L2_2 = L2_2.Visible
  if L2_2 ~= L1_2 then
    L2_2 = A0_2.map
    L2_2 = L2_2._fow
    if L2_2 then
      L2_2 = A0_2.map
      L2_2 = L2_2._fow
      L3_2 = L2_2
      L2_2 = L2_2.invalidate
      L2_2(L3_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_show_lock
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.lock_container
    L3_2 = L2_2
    L2_2 = L2_2.GetColorModificator
    L2_2 = L2_2(L3_2)
    L2_2.Alpha = 1
    L2_2 = A0_2.lock_container
    L3_2 = L2_2
    L2_2 = L2_2.GetTransformModificator
    L2_2 = L2_2(L3_2)
    L2_2.Scale = 1
  else
    L2_2 = A0_2.lock_container
    L3_2 = L2_2
    L2_2 = L2_2.GetColorModificator
    L2_2 = L2_2(L3_2)
    L2_2.Alpha = 0
  end
end

L6_1.update_visual_state = L7_1

function L7_1(...)
  local L0_2, L1_2
end

bu = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L5_1.build_sequency
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerScale
  L7_2 = A0_2.lock_container
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = A0_2.lock_container
  L7_2 = L7_2.Scale
  L5_2.Begin = L7_2
  L7_2 = A0_2.lock_container
  L7_2 = L7_2.Scale
  L7_2 = L7_2 * 2
  L5_2.End = L7_2
  L5_2[1] = L6_2
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = A0_2.lock_container
  L9_2 = L8_2
  L8_2 = L8_2.GetColorModificator
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.Begin = 1
  L6_2.End = 0
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerAlpha
  L9_2 = A0_2._container
  L10_2 = L9_2
  L9_2 = L9_2.GetColorModificator
  L9_2, L10_2 = L9_2(L10_2)
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.Begin = 0
  L7_2.End = 1
  L7_2[1] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2.time = 0.5
  L3_2[1] = L4_2
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  return L1_2
end

L6_1.animate_open = L7_1
return L6_1
