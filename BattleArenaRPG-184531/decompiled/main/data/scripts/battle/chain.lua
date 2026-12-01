local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.entity"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.projectile"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L5_1 = Sandbox
L5_1 = L5_1.Vector2f

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2.battle
  L2_2(L3_2, L4_2)
  A0_2.model = A1_2
  L2_2 = A1_2.target
  A0_2.target = L2_2
  L2_2 = A1_2.skill_def
  L2_2 = L2_2.chain_effect
  L3_2 = nil
  L4_2 = string
  L4_2 = L4_2.match
  L5_2 = L2_2
  L6_2 = "^animation_"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/effect/"
    L7_2 = L2_2
    L8_2 = ".nxi"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L7_2 = false
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
  end
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerClip
  L6_2 = L6_2()
  L7_2 = {}
  L8_2 = 0
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L5_2.Rect = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2.container_clip = L4_2
  L4_2 = A1_2.battle
  L4_2 = L4_2.tick
  A0_2.tick = L4_2
  L4_2 = A0_2.container_clip
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2.root
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.container_clip
  A0_2.root = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  A0_2.pos_transform = L4_2
  if L3_2 then
    L4_2 = L0_1.new
    L5_2 = {}
    L6_2 = Sandbox
    L6_2 = L6_2.Sprite
    L6_2 = L6_2()
    L5_2.Image = L3_2
    L7_2 = Sandbox
    L7_2 = L7_2.Vector2f
    L8_2 = 0
    L9_2 = L3_2.Height
    L9_2 = -L9_2
    L9_2 = L9_2 / 2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.Pos = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.AddObject
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    A0_2.scale = 1
    L5_2 = A1_2.skill_def
    L5_2 = L5_2.chain_length
    A0_2.length = L5_2
    L5_2 = A1_2.skill_def
    L5_2 = L5_2.chain_y_scale
    if not L5_2 then
      L5_2 = 1
    end
    A0_2.chain_y_scale = L5_2
  else
    L4_2 = L2_2
    L6_2 = A0_2
    L5_2 = A0_2.load_skeleton
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.skeleton = L5_2
    L5_2 = A0_2.skeleton
    L5_2 = L5_2.controller
    L6_2 = A0_2.skeleton
    L7_2 = L6_2
    L6_2 = L6_2.has_animation
    L8_2 = "Start"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.StartAnimation
      L8_2 = "Start"
      L9_2 = 1
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A0_2.skeleton
      L7_2 = L6_2
      L6_2 = L6_2.has_animation
      L8_2 = "Loop"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.AddAnimation
        L8_2 = "Loop"
        L9_2 = 0
        L6_2(L7_2, L8_2, L9_2)
      end
    else
      L7_2 = L5_2
      L6_2 = L5_2.StartAnimation
      L8_2 = "Loop"
      L9_2 = 0
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = L1_1.default_skelet_scale
    A0_2.scale = L6_2
    L6_2 = A0_2.pos_transform
    L7_2 = A0_2.scale
    L6_2.Scale = L7_2
  end
  L4_2 = A1_2.jumps_remaining
  L5_2 = A1_2.skill_def
  L5_2 = L5_2.chain_jumps
  L5_2 = L5_2 - 1
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.setup_launch_point
    L4_2(L5_2)
  else
    L4_2 = A1_2.source
    L6_2 = L4_2
    L5_2 = L4_2.get_runtime_scale
    L5_2, L6_2 = L5_2(L6_2)
    L7_2 = L4_2.delegate
    L7_2 = L7_2.pos_transform
    L7_2 = L7_2.Translate
    L8_2 = L4_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.get_slot_pos
    L10_2 = "effects_centre"
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L4_2
    L9_2 = L4_2.get_unit_scale
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 * L9_2
    L7_2 = L7_2 + L8_2
    A0_2.startPos = L7_2
  end
  L4_2 = A0_2.pos_transform
  L5_2 = A0_2.startPos
  L4_2.Translate = L5_2
end

L4_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.destroy
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.destroy = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.model
  L1_2 = L1_2.launch_point
  L1_2 = L1_2[1]
  L2_2 = L1_2[1]
  L3_2 = A0_2.model
  L3_2 = L3_2.launch_point
  L3_2 = L3_2[2]
  L4_2 = A0_2.model
  L4_2 = L4_2.caster
  L5_2 = L4_2.delegate
  L5_2 = L5_2.scale_x_updater
  L5_2 = L5_2.current
  L6_2 = L4_2.delegate
  L6_2 = L6_2.scale_y_updater
  L6_2 = L6_2.current
  L7_2 = {}
  L8_2 = L2_2 * L5_2
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L8_2 = L8_2 + L9_2
  L9_2 = L1_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = L1_1
  L9_2 = L8_2
  L8_2 = L8_2.transform_world
  L10_2 = L7_2
  L11_2 = L3_2 * L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  A0_2.startPos = L8_2
