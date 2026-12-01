local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.animation"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = 10
L5_1 = L2_1.colors
L5_1 = L5_1.selection
L6_1 = 0.2

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  A1_2._container_select = L2_2
  L2_2 = A1_2._container_select
  L2_2.Order = -100
  L2_2 = A1_2.object_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A1_2._container_select
  L2_2(L3_2, L4_2)
  L2_2 = A1_2._container_select
  L3_2 = L2_2
  L2_2 = L2_2.GetColorModificator
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1
  L2_2.Color = L3_2
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = L4_1
  L4_2 = L4_1
  L2_2 = L2_2(L3_2, L4_2)
  A1_2._outline_offset = L2_2
  L2_2 = A1_2._container_select
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2._outline_offset
  L3_2 = L3_2 * -1
  L2_2.Translate = L3_2
end

L3_1.init = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.is_dead
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.model
  if L3_2 then
    L3_2 = A0_2.model
    L3_2 = L3_2.interacted
    if L3_2 then
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = Sandbox
  L3_2 = L3_2.Vector2f
  L4_2 = A1_2.x
  L5_2 = A1_2.y
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.object_container
  L5_2 = L4_2
  L4_2 = L4_2.GlobalToLocal
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = false
  L6_2 = A0_2._mask
  if L6_2 then
    L6_2 = A0_2._mask
    L7_2 = L6_2
    L6_2 = L6_2.CheckBit
    L8_2 = L4_2.x
    L9_2 = L4_2.y
    L10_2 = application
    L10_2 = L10_2.resources
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2 = L6_2
  else
    L6_2 = A0_2.skeleton
    if L6_2 then
      L6_2 = A0_2.skeleton
      L6_2 = L6_2.container
      L7_2 = L6_2
      L6_2 = L6_2.GlobalToLocal
      L8_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A0_2.skeleton
      L7_2 = L7_2.object
      L8_2 = L7_2
      L7_2 = L7_2.CheckHitLocal
      L9_2 = L6_2
      L10_2 = application
      L10_2 = L10_2.resources
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L5_2 = L7_2
    end
  end
  return L5_2
end

L3_1.check_touch = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._outline_showed
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.start_selection
  L1_2(L2_2)
  L1_2 = A0_2._container_select
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerAlpha
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.Alpha
  L3_2.Begin = L5_2
  L3_2.End = 1
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L6_2 = L6_1
  L4_2.Time = L6_2
  L4_2.Controller = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2._outline_showed = true
end

L3_1.set_hover = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._outline
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.build_outline
    L1_2(L2_2)
  end
  L1_2 = A0_2._outline_builder
  if L1_2 then
    L1_2 = A0_2._outline_builder
    L2_2 = L1_2
    L1_2 = L1_2.start
    L1_2(L2_2)
  end
end

