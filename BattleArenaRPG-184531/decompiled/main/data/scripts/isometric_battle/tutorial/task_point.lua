local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = "/images/animations/isometric_tutorial_"
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.root = L2_2
  L2_2 = L2_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.top_root = L2_2
  A0_2.scale = 1
  A0_2.model = A1_2
  A1_2.delegate = A0_2
  L2_2 = A0_2.top_root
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

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.map_effects_container
  if L2_2 then
    L2_2 = A1_2.map_effects_container
    L3_2 = L2_2
    L2_2 = L2_2.AddObject
    L4_2 = A0_2.root
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.scene
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.top_root
  L2_2(L3_2, L4_2)
  A0_2.battle = A1_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.effects
  L2_2 = L2_2.thread
  A0_2._root_thread = L2_2
end

L5_1.put_to_battle = L6_1

function L6_1(A0_2, A1_2)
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
  L3_2 = A0_2.root
  L3_2.Order = 100500
  L4_2 = A0_2
  L3_2 = A0_2.load_animation
  L3_2(L4_2)
  L3_2 = A0_2.root
  L3_2.Visible = false
  L3_2 = A0_2.top_root
  L3_2.Order = 100500
end

L5_1.load_visual = L6_1
L6_1 = {}
L7_1 = {}
L8_1 = -30
L9_1 = 0
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[9] = L7_1
L7_1 = {}
L7_1[10] = -30
L7_1[11] = -30

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.model
  L1_2 = L1_2.art_def
  L1_2 = L1_2.extra_data
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.size_mod
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = A0_2.scale
  L3_2 = L3_2 * L2_2
  L4_2 = A0_2.model
  L4_2 = L4_2.task_id
  L4_2 = L6_1[L4_2]
  if not L4_2 then
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
  end
  L5_2 = {}
  L6_2 = A0_2.model
  L6_2 = L6_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2[1]
  L6_2 = L6_2 + L7_2
  L7_2 = A0_2.model
  L7_2 = L7_2.position
  L7_2 = L7_2[2]
  L8_2 = L4_2[2]
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = L1_1.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.white_ring
  L6_2.def = L7_2
  L6_2.origin = L5_2
  L7_2 = {}
  L8_2 = L3_2
  L9_2 = L3_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.scale = L7_2
  L7_2 = A0_2.root
  L6_2.container = L7_2
  L7_2 = A0_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_effect
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.effect = L7_2
  L8_2 = pairs
  L9_2 = L7_2.animations
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    A0_2.ring_effect = L11_2
  end
  L8_2 = A0_2.model
  L8_2 = L8_2.task_id
  L8_2 = L7_1[L8_2]
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = {}
  L10_2 = A0_2.model
  L10_2 = L10_2.position
  L10_2 = L10_2[1]
  L11_2 = A0_2.model
  L11_2 = L11_2.position
  L11_2 = L11_2[2]
  L11_2 = L11_2 + 250
  L11_2 = L11_2 + L8_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = L3_1.load_skeleton_animation
  L11_2 = {}
  L12_2 = L4_1
  L13_2 = "pointer.nxa"
  L12_2 = L12_2 .. L13_2
  L11_2.skelet = L12_2
  L11_2.scale = 0.7
  L11_2.shared = true
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2._root_thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.top_root
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = L10_2.container
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.top_root
  L12_2 = L11_2
  L11_2 = L11_2.GetTransformModificator
  L11_2 = L11_2(L12_2)
  L11_2.Translate = L9_2
  L12_2 = L10_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "Idle"
  L15_2 = 0
  L12_2(L13_2, L14_2, L15_2)
  A0_2.pointer_effect = L10_2
  L12_2 = A0_2.top_root
  L12_2.Visible = false
end

L5_1.load_animation = L8_1

function L8_1(A0_2)
  local L1_2
end

L5_1.interact = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = A0_2.root
    L2_2.Visible = false
    L2_2 = A0_2.top_root
    L2_2.Visible = false
  else
    L3_2 = A0_2
    L2_2 = A0_2.on_deactivate
    L2_2(L3_2)
  end
end

L5_1.hide = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L1_2.Visible = true
  L1_2 = A0_2.top_root
  L1_2.Visible = true
  L1_2 = A0_2.cm
  L1_2.Alpha = 0
  L2_2 = A0_2
  L1_2 = A0_2.make_visible
  L3_2 = {}
  L3_2.alpha = 1
  L3_2.time = 0.5
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.ring_effect
  L1_2 = L1_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "Start"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.ring_effect
  L1_2 = L1_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Loop"
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.ring_effect
  L1_2 = L1_2._controller
  L1_2.OnEnd = nil
end

L5_1.on_activate = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.ring_effect
  L1_2 = L1_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "End"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.ring_effect
  L1_2 = L1_2._controller
  
  function L2_2()
    local L0_3, L1_3
    L0_3 = A0_2.root
    L0_3.Visible = false
    L0_3 = A0_2.top_root
    L0_3.Visible = false
  end
  
  L1_2.OnEnd = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.make_visible
  L3_2 = {}
  L3_2.alpha = 0
  L3_2.time = 0.5
  L1_2(L2_2, L3_2)
end

L5_1.on_deactivate = L8_1

function L8_1(A0_2, A1_2)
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

L5_1.make_visible = L8_1
return L5_1
