local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.load_table"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.chest"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "map.base_hex_map"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L9_1
L10_1 = L10_1(L11_1)
L10_1.images_prefix = "images/scenes/spaceport/"
L10_1.background_name = "world_batle_land"
L10_1.objects_name = "world_batle_object"
L11_1 = 100
L12_1 = 0.52
L13_1 = "#00eadc"
L14_1 = "#0080dc"
L15_1 = "#FF20FF"

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1._init = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L10_1.present = L16_1

function L16_1(A0_2)
  local L1_2
end

L10_1.set_disabled = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.destroy
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._spaceship_mover
  if L1_2 then
    L1_2 = A0_2._spaceship_mover
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
end

L10_1.destroy = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = map_origin
  if not A1_2 then
    A1_2 = 26
  end
  if not A2_2 then
    A2_2 = 8
  end
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L4_2.Translate = L3_2
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.hscale
  L5_2.ScaleX = L6_2
  L5_2 = 1
  L6_2 = A2_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = 1
    L10_2 = A1_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = A0_2.hex
      L14_2 = L13_2
      L13_2 = L13_2.hex_to_ortho
      L15_2 = L12_2
      L16_2 = L8_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = A0_2.hex
      L15_2 = L14_2
      L14_2 = L14_2.getCorners_ortho_system
      L16_2 = L13_2[1]
      L17_2 = L13_2[2]
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = Sandbox
      L15_2 = L15_2.GeometryBuffer
      L15_2 = L15_2()
      L16_2 = Sandbox
      L16_2 = L16_2.Color
      L17_2 = 0
      L18_2 = 0
      L19_2 = 0
      L20_2 = 1
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L15_2.Color = L16_2
      L16_2 = images
      L16_2 = L16_2.scenes
      L16_2 = L16_2.spaceport
      L16_2 = L16_2.ring
      L15_2.Image = L16_2
      L17_2 = L15_2
      L16_2 = L15_2.BuildContour
      L18_2 = L14_2
      L16_2(L17_2, L18_2)
      L17_2 = L4_2
      L16_2 = L4_2.AddObject
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
      L16_2 = L0_1.new
      L17_2 = {}
      L18_2 = Sandbox
      L18_2 = L18_2.Label
      L18_2 = L18_2()
      L19_2 = fonts
      L19_2 = L19_2.ng_main_10_ns
      L17_2.Font = L19_2
      L19_2 = Sandbox
      L19_2 = L19_2.FontAlign
      L19_2 = L19_2.ALIGN_CENTER
      L17_2.Align = L19_2
      L19_2 = tostring
      L20_2 = background_config
      L21_2 = L20_2
      L20_2 = L20_2.get
      L22_2 = L12_2
      L23_2 = L8_2
      L20_2, L21_2, L22_2, L23_2 = L20_2(L21_2, L22_2, L23_2)
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L17_2.Text = L19_2
      L19_2 = {}
      L20_2 = L13_2[1]
      L21_2 = L13_2[2]
      L19_2[1] = L20_2
      L19_2[2] = L21_2
      L17_2.Pos = L19_2
      L17_2[1] = L18_2
      L16_2 = L16_2(L17_2)
      L18_2 = L4_2
      L17_2 = L4_2.AddObject
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
  end
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L10_1.build_test_grid = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = A0_2._delegate
  L3_2 = L3_2.opponents
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.zones_view
    L6_2 = L6_2[L5_2]
    if L5_2 ~= 0 then
      L7_2 = L6_2.conquered
      if not L7_2 then
        goto lbl_26
      end
    end
    L7_2 = ipairs
    L8_2 = L6_2.points
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L1_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
    ::lbl_26::
  end
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.ortho
    if not L8_2 then
      L8_2 = A0_2.hex
      L9_2 = L8_2
      L8_2 = L8_2.hex_to_ortho
      L10_2 = L7_2[1]
      L10_2 = L10_2 + 1
      L11_2 = L7_2[2]
      L11_2 = L11_2 + 1
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = Sandbox
      L9_2 = L9_2.Vector2f
      L10_2 = L8_2[1]
      L11_2 = L8_2[2]
      L9_2 = L9_2(L10_2, L11_2)
      L7_2.ortho = L9_2
    end
    if L2_2 then
      L8_2 = L7_2.ortho
      L8_2 = L2_2 + L8_2
      if L8_2 then
        goto lbl_55
        L2_2 = L8_2 or L2_2
      end
    end
    L2_2 = L7_2.ortho
    ::lbl_55::
  end
  L3_2 = #L1_2
  L3_2 = 1 / L3_2
  L2_2 = L2_2 * L3_2
  L3_2 = L1_2[1]
  L4_2 = L3_2.ortho
  L4_2 = L4_2 - L2_2
  L5_2 = L4_2
  L4_2 = L4_2.length
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L8_2 ~= 1 then
      L10_2 = L9_2.ortho
      L10_2 = L10_2 - L2_2
      L11_2 = L10_2
      L10_2 = L10_2.length
      L10_2 = L10_2(L11_2)
      if L4_2 > L10_2 then
        L4_2 = L10_2
        L3_2 = L9_2
      end
    end
  end
  L5_2 = L3_2.ortho
  return L5_2
