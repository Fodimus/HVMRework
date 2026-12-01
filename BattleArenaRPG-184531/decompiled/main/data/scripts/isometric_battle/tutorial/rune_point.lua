local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  A0_2.root = L2_2
  L2_2 = L2_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = -50
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.effect_root = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.effect_root
  L2_2(L3_2, L4_2)
  A0_2.scale = 1
  A0_2.model = A1_2
  A1_2.delegate = A0_2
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

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.map_effects_container
  if L2_2 then
    L2_2 = A1_2.map_effects_container
    L3_2 = L2_2
    L2_2 = L2_2.AddObject
    L4_2 = A0_2.root
    L2_2(L3_2, L4_2)
  end
  A0_2.battle = A1_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.effects
  L2_2 = L2_2.thread
  A0_2._root_thread = L2_2
end

L4_1.put_to_battle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2.scale
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 1
  ::lbl_7::
  A0_2.scale = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.load_animation
  L3_2(L4_2)
end

L4_1.load_visual = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.scale
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.transform_world
  L4_2 = A0_2.model
  L4_2 = L4_2.position
  L5_2 = 0
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L1_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/isometric_tutorial_quest_rune.nxa"
  L4_2.shared = true
  L4_2.scale = L1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._root_thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.effect_root
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2.container
  L4_2(L5_2, L6_2)
  A0_2.skeleton = L3_2
  L4_2 = A0_2.effect_root
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L4_2.Translate = L2_2
end

L4_1.load_animation = L5_1
L5_1 = {}
L5_1.battle = "Loop"
L5_1.active = "Loop"
L5_1.complete = "Idle"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1[A1_2]
  if not L2_2 then
    L2_2 = "Idle"
  end
  L3_2 = A0_2.skeleton
  if not L3_2 then
    return
  end
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = L2_2
  L6_2 = 0
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.update_state = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
  L2_2 = A0_2.alpha_pr
  L3_2 = L2_2
  L2_2 = L2_2.Stop
  L2_2(L3_2)
  L2_2 = A0_2.alpha_pr
  L3_2 = L2_2
  L2_2 = L2_2.Start
  L2_2(L3_2)
  L2_2 = A0_2._root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.alpha_pr
  L2_2(L3_2, L4_2)
end

L4_1.make_visible = L6_1
return L4_1
