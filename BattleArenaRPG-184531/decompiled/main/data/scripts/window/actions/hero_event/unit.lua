local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.entity"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.unit_effects"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "battle.unit"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)
L9_1 = battle
L9_1 = L9_1.HeroContainer
if L9_1 then
  L9_1 = battle
  L9_1 = L9_1.HeroContainer
  L8_1.container_class = L9_1
else
  L9_1 = Sandbox
  L9_1 = L9_1.ContainerShader
  L8_1.container_class = L9_1
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L8_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  L4_2 = battle
  L4_2 = L4_2.HeroContainer
  if L4_2 then
    L4_2 = A0_2.object_container
    L4_2.ctx = A0_2
  end
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = A1_2.active_skin
  if L5_2 then
    L5_2 = A1_2.active_skin
    if 0 < L5_2 then
      L5_2 = A1_2.active_skin
      A0_2.active_skin = L5_2
      L5_2 = L1_1.skins
      L5_2 = L5_2.by_id
      L6_2 = A1_2.active_skin
      L5_2 = L5_2[L6_2]
      if L5_2 then
        L6_2 = L5_2.skelet
        L7_2 = L4_2.skelet
        if L6_2 ~= L7_2 then
          L6_2 = L0_1.wraptable
          L7_2 = L4_2
          L8_2 = {}
          L9_2 = L5_2.skelet
          L8_2.skelet = L9_2
          L6_2 = L6_2(L7_2, L8_2)
          L4_2 = L6_2
        end
      end
  end
  else
    L5_2 = L1_1.units_additional_appearance
    L5_2 = L5_2.by_unit_id
    L6_2 = L4_2.id
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L6_2 = L5_1.instance
      L7_2 = L6_2
      L6_2 = L6_2.server_time
      L6_2 = L6_2(L7_2)
      L7_2 = L1_1
      L8_2 = L7_2
      L7_2 = L7_2.get_unit_skelet
      L9_2 = L4_2.id
      L10_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if L7_2 then
        L8_2 = L4_2.skelet
        if L7_2 ~= L8_2 then
          L8_2 = L0_1.wraptable
          L9_2 = L4_2
          L10_2 = {}
          L10_2.skelet = L7_2
          L8_2 = L8_2(L9_2, L10_2)
          L4_2 = L8_2
        end
      end
    end
  end
  A0_2._idx = A3_2
  A0_2.def = L4_2
  A0_2.scene = A2_2
  L6_2 = A0_2
  L5_2 = A0_2.initialize
  L5_2(L6_2)
  A0_2.proto = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  A0_2.skeleton = L1_2
  L1_2 = A0_2.def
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
  L1_2 = L3_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.effects = L1_2
  A0_2.dir = 0
  L1_2 = A0_2.skeleton
  L3_2 = A0_2
  L2_2 = A0_2.get_skelet_scale
  L2_2 = L2_2(L3_2)
  L1_2.scale = L2_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.transform
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.scale
  L1_2.Scale = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_unit_scale
  L1_2 = L1_2(L2_2)
  A0_2.scale = L1_2
  L1_2 = A0_2.pos_transform
  L2_2 = A0_2.scale
  L1_2.Scale = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_start_pos
  L1_2 = L1_2(L2_2)
  A0_2._start_pos = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.set_pos
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L2_2.Order = 0
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.velocity = L2_2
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

L8_1.initialize = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.get_unit_scale
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_animations_info
  L4_2 = A0_2.skelet_name
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.scale
  L2_2 = L2_2 * L1_2
  return L2_2
end

L8_1.get_skelet_scale = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  return L1_2
end

L8_1.get_unit_scale = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.get_start_unit_pos
  L3_2 = A0_2._idx
  return L1_2(L2_2, L3_2)
end

L8_1.get_start_pos = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.AddObject
  L4_2 = A0_2.root
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update
  L4_2 = 0
  L2_2(L3_2, L4_2)
end

L8_1.put_to_scene = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.effects
  L2_2 = L1_2
  L1_2 = L1_2.destroy
  L1_2(L2_2)
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.controller
    if L1_2 then
      L1_2 = A0_2.skeleton
      L1_2 = L1_2.controller
      L2_2 = L1_2
      L1_2 = L1_2.Clear
      L1_2(L2_2)
      L1_2 = A0_2.skeleton
      L1_2.controller = nil
    end
  end
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.container
    if L1_2 then
      L1_2 = A0_2.skeleton
      L1_2 = L1_2.container
      L2_2 = L1_2
      L1_2 = L1_2.Clear
      L1_2(L2_2)
      L1_2 = A0_2.skeleton
      L1_2.container = nil
    end
  end
  L1_2 = {}
  A0_2.skeleton = L1_2