end

L10_1.get_spaceship_pos = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.zones_view
  L1_2 = L1_2[0]
  L1_2 = L1_2.state_cont
  L3_2 = A0_2
  L2_2 = A0_2.get_spaceship_pos
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.Translate
  L5_2 = L2_2 - L4_2
  L6_2 = L5_2
  L5_2 = L5_2.length
  L5_2 = L5_2(L6_2)
  if L5_2 < 1 then
    return
  end
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerTranslate
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L6_2.Begin = L4_2
  L6_2.End = L2_2
  L7_2 = A0_2._spaceship_mover
  if not L7_2 then
    L7_2 = Sandbox
    L7_2 = L7_2.Processor
    L7_2 = L7_2()
  end
  L7_2.Controller = L6_2
  L8_2 = L11_1
  L8_2 = L5_2 / L8_2
  L7_2.Time = L8_2
  L9_2 = L7_2
  L8_2 = L7_2.Start
  L8_2(L9_2)
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  A0_2._spaceship_mover = L7_2
end

L10_1.move_spaceship = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.chest
  if not L3_2 then
    L3_2 = L8_1
    L3_2 = L3_2()
    A1_2.chest = L3_2
  end
  L3_2 = A1_2.object_ctr
  L4_2 = L7_1.play_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/scenes/spaceport/platform.nxa"
  L5_2.scale = 1
  L5_2.mix = 0
  L5_2.container = L3_2
  L6_2 = A0_2.thread
  L5_2.thread = L6_2
  L5_2.dnt_remove = true
  L6_2 = {}
  L7_2 = "Loop"
  L6_2[1] = L7_2
  L5_2.play = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.chest
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L8_2 = L5_2
  L7_2 = L5_2.load
  L9_2 = {}
  L10_2 = A0_2.thread
  L9_2.thread = L10_2
  L10_2 = A2_2.type
  L9_2.type = L10_2
  L10_2 = L12_1
  L9_2.scale = L10_2
  L9_2.container = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = Sandbox
  L7_2 = L7_2.modules
  L7_2 = L7_2.spine
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = math
    L8_2 = L8_2.pi
    L8_2 = -L8_2
    L8_2 = L8_2 * 0.5
    L7_2.Angle = L8_2
  else
    L8_2 = L6_2
    L7_2 = L6_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = math
    L8_2 = L8_2.pi
    L8_2 = L8_2 * 0.5
    L7_2.Angle = L8_2
  end
  L7_2 = L4_2.object
  L8_2 = L7_2
  L7_2 = L7_2.SetAttachement
  L9_2 = "chest"
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  A1_2.chest = L5_2
  L8_2 = L5_2
  L7_2 = L5_2.play
  L9_2 = "chest_ready"
  L10_2 = true
  L7_2(L8_2, L9_2, L10_2)
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.thread
    if L1_3 then
      L1_3 = A0_3.thread
      L2_3 = L1_3
      L1_3 = L1_3.RemoveThread
      L3_3 = A0_3.controller
      L1_3(L2_3, L3_3)
    end
    L1_3 = A0_3.container
    if L1_3 then
      L1_3 = A0_3.container
      L2_3 = L1_3
      L1_3 = L1_3.RemoveFromScene
      L1_3(L2_3)
    end
    L1_3 = L5_2
    L2_3 = L1_3
    L1_3 = L1_3.destroy
    L1_3(L2_3)
  end
  
  L4_2.stop = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L5_2
    L3_3 = L2_3
    L2_3 = L2_3.check_touch
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L4_2.check_touch = L7_2
  return L4_2
