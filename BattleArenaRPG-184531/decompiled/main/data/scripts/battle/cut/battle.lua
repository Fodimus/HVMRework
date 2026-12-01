local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.background"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.cut.unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.cut.effect"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.cut.camera"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "battle.cut.paralax"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "battle.cut.object"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.engine"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "battle.effects_stack"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "battle.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "battle.cut.battle_model"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  A0_2._config = A1_2
  L4_2 = L14_1
  L4_2 = L4_2()
  A0_2.model = L4_2
  A0_2._battle_scale = 1
  A0_2.ui_scale = 1
  L4_2 = {}
  L4_2.width = 1024
  L4_2.height = 768
  A0_2.size = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_scene
  L4_2(L5_2)
  A0_2.thread = A3_2
  L5_2 = A0_2
  L4_2 = A0_2.create_background
  L4_2(L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  A0_2.camera_container = L4_2
  L4_2 = L5_1
  L5_2 = A0_2.camera_container
  L6_2 = A0_2.background
  L6_2 = L6_2.Width
  L7_2 = A0_2.background
  L7_2 = L7_2.Height
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2._camera = L4_2
  L4_2 = L6_1
  L4_2 = L4_2()
  A0_2._paralax = L4_2
  L4_2 = {}
  A0_2.units = L4_2
  L4_2 = {}
  A0_2.projectiles = L4_2
  L4_2 = {}
  A0_2.animation_effects = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  A0_2.scene = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  A0_2.ui_scene = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L4_2.Order = 200
  A0_2.root_ui = L4_2
  L5_2 = A0_2.background_container
  L5_2.Order = 0
  L5_2 = A0_2.container
  L5_2.Order = 100
  L5_2 = A0_2.camera_container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.background_container
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.camera_container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.container
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.scene
  L5_2(L6_2, L7_2)
  L5_2 = L11_1
  L6_2 = A0_2.scene
  L5_2 = L5_2(L6_2)
  A0_2.effects = L5_2
  L5_2 = L12_1.Popups
  L6_2 = A0_2.effects
  L6_2 = L6_2.thread
  L7_2 = Sandbox
  L7_2 = L7_2.Container
  L7_2 = L7_2()
  L8_2 = A0_2.inverted
  L9_2 = A0_2.ui_scale
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.popups = L5_2
  L5_2 = A0_2.popups
  L5_2 = L5_2.container
  L5_2.Order = 1000
  L5_2 = A0_2.ui_scene
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.popups
  L7_2 = L7_2.container
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.camera_container
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.camera_container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.root_ui
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root_ui
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.ui_scene
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = A0_2.background_container
  L5_2.bg = L6_2
  L6_2 = A0_2.root_ui
  L5_2.ui = L6_2
  L6_2 = A0_2.camera_container
  L5_2.camera = L6_2
  L6_2 = A0_2._paralax
  L7_2 = L6_2
  L6_2 = L6_2.load
  L8_2 = L5_2
  L9_2 = A1_2.paralax
  L6_2(L7_2, L8_2, L9_2)
  A0_2._layers = L5_2
  L7_2 = A0_2
  L6_2 = A0_2.setup_root_scale
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_ui_scale
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3
    while true do
      L0_3 = A0_2.destroyed
      if L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3 = L0_3()
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
    end
  end
  
  A0_2.main_thread = L7_2
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = A0_2.main_thread
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.scene
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  A0_2.scene_tr = L7_2
  L7_2 = A0_2.background_container
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  A0_2.background_tr = L7_2
  L7_2 = A0_2.camera_container
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  A0_2.camera_tr = L7_2
  L7_2 = {}
  A0_2._objects = L7_2
  L7_2 = ipairs
  L8_2 = A1_2.objects
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L7_1
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L14_2 = L12_2
    L13_2 = L12_2.put_to_battle
    L15_2 = L5_2
    L16_2 = A0_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = A0_2._objects
    L14_2 = L11_2.name
    L13_2[L14_2] = L12_2
  end
  L7_2 = A0_2.camera_container
  L8_2 = Sandbox
  L8_2 = L8_2.Color
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0
  L12_2 = 1
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L7_2.Color = L8_2
  L7_2 = A0_2.model
  L7_2.delegate = A0_2
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2._camera
  return L1_2
end

L15_1.get_camera = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.load
  L3_2 = A0_2.background
  L4_2 = A0_2._config
  L4_2 = L4_2.background
  L1_2(L2_2, L3_2, L4_2)
end

L15_1.load_background = L16_1

function L16_1(A0_2, ...)
  local L1_2
end

L15_1.update_next_button_pos = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L15_1.setup_root_scale = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root_ui
  L2_2 = L1_2
  L1_2 = L1_2.SetTransformModificator
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L15_1.setup_ui_scale = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._camera
  if L1_2 then
    L1_2 = A0_2._camera
    L2_2 = L1_2
    L1_2 = L1_2.setup_background_scale
    L1_2(L2_2)
  end
end

L15_1.setup_background_scale = L16_1

function L16_1(A0_2, ...)
  local L1_2
end

L15_1.start = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = L8_1.units
  L2_2 = L2_2.by_id
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.name
    if L6_2 == A0_2 then
      return L5_2
    end
  end
  L1_2 = nil
  return L1_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = assert
  L4_2 = L16_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = "not found unit "
  L6_2 = tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.units
  L6_2 = L4_2.model
  L6_2 = L6_2.unit_id
  L5_2[L6_2] = L4_2
  L6_2 = L4_2
  L5_2 = L4_2.put_to_battle
  L7_2 = A0_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L15_1.add_unit = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L15_1.need_fade_unit = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.model
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.active
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.is_battle_mode
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.process_tick
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.process_units
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_effects
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_animation_effects
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._camera
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._paralax
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A0_2._camera
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.bg_fader
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.background_container
  L3_2 = A0_2.bg_fader
  L3_2 = L3_2.current
  L3_2 = L3_2 ~= 0
  L2_2.Enabled = L3_2
end

L15_1.update = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 1
  while true do
    L3_2 = A0_2.animation_effects
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      break
    end
    L5_2 = L3_2
    L4_2 = L3_2.update
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.terminated
    if L4_2 then
      L4_2 = table
      L4_2 = L4_2.remove
      L5_2 = A0_2.animation_effects
      L6_2 = L2_2
      L4_2(L5_2, L6_2)
      L5_2 = L3_2
      L4_2 = L3_2.destroy
      L6_2 = A0_2
      L4_2(L5_2, L6_2)
    else
      L2_2 = L2_2 + 1
    end
  end
end

L15_1.process_animation_effects = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.animation_effects
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.put_to_battle
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L15_1.add_animation = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._camera
  L4_2 = L3_2
  L3_2 = L3_2.move
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._camera
  return L3_2
end

L15_1.move_camera = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = {}
  L4_2.unit = A1_2
  L5_2 = A0_2.camera_container
  L4_2.camera_container = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_3.unit
    L2_3 = L1_3
    L1_3 = L1_3.get_speech_pos
    L1_3 = L1_3(L2_3)
    L2_3 = A3_2
    if L2_3 then
      L2_3 = L1_3.x
      L3_3 = A3_2[1]
      L2_3 = L2_3 + L3_3
      L1_3.x = L2_3
      L2_3 = L1_3.y
      L3_3 = A3_2[2]
      L2_3 = L2_3 + L3_3
      L1_3.y = L2_3
    end
    L2_3 = A0_3.unit
    L2_3 = L2_3.root
    L3_3 = L2_3
    L2_3 = L2_3.LocalToGlobal
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_3.camera_container
    L4_3 = L3_3
    L3_3 = L3_3.GlobalToLocal
    L5_3 = L2_3
    return L3_3(L4_3, L5_3)
  end
  
  L4_2.get_pos = L5_2
  L5_2 = A0_2._camera
  L6_2 = L5_2
  L5_2 = L5_2.set_target
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2._camera
  return L5_2
end

L15_1.set_unit_focus = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.root
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Translate = L4_2
end

L15_1.set_camera_offset = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.background
  if not L1_2 then
    L1_2 = os
    L1_2 = L1_2.timems
    L1_2 = L1_2()
    L2_2 = L2_1
    L3_2 = L2_2
    L2_2 = L2_2.create
    L2_2 = L2_2(L3_2)
    L2_2.Fullscreen = false
    A0_2.background = L2_2
    L3_2 = Sandbox
    L3_2 = L3_2.ContainerShader
    L3_2 = L3_2()
    A0_2.background_container = L3_2
    L3_2 = A0_2.background_container
    L4_2 = shaders
    L4_2 = L4_2.fade
    L5_2 = L4_2
    L4_2 = L4_2.Clone
    L4_2 = L4_2(L5_2)
    L3_2.Shader = L4_2
    L3_2 = A0_2.background_container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.load_background
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.setup_background_scale
    L3_2(L4_2)
    L3_2 = A0_2.background_container
    L3_2 = L3_2.Shader
    L4_2 = L3_2
    L3_2 = L3_2.GetFloatUniform
    L5_2 = "fade"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.background_container
    L4_2 = L4_2.Shader
    L5_2 = L4_2
    L4_2 = L4_2.GetFloatUniform
    L6_2 = "highligt"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.Value = 0
    L4_2 = A0_2.background_container
    L4_2 = L4_2.Shader
    L5_2 = L4_2
    L4_2 = L4_2.GetColorUniform
    L6_2 = "fadeColor"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Sandbox
    L5_2 = L5_2.Color
    L6_2 = 0
    L7_2 = 0
    L8_2 = 0
    L9_2 = 0
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L4_2.Value = L5_2
    L4_2 = L13_1.updater
    L5_2 = L3_2
    L6_2 = "Value"
    L7_2 = 2
    L8_2 = 0
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    A0_2.bg_fader = L4_2
    L4_2 = A0_2.background_container
    L4_2.Enabled = false
    L4_2 = A0_2.bg_fader
    L4_2.fade_use_count = 0
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "bg load time:"
    L6_2 = os
    L6_2 = L6_2.timems
    L6_2 = L6_2()
    L6_2 = L6_2 - L1_2
    L4_2(L5_2, L6_2)
  end
end

L15_1.create_background = L17_1

function L17_1(A0_2, A1_2)
end

L15_1.on_unit_die = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.fade
    L6_2(L7_2)
  end
end

L15_1.fade_all_units = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.unfade
    L6_2(L7_2)
  end
end

L15_1.unfade_all_units = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.activate_battle_mode
    L6_2(L7_2)
  end
  A0_2._battle_mode = true
  A0_2.tick_time = 0
  L1_2 = A0_2.model
  L2_2 = L9_1.battle_state
  L2_2 = L2_2.play
  L1_2.state = L2_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.update_stage_rect
  L1_2(L2_2)
end

L15_1.activate_battle_mode = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.deactivate_battle_mode
    L6_2(L7_2)
  end
  A0_2._battle_mode = false
end

L15_1.deactivate_battle_mode = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2._battle_mode
  return L1_2
end

L15_1.is_battle_mode = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.model
  L2_2.active = true
  L2_2 = A0_2.model
  L2_2 = L2_2.tick
  L2_2 = L2_2 + A1_2
  while true do
    L3_2 = A0_2.model
    L3_2 = L3_2.tick
    if not (L2_2 > L3_2) then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
  end
  L3_2 = A0_2.model
  L3_2.active = false
end

L15_1.process_ticks = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._battle_scale = A1_2
  L3_2 = A0_2.container
  L3_2.Scale = A1_2
  L3_2 = A0_2.container
  L3_2.Translate = A2_2
end

L15_1.setup_base_transform = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A1_2[1]
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2._battle_scale
  L3_2 = L3_2 / L4_2
  L4_2 = A1_2[2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = A0_2._battle_scale
  L4_2 = L4_2 / L5_2
  L5_2 = A1_2[3]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  return L2_2
end

L15_1.convert_to_battle_coord = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.dark_fade
  L4_2 = 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L15_1.dark_unfade = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.camera_container
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Color
  L5_2 = A1_2
  L6_2 = A1_2
  L7_2 = A1_2
  L8_2 = 1
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not A2_2 then
    L3_2.Color = L4_2
  else
    L5_2 = L0_1.new
    L6_2 = {}
    L7_2 = Sandbox
    L7_2 = L7_2.ControllerColor
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L8_2 = L3_2.Color
    L6_2.Begin = L8_2
    L6_2.End = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = L0_1.new
    L7_2 = {}
    L8_2 = Sandbox
    L8_2 = L8_2.Processor
    L8_2 = L8_2()
    L7_2.Controller = L5_2
    L7_2.Time = A2_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.Start
    L7_2(L8_2)
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L15_1.dark_fade = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._objects
  L2_2 = L2_2[A1_2]
  return L2_2
end

L15_1.get_object = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._layers
  L2_2 = L2_2[A1_2]
  return L2_2
end

L15_1.get_layer = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L8_1.buffs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = pairs
  L4_2 = A0_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.model
    L9_2 = L8_2
    L8_2 = L8_2.add_buff
    L10_2 = L2_2
    L11_2 = A0_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L15_1.add_buff_all_units = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.enable_ai
    L6_2(L7_2)
  end
end

L15_1.enable_ai_all_units = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.disable_ai
    L6_2(L7_2)
  end
end

L15_1.disable_ai_all_units = L17_1
return L15_1
