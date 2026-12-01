local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.entity"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L4_1 = Sandbox
L4_1 = L4_1.Vector2f

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2.skill
  L4_2 = L4_2.unit
  L4_2 = L4_2.battle
  L2_2(L3_2, L4_2)
  A0_2.model = A1_2
  L2_2 = nil
  L3_2 = string
  L3_2 = L3_2.match
  L4_2 = A1_2.skill
  L4_2 = L4_2.def
  L4_2 = L4_2.tile_art
  L5_2 = "^animation_"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/effect/"
    L6_2 = A1_2.skill
    L6_2 = L6_2.def
    L6_2 = L6_2.tile_art
    L7_2 = ".nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L6_2 = false
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L3_2
    if L2_2 then
      L3_2 = L2_2.Texture
      if L3_2 then
        L3_2 = L2_2.Texture
        L3_2.Filtered = true
      end
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  A0_2.pos_transform = L3_2
  if L2_2 then
    L3_2 = L0_1.new
    L4_2 = {}
    L5_2 = Sandbox
    L5_2 = L5_2.Sprite
    L5_2 = L5_2()
    L4_2.Image = L2_2
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = L2_2.Width
    L7_2 = -L7_2
    L8_2 = L2_2.Height
    L8_2 = -L8_2
    L8_2 = L8_2 / 2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.Pos = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.object_container
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.skill
    L4_2 = L4_2.def
    L4_2 = L4_2.scale
    if not L4_2 then
      L4_2 = 1
    end
    A0_2.scale = L4_2
  else
    L3_2 = A1_2.skill
    L3_2 = L3_2.def
    L3_2 = L3_2.tile_art
    L5_2 = A0_2
    L4_2 = A0_2.load_skeleton
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.skeleton = L4_2
    L4_2 = A0_2.skeleton
    L5_2 = L4_2
    L4_2 = L4_2.has_animation
    L6_2 = "Start"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = A0_2.skeleton
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.StartAnimation
      L6_2 = "Start"
      L7_2 = 1
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A0_2.skeleton
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.AddAnimation
      L6_2 = "Loop"
      L7_2 = 0
      L4_2(L5_2, L6_2, L7_2)
    else
      L4_2 = A0_2.skeleton
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.StartAnimation
      L6_2 = "Loop"
      L7_2 = 0
      L4_2(L5_2, L6_2, L7_2)
    end
    L4_2 = A1_2.skill
    L4_2 = L4_2.def
    L4_2 = L4_2.scale
    if not L4_2 then
      L4_2 = L1_1.default_skelet_scale
    end
    A0_2.object_scale = L4_2
    L4_2 = A0_2.object_transform
    L5_2 = A0_2.object_scale
    L4_2.Scale = L5_2
  end
  L3_2 = L4_1
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = A1_2.position
  L5_2 = L5_2[2]
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.position = L3_2
  L3_2 = L4_1
  L4_2 = A1_2.velocity
  L4_2 = L4_2[1]
  L5_2 = A1_2.velocity
  L5_2 = L5_2[2]
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.velocity = L3_2
  L3_2 = A1_2.height
  A0_2.height = L3_2
  L3_2 = A0_2.model
  L3_2 = L3_2.z_speed
  A0_2.z_speed = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_position
  L3_2(L4_2)
  L3_2 = A1_2.skill
  L3_2 = L3_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.tick
  A0_2.tick = L3_2
end

L3_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.destroy
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.destroy = L5_1

function L5_1(A0_2, A1_2)
end