end

L10_1.load_chest_animation = L16_1
L16_1 = Sandbox
L16_1 = L16_1.Color
L17_1 = L14_1
L16_1 = L16_1(L17_1)
L17_1 = Sandbox
L17_1 = L17_1.Color
L18_1 = L13_1
L17_1 = L17_1(L18_1)
L18_1 = Sandbox
L18_1 = L18_1.Color
L19_1 = L15_1
L18_1 = L18_1(L19_1)

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = false
  L3_2 = A0_2._delegate
  L3_2 = L3_2.opponents
  L3_2 = #L3_2
  L4_2 = A1_2.id
  L3_2 = L3_2 - L4_2
  L4_2 = A1_2.id
  L5_2 = A0_2._delegate
  L6_2 = L5_2
  L5_2 = L5_2.check_state
  L7_2 = L4_2
  L8_2 = L1_1.hex_state
  L8_2 = L8_2.conquered
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    A1_2.conquered = true
    L2_2 = true
    L3_2 = L3_2 + 1000
    L5_2 = A1_2.object_ctr
    L6_2 = L5_2
    L5_2 = L5_2.Clear
    L5_2(L6_2)
    L5_2 = A1_2.grid
    L6_2 = L16_1
    L5_2.Color = L6_2
    L5_2 = A1_2.skeleton
    if L5_2 then
      L5_2 = A1_2.skeleton
      L6_2 = L5_2
      L5_2 = L5_2.stop
      L5_2(L6_2)
      A1_2.skeleton = nil
    end
  else
    L5_2 = A0_2._delegate
    L6_2 = L5_2
    L5_2 = L5_2.check_state
    L7_2 = L4_2
    L8_2 = L1_1.hex_state
    L8_2 = L8_2.reward_ready
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L2_2 = true
      A1_2.reward_ready = true
      L5_2 = A1_2.grid
      L6_2 = L17_1
      L5_2.Color = L6_2
      L5_2 = A1_2.skeleton
      if L5_2 then
        L5_2 = A1_2.skeleton
        L6_2 = L5_2
        L5_2 = L5_2.stop
        L5_2(L6_2)
        A1_2.skeleton = nil
      end
      L5_2 = L5_1.instance
      L6_2 = L5_2
      L5_2 = L5_2.server_time
      L5_2 = L5_2(L6_2)
      L6_2 = L5_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.user
      L6_2 = L6_2.spaceport
      L7_2 = L6_2
      L6_2 = L6_2.get_chest
      L8_2 = L4_2
      L9_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = A0_2
      L7_2 = A0_2.load_chest_animation
      L9_2 = A1_2
      L10_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      A1_2.skeleton = L7_2
      L7_2 = A1_2.object_ctr
      L7_2.Alpha = 1
    else
      L5_2 = A0_2._delegate
      L6_2 = L5_2
      L5_2 = L5_2.opponent_available
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = A1_2.skeleton
        if L5_2 then
          L5_2 = A1_2.skeleton
          L6_2 = L5_2
          L5_2 = L5_2.stop
          L5_2(L6_2)
          A1_2.skeleton = nil
        end
        L5_2 = L7_1.play_skeleton_animation
        L6_2 = {}
        L6_2.skelet = "/images/scenes/spaceport/flag.nxa"
        L6_2.scale = 1
        L6_2.mix = 0
        L7_2 = A1_2.object_ctr
        L6_2.container = L7_2
        L7_2 = A0_2.thread
        L6_2.thread = L7_2
        L6_2.dnt_remove = true
        L7_2 = {}
        L8_2 = "Loop"
        L7_2[1] = L8_2
        L6_2.play = L7_2
        L5_2 = L5_2(L6_2)
        A1_2.skeleton = L5_2
        L2_2 = true
        L5_2 = force
        if L5_2 then
          L5_2 = A1_2.grid
          L5_2.Alpha = 1
          L5_2 = A1_2.mask
          L5_2.Alpha = 1
          L5_2 = A1_2.object_ctr
          L5_2.Alpha = 1
        else
          L5_2 = A1_2.grid
          L5_2 = L5_2.Alpha
          L5_2 = L5_2 < 0.5
          A1_2.need_show = L5_2
          L5_2 = A1_2.object_ctr
          L6_2 = A1_2.grid
          L6_2 = L6_2.Alpha
          L5_2.Alpha = L6_2
        end
      else
        L5_2 = A1_2.skeleton
        if L5_2 then
          L5_2 = A1_2.skeleton
          L6_2 = L5_2
          L5_2 = L5_2.stop
          L5_2(L6_2)
          A1_2.skeleton = nil
        end
        L5_2 = A1_2.object_ctr
        L6_2 = L5_2
        L5_2 = L5_2.Clear
        L5_2(L6_2)
        L5_2 = A1_2.grid
        L5_2.Alpha = 0
        L5_2 = A1_2.object_ctr
        L5_2.Alpha = 0
      end
    end
  end
  if L2_2 then
    L5_2 = A0_2.native_map
    L6_2 = L5_2
    L5_2 = L5_2.clear_zone
    L7_2 = A1_2.id
    L5_2(L6_2, L7_2)
  else
    L5_2 = A1_2.mask
    L5_2.Alpha = 0
  end
  L5_2 = A1_2.conquered
  if L5_2 then
    L5_2 = A0_2.native_map
    L6_2 = L5_2
    L5_2 = L5_2.set_conquered
    L7_2 = A1_2.id
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = A0_2.native_map
    L6_2 = L5_2
    L5_2 = L5_2.set_conquered
    L7_2 = A1_2.id
    L8_2 = A1_2.id
    L5_2(L6_2, L7_2, L8_2)
  end
  A1_2.order = L3_2
  L5_2 = A1_2.grid
  L5_2.Order = L3_2
