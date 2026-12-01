local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "window.trophy_road.scroll_layer"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L3_1 = 100

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_images
  L4_2 = A1_2.cloud_scale
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._cloud_images = L2_2
  L2_2 = L1_1
  L2_2 = L2_2()
  A0_2.rand = L2_2
  L2_2 = L3_1
  L3_2 = A1_2.cloud_scale
  L2_2 = L2_2 * L3_2
  L3_2 = {}
  L4_2 = A1_2.view_width
  L4_2 = L4_2 * 4
  A0_2._repeat_step = L4_2
  L4_2 = 1
  L5_2 = A0_2._repeat_step
  L6_2 = L2_2
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L9_2 = A0_2.rand
    L10_2 = L9_2
    L9_2 = L9_2.random
    L11_2 = -L2_2
    L11_2 = L11_2 / 2
    L12_2 = L2_2 / 2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L9_2 = L7_2 + L9_2
    L10_2 = A0_2.rand
    L11_2 = L10_2
    L10_2 = L10_2.random
    L12_2 = 0
    L13_2 = A1_2.view_height
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L8_2[3] = L11_2
    L8_2[4] = L12_2
    L8_2[5] = L13_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L12_2 = A0_2
    L11_2 = A0_2.add_clound
    L13_2 = L8_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.Pos
    L10_2 = L9_2.x
    L11_2 = A1_2.view_width
    L11_2 = L11_2 * 1.5
    if L10_2 > L11_2 then
      break
    end
    L10_2 = L9_2.x
    L11_2 = A0_2._repeat_step
    L10_2 = L10_2 + L11_2
    L9_2.x = L10_2
    L10_2 = L0_1.new
    L11_2 = {}
    L12_2 = Sandbox
    L12_2 = L12_2.Sprite
    L12_2 = L12_2()
    L11_2.Pos = L9_2
    L13_2 = L8_2.Image
    L11_2.Image = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = A0_2._container
    L12_2 = L11_2
    L11_2 = L11_2.AddObject
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

L2_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.view_width
  L3_2 = A1_2.scroll_scale
  L2_2 = L2_2 * L3_2
  return L2_2
end

L2_1.init_size = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L8_2 = L8_2.cloud3_big
  L9_2 = images
  L9_2 = L9_2.scenes
  L9_2 = L9_2.spaceport
  L9_2 = L9_2.cloud4_big
  L10_2 = images
  L10_2 = L10_2.scenes
  L10_2 = L10_2.spaceport
  L10_2 = L10_2.cloud5_big
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  L2_2[8] = L10_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.Clone
    L9_2 = L9_2(L10_2)
    L11_2 = L9_2
    L10_2 = L9_2.SetSize
    L12_2 = L9_2.Width
    L12_2 = L12_2 * A1_2
    L13_2 = L9_2.Height
    L13_2 = L13_2 * A1_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._scroll_scale
  L2_2 = A1_2 * L2_2
  L3_2 = math
  L3_2 = L3_2.fmod
  L4_2 = L2_2
  L5_2 = A0_2._repeat_step
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2
  L3_2 = A0_2._container
  L4_2 = {}
  L5_2 = -L2_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
end

L2_1.update = L4_1
return L2_1
