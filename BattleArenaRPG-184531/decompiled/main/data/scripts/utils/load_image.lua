local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.load_table"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Sandbox
  L2_2 = L2_2.ImageBox
  L2_2 = L2_2()
  L3_2 = A0_2.Texture
  L2_2.Texture = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.SetTextureRect
  L5_2 = A0_2.TextureX
  L6_2 = A0_2.TextureY
  L7_2 = A0_2.TextureW
  L8_2 = A0_2.TextureH
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_2
  L3_2 = L2_2.SetSize
  L5_2 = A0_2.Width
  L6_2 = A0_2.Height
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.Hotspot
  L2_2.Hotspot = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.SetOffsets
  L5_2 = A1_2[1]
  L6_2 = A1_2[2]
  L7_2 = A1_2[3]
  L8_2 = A1_2[4]
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.file
  if not L3_2 then
    L3_2 = A2_2
  end
  L4_2 = L3_2
  if A1_2 then
    L5_2 = A1_2
    L6_2 = "/"
    L7_2 = L4_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  end
  L5_2 = nil
  L6_2 = A0_2.rect
  if L6_2 then
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetTexture
    L8_2 = L4_2
    L9_2 = A0_2.premultiplied
    L9_2 = not L9_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if not L6_2 then
      L7_2 = error
      L8_2 = "not found texture "
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
    end
    L7_2 = A0_2.rect
    L8_2 = Sandbox
    L8_2 = L8_2.Image
    L9_2 = L6_2
    L10_2 = L7_2[1]
    L11_2 = L7_2[2]
    L12_2 = L7_2[3]
    L13_2 = L7_2[4]
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L5_2 = L8_2
  else
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetImage
    L8_2 = L4_2
    L9_2 = A0_2.premultiplied
    L9_2 = not L9_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L6_2
    if not L5_2 then
      L6_2 = error
      L7_2 = "not found image "
      L8_2 = L4_2
      L7_2 = L7_2 .. L8_2
      L6_2(L7_2)
    end
  end
  L6_2 = A0_2.hotspot
  if L6_2 then
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = A0_2.hotspot
    L7_2 = L7_2[1]
    L8_2 = A0_2.hotspot
    L8_2 = L8_2[2]
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.Hotspot = L6_2
  end
  L6_2 = A0_2.smooth
  if L6_2 then
    L6_2 = L5_2.Texture
    L6_2.Filtered = true
  end
  L6_2 = A0_2.size
  if L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.SetSize
    L8_2 = A0_2.size
    L8_2 = L8_2[1]
    L9_2 = A0_2.size
    L9_2 = L9_2[2]
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A0_2.offsets
  if L6_2 then
    L6_2 = L2_1
    L7_2 = L5_2
    L8_2 = A0_2.offsets
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  return L5_2
end

L1_1.loadImage = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = {}
  if not A3_2 then
    L5_2 = {}
    A3_2 = L5_2
  end
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = string
    L9_2 = L9_2.format
    L10_2 = A0_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    A3_2.file = L9_2
    L9_2 = #L4_2
    L9_2 = L9_2 + 1
    L10_2 = L1_1.loadImage
    L11_2 = A3_2
    L10_2 = L10_2(L11_2)
    L4_2[L9_2] = L10_2
  end
  return L4_2
end