end

L10_1.update_zone = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update_colours
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.move_spaceship
  L2_2(L3_2)
end

L10_1.update_colours = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.chest
  if L3_2 then
    L3_2 = A1_2.skeleton
    if L3_2 then
      L3_2 = A1_2.skeleton
      L4_2 = L3_2
      L3_2 = L3_2.check_touch
      L5_2 = A2_2
      L3_2 = L3_2(L4_2, L5_2)
    end
  end
  return L3_2
end

L10_1.check_zone_touch = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.zones_view
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.chest
  return L3_2
end

L10_1.get_chest = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.build_grid
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.zones_view
  L1_2 = L1_2[0]
  L2_2 = L1_2.grid
  L3_2 = L14_1
  L2_2.Color = L3_2
  L2_2 = ipairs
  L3_2 = A0_2.zones_view
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    if L7_2 ~= 0 then
      L7_2 = L6_2.reward_ready
      if not L7_2 then
        L7_2 = L6_2.grid
        L8_2 = L15_1
        L7_2.Color = L8_2
      end
    end
  end
  L2_2 = L7_1.play_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/scenes/spaceport/spaceship.nxa"
  L3_2.scale = 1
  L3_2.mix = 0
  L4_2 = L1_2.state_cont
  L3_2.container = L4_2
  L4_2 = A0_2.thread
  L3_2.thread = L4_2
  L3_2.dnt_remove = true
  L4_2 = {}
  L5_2 = "Loop"
  L4_2[1] = L5_2
  L3_2.play = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.skeleton = L2_2
end

L10_1.build_grid = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = A0_2.zones_view
  L2_2 = L2_2[0]
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_spaceship_pos
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.objects_c
    L5_2 = L4_2
    L4_2 = L4_2.LocalToGlobal
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2._container
    L6_2 = L5_2
    L5_2 = L5_2.GlobalToLocal
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.x
    L6_2 = A0_2.bounds
    L1_2 = L5_2 - L6_2
  end
  L3_2 = A0_2.scale
  L1_2 = L1_2 * L3_2
  L3_2 = {}
  L4_2 = A0_2._container
  L4_2 = L4_2.ViewSize
  L4_2 = L4_2.w
  L4_2 = L4_2 / 2
  L4_2 = L1_2 - L4_2
  L3_2.x = L4_2
  L3_2.y = 0
  return L3_2
end

L10_1.get_default_scroll_pos = L19_1
return L10_1