L3_1.start_selection = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L4_1
  L1_2 = L1_2 * 2
  L2_2 = L4_1
  L2_2 = L2_2 * 2
  L3_2 = A0_2._outline_offset
  L4_2 = A0_2._mask
  if L4_2 then
    L4_2 = A0_2._mask
    L4_2 = L4_2.Width
    L5_2 = L4_1
    L5_2 = L5_2 * 2
    L1_2 = L4_2 + L5_2
    L4_2 = A0_2._mask
    L4_2 = L4_2.Height
    L5_2 = L4_1
    L5_2 = L5_2 * 2
    L2_2 = L4_2 + L5_2
  else
    L4_2 = A0_2.skeleton
    if L4_2 then
      L4_2 = L0_1.apply_skip_attribute
      L5_2 = A0_2.skeleton
      L5_2 = L5_2.data
      L4_2(L5_2)
      L4_2 = A0_2.skeleton
      L5_2 = L4_2
      L4_2 = L4_2.calc_bounding_box
      L4_2 = L4_2(L5_2)
      L5_2 = A0_2.skeleton
      L5_2 = L5_2.container
      L6_2 = L5_2
      L5_2 = L5_2.GetTransformModificator
      L5_2 = L5_2(L6_2)
      L6_2 = Sandbox
      L6_2 = L6_2.Vector2f
      L7_2 = L4_2.x
      L8_2 = L4_2.y
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L5_2
      L7_2 = L5_2.Transform
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
      L7_2 = Sandbox
      L7_2 = L7_2.Vector2f
      L8_2 = L4_2.x
      L9_2 = L4_2.w
      L8_2 = L8_2 + L9_2
      L9_2 = L4_2.y
      L10_2 = L4_2.h
      L9_2 = L9_2 + L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L5_2
      L8_2 = L5_2.Transform
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = L6_2.x
      L4_2.x = L8_2
      L8_2 = L6_2.y
      L4_2.y = L8_2
      L8_2 = L7_2.x
      L9_2 = L6_2.x
      L8_2 = L8_2 - L9_2
      L4_2.w = L8_2
      L8_2 = L7_2.y
      L9_2 = L6_2.y
      L8_2 = L8_2 - L9_2
      L4_2.h = L8_2
      L8_2 = L4_2.w
      if 0 < L8_2 then
        L8_2 = L4_2.h
        if 0 < L8_2 then
          L8_2 = L4_2.w
          L9_2 = L4_1
          L9_2 = L9_2 * 2
          L1_2 = L8_2 + L9_2
          L8_2 = L4_2.h
          L9_2 = L4_1
          L9_2 = L9_2 * 2
          L2_2 = L8_2 + L9_2
          L8_2 = L4_1
          L9_2 = L4_2.x
          L8_2 = L8_2 - L9_2
          L3_2.x = L8_2
          L8_2 = L4_1
          L9_2 = L4_2.y
          L8_2 = L8_2 - L9_2
          L3_2.y = L8_2
        end
      end
    else
      return
    end
  end
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.CreateRenderTarget
  L6_2 = L1_2
  L7_2 = L2_2
  L8_2 = 1
  L9_2 = true
  L10_2 = false
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.CreateRenderTarget
  L7_2 = L1_2
  L8_2 = L2_2
  L9_2 = 1
  L10_2 = true
  L11_2 = false
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L4_2 or not L5_2 then
    return
  end
  L6_2 = L4_2.Texture
  L6_2.Filtered = true
  L6_2 = L5_2.Texture
  L6_2.Filtered = true
  L6_2 = Sandbox
  L6_2 = L6_2.Image
  L7_2 = L4_2.Texture
  L8_2 = 0
  L9_2 = 0
  L10_2 = L1_2
  L11_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Image
  L8_2 = L5_2.Texture
  L9_2 = 0
  L10_2 = 0
  L11_2 = L1_2
  L12_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L8_2 = 1.2
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L4_1
  L10_2 = L10_2 / L8_2
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2 - 2
  L10_2 = A0_2._mask
  if L10_2 then
    L10_2 = A0_2._mask
    L11_2 = Sandbox
    L11_2 = L11_2.Vector2f
    L12_2 = 0
    L13_2 = 0
    L11_2 = L11_2(L12_2, L13_2)
    L11_2 = L10_2.Hotspot
    L12_2 = Sandbox
    L12_2 = L12_2.Vector2f
    L13_2 = 0
    L14_2 = 0
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.Hotspot = L12_2
    L12_2 = application
    L12_2 = L12_2.app
    L13_2 = L12_2
    L12_2 = L12_2.build_outline
    L14_2 = L4_2
    L15_2 = L10_2
    L16_2 = L4_1
    L17_2 = L8_2
    L18_2 = true
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L10_2.Hotspot = L11_2
    L12_2 = L4_1
    L13_2 = L11_2.x
    L14_2 = L10_2.Width
    L13_2 = L13_2 * L14_2
    L14_2 = L10_2.TextureW
    L13_2 = L13_2 / L14_2
    L12_2 = L12_2 + L13_2
    L3_2.x = L12_2
    L12_2 = L4_1
    L13_2 = L11_2.y
    L14_2 = L10_2.Height
    L13_2 = L13_2 * L14_2
    L14_2 = L10_2.TextureH
    L13_2 = L13_2 / L14_2
    L12_2 = L12_2 + L13_2
    L3_2.y = L12_2
    L12_2 = application
    L12_2 = L12_2.app
    L13_2 = L12_2
    L12_2 = L12_2.build_outline
    L14_2 = L5_2
    L15_2 = L6_2
    L16_2 = 0
    L17_2 = L8_2
    L18_2 = true
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L12_2 = application
    L12_2 = L12_2.thread
    L13_2 = L12_2
    L12_2 = L12_2.AddThread
    
    function L14_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = 1
      L1_3 = L9_2
      L2_3 = 1
      for L3_3 = L0_3, L1_3, L2_3 do
        L4_3 = coroutine
        L4_3 = L4_3.yield
        L4_3()
        L4_3 = application
        L4_3 = L4_3.app
        L5_3 = L4_3
        L4_3 = L4_3.build_outline
        L6_3 = L4_2
        L7_3 = L7_2
        L8_3 = 0
        L9_3 = L8_2
        L10_3 = false
        L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
        L4_3 = L5_2
        L5_3 = L4_2
        L5_2 = L5_3
        L4_2 = L4_3
        L4_3 = L7_2
        L5_3 = L6_2
        L7_2 = L5_3
        L6_2 = L4_3
      end
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.Discard
      L0_3(L1_3)
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.Discard
      L0_3(L1_3)
    end
    
    L12_2(L13_2, L14_2)
  else
    L10_2 = {}
    L11_2 = A0_2.skeleton
    L10_2.skeleton = L11_2
    L10_2.passes = 0
    L10_2.time = 0
    
    function L11_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L2_3 = application
      L2_3 = L2_3.app
      L3_3 = L2_3
      L2_3 = L2_3.build_object_outline
      L4_3 = L4_2
      L5_3 = A0_3.skeleton
      L5_3 = L5_3.container
      L6_3 = L3_2
      L7_3 = L8_2
      L8_3 = true
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3 = application
      L2_3 = L2_3.app
      L3_3 = L2_3
      L2_3 = L2_3.build_outline
      L4_3 = L5_2
      L5_3 = Sandbox
      L5_3 = L5_3.Image
      L6_3 = L4_2.Texture
      L7_3 = 0
      L8_3 = 0
      L9_3 = L1_2
      L10_3 = L2_2
      L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L6_3 = 0
      L7_3 = L8_2
      L8_3 = true
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3 = 1
      L3_3 = A0_3.passes
      L4_3 = 1
      for L5_3 = L2_3, L3_3, L4_3 do
        L6_3 = application
        L6_3 = L6_3.app
        L7_3 = L6_3
        L6_3 = L6_3.build_outline
        L8_3 = L4_2
        L9_3 = Sandbox
        L9_3 = L9_3.Image
        L10_3 = L5_2.Texture
        L11_3 = 0
        L12_3 = 0
        L13_3 = L1_2
        L14_3 = L2_2
        L9_3 = L9_3(L10_3, L11_3, L12_3, L13_3, L14_3)
        L10_3 = 0
        L11_3 = L8_2
        L12_3 = false
        L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        L6_3 = L5_2
        L7_3 = L4_2
        L5_2 = L7_3
        L4_2 = L6_3
      end
      L2_3 = L5_2.Texture
      L7_2.Texture = L2_3
      L2_3 = A0_3.time
      L2_3 = L2_3 + A1_3
      A0_3.time = L2_3
      L2_3 = A0_3.time
      if 0.1 < L2_3 then
        L2_3 = A0_3.passes
        L3_3 = L9_2
        if L2_3 < L3_3 then
          L2_3 = A0_3.passes
          L2_3 = L2_3 + 1
          A0_3.passes = L2_3
          L2_3 = A0_3.time
          L2_3 = L2_3 + 0.1
          A0_3.time = L2_3
        end
      end
    end
    
    L10_2.update = L11_2
    
    function L11_2(A0_3)
      local L1_3
      A0_3.passes = 0
      A0_3.time = 0
    end
    
    L10_2.start = L11_2
    
    function L11_2(A0_3)
      local L1_3, L2_3
      L1_3 = L4_2
      L2_3 = L1_3
      L1_3 = L1_3.Discard
      L1_3(L2_3)
      L1_3 = L5_2
      L2_3 = L1_3
      L1_3 = L1_3.Discard
      L1_3(L2_3)
    end
    
    L10_2.discard = L11_2
    A0_2._outline_builder = L10_2
    L12_2 = L10_2
    L11_2 = L10_2.update
    L13_2 = 0
    L11_2(L12_2, L13_2)
  end
  L10_2 = A0_2._container_select
  L11_2 = L10_2
  L10_2 = L10_2.AddObject
  L12_2 = L1_1.new
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.Sprite
  L14_2 = L14_2()
  L13_2.Image = L7_2
  L13_2[1] = L14_2
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2)
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  A0_2._outline = L7_2
  A0_2._outline_offset = L3_2
  L10_2 = A0_2._container_select
  L11_2 = L3_2 * -1
  L10_2.Translate = L11_2