end

L8_1.destroy = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.destroy
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.object_container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
end

L8_1.discard = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
end

L8_1.start_animation = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L8_1.add_animation = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.effects
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = battle
  L2_2 = L2_2.HeroContainer
  if L2_2 then
    L2_2 = A0_2.object_container
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.busy_indicator
    if L2_2 then
      L2_2 = A0_2.object_container
      L2_2 = L2_2.IsReady
      if L2_2 then
        L2_2 = A0_2.busy_indicator
        L2_2 = L2_2.container
        L3_2 = L2_2
        L2_2 = L2_2.RemoveFromScene
        L2_2(L3_2)
        L2_2 = A0_2.busy_indicator
        L2_2 = L2_2.controller
        L3_2 = L2_2
        L2_2 = L2_2.Clear
        L2_2(L3_2)
        L2_2 = A0_2.busy_indicator
        L3_2 = L2_2
        L2_2 = L2_2.release
        L2_2(L3_2)
        A0_2.busy_indicator = nil
      end
    end
  end
end

L8_1.update = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.start_animation
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L6_1.animated_busy_indicator
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L8_1.do_action = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
  L2_2 = A1_2.thread
  if not L2_2 then
    L2_2 = A0_2.thread
  end
  L4_2 = L2_2
  L3_2 = L2_2.AddThread
  L5_2 = A0_2.alpha_pr
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.end_function
  if L3_2 then
    L3_2 = A0_2.alpha_pr
    L4_2 = A1_2.end_function
    L3_2.OnEnd = L4_2
  end
end

L8_1.make_visible = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.transform
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.transform
  L2_2 = L2_2.ScaleX
  L2_2 = -L2_2
  L1_2.ScaleX = L2_2
end

L8_1.inverse = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.position
  L2_2 = L2_2.x
  L3_2 = A0_2.velocity
  L3_2 = L3_2[1]
  L3_2 = L3_2 * A1_2
  L2_2 = L2_2 + L3_2
  L3_2 = A0_2.position
  L3_2 = L3_2.y
  L4_2 = A0_2.velocity
  L4_2 = L4_2[2]
  L4_2 = L4_2 * A1_2
  L3_2 = L3_2 + L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_pos
  L6_2 = {}
  L7_2 = L2_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_order
  L4_2(L5_2)
end

L8_1.move = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L1_2.name = "/images/scenes/dungeon/map/portal_anim.nxa"
  L1_2.slot = "effects_bottom"
  L1_2.z = 0
  L1_2.scale = 0.05
  L2_2 = {}
  L3_2 = {}
  L3_2.name = "portal_anim"
  L4_2 = {}
  L3_2.animations = L4_2
  L2_2.def = L3_2
  L2_2.external = true
  L3_2 = {}
  L4_2 = 0.5
  L5_2 = 0.5
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.scale = L3_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2.def
  L4_2 = L4_2.animations
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.play_effect
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L8_1.add_portal_anim = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = A1_2.scale
  if L3_2 then
    L3_2 = A1_2.scale
    L3_2 = L3_2[1]
    if L3_2 then
      goto lbl_10
    end
  end
  L3_2 = 1
  ::lbl_10::
  L2_2[1] = L3_2
  L3_2 = A1_2.scale
  if L3_2 then
    L3_2 = A1_2.scale
    L3_2 = L3_2[2]
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = 1
  ::lbl_19::
  L2_2[2] = L3_2
  L3_2 = A0_2.effects
  L4_2 = L3_2
  L3_2 = L3_2.add
  L5_2 = A1_2.def
  L6_2 = L2_2
  L7_2 = A1_2.external
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