L1_1.loadImagesFormat = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = assert
  L4_2 = A0_2[1]
  L5_2 = "not found texture in "
  L6_2 = A1_2
  L7_2 = " for image "
  L8_2 = A2_2
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.rect
  if not L4_2 then
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L7_2 = L3_2.Width
    L8_2 = L3_2.Height
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L4_2[3] = L7_2
    L4_2[4] = L8_2
  end
  L5_2 = Sandbox
  L5_2 = L5_2.Image
  L6_2 = L3_2
  L7_2 = L4_2[1]
  L8_2 = L4_2[2]
  L9_2 = L4_2[3]
  L10_2 = L4_2[4]
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = A0_2.hotspot
  if L6_2 then
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = A0_2.hotspot
    L7_2 = L7_2[1]
    L8_2 = A0_2.hotspot
    L8_2 = L8_2[2]
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.Hotspot = L6_2
  end
  L6_2 = A0_2.size
  if L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.SetSize
    L8_2 = A0_2.size
    L8_2 = L8_2[1]
    L9_2 = A0_2.size
    L9_2 = L9_2[2]
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A0_2.offsets
  if L6_2 then
    L6_2 = L2_1
    L7_2 = L5_2
    L8_2 = A0_2.offsets
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
    L6_2 = A0_2.tile_v
    if not L6_2 then
      L6_2 = A0_2.tile_h
      if not L6_2 then
        goto lbl_64
      end
    end
    L7_2 = L5_2
    L6_2 = L5_2.SetTile
    L8_2 = A0_2.tile_h
    L9_2 = A0_2.tile_v
    L6_2(L7_2, L8_2, L9_2)
  end
  ::lbl_64::
  return L5_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = Sandbox
  L2_2 = L2_2.AnimationData
  L2_2 = L2_2()
  L3_2 = A1_2[1]
  L4_2 = A1_2[2]
  L5_2 = A1_2[3]
  L6_2 = A1_2.frameset
  L7_2 = {}
  L8_2 = L4_2
  L9_2 = L5_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = string
    L12_2 = L12_2.format
    L13_2 = L3_2
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = A0_2[L12_2]
    L14_2 = assert
    L15_2 = L13_2
    L16_2 = "not found image "
    L17_2 = L12_2
    L16_2 = L16_2 .. L17_2
    L14_2(L15_2, L16_2)
    L7_2[L11_2] = L13_2
  end
  L8_2 = A1_2.add
  if L8_2 then
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2[2]
      L15_2 = L13_2[3]
      L16_2 = L14_2
      L17_2 = L15_2
      L18_2 = 1
      for L19_2 = L16_2, L17_2, L18_2 do
        L20_2 = string
        L20_2 = L20_2.format
        L21_2 = L13_2[1]
        L22_2 = L19_2
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = A0_2[L20_2]
        L22_2 = assert
        L23_2 = L21_2
        L24_2 = "not found image "
        L25_2 = L20_2
        L24_2 = L24_2 .. L25_2
        L22_2(L23_2, L24_2)
        L22_2 = L5_2 + L19_2
        L22_2 = L22_2 - L14_2
        L22_2 = L22_2 + 1
        L7_2[L22_2] = L21_2
      end
      L16_2 = L15_2 - L14_2
      L16_2 = L16_2 + 1
      L5_2 = L5_2 + L16_2
    end
  end
  if L6_2 then
    L10_2 = L2_2
    L9_2 = L2_2.Reserve
    L11_2 = #L6_2
    L9_2(L10_2, L11_2)
    L9_2 = ipairs
    L10_2 = L6_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = L2_2
      L14_2 = L2_2.AddFrame
      L16_2 = L7_2[L13_2]
      L14_2(L15_2, L16_2)
    end
  else
    L10_2 = L2_2
    L9_2 = L2_2.Reserve
    L11_2 = L5_2 - L4_2
    L11_2 = L11_2 + 1
    L9_2(L10_2, L11_2)
    L9_2 = L4_2
    L10_2 = L5_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = L2_2
      L13_2 = L2_2.AddFrame
      L15_2 = L7_2[L12_2]
      L13_2(L14_2, L15_2)
    end
  end
  L9_2 = A1_2.speed
  if L9_2 then
    L9_2 = A1_2.speed
    L2_2.Speed = L9_2
  end
  L9_2 = A1_2.loop_frame
  if L9_2 then
    L9_2 = A1_2.loop_frame
    L2_2.LoopFrame = L9_2
  end
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = "/"
  L4_2 = A1_2
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = {}
  L4_2 = {}
  L3_2.textures = L4_2
  L4_2 = {}
  L3_2.images = L4_2
  L4_2 = {}
  L3_2.animations = L4_2
  L4_2 = {}
  L5_2 = L3_2.textures
  L4_2.textures = L5_2
  L5_2 = L3_2.images
  L4_2.images = L5_2
  L5_2 = L3_2.animations
  L4_2.animations = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L1_1.loadImages
    L2_3 = A0_2
    L3_3 = "/"
    L4_3 = A0_3
    L2_3 = L2_3 .. L3_3 .. L4_3
    L3_3 = "images.lua"
    return L1_3(L2_3, L3_3)
  end
  
  L4_2.load_group = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = pairs
    L2_3 = A0_3
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3[1]
      if not L6_3 then
        L6_3 = L4_3
      end
      L7_3 = "."
      L8_3 = L5_3.type
      L6_3 = L6_3 .. L7_3 .. L8_3
      L7_3 = assert
      L8_3 = application
      L8_3 = L8_3.resources
      L9_3 = L8_3
      L8_3 = L8_3.GetTexture
      L10_3 = A0_2
      L11_3 = "/"
      L12_3 = L6_3
      L10_3 = L10_3 .. L11_3 .. L12_3
      L11_3 = L5_3.premultiplied
      L11_3 = not L11_3
      L8_3 = L8_3(L9_3, L10_3, L11_3)
      L9_3 = "failed load texture "
      L10_3 = L6_3
      L11_3 = " from "
      L12_3 = L2_2
      L9_3 = L9_3 .. L10_3 .. L11_3 .. L12_3
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = L5_3.smooth
      if L8_3 then
        L7_3.Filtered = true
      end
      L8_3 = L5_3.tiled
      if L8_3 then
        L7_3.Tiled = true
      end
      L8_3 = L3_2.textures
      L8_3[L4_3] = L7_3
    end
  end
  
  L4_2._textures = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L1_3 = pairs
    L2_3 = A0_3
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L3_2.images
      L7_3 = L3_1
      L8_3 = L5_3
      L9_3 = L2_2
      L10_3 = L4_3
      L7_3 = L7_3(L8_3, L9_3, L10_3)
      L6_3[L4_3] = L7_3
    end
  end
  
  L4_2._images = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = pairs
    L2_3 = A0_3
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = assert
      L7_3 = L4_1
      L8_3 = L3_2.images
      L9_3 = L5_3
      L7_3, L8_3, L9_3 = L7_3(L8_3, L9_3)
      L6_3 = L6_3(L7_3, L8_3, L9_3)
      L7_3 = L3_2.animations
      L7_3[L4_3] = L6_3
    end
  end
  
  L4_2._animations = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = assert
    L2_3 = L4_1
    L3_3 = L3_2.images
    L4_3 = A0_3
    L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
    return L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2._animation = L5_2
  L5_2 = L0_1.loadTable
  L6_2 = L2_2
  L7_2 = {}
  L7_2.__index = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = pairs
    L7_2 = L3_2.images
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L5_2[L9_2] = L10_2
    end
    L6_2 = pairs
    L7_2 = L3_2.animations
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L5_2[L9_2] = L10_2
    end
    return L5_2
  else
    L6_2 = error
    L7_2 = "failed load "
    L8_2 = L2_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
    L6_2 = nil
    return L6_2
  end
end

L1_1.loadImages = L5_1
return L1_1