end

L3_1.build_outline = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2._outline_builder
  if L2_2 then
    L2_2 = A1_2._outline_builder
    L3_2 = L2_2
    L2_2 = L2_2.discard
    L2_2(L3_2)
    A1_2._outline_builder = nil
  end
  L2_2 = A1_2._outline
  if L2_2 then
    L2_2 = A1_2._outline
    L2_2.Texture = nil
    A1_2._outline = nil
  end
  L2_2 = A1_2._container_select
  if L2_2 then
    L2_2 = A1_2._container_select
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
    A1_2._container_select = nil
  end
  A1_2._outline_showed = false
end

L3_1.discard = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2._outline_builder
  if L3_2 then
    L3_2 = A1_2._outline_showed
    if L3_2 then
      L3_2 = A1_2._outline_builder
      L4_2 = L3_2
      L3_2 = L3_2.update
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L3_1.update = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._outline_showed
  if not L1_2 then
    return
  end
  L1_2 = A0_2._selected
  if L1_2 then
    return
  end
  L1_2 = A0_2._container_select
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerAlpha
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.Alpha
  L3_2.Begin = L5_2
  L3_2.End = 0
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L6_2 = L6_1
  L4_2.Time = L6_2
  L4_2.Controller = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2._outline_showed = false
end

L3_1.clear_hover = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear_hover
  L1_2(L2_2)
end

L3_1.on_up = L7_1
return L3_1
