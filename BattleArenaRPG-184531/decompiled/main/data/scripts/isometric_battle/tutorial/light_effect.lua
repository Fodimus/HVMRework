local L0_100425, L5_100430 = require, "utils.common"
L0_100425 = L0_100425(L5_100430)
L5_100430 = require
local L5_100430, L2_100427 = L5_100430("battle.entity"), "battle.entity"
L2_100427 = require
L2_100427 = L2_100427("battle.utils")
local L3_100428 = L0_100425.class, L5_100430
local L3_100428, L4_100429 = L3_100428(L5_100430), L5_100430
L4_100429 = Sandbox
L4_100429 = L4_100429.Vector2f

function L3_100428._init(A0_100431, A1_100432)
  L3_100428.baseclass._init(A0_100431)
  A0_100431.config = A1_100432
  A0_100431.owner = A1_100432.owner
  A0_100431.target = A1_100432.target
  A0_100431:initialize()
  local L3_100433 = A0_100431.initialize
end

function L3_100428.initialize(A0_100434)
  A0_100434.dir = 0
  local L1_100435 = A0_100434.owner:get_skelet_scale()
  A0_100434.scale = A0_100434.config.scale * L1_100435
  A0_100434.skeleton = {}
  A0_100434.skelet_name = A0_100434.config.skelet
  local L4_100438 = A0_100434:load_skeleton(A0_100434.skelet_name)
  A0_100434.skeleton = L4_100438
  L4_100438 = A0_100434.root
  L4_100438 = L4_100438.GetTransformModificator
  local L4_100438, L3_100437 = L4_100438(L4_100438), L4_100438
  A0_100434.tr = L4_100438
  L4_100438 = A0_100434.tr
  L3_100437 = A0_100434.scale
  L4_100438.Scale = L3_100437
  L4_100438 = A0_100434.config
  L4_100438 = L4_100438.ofset
  if not L4_100438 then
    L4_100438 = {L3_100437, 0}
    L3_100437 = 0
  end
  L3_100437 = A0_100434.target
  L3_100437 = L3_100437.position
  L3_100437 = L3_100437[1]
  L3_100437 = L3_100437 - A0_100434.owner.position[1]
  local L8_100442 = L3_100437 < 0 and 25 or -25, L4_100429, A0_100434.owner.position[1] + (L3_100437 < 0 and 25 or -25) + L4_100438[1], A0_100434.owner.position[2] + 25 + L4_100438[2]
  A0_100434.position = L4_100429(A0_100434.owner.position[1] + (L3_100437 < 0 and 25 or -25) + L4_100438[1], A0_100434.owner.position[2] + 25 + L4_100438[2])
  A0_100434:update_position()
  local L6_100440 = A0_100434.update_position
  L6_100440 = A0_100434.root
  L6_100440.Order = 100500
end

function L3_100428.start_drop(A0_100443)
  A0_100443.skeleton.controller:StartAnimation("Start", 1)
  local L4_100447 = A0_100443.skeleton.controller.StartAnimation
  L4_100447 = A0_100443.skeleton
  L4_100447 = L4_100447.controller
  L4_100447 = L4_100447.Update
  local L2_100445 = L4_100447, 0
  L4_100447(L2_100445, 0)
  local L3_100446 = 0
  L4_100447 = A0_100443.skeleton
  L4_100447 = L4_100447.controller
  
  function L2_100445()
    A0_100443:drop_to_hero()
    local L1_100448 = A0_100443.drop_to_hero
  end
  
  L4_100447.OnEnd = L2_100445
end

function L3_100428.drop_to_hero(A0_100449)
  if A0_100449.battle then
    A0_100449.fly_time = 0.5
    A0_100449:update_velocity()
    local L1_100450, L2_100451 = A0_100449.skeleton.controller.StartAnimation, A0_100449.skeleton.controller, "Count_to_hero"
    local L3_100452 = "Count_to_hero", 1
    L1_100450(L2_100451, L3_100452, 1)
    local L4_100453 = 1
    L1_100450 = A0_100449.skeleton
    L1_100450 = L1_100450.controller
    L1_100450.OnEnd = nil
  end
end

