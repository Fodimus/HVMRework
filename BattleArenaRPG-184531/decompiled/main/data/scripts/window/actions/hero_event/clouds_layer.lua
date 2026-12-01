local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L3_1 = 10

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._container = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  A0_2.tr = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.create_images
  L5_2 = A1_2.cloud_scale
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._cloud_images = L3_2
  L3_2 = L1_1
  L4_2 = 246353424 * A2_2
  L3_2 = L3_2(L4_2)
  A0_2.rand = L3_2
  L3_2 = L3_1
  L4_2 = A1_2.cloud_scale
  L3_2 = L3_2 * L4_2
  L4_2 = {}
  L5_2 = A1_2.view_width
  A0_2._repeat_step = L5_2
  L5_2 = 1
  L6_2 = A0_2._repeat_step
  L7_2 = L3_2
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = {}
    L10_2 = A0_2.rand
    L11_2 = L10_2
    L10_2 = L10_2.random
    L12_2 = -L3_2
    L13_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L10_2 = L8_2 + L10_2
    L11_2 = A0_2.rand
    L12_2 = L11_2
    L11_2 = L11_2.random
    L13_2 = 0
    L14_2 = A1_2.view_height
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L13_2 = A0_2
    L12_2 = A0_2.add_clound
    L14_2 = L9_2
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

L2_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.view_width
  return L2_2
end

L2_1.init_size = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.AddObject
  L4_2 = A0_2._container
  L2_2(L3_2, L4_2)
end

L2_1.present = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = images
  L3_2 = L3_2.scenes
  L3_2 = L3_2.spaceport
  L3_2 = L3_2.cloud1
  L4_2 = images
  L4_2 = L4_2.scenes
  L4_2 = L4_2.spaceport
  L4_2 = L4_2.cloud2
  L5_2 = images
  L5_2 = L5_2.scenes
  L5_2 = L5_2.spaceport
  L5_2 = L5_2.cloud3
  L6_2 = images
  L6_2 = L6_2.scenes
  L6_2 = L6_2.spaceport
  L6_2 = L6_2.cloud1_big
  L7_2 = images
  L7_2 = L7_2.scenes
  L7_2 = L7_2.spaceport
  L7_2 = L7_2.cloud2_big
  L8_2 = images
  L8_2 = L8_2.scenes
  L8_2 = L8_2.spaceport
  L8_2 = L8_2.cloud4_big
  L9_2 = images
  L9_2 = L9_2.scenes
  L9_2 = L9_2.spaceport
  L9_2 = L9_2.cloud5_big
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.Clone
    L9_2 = L9_2(L10_2)
    L10_2 = 1
    L11_2 = images
    L11_2 = L11_2.scenes
    L11_2 = L11_2.spaceport
    L11_2 = L11_2.cloud3_big
    if L8_2 ~= L11_2 then
      L11_2 = images
      L11_2 = L11_2.scenes
      L11_2 = L11_2.spaceport
      L11_2 = L11_2.cloud1_big
      if L8_2 ~= L11_2 then
        L10_2 = 1.8
      end
    end
    L12_2 = L9_2
    L11_2 = L9_2.SetSize
    L13_2 = L9_2.Width
    L13_2 = L13_2 * A1_2
    L13_2 = L13_2 * L10_2
    L14_2 = L9_2.Height
    L14_2 = L14_2 * A1_2
    L14_2 = L14_2 * L10_2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  return L3_2
end

L2_1.create_images = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.rand
  L3_2 = L2_2
  L2_2 = L2_2.random
  L4_2 = 1
  L5_2 = A0_2._cloud_images
  L5_2 = #L5_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2._cloud_images
  L3_2 = L3_2[L2_2]
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L5_2.Pos = A1_2
  L5_2.Image = L3_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L2_1.add_clound = L4_1
return L2_1
