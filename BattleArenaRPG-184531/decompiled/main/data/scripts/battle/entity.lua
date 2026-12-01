local L0_77444, L3_77447, L4_77448 = require, "utils.common", nil
L0_77444 = L0_77444(L3_77447)
L3_77447 = require
L4_77448 = "battle.utils"
L3_77447 = L3_77447(L4_77448)
L4_77448 = L0_77444.class
L4_77448 = L4_77448()
L4_77448.container_class = Sandbox.Container
L4_77448.skeleton_container = Sandbox.Container

function L4_77448._init(A0_77449, A1_77450)
  A0_77449.root = Sandbox.Container()
  A0_77449.position = L3_77447()
  A0_77449.height = 0
  A0_77449.velocity = L3_77447()
  A0_77449.pos_transform = A0_77449.root:GetTransformModificator()
  A0_77449.thread = L0_77444.new({
    Sandbox.ThreadsMgr(),
    DropEmpty = false
  })
  A0_77449.object_scale = 1
  A0_77449.object_container = A0_77449.container_class()
  A0_77449.object_transform = A0_77449.object_container:GetTransformModificator()
  local L2_77451 = A0_77449.root.AddObject, A0_77449.root, A0_77449.object_container
  L2_77451(A0_77449.root, A0_77449.object_container)
  local L4_77453 = A0_77449.root
  A0_77449.scale = 1
  L2_77451 = L1_77445.Fader
  L4_77453 = A0_77449.root
  L2_77451 = L2_77451(L4_77453)
  A0_77449.fader = L2_77451
end

function L4_77448.set_visible(A0_77454, A1_77455)
  local L3_77456 = A0_77454.fader.set_visible, A0_77454.fader, A1_77455
  L3_77456(A0_77454.fader, A1_77455)
  local L4_77457 = A0_77454.fader
end

function L4_77448.load_skeleton(A0_77458, A1_77459)
  local L2_77460 = L1_77445.load_animation, L1_77445, A1_77459
  L2_77460 = L2_77460(L1_77445, A1_77459)
  L2_77460:create_object_and_controller()
  L2_77460.container = A0_77458.skeleton_container()
  L2_77460.container:AddObject(L2_77460.object)
  L2_77460.transform = L2_77460.container:GetTransformModificator()
  A0_77458.object_container:AddObject(L2_77460.container)
  local L3_77461, L4_77462 = A0_77458.thread.AddThread, A0_77458.thread, L2_77460.controller
  L3_77461(L4_77462, L2_77460.controller)
  local L5_77463 = L2_77460.controller
  return L2_77460
end

function L4_77448.start_with_delay(A0_77464, A1_77465, A2_77466)
  local L4_77467 = L0_77444.call_delayed, A0_77464.thread, A1_77465
  local L5_77468 = A0_77464.thread, A1_77465, A2_77466
  L4_77467(L5_77468, A1_77465, A2_77466)
  local L6_77469 = A1_77465
end

function L4_77448.set_pos(A0_77470, A1_77471, A2_77472)
  local L3_77473
  L3_77473 = A0_77470.position
  L3_77473.x = A1_77471[1]
  L3_77473 = A0_77470.position
  L3_77473.y = A1_77471[2]
  L3_77473 = A0_77470.pos_transform
  local L4_77474, L5_77475 = L1_77445.transform_world, L1_77445, A0_77470.position
  local L6_77476 = A0_77470.position, A2_77472
  local L4_77474, L7_77477 = L4_77474(L5_77475, L6_77476, A2_77472), A2_77472
  L3_77473.Translate = L4_77474
end

function L4_77448.set_dir(A0_77478, A1_77479)
  local L2_77480, L3_77481
  local L4_77482
  if A1_77479 ~= 0 then
    A0_77478.dir = A1_77479
    L2_77480 = A0_77478.object_transform
    L3_77481 = A0_77478.object_scale
    L4_77482 = L0_77444.iif
    local L5_77483 = A1_77479 < 0, -1
    local L6_77484 = -1, 1
    local L4_77482, L7_77485 = L4_77482(L5_77483, L6_77484, 1), 1
    L3_77481 = L3_77481 * L4_77482
    L2_77480.ScaleX = L3_77481
  end
end

function L4_77448.update_position(A0_77486)
  local L1_77487
  L1_77487 = A0_77486.pos_transform
  local L2_77488, L3_77489 = L1_77445.transform_world, L1_77445, A0_77486.position
  local L4_77490 = A0_77486.position, A0_77486.height
  local L2_77488, L5_77491 = L2_77488(L3_77489, L4_77490, A0_77486.height), A0_77486.height
  L1_77487.Translate = L2_77488
end

function L4_77448.move(A0_77492, A1_77493)
  local L2_77494, L3_77495, L4_77496
  L2_77494 = A1_77493.pos
  L3_77495 = A1_77493.vel
  L4_77496 = A1_77493.h
  L4_77496 = L4_77496 or 0
  A0_77492:set_dir(L3_77495[1])
  A0_77492.velocity = L3_77495
  local L5_77497 = L3_77447, L2_77494[1]
  local L6_77498 = L2_77494[1], L2_77494[2]
  local L5_77497, L7_77499 = L5_77497(L6_77498, L2_77494[2]), L2_77494[2]
  A0_77492.position = L5_77497
  L5_77497 = A0_77492.root
  L6_77498 = L2_77494[2]
  L5_77497.Order = L6_77498
end

function L4_77448.put_to_battle(A0_77500, A1_77501)
  local L3_77502 = A1_77501.scene.AddObject, A1_77501.scene, A0_77500.root
  L3_77502(A1_77501.scene, A0_77500.root)
  local L4_77503 = A1_77501.scene
  A0_77500.battle = A1_77501
end

function L4_77448.destroy(A0_77504, A1_77505)
  A0_77504.root:RemoveFromScene()
  A0_77504.root:Clear()
  A0_77504.thread:Clear()
  local L3_77506 = A0_77504.thread.Clear
end

function L4_77448.update(A0_77507, A1_77508, A2_77509)
  A0_77507.thread:Update(A1_77508)
  local L3_77510, L4_77511 = A0_77507.fader.update, A0_77507.fader, A1_77508
  L3_77510(L4_77511, A2_77509 or A1_77508)
  local L5_77512 = A2_77509 or A1_77508
end

function L4_77448.freeze(A0_77513)
  local L2_77514 = A0_77513.fader.set, A0_77513.fader, 1
  L2_77514(A0_77513.fader, 1)
  local L3_77515 = A0_77513.fader
end

function L4_77448.unfreeze(A0_77516)
  local L2_77517 = A0_77516.fader.set, A0_77516.fader, 0
  L2_77517(A0_77516.fader, 0)
  local L3_77518 = A0_77516.fader
end

return L4_77448
