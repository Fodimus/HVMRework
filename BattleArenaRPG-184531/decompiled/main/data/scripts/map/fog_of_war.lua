local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.clouds_array"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = size
  A0_2._size = L2_2
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = L2_2
  L2_2 = L2_2.GetMaskBuilder
  L2_2 = L2_2(L3_2)
  A0_2._mask = L2_2
  L2_2 = A0_2._mask
  L3_2 = L2_2
  L2_2 = L2_2.Reset
  L2_2(L3_2)
  L2_2 = A1_2.fade_scale
  if not L2_2 then
    L2_2 = 8
  end
  A0_2._fade_scale = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.AddObject
  L5_2 = L0_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ClearScene
  L7_2 = L7_2()
  L6_2.Color = "#ffffff"
  L6_2[1] = L7_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2._mask
  L3_2.Scene = L2_2
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  A0_2._mask_scene = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.AddObject
  L5_2 = A0_2._mask_scene
  L3_2(L4_2, L5_2)
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  A0_2._screen = L3_2
  L3_2 = A0_2._mask
  L4_2 = L3_2
  L3_2 = L3_2.Clear
  L3_2(L4_2)
  L3_2 = A0_2._mask
  L4_2 = shaders
  L4_2 = L4_2.clouds
  L5_2 = L4_2
  L4_2 = L4_2.Clone
  L4_2 = L4_2(L5_2)
  L3_2.Shader = L4_2
  L3_2 = A0_2._mask
  L4_2 = L3_2
  L3_2 = L3_2.Configure
  L5_2 = 0.1875
  L6_2 = 0.0625
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._screen
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._mask
  L3_2(L4_2, L5_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._clouds_c = L3_2
  L3_2 = A0_2._mask
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._clouds_c
  L3_2(L4_2, L5_2)
  L3_2 = L1_1
  L4_2 = A0_2._clouds_c
  L5_2 = A1_2.clouds_intensivity
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = A1_2.step
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._clouds_array = L3_2
  L3_2 = {}
  A0_2._remove_containers = L3_2
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.remove_highligt_zone
  L1_2(L2_2)
  L1_2 = A0_2._mask_scene
  if L1_2 then
    L1_2 = A0_2._mask_scene
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._mask_scene = nil
  end
  L1_2 = A0_2._mask
  if L1_2 then
    L1_2 = A0_2._mask
    L1_2.Scene = nil
    L1_2 = A0_2._mask
    L2_2 = L1_2
    L1_2 = L1_2.Reset
    L1_2(L2_2)
    A0_2._mask = nil
  end
  L1_2 = A0_2._clouds_c
  if L1_2 then
    L1_2 = A0_2._clouds_c
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
  A0_2._clouds_array = nil
  L1_2 = A0_2._screen
  if L1_2 then
    L1_2 = A0_2._screen
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    L1_2 = A0_2._screen
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
    A0_2._screen = nil
  end
end

L2_1.discard = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2._size = A1_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.width
  L3_2 = A0_2._fade_scale
  L2_2 = L2_2 / L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L4_2 = A0_2._fade_scale
  L3_2 = L3_2 / L4_2
  L4_2 = {}
  L5_2 = A0_2._fade_scale
  L6_2 = A0_2._fade_scale
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2._scale = L4_2
  L4_2 = A0_2._scale
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 / L2_2
  L4_2[1] = L5_2
  L4_2 = A0_2._mask
  L5_2 = L4_2
  L4_2 = L4_2.ConfigureTargets
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2[2]
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L4_2 = L4_2 / L5_2
  A0_2._mask_scale = L4_2
  L4_2 = A0_2._mask
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L9_2 = A0_2._mask_scale
  L8_2 = L8_2 * L9_2
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.height
  L10_2 = A0_2._mask_scale
  L9_2 = L9_2 * L10_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L4_2.Rect = L5_2
  L4_2 = A0_2._size
  L4_2 = L4_2[2]
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L4_2 = L4_2 / L5_2
  L5_2 = A0_2._mask_scene
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._scale
  L6_2 = L6_2[1]
  L7_2 = A0_2._mask_scale
  L6_2 = L6_2 * L7_2
  L6_2 = 1 / L6_2
  L5_2.ScaleX = L6_2
  L5_2 = A0_2._mask_scene
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._scale
  L6_2 = L6_2[2]
  L7_2 = A0_2._mask_scale
  L6_2 = L6_2 * L7_2
  L6_2 = 1 / L6_2
  L5_2.ScaleY = L6_2
  L5_2 = A0_2._clouds_array
  L6_2 = L5_2
  L5_2 = L5_2.build
  L7_2 = A0_2._size
  L5_2(L6_2, L7_2)
end

L2_1.resize = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = battle
  L1_2 = L1_2.MaskSprite
  if L1_2 then
    L1_2 = battle
    L1_2 = L1_2.MaskSprite
    L2_2 = A0_2._mask
    L3_2 = A0_2._mask_scene
    L4_2 = L3_2
    L3_2 = L3_2.GetTransformModificator
    L3_2, L4_2 = L3_2(L4_2)
    return L1_2(L2_2, L3_2, L4_2)
  end
  L1_2 = Sandbox
  L1_2 = L1_2.Sprite
  return L1_2()
end

L2_1.create_mask_sprite = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._scale
  if L2_2 then
    L2_2 = A0_2._mask_scale
    if L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = A0_2._mask_scene
  L3_2 = A0_2._scale
  L3_2 = L3_2[1]
  L4_2 = A0_2._mask_scale
  L3_2 = L3_2 * L4_2
  L3_2 = -1 / L3_2
  L3_2 = A1_2 * L3_2
  L2_2.Translate = L3_2
  L2_2 = A0_2._clouds_c
  L3_2 = A1_2 * -1
  L2_2.Translate = L3_2
  L2_2 = A0_2._mask
  L2_2.Translate = A1_2
  L2_2 = A0_2._prev_pos
  if L2_2 then
    L2_2 = A0_2._prev_pos
    L2_2 = L2_2.x
    L3_2 = A1_2.x
    if L2_2 == L3_2 then
      goto lbl_33
    end
  end
  L2_2 = A0_2._mask
  L3_2 = L2_2
  L2_2 = L2_2.Update
  L2_2(L3_2)
  A0_2._prev_pos = A1_2
  ::lbl_33::
end

L2_1.update_pos = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._clouds_array
  L4_2 = L3_2
  L3_2 = L3_2.update
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_pos
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L2_1.update = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._mask
  if L1_2 then
    L1_2 = A0_2._mask
    L2_2 = L1_2
    L1_2 = L1_2.Update
    L1_2(L2_2)
  end
end

L2_1.invalidate = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2
  L3_2 = A1_2.GetParent
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L5_2 = {}
  L5_2.zone_obj = A1_2
  L5_2.old_parent = L3_2
  L6_2 = A0_2._remove_containers
  L6_2[L4_2] = L5_2
  L6_2 = A0_2._highligt_container
  if not L6_2 then
    L6_2 = A0_2._screen
  end
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = Sandbox
  L6_2 = L6_2.BlendMode
  L6_2 = L6_2.BLEND_MODE_ADDITIVE_ALPHA
  L4_2.Mode = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerShader
  L6_2 = L6_2()
  L8_2 = L4_2
  L7_2 = L4_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = shaders
  L7_2 = L7_2.highligt_zone
  L8_2 = L7_2
  L7_2 = L7_2.Clone
  L7_2 = L7_2(L8_2)
  L6_2.Shader = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.AddObject
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
  L4_2.Alpha = 0
  L7_2 = L6_2.Shader
  L8_2 = L7_2
  L7_2 = L7_2.GetFloatUniform
  L9_2 = "time"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 0
  L9_2 = 4 / A2_2
  L10_2 = 4 / A2_2
  while A2_2 > L8_2 do
    L11_2 = coroutine
    L11_2 = L11_2.yield
    L11_2 = L11_2()
    L12_2 = L4_2.Alpha
    if L12_2 < 1 then
      L12_2 = L4_2.Alpha
      L13_2 = L11_2 * L9_2
      L12_2 = L12_2 + L13_2
      if 1 <= L12_2 then
        L12_2 = 1
      end
      L4_2.Alpha = L12_2
    end
    L8_2 = L8_2 + L11_2
    L7_2.Value = L8_2
  end
  while true do
    L11_2 = L4_2.Alpha
    if not (0 < L11_2) then
      break
    end
    L11_2 = coroutine
    L11_2 = L11_2.yield
    L11_2 = L11_2()
    L12_2 = L4_2.Alpha
    L13_2 = L11_2 * L10_2
    L12_2 = L12_2 - L13_2
    L4_2.Alpha = L12_2
    L8_2 = L8_2 + L11_2
    L7_2.Value = L8_2
  end
  if L3_2 then
    L12_2 = L3_2
    L11_2 = L3_2.AddObject
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
  end
  L12_2 = L4_2
  L11_2 = L4_2.RemoveFromScene
  L11_2(L12_2)
  L12_2 = A0_2
  L11_2 = A0_2.invalidate
  L11_2(L12_2)
  L11_2 = A0_2._remove_containers
  L11_2[L4_2] = nil
end

L2_1.highligt_zone = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2._remove_containers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.old_parent
    if L6_2 then
      L6_2 = L5_2.old_parent
      L7_2 = L6_2
      L6_2 = L6_2.AddObject
      L8_2 = L5_2.zone_obj
      L6_2(L7_2, L8_2)
    end
    L7_2 = L4_2
    L6_2 = L4_2.RemoveFromScene
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2._remove_containers = L1_2
end

L2_1.remove_highligt_zone = L3_1
return L2_1
