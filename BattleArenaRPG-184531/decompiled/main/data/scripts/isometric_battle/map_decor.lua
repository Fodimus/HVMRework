local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.entity"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.unit_effects"
L5_1 = L5_1(L6_1)
L6_1 = Sandbox
L6_1 = L6_1.Vector2f
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = L2_1.play_effect
L7_1.play_effect = L8_1
L8_1 = L2_1.apply_shader
L7_1.apply_shader = L8_1
L8_1 = L2_1.start_animation
L7_1.start_animation = L8_1
L8_1 = L2_1.add_animation
L7_1.add_animation = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A1_2.delegate = A0_2
  A0_2.model = A1_2
  L2_2 = A0_2.model
  L2_2 = L2_2.art_def
  A0_2.def = L2_2
  L2_2 = L5_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.effects = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.GetColorModificator
  L2_2 = L2_2(L3_2)
  A0_2.cm = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ControllerAlpha
  L3_2 = A0_2.cm
  L2_2 = L2_2(L3_2)
  A0_2.alpha_ctr = L2_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.Processor
  L4_2 = L4_2()
  L5_2 = A0_2.alpha_ctr
  L3_2.Controller = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.alpha_pr = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = A1_2.scale
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 1
  ::lbl_7::
  A0_2.scale = L2_2
  L3_2 = A0_2.model
  L3_2 = L3_2.position
  L5_2 = A0_2
  L4_2 = A0_2.set_pos
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_animation
  L4_2(L5_2)
  L4_2 = A0_2.model
  L4_2 = L4_2.interacted
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.interact
    L4_2(L5_2)
  end
  L4_2 = A0_2.object_transform
  L4_2.Scale = L2_2
  L4_2 = A0_2.def
  L4_2 = L4_2.mirror
  if L4_2 then
    L4_2 = A0_2.object_transform
    L5_2 = A0_2.object_transform
    L5_2 = L5_2.ScaleX
    L5_2 = -L5_2
    L4_2.ScaleX = L5_2
  end
  L4_2 = A0_2.root
  L5_2 = L3_2[2]
  L4_2.Order = L5_2
end

L7_1.load_visual = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.def
  L1_2 = L1_2.animation
  if L1_2 then
    L1_2 = L4_1.create_delayed_container
    L2_2 = {}
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.pos = L3_2
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.def
    L2_2 = L2_2.animation_scale
    if not L2_2 then
      L2_2 = 1
    end
    L3_2 = L3_1.load_skeleton_animation
    L4_2 = {}
    L5_2 = A0_2.animation_prefix
    if not L5_2 then
      L5_2 = "/images/animations/isometric_"
    end
    L6_2 = A0_2.def
    L6_2 = L6_2.animation
    L7_2 = ".nxa"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2.skelet = L5_2
    L4_2.scale = L2_2
    L4_2.shared = true
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    L6_2 = L3_2.controller
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.transform
    L5_2 = L6_1
    L6_2 = A0_2.def
    L6_2 = L6_2.origin
    L6_2 = L6_2[1]
    L6_2 = -L6_2
    L7_2 = A0_2.def
    L7_2 = L7_2.origin
    L7_2 = L7_2[2]
    L7_2 = -L7_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.Translate = L5_2
    L5_2 = L1_2
    L4_2 = L1_2.AddObject
    L6_2 = L3_2.container
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.object_container
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = L1_2
    L4_2(L5_2, L6_2)
    A0_2.skeleton = L3_2
    L4_2 = L3_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = "Loop"
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
  else
    L1_2 = application
    L1_2 = L1_2.resources
    L2_2 = L1_2
    L1_2 = L1_2.GetDelayedImage
    L3_2 = A0_2.image_prefix
    if not L3_2 then
      L3_2 = "gamedata/art/depths_chaos/isometric/common/"
    end
    L4_2 = A0_2.def
    L4_2 = L4_2.visual
    L5_2 = ".nxi"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L4_1.create_delayed_container
    L3_2 = {}
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.pos = L4_2
    L3_2.scale = 0.5
    L2_2 = L2_2(L3_2)
    L3_2 = L0_1.new
    L4_2 = {}
    L5_2 = Sandbox
    L5_2 = L5_2.Sprite
    L5_2 = L5_2()
    L4_2.Image = L1_2
    L6_2 = {}
    L7_2 = A0_2.def
    L7_2 = L7_2.origin
    L7_2 = L7_2[1]
    L7_2 = -L7_2
    L8_2 = A0_2.def
    L8_2 = L8_2.origin
    L8_2 = L8_2[2]
    L8_2 = -L8_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.Pos = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.AddObject
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.object_container
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = L2_2
    L4_2(L5_2, L6_2)
  end
