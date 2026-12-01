-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/scripts/battle/battle.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.pet_unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.titan_unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.projectile"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.chain"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "battle.area"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "battle.effects_stack"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "battle.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "battle.loot"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "battle.target_selector"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "battle.resources_loader"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "battle.hero_button"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.context"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L17_1 = L17_1()
L18_1 = Sandbox
L18_1 = L18_1.Vector2f
L19_1 = _G
L19_1.scroll_bg_speed = 200
L19_1 = true

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L3_2.width = 1024
  L3_2.height = 768
  A1_2.delegate = A0_2
  A0_2._target_speed = 1
  A0_2.destroyed = false
  L5_2 = A0_2
  L4_2 = A0_2.setup_scene
  L4_2(L5_2)
  A0_2.inverted = A2_2
  A0_2.size = L3_2
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  A0_2.ui_layer = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  A0_2.ui_scene = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  A0_2.root_ui = L4_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_root_scale
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.ui_layer
  L8_2 = L7_2
  L7_2 = L7_2.SetTransformModificator
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Container
  L7_2 = L7_2()
  A0_2.scene = L7_2
  L7_2 = A0_2.scene
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  
  function L8_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L18_1
    L4_3 = A1_3
    L5_3 = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    L7_2.Translate = L3_3
  end
  
  A0_2.set_camera_offset = L8_2
  A0_2.model = A1_2
  L9_2 = A0_2
  L8_2 = A0_2.setup_ui_scale
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  A0_2.units = L8_2
  L8_2 = {}
  A0_2.projectiles = L8_2
  A0_2.tick_time = 0
  L8_2 = A0_2.thread
  if not L8_2 then
    L8_2 = Sandbox
    L8_2 = L8_2.ThreadsMgr
    L8_2 = L8_2()
    A0_2.thread = L8_2
  end
  L8_2 = A0_2.scene
  L9_2 = L8_2
  L8_2 = L8_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.Translate = L9_2
  L9_2 = L0_1.create_update_thread
  L10_2 = A0_2.update_impl
  L11_2 = A0_2
  L9_2 = L9_2(L10_2, L11_2)
  A0_2.main_thread = L9_2
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = A0_2.main_thread
  L9_2(L10_2, L11_2)
  L9_2 = L7_1
  L10_2 = A0_2.scene
  L9_2 = L9_2(L10_2)
  A0_2.effects = L9_2
  L9_2 = A0_2.effects
  L10_2 = A0_2.inverted
  L9_2.inverted = L10_2
  A0_2.complete = false
  L9_2 = L9_1.Popups
  L10_2 = A0_2.effects
  L10_2 = L10_2.thread
  L11_2 = Sandbox
  L11_2 = L11_2.Container
  L11_2 = L11_2()
  L12_2 = A0_2.inverted
  L13_2 = A0_2.ui_scale
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  A0_2.popups = L9_2
  L9_2 = A0_2.popups
  L9_2 = L9_2.container
  L9_2.Order = 1000
  L9_2 = A0_2.ui_scene
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = A0_2.popups
  L11_2 = L11_2.container
  L9_2(L10_2, L11_2)
  A0_2.gold = 0
  A0_2.autoplay = false
  L10_2 = A0_2
  L9_2 = A0_2.create_background
  L9_2(L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = A0_2.container
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.container
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = A0_2.scene
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.background_top_anim_container
  if L9_2 then
    L9_2 = A0_2.container
    L10_2 = L9_2
    L9_2 = L9_2.AddObject
    L11_2 = A0_2.background_top_anim_container
    L9_2(L10_2, L11_2)
  end
  L10_2 = L4_2
  L9_2 = L4_2.AddObject
  L11_2 = A0_2.ui_scene
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.ui_layer
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = L4_2
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.screen_scene
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = A0_2.ui_layer
  L9_2(L10_2, L11_2)
  L9_2 = {}
  A0_2._target_selectors = L9_2
  L9_2 = L16_1
  L10_2 = L9_2
  L9_2 = L9_2.get_platform
  L9_2 = L9_2(L10_2)
  A0_2._os_platform = L9_2
end

L17_1._init = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.destroyed
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  if A1_2 == 0 then
    L3_2 = A0_2
    L2_2 = A0_2.path_thread_speed
    L2_2(L3_2)
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.destroyed
  return L2_2
end

L17_1.update_impl = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.size
  if not L1_2 then
    return
  end
  L1_2 = 0
  L2_2 = A0_2.inverted
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.size
    L1_2 = L2_2.width
  end
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.width
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.rect
  L3_2 = L3_2.x
  L3_2 = 2 * L3_2
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.size
  L3_2 = L3_2.width
  L2_2 = L2_2 / L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.rect
  L4_2 = L4_2.y
  L4_2 = 2 * L4_2
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2.size
  L4_2 = L4_2.height
  L3_2 = L3_2 / L4_2
  L4_2 = L2_2
  if L3_2 > L4_2 then
    L4_2 = L3_2
  end
  L5_2 = A0_2.container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root_ui
  L7_2 = L6_2
  L6_2 = L6_2.SetTransformModificator
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L5_2.Scale = L4_2
  L6_2 = L4_2
  L7_2 = A0_2.inverted
  if L7_2 then
    L7_2 = -L4_2
    L5_2.ScaleX = L7_2
  end
  L7_2 = {}
  L8_2 = A0_2.size
  L8_2 = L8_2.width
  L8_2 = L8_2 * L4_2
  L7_2.width = L8_2
  L8_2 = A0_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 * L4_2
  L7_2.height = L8_2
  A0_2.vsize = L7_2
  if L1_2 == 0 then
    L8_2 = application
    L8_2 = L8_2.size
    L8_2 = L8_2.width
    L9_2 = L7_2.width
    L8_2 = L8_2 - L9_2
    L8_2 = L8_2 * 0.5
    L8_2 = L8_2 + L1_2
    if L8_2 then
      goto lbl_81
    end
  end
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L9_2 = L7_2.width
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 * 0.5
  ::lbl_81::
  L9_2 = L18_1
  L10_2 = L8_2
  L11_2 = application
  L11_2 = L11_2.size
  L11_2 = L11_2.height
  L12_2 = L7_2.height
  L11_2 = L11_2 - L12_2
  L11_2 = L11_2 * 0.5
  L12_2 = application
  L12_2 = L12_2.size
  L12_2 = L12_2.rect
  L12_2 = L12_2.y
  L11_2 = L11_2 + L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L5_2.Translate = L9_2
  return L6_2
end

L17_1.setup_root_scale = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = A0_2.scene
    if L2_2 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  L2_2 = A0_2.scene
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2.model
  L4_2 = L4_2.stage_rect
  L4_2 = L4_2.maxX
  L3_2 = L3_2 / L4_2
  L2_2.Scale = L3_2
  L4_2 = A0_2.ui_scene
  L5_2 = L4_2
  L4_2 = L4_2.SetTransformModificator
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = 1 / A1_2
  L4_2 = L4_2 / L3_2
  A0_2.ui_scale = L4_2
end

L17_1.setup_ui_scale = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.screen_scene
  if not L1_2 then
    L1_2 = Sandbox
    L1_2 = L1_2.Container
    L1_2 = L1_2()
    A0_2.root = L1_2
    L1_2 = Sandbox
    L1_2 = L1_2.ContainerBlend
    L1_2 = L1_2()
    A0_2.container = L1_2
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.GetDistortion
    L1_2 = L1_2(L2_2)
    L1_2.TargetScale = 1
    L2_2 = platform
    L2_2 = L2_2.os
    if L2_2 == "emscripten" then
      L1_2.DoubleBuffered = true
    end
    L2_2 = A0_2.root
    L1_2.Scene = L2_2
    L2_2 = shaders
    L2_2 = L2_2.distortion
    L3_2 = L2_2
    L2_2 = L2_2.Clone
    L2_2 = L2_2(L3_2)
    A0_2.distortion_shader = L2_2
    L1_2.Shader = L2_2
    L4_2 = A0_2
    L3_2 = A0_2.setup_scene_scale
    L3_2(L4_2)
    L3_2 = battle
    L3_2 = L3_2.DistortionScene
    L3_2 = L3_2[2]
    L3_2 = L3_2.FadeShader
    if L3_2 then
      L3_2 = shaders
      L3_2 = L3_2.fade
      L1_2.FadeShader = L3_2
    end
    L4_2 = L2_2
    L3_2 = L2_2.GetFloatUniform
    L5_2 = "scale"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.Value = 0.2
    L4_2 = Sandbox
    L4_2 = L4_2.Container
    L4_2 = L4_2()
    A0_2.screen_scene = L4_2
    L4_2 = A0_2.screen_scene
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = L1_2
    L4_2(L5_2, L6_2)
  end
end

L17_1.setup_scene = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.width
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.scale
  L2_2 = L2_2 * L3_2
  L1_2.width = L2_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.scale
  L2_2 = L2_2 * L3_2
  L1_2.height = L2_2
  L2_2 = {}
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = L1_2.width
  L4_2 = L4_2 * 0.5
  L3_2 = L3_2(L4_2)
  L2_2.width = L3_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = L1_2.height
  L4_2 = L4_2 * 0.5
  L3_2 = L3_2(L4_2)
  L2_2.height = L3_2
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.GetDistortion
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.ConfigureTargets
  L6_2 = L1_2.width
  L7_2 = L1_2.height
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.distortion_shader
  L6_2 = L4_2
  L5_2 = L4_2.GetVec2Uniform
  L7_2 = "texture_offset"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = L3_2.DistortionTargetWidth
  L8_2 = L6_2 / L8_2
  L9_2 = L3_2.DistortionTargetHeight
  L9_2 = L6_2 / L9_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.Value = L7_2
end

L17_1.setup_scene_scale = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.background
  if not L1_2 then
    L1_2 = os
    L1_2 = L1_2.timems
    L1_2 = L1_2()
    L2_2 = battle
    L2_2 = L2_2.Background
    if not L2_2 then
      L2_2 = Sandbox
      L2_2 = L2_2.Background
    end
    L2_2 = L2_2()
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
    L3_2 = A0_2.create_default_background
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
    L4_2 = L12_1.updater
    L5_2 = L3_2
    L6_2 = "Value"
    L7_2 = 2
    L8_2 = 0
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    A0_2.bg_fader = L4_2
    L4_2 = A0_2.background_container
    L4_2.Enabled = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = A0_2.background_container
    L4_2(L5_2, L6_2)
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

L17_1.create_background = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.background
  L1_2 = L1_2.Height
  if L1_2 ~= 0 then
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.height
    L2_2 = L2_2 / L1_2
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "setup_background_scale:"
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L4_2 = A0_2.background
    L4_2 = L4_2.Width
    L3_2 = L3_2 / L4_2
    if L2_2 < L3_2 then
      L2_2 = L3_2
    end
    L4_2 = A0_2.background_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L4_2.Scale = L2_2
    L4_2 = A0_2.background
    L4_2 = L4_2.Width
    L5_2 = A0_2.background_container
    L6_2 = L5_2
    L5_2 = L5_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.ScaleX
    L4_2 = L4_2 * L5_2
    L5_2 = A0_2.background_container
    L6_2 = L5_2
    L5_2 = L5_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.TranslateX
    L5_2 = L5_2 + L4_2
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    if L5_2 < L6_2 then
      L5_2 = A0_2.background_container
      L6_2 = L5_2
      L5_2 = L5_2.GetTransformModificator
      L5_2 = L5_2(L6_2)
      L6_2 = application
      L6_2 = L6_2.size
      L6_2 = L6_2.width
      L6_2 = L6_2 - L4_2
      L5_2.TranslateX = L6_2
    end
  end
end

L17_1.setup_background_scale = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.screen_scene
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_scene_scale
    L1_2(L2_2)
  end
  L1_2 = A0_2.background
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_background_scale
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_root_scale
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_ui_scale
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_next_button_pos
  L2_2(L3_2)
end

L17_1.on_screen_resize = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 == A1_2 then
      L7_2 = A0_2.units
      L7_2[L5_2] = nil
      return
    end
  end
end

L17_1.remove_unit = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L17_1.process_units = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.effects
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = 1
  while true do
    L3_2 = A0_2.projectiles
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      break
    end
    L5_2 = L3_2
    L4_2 = L3_2.update
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.is_terminated
    if L4_2 then
      L4_2 = table
      L4_2 = L4_2.remove
      L5_2 = A0_2.projectiles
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

L17_1.process_effects = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.tick_time
  L2_2 = L2_2 + A1_2
  A0_2.tick_time = L2_2
  while true do
    L2_2 = A0_2.tick_time
    L3_2 = A0_2.model
    L3_2 = L3_2.tick_interval
    if not (L2_2 > L3_2) then
      break
    end
    L3_2 = A0_2
    L2_2 = A0_2.do_tick
    L2_2(L3_2)
    L2_2 = A0_2.tick_time
    L3_2 = A0_2.model
    L3_2 = L3_2.tick_interval
    L2_2 = L2_2 - L3_2
    A0_2.tick_time = L2_2
  end
end

L17_1.process_tick = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._resources_loader
  if L2_2 then
    L2_2 = A0_2._resources_loader
    L3_2 = L2_2
    L2_2 = L2_2.process
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      A0_2._resources_loader = nil
    else
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L17_1.process_load_resources = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = battle
  L2_2 = L2_2.Background
  if L2_2 then
    L2_2 = A0_2.background
    if L2_2 then
      L2_2 = A0_2.background
      L3_2 = L2_2
      L2_2 = L2_2.Update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2._default_bg
  if L2_2 then
    L2_2 = A0_2.background
    L3_2 = L2_2
    L2_2 = L2_2.IsReady
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2.background_container
      L3_2 = L2_2
      L2_2 = L2_2.RemoveObject
      L4_2 = A0_2._default_bg
      L2_2(L3_2, L4_2)
      A0_2._default_bg = nil
    end
  end
end

L17_1.update_background = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.update_background
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_load_resources
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2.active
  if L2_2 then
    L2_2 = A0_2.model
    L3_2 = L2_2
    L2_2 = L2_2.is_playing
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2.complete
      if not L2_2 then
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
  L2_2 = A0_2.process_speedup
  L4_2 = A1_2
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
  L2_2 = A0_2._target_selector
  if L2_2 then
    L2_2 = A0_2._target_selector
    L2_2 = L2_2.destroyed
    if not L2_2 then
      L2_2 = A0_2._target_selector
      L3_2 = L2_2
      L2_2 = L2_2.find_target
      L2_2 = L2_2(L3_2)
      A0_2._target_units = L2_2
  end
  else
    A0_2._target_units = nil
  end
  L2_2 = A0_2._target_selector
  if L2_2 then
    L2_2 = A0_2._target_selector
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      A0_2._target_selector = nil
    end
  end
  L2_2 = A0_2.next_timeout
  if L2_2 then
    L2_2 = A0_2.next_timeout
    L2_2 = L2_2 - A1_2
    A0_2.next_timeout = L2_2
    L2_2 = A0_2.next_timeout
    if L2_2 < 0 then
      L3_2 = A0_2
      L2_2 = A0_2.go_on
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.is_playing
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.complete
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.process_autoplay
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L17_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.model
  L1_2 = L1_2.wave_def
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.background_file
    L2_2 = "gamedata/art/backgrounds/"
    L3_2 = A0_2.model
    L3_2 = L3_2.wave_def
    L3_2 = L3_2.bg
    L2_2 = L2_2 .. L3_2
    return L1_2(L2_2)
  end
end

L17_1.get_background_file = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_background_file
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2.background
    L3_2 = L2_2
    L2_2 = L2_2.Load
    L4_2 = L1_2
    L5_2 = application
    L5_2 = L5_2.resources
    L2_2(L3_2, L4_2, L5_2)
  end
end

L17_1.load_background = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = Sandbox
  L3_2 = L3_2.Sprite
  L3_2 = L3_2()
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerShader
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.AddObject
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.background_container
  L5_2 = L5_2.Shader
  L4_2.Shader = L5_2
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/tmp/"
  L8_2 = A1_2
  L9_2 = ".nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = L5_2.Texture
  L6_2.Filtered = true
  L3_2.Image = L5_2
  L3_2.Pos = A2_2
  L7_2 = L4_2
  L6_2 = L4_2.SetTransformModificator
  L8_2 = A0_2.background_container
  L9_2 = L8_2
  L8_2 = L8_2.GetTransformModificator
  L8_2, L9_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.top_root
  if not L6_2 then
    L6_2 = Sandbox
    L6_2 = L6_2.ContainerBlend
    L6_2 = L6_2()
    A0_2.top_root = L6_2
    L6_2 = A0_2.top_root
    L7_2 = L6_2
    L6_2 = L6_2.SetTransformModificator
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.GetTransformModificator
    L8_2, L9_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2.screen_scene
    L7_2 = L6_2
    L6_2 = L6_2.AddObject
    L8_2 = A0_2.top_root
    L6_2(L7_2, L8_2)
  end
  L6_2 = A0_2.top_root
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  return L4_2
end

L17_1.load_additional_background = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.complete = false
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.start
  L1_2(L2_2)
  A0_2.active = true
  L1_2 = A0_2.model
  L1_2 = L1_2.battle_def
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.battle_def
    L1_2 = L1_2.waves
    L1_2 = #L1_2
    A0_2.stages_count = L1_2
    L1_2 = A0_2.model
    L1_2 = L1_2.wave_id
    if not L1_2 then
      L1_2 = 1
    end
    A0_2.stage_current = L1_2
  else
    A0_2.stages_count = 1
    A0_2.stage_current = 1
  end
  L1_2 = A0_2.stage_current
  if L1_2 == 1 then
    L2_2 = A0_2
    L1_2 = A0_2.preload_resources
    L4_2 = A0_2
    L3_2 = A0_2.get_preload_resources_config
    L3_2, L4_2 = L3_2(L4_2)
    L1_2(L2_2, L3_2, L4_2)
  end
end

L17_1.start = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = false
  L2_2 = {}
  L2_2.preload_delayed = true
  L3_2 = A0_2.ui
  L2_2.delegate = L3_2
  return L1_2, L2_2
end

L17_1.get_preload_resources_config = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.do_tick
  L1_2(L2_2)
end

L17_1.do_tick = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.gold
  L3_2 = L3_2 + A1_2
  A0_2.gold = L3_2
  L3_2 = A0_2.ui
  if L3_2 then
    L3_2 = A0_2.ui
    L3_2 = L3_2.show_gold_drop
    if L3_2 and A2_2 then
      L3_2 = A0_2.ui
      L4_2 = L3_2
      L3_2 = L3_2.show_gold_drop
      L5_2 = A2_2
      L6_2 = A1_2
      L3_2(L4_2, L5_2, L6_2)
  end
  else
    L3_2 = A0_2.ui
    if L3_2 then
      L3_2 = A0_2.ui
      L3_2 = L3_2.set_gold
      if L3_2 then
        L3_2 = A0_2.ui
        L4_2 = L3_2
        L3_2 = L3_2.set_gold
        L5_2 = A0_2.gold
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L17_1.add_gold = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L8_1.items
  L4_2 = L4_2.by_id
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    return
  end
  L5_2 = L9_1
  L6_2 = L5_2
  L5_2 = L5_2.transform_world
  L7_2 = A1_2.position
  L8_2 = A1_2.height
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.ui_layer
  L7_2 = L6_2
  L6_2 = L6_2.GlobalToLocal
  L8_2 = A0_2.scene
  L9_2 = L8_2
  L8_2 = L8_2.LocalToGlobal
  L10_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L5_2 = L6_2
  L6_2 = L10_1
  L7_2 = L5_2
  L8_2 = A2_2.id
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.drop
  L9_2 = A0_2
  L10_2 = A3_2 * 0.2
  L7_2(L8_2, L9_2, L10_2)
end

L17_1.add_chest = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.root
    L2_3 = L2_3.Order
    L3_3 = A1_3.root
    L3_3 = L3_3.Order
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.check_touch
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      return L7_2
    end
  end
  L3_2 = nil
  return L3_2
end

L17_1.find_unit_by_position = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.touch_handler
  if L2_2 then
    L2_2 = A0_2.touch_handler
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      return
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.find_unit_by_position
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.show_hp_bar
    L3_2(L4_2)
  end
  A0_2._last_touch_pos = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.on_mouse_down
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L17_1.on_touch = L20_1

function L20_1(A0_2, A1_2)
  A0_2._last_touch_pos = A1_2
end

L17_1.on_touch_move = L20_1

function L20_1(A0_2, A1_2)
  A0_2._last_touch_pos = A1_2
end

L17_1.on_touch_up = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.projectiles
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L8_2 = A0_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = {}
  A0_2.projectiles = L1_2
  L1_2 = A0_2.effects
  L2_2 = L1_2
  L1_2 = L1_2.destroy_all
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.effects
    L7_2 = L6_2
    L6_2 = L6_2.destroy_all
    L6_2(L7_2)
  end
end

L17_1.remove_effects = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L8_2 = nil
    L6_2(L7_2, L8_2)
  end
  L1_2 = {}
  A0_2.units = L1_2
end

L17_1.remove_units = L20_1

function L20_1(A0_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f30, listing line 2158, source lines 548-565.
  error("Unrecovered function: store_heroes", 2)
end

L17_1.store_heroes = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.background
  L1_2 = L1_2.Width
  L2_2 = A0_2.background_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.ScaleX
  L1_2 = L1_2 * L2_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.width
  L2_2 = L1_2 - L2_2
  L3_2 = A0_2.model
  L3_2 = L3_2.battle_def
  L3_2 = L3_2.waves
  L3_2 = #L3_2
  L3_2 = L3_2 - 1
  L2_2 = L2_2 / L3_2
  return L2_2
end

L17_1.get_screen_step = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.get_screen_step
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2.model
  L4_2 = L4_2.stage_rect
  L4_2 = L4_2.width
  L3_2 = L3_2 / L4_2
  L3_2 = A1_2 * L3_2
  A0_2.active = true
  L4_2 = A0_2.start_offset
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = _G
  L5_2 = L5_2.scroll_bg_speed
  L5_2 = L3_2 / L5_2
  L6_2 = 0
  L8_2 = A0_2
  L7_2 = A0_2.set_camera_offset
  L9_2 = L3_2
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = pairs
  L8_2 = A0_2.units
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.model
    L12_2 = L12_2.position
    L13_2 = L18_1
    L14_2 = L12_2[1]
    L15_2 = L12_2[2]
    L13_2 = L13_2(L14_2, L15_2)
    L11_2.position = L13_2
    L14_2 = L11_2
    L13_2 = L11_2.update_position
    L13_2(L14_2)
  end
  L7_2 = pairs
  L8_2 = A0_2.stored_corpses
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.model
    L12_2 = L12_2.position
    L13_2 = L18_1
    L14_2 = L12_2[1]
    L14_2 = L14_2 - A1_2
    L15_2 = L12_2[2]
    L13_2 = L13_2(L14_2, L15_2)
    L11_2.position = L13_2
    L14_2 = L11_2
    L13_2 = L11_2.update_position
    L13_2(L14_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.add_popups_offset
  L9_2 = A1_2
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.model
  L8_2 = L7_2
  L7_2 = L7_2.set_out_of_view
  L7_2(L8_2)
  L7_2 = false
  while L5_2 > L6_2 do
    L8_2 = coroutine
    L8_2 = L8_2.yield
    L8_2 = L8_2()
    L6_2 = L6_2 + L8_2
    L9_2 = L6_2 / L5_2
    L10_2 = A0_2.background_container
    L11_2 = L10_2
    L10_2 = L10_2.GetTransformModificator
    L10_2 = L10_2(L11_2)
    L11_2 = A0_2.model
    L11_2 = L11_2.wave_id
    L11_2 = L11_2 - 2
    L11_2 = L2_2 * L11_2
    L11_2 = L4_2 - L11_2
    L12_2 = L2_2 * L9_2
    L11_2 = L11_2 - L12_2
    L10_2.TranslateX = L11_2
    L11_2 = A0_2
    L10_2 = A0_2.set_camera_offset
    L12_2 = L3_2 * L9_2
    L12_2 = L3_2 - L12_2
    L13_2 = 0
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = pairs
    L11_2 = A0_2.units
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = L14_2
      L15_2 = L14_2.update_hp
      L17_2 = L8_2
      L15_2(L16_2, L17_2)
    end
    L10_2 = L5_2 / 2
    if L6_2 >= L10_2 and not L7_2 then
      L10_2 = A0_2.model
      L11_2 = L10_2
      L10_2 = L10_2.reset_out_of_view
      L10_2(L11_2)
      L7_2 = true
    end
  end
  L8_2 = A0_2.background_container
  L9_2 = L8_2
  L8_2 = L8_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.model
  L9_2 = L9_2.wave_id
  L9_2 = L9_2 - 1
  L9_2 = L2_2 * L9_2
  L9_2 = L4_2 - L9_2
  L8_2.TranslateX = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.set_camera_offset
  L10_2 = 0
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
end

L17_1.move_heroes_forward = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "start_next_wave begin"
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.store_heroes
  L1_2(L2_2)
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.setup_next
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.start
  L2_2(L3_2)
  L2_2 = A0_2.ui
  L3_2 = L2_2
  L2_2 = L2_2.update_auras
  L2_2(L3_2)
  A0_2.active = false
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "start_next_wave end"
  L2_2(L3_2)
  return L1_2
end

L17_1.start_next_wave = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.go_on = nil
  A0_2.touch_handler = nil
  A0_2.next_timeout = nil
  L1_2 = A0_2.ui
  L1_2 = L1_2.on_hide_next_wave_btn
  if L1_2 then
    L1_2 = A0_2.ui
    L2_2 = L1_2
    L1_2 = L1_2.on_hide_next_wave_btn
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.remove_effects
  L1_2(L2_2)
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    A0_2.is_move_forward = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.start_next_wave
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.ui
    if L1_3 then
      L1_3 = A0_2.ui
      L2_3 = L1_3
      L1_3 = L1_3.show_next_wave
      L1_3(L2_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.move_heroes_forward
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    A0_2.is_move_forward = false
  end
  
  L1_2(L2_2, L3_2)
end

L17_1.on_next_btn = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._target_selector
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.deactivate_use_hero
    L1_2(L2_2)
    L1_2 = pairs
    L2_2 = A0_2.ui
    L2_2 = L2_2.heroes_buttons
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.animate_cancel
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.reset_select_manual_target
      L6_2(L7_2)
    end
    L1_2 = A0_2._target_selector
    L2_2 = L1_2
    L1_2 = L1_2.stop_animation
    L1_2(L2_2)
  end
end

L17_1.reset_target = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  A0_2.active = false
  L2_2 = A0_2
  L1_2 = A0_2.remove_effects
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.reset_target
  L1_2(L2_2)
end

L17_1.on_stop_battle = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.def
  L2_2 = L2_2.unit_type
  L3_2 = L11_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L2_1
    L3_2 = A1_2
    L4_2 = A0_2.inverted
    return L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2.def
    L2_2 = L2_2.unit_type
    L3_2 = L11_1.unit_type
    L3_2 = L3_2.titan
    if L2_2 == L3_2 then
      L2_2 = L3_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    else
      L2_2 = L1_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    end
  end
end

L17_1.create_unit_object = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.reuse_units
  if L2_2 then
    L2_2 = A0_2.reuse_units
    L3_2 = A1_2.unit_id
    L2_2 = L2_2[L3_2]
  end
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.create_unit_object
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L2_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "BSBattle reuse_unit"
    L6_2 = A1_2.unit_id
    L7_2 = A1_2.def
    L7_2 = L7_2.id
    L8_2 = A1_2.self_camp
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "BSBattle add_unit"
    L6_2 = A1_2.unit_id
    L7_2 = A1_2.def
    L7_2 = L7_2.id
    L8_2 = A1_2.self_camp
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = assert
  L5_2 = A0_2.units
  L6_2 = A1_2.unit_id
  L5_2 = L5_2[L6_2]
  L5_2 = not L5_2
  L4_2(L5_2)
  L4_2 = A0_2.units
  L5_2 = A1_2.unit_id
  L4_2[L5_2] = L3_2
  A1_2.delegate = L3_2
  L4_2 = A1_2.self_camp
  L5_2 = L11_1.camp
  L5_2 = L5_2.right
  if L4_2 == L5_2 then
    L5_2 = L3_2
    L4_2 = L3_2.set_dir
    L6_2 = -1
    L4_2(L5_2, L6_2)
  else
    L5_2 = L3_2
    L4_2 = L3_2.set_dir
    L6_2 = 1
    L4_2(L5_2, L6_2)
  end
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.put_to_battle
    L6_2 = A0_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2.units
    L5_2 = A1_2.unit_id
    L4_2[L5_2] = nil
  end
  L4_2 = A0_2.reuse_units
  if L4_2 then
    L4_2 = A0_2.reuse_units
    L5_2 = A1_2.unit_id
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L4_2 = A0_2.reuse_units
      L5_2 = A1_2.unit_id
      L4_2[L5_2] = nil
      L4_2 = next
      L5_2 = A0_2.reuse_units
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        A0_2.reuse_units = nil
      end
    end
  end
end

L17_1.add_unit = L20_1

function L20_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.units
  L2_2 = L2_2[A1_2]
  return L2_2
end

L17_1.find_unit = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.scale
  L3_2 = A1_2.scale
  if not L3_2 then
    L3_2 = {}
    L4_2 = A1_2.dir
    if not L4_2 then
      L4_2 = 1
    end
    L5_2 = 1
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2 = L3_2
  end
  L3_2 = L2_2[1]
  if not L3_2 then
    L3_2 = 1
  end
  L2_2[1] = L3_2
  L3_2 = L2_2[2]
  if not L3_2 then
    L3_2 = 1
  end
  L2_2[2] = L3_2
  L3_2 = L9_1
  L4_2 = L3_2
  L3_2 = L3_2.transform_world
  L5_2 = Sandbox
  L5_2 = L5_2.Vector2f
  L6_2 = A1_2.origin
  L6_2 = L6_2[1]
  L7_2 = A1_2.origin
  L7_2 = L7_2[2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.height
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.effects
  L5_2 = L4_2
  L4_2 = L4_2.add
  L6_2 = A1_2.def
  L7_2 = L3_2
  L8_2 = L2_2
  L9_2 = A1_2.container
  return L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L17_1.add_effect = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.projectiles
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.put_to_battle
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  A1_2.delegate = L2_2
end

L17_1.add_projectile = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.projectiles
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.put_to_battle
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end

L17_1.add_chain_effect = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.effect
  if not L2_2 then
    return
  end
  L2_2 = L6_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.projectiles
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.put_to_battle
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  A1_2.delegate = L2_2
end

L17_1.add_area_effect = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = A0_2.units
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_chest
  L5_2 = L2_2
  L6_2 = A1_2.itm
  L7_2 = A1_2.idx
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L17_1.drop_monster_loot = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.bg_fader
  L1_2.value = 1
  L1_2 = A0_2.bg_fader
  L2_2 = A0_2.bg_fader
  L2_2 = L2_2.fade_use_count
  L2_2 = L2_2 + 1
  L1_2.fade_use_count = L2_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "freeze_begin"
  L3_2 = A0_2.bg_fader
  L3_2 = L3_2.fade_use_count
  L1_2(L2_2, L3_2)
end

L17_1.freeze_begin = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.bg_fader
  L2_2 = A0_2.bg_fader
  L2_2 = L2_2.fade_use_count
  L2_2 = L2_2 - 1
  L1_2.fade_use_count = L2_2
  L1_2 = A0_2.bg_fader
  L1_2 = L1_2.fade_use_count
  if L1_2 < 0 then
    L1_2 = A0_2.bg_fader
    L1_2.fade_use_count = 0
  end
  L1_2 = A0_2.bg_fader
  L2_2 = A0_2.bg_fader
  L2_2 = L2_2.fade_use_count
  if L2_2 <= 0 then
    L2_2 = 0
    if L2_2 then
      goto lbl_21
    end
  end
  L2_2 = 1
  ::lbl_21::
  L1_2.value = L2_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "freeze_end"
  L3_2 = A0_2.bg_fader
  L3_2 = L3_2.fade_use_count
  L1_2(L2_2, L3_2)
end

L17_1.freeze_end = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.on_stop_battle
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.sent_performance
  L3_2 = "battle"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2.autoplay
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_next_btn
      L0_3(L1_3)
    else
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_next_button
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.on_next_btn
        L0_4(L1_4)
      end
      
      L0_3(L1_3, L2_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L17_1.wave_end = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._next_button_cont
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.size
    L1_2 = L1_2.height
    L1_2 = L1_2 / 2
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.width
    L2_2 = L2_2 - 50
    L3_2 = A0_2._next_button_cont
    L4_2 = {}
    L5_2 = L2_2
    L6_2 = L1_2
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.Translate = L4_2
  end
end

L17_1.update_next_button_pos = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L2_2 = L2_2 / 2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 - 50
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L5_2.Scale = 0.5
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = L2_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = L0_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ColorizedSprite
  L7_2 = L7_2()
  L8_2 = images
  L8_2 = L8_2.battle
  L8_2 = L8_2.next_fight
  L6_2.Image = L8_2
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2.Pos = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerSpriteAlpha
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.Processor
  L9_2 = L9_2()
  L8_2.Controller = L6_2
  L8_2.Loop = false
  L8_2.Time = 0.5
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L0_1.new
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.ControllerSpriteAlpha
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L9_2.Begin = 1
  L9_2.End = 0.5
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = L0_1.new
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.Processor
  L11_2 = L11_2()
  L12_2 = Sandbox
  L12_2 = L12_2.ControllerBidirect
  L13_2 = L8_2
  L12_2 = L12_2(L13_2)
  L10_2.Controller = L12_2
  L10_2.Loop = true
  L10_2.Time = 0.7
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L11_2 = L7_2
  L10_2 = L7_2.Start
  L10_2(L11_2)
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = L9_2
    L1_3 = L0_3
    L0_3 = L0_3.Start
    L0_3(L1_3)
    L0_3 = A0_2.thread
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    L2_3 = L9_2
    L0_3(L1_3, L2_3)
  end
  
  L7_2.OnEnd = L10_2
  L10_2 = A0_2.ui_layer
  L11_2 = L10_2
  L10_2 = L10_2.AddObject
  L12_2 = L4_2
  L10_2(L11_2, L12_2)
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  L12_2 = L7_2
  L10_2(L11_2, L12_2)
  A0_2._next_button_cont = L4_2
  L10_2 = A0_2.ui
  L10_2 = L10_2.on_show_next_wave_btn
  if L10_2 then
    L10_2 = A0_2.ui
    L11_2 = L10_2
    L10_2 = L10_2.on_show_next_wave_btn
    L13_2 = L5_2
    L12_2 = L5_2.LocalToGlobal
    L14_2 = {}
    L15_2 = 0
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A1_2
    L0_3()
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.RemoveFromScene
    L0_3(L1_3)
    A0_2._next_button_cont = nil
    L0_3 = L9_2
    L1_3 = L0_3
    L0_3 = L0_3.Stop
    L0_3(L1_3)
  end
  
  A0_2.go_on = L10_2
  
  function L10_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2.go_on
    L1_3()
    L1_3 = ui_event_sound
    L2_3 = "tap_gui"
    L1_3(L2_3)
  end
  
  A0_2.touch_handler = L10_2
  A0_2.next_timeout = 2
end

L17_1.show_next_button = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_stop_battle
  L2_2(L3_2)
  A0_2.complete = true
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_complete
    if L2_2 then
      L2_2 = A0_2.model
      L3_2 = L2_2
      L2_2 = L2_2.is_canceled
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = A0_2.ui
        L3_2 = L2_2
        L2_2 = L2_2.on_complete
        L2_2(L3_2)
      else
        L2_2 = A0_2.thread
        L3_2 = L2_2
        L2_2 = L2_2.AddThread
        
        function L4_2()
          local L0_3, L1_3
          L0_3 = L0_1.pause
          L1_3 = 1
          L0_3(L1_3)
          L0_3 = A1_2
          if L0_3 then
            L0_3 = A1_2
            L1_3 = L11_1.battle_result_code
            L1_3 = L1_3.win
            if L0_3 == L1_3 then
              L0_3 = L0_1.pause
              L1_3 = 3
              L0_3(L1_3)
            end
          end
          L0_3 = A0_2.ui
          L1_3 = L0_3
          L0_3 = L0_3.on_complete
          L0_3(L1_3)
        end
        
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L17_1.battle_end = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = 1
    L1_3 = A1_2
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = L0_1.pause
      L5_3 = A2_2
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.set_camera_offset
      L6_3 = 0
      L7_3 = A3_2
      L4_3(L5_3, L6_3, L7_3)
      L4_3 = L0_1.pause
      L5_3 = A2_2
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.set_camera_offset
      L6_3 = 0
      L7_3 = 0
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L17_1.shake_camera_y = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.autoplay
  L1_2 = not L1_2
  A0_2.autoplay = L1_2
  L1_2 = A0_2.active
  if not L1_2 then
    L1_2 = A0_2.go_on
    if L1_2 then
      L1_2 = A0_2.go_on
      L1_2()
    end
  end
end

L17_1.toggle_autoplay = L20_1

function L20_1(A0_2, A1_2)
end

L17_1.on_mouse_down = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.GetDistortion
  L1_2 = L1_2(L2_2)
  L1_2.Scene = nil
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = A0_2.units
  if L2_2 then
    L2_2 = pairs
    L3_2 = A0_2.units
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.discard
    L7_2(L8_2)
  end
  L2_2 = {}
  A0_2.units = L2_2
  L2_2 = A0_2.effects
  if L2_2 then
    L2_2 = A0_2.effects
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A0_2.effects = nil
  end
  L2_2 = A0_2.model
  if L2_2 then
    L2_2 = A0_2.model
    L2_2.delegate = nil
    A0_2.model = nil
  end
  L2_2 = A0_2.ui_layer
  if L2_2 then
    L2_2 = A0_2.ui_layer
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.ui_scene
  if L2_2 then
    L2_2 = A0_2.ui_scene
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.scene
  if L2_2 then
    L2_2 = A0_2.scene
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.root
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.screen_scene
  if L2_2 then
    L2_2 = A0_2.screen_scene
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2._target_selector
  if L2_2 then
    L2_2 = A0_2._target_selector
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A0_2._target_selector = nil
  end
  L2_2 = A0_2.thread
  if L2_2 then
    L2_2 = A0_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
    L2_2 = A0_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = 0
    L2_2(L3_2, L4_2)
    A0_2.thread = nil
  end
  A0_2.main_thread = nil
end

L17_1.discard = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._target_units
  if L2_2 then
    L2_2 = true
    L3_2 = A0_2._target_selector
    if L3_2 then
      L3_2 = A0_2._target_selector
      L3_2 = L3_2.owner
      L4_2 = A1_2.model
      if L3_2 == L4_2 then
        L2_2 = false
      end
    end
    L3_2 = ipairs
    L4_2 = A0_2._target_units
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.model
      if L8_2 == L7_2 then
        L2_2 = false
      end
    end
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L17_1.need_fade_unit = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._target_units = nil
  L3_2 = A0_2._target_selector
  if L3_2 then
    L3_2 = A0_2._target_selector
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
  end
  L3_2 = L13_1
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._target_selector = L3_2
  L3_2 = A0_2._target_selector
  L4_2 = L3_2
  L3_2 = L3_2.put_to_scene
  L5_2 = A0_2.scene
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.freeze_begin
  L3_2(L4_2)
end

L17_1.activate_use_hero = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = true
  A0_2._target_units = nil
  L2_2 = A0_2._target_selector
  if L2_2 then
    L2_2 = A0_2._target_selector
    L2_2 = L2_2.active
    L1_2 = not L2_2
    L2_2 = A0_2._target_selector
    L2_2 = L2_2.destroyed
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.freeze_end
      L2_2(L3_2)
    end
    L2_2 = A0_2._target_selector
    L2_2.destroyed = true
  end
  return L1_2
end

L17_1.deactivate_use_hero = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2._target_selector
  if L4_2 then
    if A3_2 then
      L4_2 = A0_2._target_selector
      L5_2 = L4_2
      L4_2 = L4_2.need_move
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        goto lbl_18
      end
    end
    L4_2 = A0_2._target_selector
    L5_2 = L4_2
    L4_2 = L4_2.move
    L6_2 = A0_2.scene
    L7_2 = L6_2
    L6_2 = L6_2.GlobalToLocal
    L8_2 = A2_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  ::lbl_18::
end

L17_1.set_target_select = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._target_selector
  if L1_2 then
    L1_2 = A0_2._target_selector
    L1_2 = L1_2.destroyed
    if not L1_2 then
      goto lbl_10
    end
  end
  L1_2 = nil
  do return L1_2 end
  ::lbl_10::
  L1_2 = A0_2._target_selector
  L2_2 = L1_2
  L1_2 = L1_2.position
  return L1_2(L2_2)
end

L17_1.get_target_position = L20_1

function L20_1(A0_2, A1_2)
end

L17_1.show_soul = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.ui
  L3_2 = L2_2
  L2_2 = L2_2.update_auras
  L2_2(L3_2)
end

L17_1.on_unit_die = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2._target_speed
  return L1_2
end

L17_1.get_speedup = L20_1

function L20_1(A0_2, A1_2)
  A0_2._target_speed = A1_2
end

L17_1.set_speedup = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L14_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L15_1.preload_resources
  L4_2()
  L4_2 = L13_1.preload_resources
  L4_2()
  L4_2 = A0_2.model
  L5_2 = L4_2
  L4_2 = L4_2.preload_resources
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L19_1
  if L4_2 and not A1_2 then
    L5_2 = L3_2
    L4_2 = L3_2.add_delayed_file
    L7_2 = A0_2
    L6_2 = A0_2.get_background_file
    L6_2, L7_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2
    L4_2 = L3_2.start_iterate_loader
    L4_2(L5_2)
    A0_2._resources_loader = L3_2
  else
    L5_2 = L3_2
    L4_2 = L3_2.load
    L4_2(L5_2)
  end
end

L17_1.preload_resources = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2._resources_loader
  L1_2 = not L1_2
  return L1_2
end

L17_1.resources_loaded = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_relic
    L6_2(L7_2)
  end
end

L17_1.on_relics_changed = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.autoplay
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A0_2.active
      if L2_2 then
        L2_2 = A0_2._autoplay_tick
        if L2_2 then
          L2_2 = A0_2._autoplay_tick
          L3_2 = A0_2.model
          L3_2 = L3_2.tick
          if L2_2 == L3_2 then
            return
          end
        end
        L2_2 = A0_2.model
        L2_2 = L2_2.tick
        A0_2._autoplay_tick = L2_2
        L2_2 = A0_2.model
        L3_2 = L2_2
        L2_2 = L2_2.foreach_alive_unit
        L4_2 = A0_2.model
        L4_2 = L4_2.player_camp
        L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
        for L5_2 in L2_2, L3_2, L4_2 do
          L6_2 = L5_2.can_cast_manual
          if L6_2 then
            L6_2 = log
            L6_2 = L6_2.debug
            L7_2 = tag
            L8_2 = "[autoplay]"
            L9_2 = "unit cast manual skill"
            L10_2 = L5_2.unit_id
            L11_2 = "at"
            L12_2 = A0_2.model
            L12_2 = L12_2.tick
            L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
            L7_2 = L5_2
            L6_2 = L5_2.emmit_cast_manual_skill
            L6_2(L7_2)
          end
        end
      end
    end
  end
end

L17_1.process_autoplay = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.thread
  L2_2 = L2_2.Speed
  L3_2 = A0_2._target_speed
  if L2_2 < L3_2 then
    L3_2 = A1_2 * 0.5
    L2_2 = L2_2 + L3_2
    L3_2 = A0_2._target_speed
    if L2_2 >= L3_2 then
      L2_2 = A0_2._target_speed
    end
    L3_2 = A0_2.thread
    L3_2.Speed = L2_2
  else
    L3_2 = A0_2._target_speed
    if L2_2 > L3_2 then
      L2_2 = L2_2 - A1_2
      L3_2 = A0_2._target_speed
      if L2_2 <= L3_2 then
        L2_2 = A0_2._target_speed
      end
      L3_2 = A0_2.thread
      L3_2.Speed = L2_2
    end
  end
end

L17_1.process_speedup = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.popups
  L4_2 = L3_2
  L3_2 = L3_2.add_offset
  L5_2 = L18_1
  L6_2 = -A1_2
  L7_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L17_1.add_popups_offset = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = battle
  L1_2 = L1_2.Background
  if not L1_2 then
    return
  end
  L1_2 = A0_2.background
  L2_2 = L1_2
  L1_2 = L1_2.IsReady
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_default_background
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.Width
  L3_2 = L1_2.Height
  L4_2 = A0_2.background
  L4_2 = L4_2.Height
  L5_2 = A0_2.background
  L5_2 = L5_2.Width
  L7_2 = L1_2
  L6_2 = L1_2.SetSize
  L8_2 = L5_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Sprite
  L8_2 = L8_2()
  L7_2.Image = L1_2
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Pos = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  A0_2._default_bg = L6_2
  L6_2 = A0_2.background_container
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._default_bg
  L6_2(L7_2, L8_2)
end

L17_1.create_default_background = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = images
  L1_2 = L1_2.load_back
  return L1_2
end

L17_1.get_default_background = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.thread
  if not L1_2 then
    return
  end
  L1_2 = A0_2.thread
  L1_2 = L1_2.Speed
  L2_2 = A0_2._os_platform
  if L2_2 == "winrt" and L1_2 < 0.1 then
    L2_2 = A0_2.path_speed
    if not L2_2 then
      L2_2 = 0
    end
    if L2_2 < 5 then
      L2_2 = A0_2.thread
      L2_2.Speed = 1
      L2_2 = A0_2.path_speed
      if not L2_2 then
        L2_2 = 0
      end
      L2_2 = L2_2 + 1
      A0_2.path_speed = L2_2
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "[BSBattle: path speed]"
      L4_2 = L1_2
      L5_2 = A0_2.thread
      L5_2 = L5_2.Speed
      L6_2 = A0_2.path_speed
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
end

L17_1.path_thread_speed = L20_1
return L17_1
