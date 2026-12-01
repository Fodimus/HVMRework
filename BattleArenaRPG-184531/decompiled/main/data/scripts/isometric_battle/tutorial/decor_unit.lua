local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = "isometric_battle.tutorial.unit"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = L3_1.get_slot_pos
L4_1.get_slot_pos = L5_1
L5_1 = L3_1.show_tutor_popup
L4_1.show_tutor_popup = L5_1
L5_1 = L2_1.make_visible
L4_1.make_visible = L5_1
L5_1 = L2_1.start_animation
L4_1.start_animation = L5_1
L5_1 = L2_1.add_animation
L4_1.add_animation = L5_1
L5_1 = L3_1.play_skill_cast_snd
L4_1.play_skill_cast_snd = L5_1
L5_1 = L2_1.create_busy
L4_1.create_busy = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Vector2f
L6_1 = battle
L6_1 = L6_1.HeroContainer
if L6_1 then
  L6_1 = battle
  L6_1 = L6_1.HeroContainer
  L4_1.container_class = L6_1
else
  L6_1 = Sandbox
  L6_1 = L6_1.ContainerShader
  L4_1.container_class = L6_1
end
L6_1 = Sandbox
L6_1 = L6_1.ContainerShader
L4_1.skeleton_container = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = battle
  L3_2 = L3_2.HeroContainer
  if L3_2 then
    L3_2 = A0_2.object_container
    L3_2.ctx = A0_2
  end
  A0_2.delegate = A0_2
  A0_2.config = A1_2
  L3_2 = A1_2.position
  A0_2.position = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.initialize
  L3_2(L4_2)
end

L4_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  A0_2.skeleton = L1_2
  L1_2 = A0_2.config
  L1_2 = L1_2.skelet
  A0_2.skelet_name = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.load_skeleton
  L3_2 = A0_2.skelet_name
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skeleton = L1_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "Idle"
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.Update
  L3_2 = 0
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skeleton
  L2_2 = {}
  L1_2.colors_stack = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  A0_2.cm = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.ControllerAlpha
  L2_2 = A0_2.cm
  L1_2 = L1_2(L2_2)
  A0_2.alpha_ctr = L1_2
  L1_2 = L0_1.new
  L2_2 = {}
  L3_2 = Sandbox
  L3_2 = L3_2.Processor
  L3_2 = L3_2()
  L4_2 = A0_2.alpha_ctr
  L2_2.Controller = L4_2
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  A0_2.alpha_pr = L1_2
  A0_2.dir = 0
  L1_2 = A0_2.config
  L1_2 = L1_2.scale
  A0_2.scale = L1_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.transform
  L1_2.Scale = 1
  L1_2 = A0_2.object_transform
  L2_2 = A0_2.scale
  L1_2.Scale = L2_2
  L1_2 = A0_2.config
  L1_2 = L1_2.origin
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.transform
    L2_2 = L5_1
    L3_2 = A0_2.config
    L3_2 = L3_2.origin
    L3_2 = L3_2[1]
    L3_2 = -L3_2
    L4_2 = A0_2.config
    L4_2 = L4_2.origin
    L4_2 = L4_2[2]
    L4_2 = -L4_2
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.Translate = L2_2
  end
  L1_2 = A0_2.config
  L1_2 = L1_2.inverted
  if L1_2 then
    L1_2 = A0_2.object_transform
    L2_2 = A0_2.object_transform
    L2_2 = L2_2.Scale
    L2_2 = -L2_2
    L1_2.ScaleX = L2_2
  end
end

L4_1.initialize = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_slot_pos
  L3_2 = "effects_top"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_unit_scale
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.x
  L3_2 = L3_2 * L2_2
  L1_2.x = L3_2
  return L1_2
end

L4_1.get_speech_pos = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.scale
  return L1_2
end

L4_1.get_unit_scale = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = battle
  L3_2 = L3_2.HeroContainer
  if L3_2 then
    L3_2 = A0_2.object_container
    L4_2 = L3_2
    L3_2 = L3_2.Update
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.busy_indicator
    if L3_2 then
      L3_2 = A0_2.object_container
      L3_2 = L3_2.IsReady
      if L3_2 then
        L3_2 = A0_2.busy_indicator
        L4_2 = L3_2
        L3_2 = L3_2.release
        L3_2(L4_2)
        A0_2.busy_indicator = nil
      end
    end
  end
end

L4_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.busy_indicator
  if L2_2 then
    L2_2 = A0_2.busy_indicator
    L3_2 = L2_2
    L2_2 = L2_2.release
    L2_2(L3_2)
    A0_2.busy_indicator = nil
  end
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.destroy
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.remove_unit
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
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
end

L4_1.destroy = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.controller
    if L1_2 then
      L1_2 = A0_2.skeleton
      L1_2 = L1_2.controller
      
      function L2_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.play_skill_cast_snd
        L3_3 = A0_2.skelet_name
        L1_3(L2_3, L3_3)
      end
      
      L1_2.OnEvent = L2_2
    end
  end
end

L4_1.mute_sound = L6_1
return L4_1