function L3_100428.update_velocity(A0_100454)
  local L1_100455, L2_100456, L3_100457, L4_100458
  L1_100455 = A0_100454.fly_time
  local L9_100463
  if L1_100455 <= 0 then
    return
  end
  L1_100455 = A0_100454.target
  L1_100455 = L1_100455.position
  L1_100455 = L1_100455[1]
  L2_100456 = A0_100454.target
  L2_100456 = L2_100456.position
  L2_100456 = L2_100456[2]
  L2_100456 = L2_100456 - 60
  L3_100457 = A0_100454.position
  L3_100457 = L3_100457.x
  L3_100457 = L1_100455 - L3_100457
  L4_100458 = A0_100454.position
  L4_100458 = L4_100458.y
  L4_100458 = L2_100456 - L4_100458
  L9_100463 = L4_100429
  L9_100463 = L9_100463(L3_100457 / A0_100454.fly_time, L4_100458 / A0_100454.fly_time)
  A0_100454.velocity = L9_100463
  L9_100463 = math
  L9_100463 = L9_100463.atan2
  local L6_100460 = A0_100454.velocity.y * L2_100427.deepProjectionY, A0_100454.velocity
  local L8_100462 = A0_100454.velocity.x + A0_100454.velocity.y * L2_100427.deepProjectionX
  L9_100463 = L9_100463(L6_100460, L8_100462)
  L6_100460 = A0_100454.pos_transform
  L6_100460.Angle = L9_100463
end

function L3_100428.update(A0_100464, A1_100465, A2_100466)
  L3_100428.baseclass.update(A0_100464, A1_100465, A2_100466)
  local L6_100469 = L3_100428.baseclass.update
  L6_100469 = A0_100464.move
  L6_100469(A0_100464, A1_100465)
  local L5_100468 = A0_100464
end

function L3_100428.move(A0_100470, A1_100471)
  if A0_100470.fly_time then
    A0_100470.fly_time = A0_100470.fly_time - A1_100471
    A0_100470.position.x = A0_100470.position.x + A0_100470.velocity.x * A1_100471
    local L4_100474 = A0_100470.position, A0_100470.position.y + A0_100470.velocity.y * A1_100471
    L4_100474.y = A0_100470.position.y + A0_100470.velocity.y * A1_100471
    L4_100474 = A0_100470.update_position
    L4_100474(A0_100470)
    L4_100474 = A0_100470.update_velocity
    L4_100474(A0_100470)
    L4_100474 = A0_100470.fly_time
    if L4_100474 <= 0 then
      L4_100474 = A0_100470.position
      L4_100474.x = A0_100470.target.position[1]
      L4_100474 = A0_100470.position
      L4_100474.y = A0_100470.target.position[2] - 60
      L4_100474 = A0_100470.destroy
      L4_100474(A0_100470)
      local L3_100473 = A0_100470
    end
  end
end

function L3_100428.destroy(A0_100475)
  L3_100428.baseclass.destroy(A0_100475, A0_100475.battle)
  if A0_100475.battle.remove_animation_entitys then
    A0_100475.battle:remove_animation_entitys(A0_100475)
    local L3_100478 = A0_100475.battle.remove_animation_entitys
  end
  L3_100478 = A0_100475.skeleton
  if L3_100478 then
    L3_100478 = A0_100475.skeleton
    L3_100478 = L3_100478.controller
    if L3_100478 then
      L3_100478 = A0_100475.skeleton
      L3_100478 = L3_100478.controller
      L3_100478 = L3_100478.Clear
      L3_100478(L3_100478)
      L3_100478 = A0_100475.skeleton
      L3_100478 = L3_100478.controller
      L3_100478.OnEvent = nil
      L3_100478 = A0_100475.skeleton
      L3_100478.controller = nil
    end
  end
  L3_100478 = A0_100475.skeleton
  if L3_100478 then
    L3_100478 = A0_100475.skeleton
    L3_100478 = L3_100478.container
    if L3_100478 then
      L3_100478 = A0_100475.skeleton
      L3_100478 = L3_100478.container
      L3_100478 = L3_100478.Clear
      L3_100478(L3_100478)
      L3_100478 = A0_100475.skeleton
      L3_100478.container = nil
    end
  end
  L3_100478 = A0_100475.skeleton
  if L3_100478 then
    L3_100478 = A0_100475.skeleton
    L3_100478 = L3_100478.object
    if L3_100478 then
      L3_100478 = A0_100475.skeleton
      L3_100478 = L3_100478.object
      L3_100478 = L3_100478.Clear
      L3_100478(L3_100478)
      L3_100478 = A0_100475.skeleton
      L3_100478.object = nil
    end
  end
  L3_100478 = A0_100475.skeleton
  if L3_100478 then
    L3_100478 = A0_100475.skeleton
    L3_100478 = L3_100478.discard
    if L3_100478 then
      L3_100478 = A0_100475.skeleton
      L3_100478 = L3_100478.discard
      L3_100478(L3_100478)
      local L2_100477 = L3_100478
    end
  end
  L3_100478 = {}
  A0_100475.skeleton = L3_100478
end

return L3_100428