L8_1.play_effect = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.get_unit_scale
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.play_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/animations/hero_loading.nxa"
  L4_2 = 0.15 * L1_2
  L3_2.scale = L4_2
  L4_2 = {}
  L5_2 = "Idle"
  L4_2[1] = L5_2
  L3_2.play = L4_2
  L4_2 = A0_2.thread
  if not L4_2 then
    L4_2 = application
    L4_2 = L4_2.thread
  end
  L3_2.thread = L4_2
  L3_2.dnt_remove = true
  L2_2 = L2_2(L3_2)
  A0_2.busy_indicator = L2_2
  A0_2.busy_indicator_action = "Idle"
  L3_2 = L6_1.attach_load_bar
  L4_2 = L2_2
  L5_2 = A0_2.thread
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.container
  return L3_2
end

L8_1.create_busy = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.make_visible
  L4_2 = {}
  L4_2.alpha = 0
  L4_2.time = 0.5
  L4_2.thread = A1_2
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.destroy
    L2_3 = nil
    L0_3(L1_3, L2_3)
  end
  
  L4_2.end_function = L5_2
  L2_2(L3_2, L4_2)
end

L8_1.disapear = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = L1_1.effects
  L2_2 = L2_2.by_name
  L2_2 = L2_2.heal_plus
  L1_2.def = L2_2
  L1_2.external = true
  L3_2 = A0_2
  L2_2 = A0_2.play_effect
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L8_1.show_protect = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.position
  L1_2 = L1_2.y
  L2_2 = 0
  if L1_2 <= -150 then
    L2_2 = 1
  elseif L1_2 <= -140 then
    L2_2 = 2
  elseif L1_2 <= -130 then
    L2_2 = 4
  elseif L1_2 <= -110 then
    L2_2 = 5
  elseif L1_2 <= -100 then
    L2_2 = 6
  elseif L1_2 <= -60 then
    L2_2 = 6
  elseif L1_2 <= -20 then
    L2_2 = 8
  elseif L1_2 <= -10 then
    L2_2 = 9
  elseif L1_2 <= 0 then
    L2_2 = 11
  elseif L1_2 <= 20 then
    L2_2 = 12
  elseif L1_2 <= 30 then
    L2_2 = 13
  elseif L1_2 <= 80 then
    L2_2 = 13
  elseif L1_2 <= 110 then
    L2_2 = 15
  elseif L1_2 <= 120 then
    L2_2 = 16
  elseif L1_2 <= 130 then
    L2_2 = 18
  elseif L1_2 <= 150 then
    L2_2 = 19
  else
    L2_2 = 20
  end
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  while 1 <= L3_2 do
    L3_2 = L3_2 * 0.1
  end
  L4_2 = A0_2.root
  L5_2 = L2_2 + L3_2
  L4_2.Order = L5_2
end

