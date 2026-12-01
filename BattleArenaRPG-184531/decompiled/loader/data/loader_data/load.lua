local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = {}
L1_1 = {}
L0_1.textures = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2[1]
    if not L6_2 then
      L6_2 = L4_2
    end
    L7_2 = "."
    L8_2 = L5_2.type
    L6_2 = L6_2 .. L7_2 .. L8_2
    L7_2 = assert
    L8_2 = application
    L8_2 = L8_2.resources
    L9_2 = L8_2
    L8_2 = L8_2.GetTexture
    L10_2 = "loader_data/"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L11_2 = L5_2.premultiplied
    L11_2 = not L11_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = "failed load texture "
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_2.smooth
    if L8_2 then
      L7_2.Filtered = true
    end
    L8_2 = L5_2.tiled
    if L8_2 then
      L7_2.Tiled = true
    end
    L8_2 = L0_1.textures
    L8_2[L4_2] = L7_2
  end
end

L0_1._textures = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Sandbox
  L2_2 = L2_2.ImageBox
  L2_2 = L2_2()
  L2_2.Texture = A0_2
  L4_2 = L2_2
  L3_2 = L2_2.SetTextureRect
  L5_2 = A1_2.rect
  L5_2 = L5_2[1]
  L6_2 = A1_2.rect
  L6_2 = L6_2[2]
  L7_2 = A1_2.rect
  L7_2 = L7_2[3]
  L8_2 = A1_2.rect
  L8_2 = L8_2[4]
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_2
  L3_2 = L2_2.SetSize
  L5_2 = A1_2.rect
  L5_2 = L5_2[3]
  L6_2 = A1_2.rect
  L6_2 = L6_2[4]
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2
  L3_2 = L2_2.SetOffsets
  L5_2 = A1_2.offsets
  L5_2 = L5_2[1]
  L6_2 = A1_2.offsets
  L6_2 = L6_2[2]
  L7_2 = A1_2.offsets
  L7_2 = L7_2[3]
  L8_2 = A1_2.offsets
  L8_2 = L8_2[4]
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  return L2_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.rect
  if not L2_2 then
    L2_2 = {}
    L3_2 = 0
    L4_2 = 0
    L5_2 = A0_2.Width
    L6_2 = A0_2.Height
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L2_2[3] = L5_2
    L2_2[4] = L6_2
  end
  L3_2 = Sandbox
  L3_2 = L3_2.Image
  L4_2 = A0_2
  L5_2 = L2_2[1]
  L6_2 = L2_2[2]
  L7_2 = L2_2[3]
  L8_2 = L2_2[4]
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = A1_2.hotspot
  if L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.Vector2f
    L5_2 = A1_2.hotspot
    L5_2 = L5_2[1]
    L6_2 = A1_2.hotspot
    L6_2 = L6_2[2]
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.Hotspot = L4_2
  end
  L4_2 = A1_2.size
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.SetSize
    L6_2 = A1_2.size
    L6_2 = L6_2[1]
    L7_2 = A1_2.size
    L7_2 = L7_2[2]
    L4_2(L5_2, L6_2, L7_2)
  end
  return L3_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = nil
    L7_2 = L5_2.offsets
    if L7_2 then
      L7_2 = L1_1
      L8_2 = L5_2[1]
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    else
      L7_2 = L2_1
      L8_2 = L5_2[1]
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    end
    L7_2 = images
    L7_2[L4_2] = L6_2
  end
end

L0_1._images = L3_1

function L3_1()
  local L0_2, L1_2
end

L0_1._animations = L3_1
L3_1 = loadfile
L4_1 = "loader_data/images.lua"
L5_1 = "bt"
L6_1 = L0_1
L3_1, L4_1 = L3_1(L4_1, L5_1, L6_1)
if not L3_1 then
  L5_1 = error
  L6_1 = L4_1
  L7_1 = 2
  L5_1(L6_1, L7_1)
end
L5_1 = type
L6_1 = L3_1
L5_1 = L5_1(L6_1)
if L5_1 ~= "function" then
  L5_1 = error
  L6_1 = "expected function, got "
  L7_1 = type
  L8_1 = L3_1
  L7_1 = L7_1(L8_1)
  L8_1 = "("
  L9_1 = tostring
  L10_1 = L3_1
  L9_1 = L9_1(L10_1)
  L10_1 = ")"
  L6_1 = L6_1 .. L7_1 .. L8_1 .. L9_1 .. L10_1
  L7_1 = 2
  L5_1(L6_1, L7_1)
end
L5_1 = L3_1
L5_1()
L5_1 = images
L5_1 = L5_1.background_pattern
L5_1 = L5_1.Texture
L6_1 = shaders
L7_1 = application
L7_1 = L7_1.resources
L8_1 = L7_1
L7_1 = L7_1.GetShader
L9_1 = "loader_data/pattern_fill1.vert"
L10_1 = "loader_data/pattern_fill.frag"
L7_1 = L7_1(L8_1, L9_1, L10_1)
L6_1.pattern = L7_1
L6_1 = shaders
L6_1 = L6_1.pattern
L7_1 = L6_1
L6_1 = L6_1.GetVec2Uniform
L8_1 = "texture_size"
L6_1 = L6_1(L7_1, L8_1)
if L6_1 then
  L7_1 = {}
  L8_1 = L5_1.ScaledWidth
  L9_1 = L5_1.ScaledHeight
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L6_1.Value = L7_1
end
L7_1 = shaders
L7_1 = L7_1.pattern
L8_1 = L7_1
L7_1 = L7_1.GetVec2Uniform
L9_1 = "orig_texture_size"
L7_1 = L7_1(L8_1, L9_1)
L6_1 = L7_1
if L6_1 then
  L7_1 = {}
  L8_1 = L5_1.OriginalWidth
  L9_1 = L5_1.OriginalHeight
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L6_1.Value = L7_1
end
