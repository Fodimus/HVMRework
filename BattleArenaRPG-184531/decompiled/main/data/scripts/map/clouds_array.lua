local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2._intensivity = A2_2
  L4_2 = nx
  L4_2 = L4_2.Clouds
  A0_2._class = L4_2
  L4_2 = A3_2 or L4_2
  if not A3_2 then
    L4_2 = 64
  end
  A0_2._step = L4_2
  L4_2 = {}
  L5_2 = images
  L5_2 = L5_2.scenes
  L5_2 = L5_2.spaceport
  L5_2 = L5_2.cloud1
  L6_2 = images
  L6_2 = L6_2.scenes
  L6_2 = L6_2.spaceport
  L6_2 = L6_2.cloud2
  L7_2 = images
  L7_2 = L7_2.scenes
  L7_2 = L7_2.spaceport
  L7_2 = L7_2.cloud3
  L8_2 = images
  L8_2 = L8_2.scenes
  L8_2 = L8_2.spaceport
  L8_2 = L8_2.cloud1_big
  L9_2 = images
  L9_2 = L9_2.scenes
  L9_2 = L9_2.spaceport
  L9_2 = L9_2.cloud2_big
  L10_2 = images
  L10_2 = L10_2.scenes
  L10_2 = L10_2.spaceport
  L10_2 = L10_2.cloud3_big
  L11_2 = images
  L11_2 = L11_2.scenes
  L11_2 = L11_2.spaceport
  L11_2 = L11_2.cloud4_big
  L12_2 = images
  L12_2 = L12_2.scenes
  L12_2 = L12_2.spaceport
  L12_2 = L12_2.cloud5_big
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  L4_2[8] = L12_2
  A0_2._cloud_images = L4_2
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2._cloud_images
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.Clone
    L10_2 = L10_2(L11_2)
    L12_2 = L10_2
    L11_2 = L10_2.SetSize
    L13_2 = L10_2.Width
    L13_2 = L13_2 * 1.2
    L14_2 = L10_2.Height
    L14_2 = L14_2 * 1.2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  A0_2._cloud_images = L4_2
  A0_2._container = A1_2
end

L1_1._init = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = nx
  L1_2 = L1_2.RichClouds
  A0_2._class = L1_2
  A0_2._step = 42
end

L1_1.make_rich = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._clouds
  if L2_2 then
    L2_2 = A0_2._clouds
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L1_1.update = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._class
  L2_2 = L2_2()
  A0_2._clouds = L2_2
  L2_2 = A0_2._clouds
  L3_2 = A0_2._cloud_images
  L2_2.images = L3_2
  L2_2 = A0_2._clouds
  L3_2 = A0_2._step
  L2_2.step = L3_2
  L2_2 = A0_2._clouds
  L3_2 = A0_2._intensivity
  L2_2.intensivity = L3_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.Clear
  L2_2(L3_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._clouds
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._clouds
  L3_2 = L2_2
  L2_2 = L2_2.build
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L1_1.build = L2_1
return L1_1
