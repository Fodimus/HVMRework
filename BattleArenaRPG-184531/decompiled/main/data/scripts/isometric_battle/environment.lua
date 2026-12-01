local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.skeleton = "/images/animations/isometric_halloween_environment.nxa"
L7_1 = {}
L8_1 = -400
L9_1 = -1200
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.offset = L7_1
L5_1.halloween = L6_1
L6_1 = L0_1.class
L6_1 = L6_1()
L7_1 = Sandbox
L7_1 = L7_1.Vector2f

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.decor = A1_2
  L2_2 = A1_2._battle
  A0_2.battle = L2_2
  L2_2 = A1_2.scene
  A0_2.scene = L2_2
  L2_2 = A1_2.reskin
  L2_2 = L5_1[L2_2]
  A0_2.config = L2_2
  L2_2 = {}
  A0_2.animations = L2_2
  L2_2 = {}
  A0_2.centers = L2_2
  L2_2 = A0_2.config
  if not L2_2 then
    return
  end
  L2_2 = L2_1.island_size
  L2_2 = L2_2 + 1
  L2_2 = L2_2 / 2
  L3_2 = ipairs
  L4_2 = A1_2.model
  L4_2 = L4_2.map_positions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.centers
    L9_2 = L2_1.grid_to_iso
    L10_2 = L7_2[1]
    L10_2 = L10_2 + L2_2
    L11_2 = L7_2[2]
    L11_2 = L11_2 + L2_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2[L6_2] = L9_2
  end
  L3_2 = A0_2.centers
  L3_2 = #L3_2
  if L3_2 == 0 then
    return
  end
  L3_2 = L4_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L4_2.scale = 0.5
  L3_2 = L3_2(L4_2)
  A0_2.root = L3_2
  L3_2 = A0_2.root
  L3_2.Order = 1000000
  L3_2 = A1_2.scene
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.root
  L3_2(L4_2, L5_2)
  L3_2 = 1
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = 2
  L6_2 = A0_2.centers
  L6_2 = #L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L1_1.load_skeleton_animation
    L8_2 = {}
    L9_2 = A0_2.config
    L9_2 = L9_2.skeleton
    L8_2.skelet = L9_2
    L8_2.shared = true
    L9_2 = A0_2.battle
    L9_2 = L9_2.thread
    L8_2.thread = L9_2
    L7_2 = L7_2(L8_2)
    L9_2 = L7_2
    L8_2 = L7_2.hide
    L8_2(L9_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.AddObject
    L10_2 = L7_2.container
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.animations
    L8_2[L6_2] = L7_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update
  L3_2(L4_2)
  L3_2 = Sandbox
  L3_2 = L3_2.LuaThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = ipairs
    L1_3 = A0_2.animations
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L6_3 = L4_3
      L5_3 = L4_3.wait_ready
      L5_3(L6_3)
      L5_3 = L4_3.controller
      L6_3 = L5_3
      L5_3 = L5_3.Update
      L7_3 = 0
      L5_3(L6_3, L7_3)
      L5_3 = L4_3.transform
      L6_3 = A1_2.scale
      L5_3.Scale = L6_3
      L6_3 = L4_3
      L5_3 = L4_3.play_loop
      L7_3 = "Loop"
      L5_3(L6_3, L7_3)
      L5_3 = L4_3.controller
      L6_3 = L5_3
      L5_3 = L5_3.Update
      L7_3 = 0
      L5_3(L6_3, L7_3)
      L6_3 = L4_3
      L5_3 = L4_3.show
      L5_3(L6_3)
    end
    A0_2.ready_thread = nil
  end
  
  L3_2 = L3_2(L4_2)
  A0_2.ready_thread = L3_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.ready_thread
  L3_2(L4_2, L5_2)
end

L6_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.centers
  L1_2 = #L1_2
  if L1_2 == 0 then
    return
  end
  L1_2 = A0_2.battle
  L1_2 = L1_2.model
  L1_2 = L1_2.main_hero
  if L1_2 then
    L2_2 = L1_2.position
    L2_2 = L2_2[1]
    if L2_2 then
      goto lbl_18
    end
  end
  L2_2 = A0_2.centers
  L2_2 = L2_2[1]
  L2_2 = L2_2[1]
  ::lbl_18::
  L3_2 = A0_2.first_island
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 1
  L6_2 = A0_2.centers
  L6_2 = #L6_2
  L6_2 = L6_2 - 1
  L4_2 = L4_2(L5_2, L6_2)
  while L3_2 < L4_2 do
    L5_2 = A0_2.centers
    L6_2 = L3_2 + 1
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2[1]
    if not (L2_2 >= L5_2) then
      break
    end
    L3_2 = L3_2 + 1
  end
  while 1 < L3_2 do
    L5_2 = A0_2.centers
    L5_2 = L5_2[L3_2]
    L5_2 = L5_2[1]
    if not (L2_2 < L5_2) then
      break
    end
    L3_2 = L3_2 - 1
  end
  L5_2 = A0_2.first_island
  if L5_2 == L3_2 then
    return
  end
  A0_2.first_island = L3_2
  L6_2 = A0_2
  L5_2 = A0_2.place_animation
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.centers
  L5_2 = #L5_2
  if L3_2 < L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.place_animation
    L7_2 = L3_2 + 1
    L5_2(L6_2, L7_2)
  end
end

L6_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2.animations
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.island_index
    if L8_2 == A1_2 then
      return
    end
    L8_2 = L7_2.island_index
    if L8_2 then
      L8_2 = L7_2.island_index
      L9_2 = A0_2.first_island
      if not (L8_2 < L9_2) then
        L8_2 = L7_2.island_index
        L9_2 = A0_2.first_island
        L9_2 = L9_2 + 1
        if not (L8_2 > L9_2) then
          goto lbl_23
        end
      end
    end
    L2_2 = L7_2
    ::lbl_23::
  end
  L3_2 = assert
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.battle
  L4_2 = L4_2.model
  L4_2 = L4_2.map_positions
  L4_2 = L4_2[A1_2]
  L5_2 = L2_1.grid_to_iso
  L6_2 = L4_2[1]
  L7_2 = L4_2[2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1
  L7_2 = L6_2
  L6_2 = L6_2.transform_world
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2 = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.GlobalToLocal
  L8_2 = A0_2.scene
  L9_2 = L8_2
  L8_2 = L8_2.LocalToGlobal
  L10_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L5_2 = L6_2
  L6_2 = L3_2.transform
  L7_2 = L7_1
  L8_2 = L5_2.x
  L9_2 = A0_2.config
  L9_2 = L9_2.offset
  L9_2 = L9_2[1]
  L8_2 = L8_2 + L9_2
  L9_2 = L5_2.y
  L10_2 = A0_2.config
  L10_2 = L10_2.offset
  L10_2 = L10_2[2]
  L9_2 = L9_2 + L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.Translate = L7_2
  L3_2.island_index = A1_2
end

L6_1.place_animation = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.ready_thread
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.ready_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.ready_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2.ready_thread = nil
  end
  L1_2 = ipairs
  L2_2 = A0_2.animations
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.release
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2.animations = L1_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2.root = nil
  end
end

L6_1.release = L8_1
return L6_1