L3_1.move = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.model
  L2_2 = L2_2.terminated
  A0_2.is_terminated = L2_2
  L2_2 = A0_2.model
  L2_2 = L2_2.frozen_model
  if not L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.terminated
    if not L2_2 then
      goto lbl_19
    end
  end
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = 0
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  do return end
  ::lbl_19::
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.model
  L2_2 = L2_2.skill
  L2_2 = L2_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.tick
  L3_2 = A0_2.pos_transform
  L4_2 = A0_2.scale
  L3_2.Scale = L4_2
  L3_2 = A0_2.tick
  if L3_2 == L2_2 then
    L3_2 = A0_2.position
    L4_2 = A0_2.position
    L4_2 = L4_2.x
    L5_2 = A0_2.velocity
    L5_2 = L5_2.x
    L5_2 = L5_2 * A1_2
    L4_2 = L4_2 + L5_2
    L3_2.x = L4_2
    L3_2 = A0_2.position
    L4_2 = A0_2.position
    L4_2 = L4_2.y
    L5_2 = A0_2.velocity
    L5_2 = L5_2.y
    L5_2 = L5_2 * A1_2
    L4_2 = L4_2 + L5_2
    L3_2.y = L4_2
    L3_2 = A0_2.height
    L4_2 = A0_2.z_speed
    L4_2 = L4_2 * A1_2
    L3_2 = L3_2 + L4_2
    A0_2.height = L3_2
    L3_2 = A0_2.z_speed
    L4_2 = A0_2.model
    L4_2 = L4_2.tile_gravity
    L4_2 = L4_2 * A1_2
    L3_2 = L3_2 + L4_2
    A0_2.z_speed = L3_2
  else
    L3_2 = L4_1
    L4_2 = A0_2.model
    L4_2 = L4_2.position
    L4_2 = L4_2[1]
    L5_2 = A0_2.model
    L5_2 = L5_2.position
    L5_2 = L5_2[2]
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.position = L3_2
    L3_2 = L4_1
    L4_2 = A0_2.model
    L4_2 = L4_2.velocity
    L4_2 = L4_2[1]
    L5_2 = A0_2.model
    L5_2 = L5_2.velocity
    L5_2 = L5_2[2]
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.velocity = L3_2
    L3_2 = A0_2.model
    L3_2 = L3_2.height
    A0_2.height = L3_2
    L3_2 = A0_2.model
    L3_2 = L3_2.z_speed
    A0_2.z_speed = L3_2
  end
  A0_2.tick = L2_2
  L3_2 = A0_2.root
  L4_2 = A0_2.position
  L4_2 = L4_2.y
  L3_2.Order = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.set_dir
  L5_2 = A0_2.velocity
  L5_2 = L5_2.x
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_position
  L3_2(L4_2)
  L3_2 = A0_2.z_speed
  L4_2 = math
  L4_2 = L4_2.atan2
  L5_2 = -L3_2
  L6_2 = A0_2.velocity
  L6_2 = L6_2.y
  L7_2 = L1_1.deepProjectionY
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 + L6_2
  L6_2 = A0_2.velocity
  L6_2 = L6_2.x
  L7_2 = A0_2.velocity
  L7_2 = L7_2.y
  L8_2 = L1_1.deepProjectionX
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 + L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.pos_transform
  L6_2 = L0_1.iif
  L7_2 = A0_2.velocity
  L7_2 = L7_2.x
  L7_2 = L7_2 < 0
  L8_2 = math
  L8_2 = L8_2.pi
  L9_2 = 0
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L6_2 = L4_2 + L6_2
  L5_2.Angle = L6_2
end

L3_1.update = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.model
  L3_2 = L3_2.frozen_model
  if not L3_2 then
    L3_2 = A0_2.model
    L3_2 = L3_2.terminated
    if not L3_2 then
      goto lbl_11
    end
  end
  do return end
  goto lbl_21
  ::lbl_11::
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = A1_2
  L6_2 = L0_1.iif
  L7_2 = A2_2
  L8_2 = 0
  L9_2 = 1
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  ::lbl_21::
end

L3_1.start_animation = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.AddAnimation
  L5_2 = A1_2
  L6_2 = L0_1.iif
  L7_2 = A2_2
  L8_2 = 0
  L9_2 = 1
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end

L3_1.add_animation = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.data
  L4_2 = L3_2
  L3_2 = L3_2.SetMix
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = 0
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.data
  L4_2 = L3_2
  L3_2 = L3_2.SetMix
  L5_2 = A2_2
  L6_2 = A1_2
  L7_2 = 0
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L3_1.delete_mix = L5_1
return L3_1