end

L7_1.load_animation = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = "/images/animations/isometric_"
  L2_2 = A0_2.def
  L2_2 = L2_2.animation
  L3_2 = ".nxa"
  L1_2 = L1_2 .. L2_2 .. L3_2
  return L1_2
end

L7_1.get_animation_name = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L2_2 = L1_2
    L1_2 = L1_2.has_animation
    L3_2 = "Diactivate"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.start_animation
      L3_2 = "Diactivate"
      L1_2(L2_2, L3_2)
      L2_2 = A0_2
      L1_2 = A0_2.add_animation
      L3_2 = "Loop_diactivated"
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.start_animation
      L3_2 = "Loop_diactivated"
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    end
  end
end

L7_1.interact = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.effects
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.is_dead
  if L2_2 then
    return
  end
  A0_2.is_dead = true
  L3_2 = A0_2
  L2_2 = A0_2.disapear
  L4_2 = A0_2.thread
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_dead = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.make_visible
  L5_2 = {}
  L5_2.alpha = 0
  L5_2.time = 0.5
  L5_2.thread = A1_2
  L5_2.pause = A2_2
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.destroy
    L2_3 = A0_2.battle
    L0_3(L1_3, L2_3)
  end
  
  L5_2.end_function = L6_2
  L3_2(L4_2, L5_2)
end

L7_1.disapear = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.alpha_ctr
  L3_2 = A0_2.cm
  L3_2 = L3_2.Alpha
  L2_2.Begin = L3_2
  L2_2 = A0_2.alpha_ctr
  L3_2 = A1_2.alpha
  L2_2.End = L3_2
  L2_2 = A0_2.alpha_pr
  L3_2 = A1_2.time
  L2_2.Time = L3_2
  L2_2 = A1_2.thread
  if not L2_2 then
    L2_2 = A0_2.thread
  end
  L3_2 = L0_1.call_delayed
  L4_2 = L2_2
  L5_2 = A1_2.pause
  if not L5_2 then
    L5_2 = 0
  end
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.alpha_pr
    L1_3 = L0_3
    L0_3 = L0_3.Stop
    L0_3(L1_3)
    L0_3 = A0_2.alpha_pr
    L1_3 = L0_3
    L0_3 = L0_3.Start
    L0_3(L1_3)
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    L2_3 = A0_2.alpha_pr
    L0_3(L1_3, L2_3)
  end
  
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.end_function
  if L3_2 then
    L3_2 = A0_2.alpha_pr
    L4_2 = A1_2.end_function
    L3_2.OnEnd = L4_2
  end
end

L7_1.make_visible = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.destroy
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.effects
  L3_2 = L2_2
  L2_2 = L2_2.destroy
  L2_2(L3_2)
  L2_2 = A0_2.timer_container
  if L2_2 then
    L2_2 = A0_2.timer_container
    L3_2 = L2_2
    L2_2 = L2_2.RemoveFromScene
    L2_2(L3_2)
    L2_2 = A0_2.timer_container
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.controller
    if L2_2 then
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.Clear
      L2_2(L3_2)
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.controller
      L2_2.OnEvent = nil
      L2_2 = A0_2.skeleton
      L2_2.controller = nil
    end
  end
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.container
    if L2_2 then
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.container
      L3_2 = L2_2
      L2_2 = L2_2.Clear
      L2_2(L3_2)
      L2_2 = A0_2.skeleton
      L2_2.container = nil
    end
  end
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.object
    if L2_2 then
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.object
      L3_2 = L2_2
      L2_2 = L2_2.Clear
      L2_2(L3_2)
      L2_2 = A0_2.skeleton
      L2_2.object = nil
    end
  end
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.discard
    if L2_2 then
      L2_2 = A0_2.skeleton
      L3_2 = L2_2
      L2_2 = L2_2.discard
      L2_2(L3_2)
    end
  end
  L2_2 = {}
  A0_2.skeleton = L2_2
  L2_2 = A0_2.alpha_pr
  if L2_2 then
    L2_2 = A0_2.alpha_pr
    L2_2.OnEnd = nil
  end
  L2_2 = A0_2.object_container
  if L2_2 then
    L2_2 = A0_2.object_container
    L3_2 = L2_2
    L2_2 = L2_2.RemoveFromScene
    L2_2(L3_2)
    L2_2 = A0_2.object_container
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
end

L7_1.destroy = L8_1
return L7_1