end

L4_1.setup_launch_point = L6_1

function L6_1(A0_2, A1_2)
end

L4_1.move = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.model
  L2_2 = L2_2.terminated
  A0_2.is_terminated = L2_2
  L2_2 = A0_2.model
  L2_2 = L2_2.caster
  L2_2 = L2_2.frozen_model
  if not L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.terminated
    if not L2_2 then
      goto lbl_20
    end
  end
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = 0
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  do return end
  ::lbl_20::
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.target
  L4_2 = L2_2
  L3_2 = L2_2.get_runtime_scale
  L3_2, L4_2 = L3_2(L4_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_unit_scale
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.delegate
  L7_2 = L6_2
  L6_2 = L6_2.get_slot_pos
  L8_2 = "effects_centre"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.x
  L7_2 = L7_2 * L5_2
  L6_2.x = L7_2
  L7_2 = L6_2.y
  L7_2 = L7_2 * L5_2
  L6_2.y = L7_2
  L7_2 = L6_2.x
  L8_2 = L2_2.delegate
  L8_2 = L8_2.pos_transform
  L8_2 = L8_2.TranslateX
  L7_2 = L7_2 + L8_2
  L6_2.x = L7_2
  L7_2 = L6_2.y
  L8_2 = L2_2.delegate
  L8_2 = L8_2.pos_transform
  L8_2 = L8_2.TranslateY
  L7_2 = L7_2 + L8_2
  L6_2.y = L7_2
  L7_2 = A0_2.model
  L7_2 = L7_2.jumps_remaining
  L8_2 = A0_2.model
  L8_2 = L8_2.skill_def
  L8_2 = L8_2.chain_jumps
  L8_2 = L8_2 - 1
  if L7_2 == L8_2 then
    L8_2 = A0_2
    L7_2 = A0_2.setup_launch_point
    L7_2(L8_2)
  end
  L7_2 = A0_2.startPos
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L7_2.x
  L10_2 = L6_2.x
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = math
  L9_2 = L9_2.abs
  L10_2 = L7_2.x
  L11_2 = L6_2.x
  L10_2 = L10_2 - L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L7_2.y
  L12_2 = L6_2.y
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = math
  L11_2 = L11_2.abs
  L12_2 = L7_2.y
  L13_2 = L6_2.y
  L12_2 = L12_2 - L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.length
  if L12_2 then
    L12_2 = A0_2.length
    if L12_2 ~= 0 then
      L12_2 = A0_2.pos_transform
      L13_2 = A0_2.chain_y_scale
      L12_2.ScaleY = L13_2
      L12_2 = A0_2.pos_transform
      L13_2 = A0_2.length
      L13_2 = L9_2 / L13_2
      L12_2.ScaleX = L13_2
    end
  end
  L12_2 = L7_2.x
  L13_2 = L6_2.x
  if L12_2 < L13_2 then
    L12_2 = A0_2.container_clip
    L13_2 = {}
    L14_2 = L8_2 - 200
    L15_2 = L10_2 - 100
    L16_2 = L9_2 + 200
    L17_2 = L11_2 + 200
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L13_2[3] = L16_2
    L13_2[4] = L17_2
    L12_2.Rect = L13_2
  else
    L12_2 = A0_2.container_clip
    L13_2 = {}
    L14_2 = L8_2
    L15_2 = L10_2 - 100
    L16_2 = L9_2 + 200
    L17_2 = L11_2 + 200
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L13_2[3] = L16_2
    L13_2[4] = L17_2
    L12_2.Rect = L13_2
  end
  L12_2 = math
  L12_2 = L12_2.atan2
  L13_2 = L6_2.y
  L14_2 = L7_2.y
  L13_2 = L13_2 - L14_2
  L14_2 = L6_2.x
  L15_2 = L7_2.x
  L14_2 = L14_2 - L15_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.pos_transform
  L13_2.Angle = L12_2
  L13_2 = A0_2.pos_transform
  L13_2.Translate = L7_2
  L13_2 = A0_2.skeleton
  if L13_2 then
    L13_2 = A0_2.skeleton
    L13_2 = L13_2.controller
    L13_2 = L13_2.IsComplete
    if L13_2 then
      A0_2.is_terminated = true
    end
  end
  L13_2 = A0_2.root
  L14_2 = A0_2.model
  L14_2 = L14_2.source
  L14_2 = L14_2.position
  L14_2 = L14_2[2]
  L13_2.Order = L14_2
end

L4_1.update = L6_1
return L4_1