L8_1.update_order = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  L5_2 = A0_2.position
  L5_2 = L5_2.x
  L6_2 = A0_2.position
  L6_2 = L6_2.y
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2[1]
  L6_2 = L4_2[1]
  L5_2 = L5_2 - L6_2
  L6_2 = A1_2[2]
  L7_2 = L4_2[2]
  L6_2 = L6_2 - L7_2
  L7_2 = A0_2.move_target
  if L7_2 then
    L7_2 = A0_2.move_target
    if L7_2 == A2_2 then
      L7_2 = nil
      return L7_2
    end
  end
  L7_2 = A0_2.scene
  L7_2 = L7_2._roads
  L8_2 = L7_2
  L7_2 = L7_2.get_road_way_config
  L9_2 = A0_2._start_pos
  L10_2 = A1_2
  L11_2 = A2_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  A0_2.move_target = A2_2
  L9_2 = A0_2.walk_thread
  if L9_2 then
    L9_2 = A0_2.thread
    L10_2 = L9_2
    L9_2 = L9_2.RemoveThread
    L11_2 = A0_2.walk_thread
    L9_2(L10_2, L11_2)
    A0_2.walk_thread = nil
    L9_2 = A0_2.skeleton
    L9_2 = L9_2.controller
    L10_2 = L9_2
    L9_2 = L9_2.StartAnimation
    L11_2 = "Idle"
    L12_2 = true
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = {}
    L10_2 = 0
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    A0_2.velocity = L9_2
    L9_2 = A0_2.cm
    L9_2.Alpha = 1
  end
  L9_2 = L4_2[1]
  L10_2 = A0_2._start_pos
  L10_2 = L10_2[1]
  L9_2 = L9_2 ~= L10_2
  if A3_2 then
    L9_2 = false
  end
  L10_2 = Sandbox
  L10_2 = L10_2.LuaThread
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = L9_2
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.add_portal_anim
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.make_visible
      L2_3 = {}
      L2_3.alpha = 0
      L2_3.time = 0.5
      L0_3(L1_3, L2_3)
      L0_3 = L0_1.pause
      L1_3 = 0.5
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.set_pos
      L2_3 = A0_2._start_pos
      L0_3(L1_3, L2_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_order
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.make_visible
      L2_3 = {}
      L2_3.alpha = 1
      L2_3.time = 0.5
      L0_3(L1_3, L2_3)
      L0_3 = L0_1.pause
      L1_3 = 0.5
      L0_3(L1_3)
      L0_3 = {}
      L1_3 = A0_2.position
      L1_3 = L1_3.x
      L2_3 = A0_2.position
      L2_3 = L2_3.y
      L0_3[1] = L1_3
      L0_3[2] = L2_3
      L4_2 = L0_3
      L0_3 = A1_2[1]
      L1_3 = L4_2[1]
      L0_3 = L0_3 - L1_3
      L1_3 = A1_2[2]
      L2_3 = L4_2[2]
      L1_3 = L1_3 - L2_3
      L6_2 = L1_3
      L5_2 = L0_3
    end
    L0_3 = A0_2.skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.StartAnimation
    L2_3 = "Move"
    L3_3 = true
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.create_move_config
    L2_3 = L7_2
    L3_3 = L8_2
    L4_3 = L4_2
    L5_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
    L1_3 = ipairs
    L2_3 = L0_3
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.velocity
      A0_2.velocity = L6_3
      L6_3 = L5_3.to
      L6_3 = L6_3[1]
      L7_3 = L5_3.from
      L7_3 = L7_3[1]
      L6_3 = L6_3 - L7_3
      while 0 < L6_3 do
        L7_3 = coroutine
        L7_3 = L7_3.yield
        L7_3 = L7_3()
        L8_3 = A0_2
        L9_3 = L8_3
        L8_3 = L8_3.move
        L10_3 = L7_3
        L8_3(L9_3, L10_3)
        L8_3 = L5_3.to
        L8_3 = L8_3[1]
        L9_3 = A0_2.position
        L9_3 = L9_3.x
        L6_3 = L8_3 - L9_3
      end
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.set_pos
      L9_3 = L5_3.to
      L7_3(L8_3, L9_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.set_pos
    L3_3 = A1_2
    L1_3(L2_3, L3_3)
    L1_3 = A0_2.skeleton
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "Idle"
    L4_3 = true
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = {}
    L2_3 = 0
    L3_3 = 0
    L1_3[1] = L2_3
    L1_3[2] = L3_3
    A0_2.velocity = L1_3
    A0_2.walk_thread = nil
  end
  
  L10_2 = L10_2(L11_2)
  A0_2.walk_thread = L10_2
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  L12_2 = A0_2.walk_thread
  L10_2(L11_2, L12_2)
  L10_2 = true
  L11_2 = L9_2
  return L10_2, L11_2
end

L8_1.move_to_point = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.add_portal_anim
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.make_visible
  L3_2 = {}
  L3_2.alpha = 0
  L3_2.time = 0.5
  L1_2(L2_2, L3_2)
end

L8_1.hide_with_teleport = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.make_visible
  L3_2 = {}
  L3_2.alpha = 1
  L3_2.time = 0.5
  L1_2(L2_2, L3_2)
end

L8_1.show_from_teleport = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L5_2 = {}
  L6_2 = A4_2[1]
  L7_2 = A3_2[1]
  L6_2 = L6_2 - L7_2
  L7_2 = A4_2[2]
  L8_2 = A3_2[2]
  L7_2 = L7_2 - L8_2
  L8_2 = {}
  L9_2 = A4_2[1]
  L10_2 = A4_2[2]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = nil
  L10_2 = 1
  L11_2 = 20
  L12_2 = A0_2.proto
  L12_2 = L12_2.unit_type
  L13_2 = L7_1.unit_type
  L13_2 = L13_2.pet
  if L12_2 ~= L13_2 then
    L12_2 = A0_2.scene
    L12_2 = L12_2.get_units_start_pos
    L12_2 = L12_2()
    L13_2 = A0_2.scene
    L14_2 = L13_2
    L13_2 = L13_2.get_start_unit_offset
    L15_2 = A0_2._idx
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L12_2[1]
    L14_2 = L14_2[2]
    L15_2 = L13_2[2]
    L14_2 = L14_2 - L15_2
    if L14_2 ~= 0 then
      if 0 < L14_2 then
        L14_2 = L14_2 - 2
      else
        L14_2 = L14_2 + 2
      end
      L15_2 = {}
      L16_2 = A3_2[1]
      L16_2 = L16_2 + L11_2
      L17_2 = A3_2[2]
      L17_2 = L17_2 + L14_2
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L16_2 = 0.2
      L17_2 = {}
      L17_2.from = A3_2
      L17_2.to = L15_2
      L18_2 = {}
      L19_2 = L11_2 / L16_2
      L20_2 = L14_2 / L16_2
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L17_2.velocity = L18_2
      L5_2[L10_2] = L17_2
      L9_2 = -L14_2
      L10_2 = L10_2 + 1
      L17_2 = {}
      L18_2 = A4_2[1]
      L18_2 = L18_2 - L11_2
      L19_2 = A4_2[2]
      L19_2 = L19_2 + L14_2
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L8_2 = L17_2
      L17_2 = L8_2[1]
      L18_2 = L15_2[1]
      L17_2 = L17_2 - L18_2
      L18_2 = L8_2[2]
      L19_2 = L15_2[2]
      L7_2 = L18_2 - L19_2
      L6_2 = L17_2
    end
  end
  L12_2 = ipairs
  L13_2 = A1_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = {}
    L18_2 = L6_2
    L19_2 = 0
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L18_2 = L16_2.to
    L18_2 = L18_2[1]
    L19_2 = A2_2[1]
    L18_2 = L18_2 + L19_2
    L19_2 = L8_2[1]
    if L18_2 > L19_2 then
      L18_2 = L8_2[1]
    end
    L19_2 = L10_2 - 1
    L19_2 = L5_2[L19_2]
    if L19_2 then
      L20_2 = L19_2.to
      if L20_2 then
        goto lbl_95
      end
    end
    L20_2 = A3_2
    ::lbl_95::
    L21_2 = L20_2[2]
    L22_2 = L16_2.from
    L22_2 = L22_2[2]
    L23_2 = L16_2.to
    L23_2 = L23_2[2]
    if L22_2 ~= L23_2 then
      L21_2 = L8_2[2]
      L22_2 = L20_2[1]
      L22_2 = L18_2 - L22_2
      L23_2 = L17_2[1]
      if L23_2 ~= 0 then
        L23_2 = L17_2[1]
        L23_2 = L22_2 / L23_2
        if L23_2 then
          goto lbl_113
        end
      end
      L23_2 = 0.5
      ::lbl_113::
      L24_2 = A0_2.position
      L24_2 = L24_2.y
      L24_2 = L21_2 - L24_2
      L24_2 = L24_2 / L23_2
      L17_2[2] = L24_2
    end
    L22_2 = L20_2[1]
    if L18_2 > L22_2 then
      L22_2 = {}
      L22_2.from = L20_2
      L23_2 = {}
      L24_2 = L18_2
      L25_2 = L21_2
      L23_2[1] = L24_2
      L23_2[2] = L25_2
      L22_2.to = L23_2
      L22_2.velocity = L17_2
      L5_2[L10_2] = L22_2
      L10_2 = L10_2 + 1
    end
  end
  if L9_2 then
    L12_2 = L10_2 - 1
    L12_2 = L5_2[L12_2]
    L13_2 = 0.2
    L14_2 = A4_2[1]
    L15_2 = L12_2.to
    L15_2 = L15_2[1]
    L14_2 = L14_2 - L15_2
    L15_2 = A4_2[2]
    L16_2 = L12_2.to
    L16_2 = L16_2[2]
    L7_2 = L15_2 - L16_2
    L6_2 = L14_2
    L14_2 = {}
    L15_2 = L12_2.to
    L14_2.from = L15_2
    L14_2.to = A4_2
    L15_2 = {}
    L16_2 = L6_2 / L13_2
    L17_2 = L7_2 / L13_2
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L14_2.velocity = L15_2
    L5_2[L10_2] = L14_2
  end
  return L5_2
end

L8_1.create_move_config = L9_1
return L8_1
