local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "ui.scene_base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L0_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.name
    L2_2 = L2_2 == "MainScene"
  end
  return L2_2
end

L3_1.transition_effect = L4_1
L4_1 = 0.6

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  if not A1_2 then
    A0_2._transition_back = nil
    L3_2 = nil
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_effects_scene
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerShader
  L4_2 = L4_2()
  L5_2 = shaders
  L5_2 = L5_2.noalpha
  L4_2.Shader = L5_2
  L5_2 = require
  L6_2 = "utils.animation"
  L5_2 = L5_2(L6_2)
  A0_2._transition_origin = A2_2
  A1_2.Hotspot = A2_2
  L4_2.Translate = A2_2
  L7_2 = L4_2
  L6_2 = L4_2.AddObject
  L8_2 = L1_1.new
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.Sprite
  L10_2 = L10_2()
  L9_2.Image = A1_2
  L9_2[1] = L10_2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = L3_2
  L6_2 = L3_2.AddObject
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L7_2 = L4_2
  L6_2 = L4_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.build_sequency
  L8_2 = {}
  L8_2.remove_from_scene = L4_2
  L9_2 = {}
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.ControllerScale
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  L10_2.Begin = 1
  L10_2.End = 1.5
  L10_2[1] = L11_2
  L11_2 = L4_1
  L11_2 = L11_2 * 0.5
  L9_2.time = L11_2
  L9_2[1] = L10_2
  L10_2 = {}
  L11_2 = {}
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerAlpha
  L15_2 = L4_2
  L14_2 = L4_2.GetColorModificator
  L14_2, L15_2 = L14_2(L15_2)
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.Begin = 1
  L12_2.End = 0
  L12_2[1] = L13_2
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.ControllerScale
  L15_2 = L6_2
  L14_2 = L14_2(L15_2)
  L13_2.Begin = 1.5
  L13_2.End = 2
  L13_2[1] = L14_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L12_2 = L4_1
  L12_2 = L12_2 * 0.5
  L10_2.time = L12_2
  
  function L12_2()
    local L0_3, L1_3
    A1_2.Texture = nil
    A0_2._transition_end = true
  end
  
  L10_2.on_end = L12_2
  L10_2[1] = L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2 = L7_2(L8_2)
  A0_2._transition_back = true
  L9_2 = A0_2
  L8_2 = A0_2.start_transition
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L3_1.show_transition = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.Start
  L2_2(L3_2)
end

L3_1.start_transition = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._transition_back = true
  L1_2 = A0_2._transition_origin
  if not L1_2 then
    L1_2 = {}
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.width
    L2_2 = L2_2 / 2
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.height
    L3_2 = L3_2 / 2
    L1_2[1] = L2_2
    L1_2[2] = L3_2
    A0_2._transition_origin = L1_2
  end
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.remove_transit_scenes
  L3_2 = "MainScene"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close_scene
  L1_2(L2_2)
end

L3_1.close_scene_to_main = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2._transition_back
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.pop
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2.gui
  if L1_2 then
    L1_2 = A0_2.gui
    L1_2.enabled = false
  end
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.RenderScreen
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.pop
    L2_2(L3_2)
    return
  end
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  L3_2 = shaders
  L3_2 = L3_2.noalpha
  L2_2.Shader = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.AddObject
  L5_2 = L1_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.Sprite
  L7_2 = L7_2()
  L6_2.Image = L1_2
  L6_2[1] = L7_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.AddObject
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerShader
  L4_2 = L4_2()
  L5_2 = shaders
  L5_2 = L5_2.noalpha
  L4_2.Shader = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.pop
  L5_2 = L5_2(L6_2)
  L6_2 = application
  L6_2 = L6_2.app
  L7_2 = L6_2
  L6_2 = L6_2.RenderScreen
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L1_2.Texture = nil
    return
  end
  L7_2 = L5_2.root_thread
  L7_2.Speed = 0
  L7_2 = L6_2.Texture
  L7_2.Filtered = true
  L7_2 = A0_2._transition_origin
  L6_2.Hotspot = L7_2
  L7_2 = require
  L8_2 = "utils.animation"
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2._transition_origin
  L4_2.Translate = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.AddObject
  L10_2 = L1_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.Sprite
  L12_2 = L12_2()
  L11_2.Image = L6_2
  L11_2[1] = L12_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_effects_scene
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.AddObject
  L11_2 = L3_2
  L9_2(L10_2, L11_2)
  L9_2 = 1
  L11_2 = L4_2
  L10_2 = L4_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L11_2 = L7_2.build_sequency
  L12_2 = {}
  L12_2.remove_from_scene = L3_2
  L13_2 = {}
  L14_2 = {}
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerAlpha
  L18_2 = L4_2
  L17_2 = L4_2.GetColorModificator
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L15_2.Begin = 0
  L15_2.End = 1
  L15_2[1] = L16_2
  L16_2 = {}
  L17_2 = Sandbox
  L17_2 = L17_2.ControllerColor
  L19_2 = L2_2
  L18_2 = L2_2.GetColorModificator
  L18_2, L19_2 = L18_2(L19_2)
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.Begin = "ffffff"
  L16_2.End = "000000"
  L16_2[1] = L17_2
  L17_2 = {}
  L18_2 = Sandbox
  L18_2 = L18_2.ControllerScale
  L19_2 = L10_2
  L18_2 = L18_2(L19_2)
  L17_2.Begin = 2
  L17_2.End = 1.5
  L17_2[1] = L18_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L14_2[3] = L17_2
  L15_2 = L4_1
  L15_2 = L15_2 * 0.5
  L15_2 = L15_2 * L9_2
  L13_2.time = L15_2
  L13_2[1] = L14_2
  L14_2 = {}
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerScale
  L17_2 = L10_2
  L16_2 = L16_2(L17_2)
  L15_2.Begin = 1.5
  L15_2.End = 1
  L15_2[1] = L16_2
  L16_2 = L4_1
  L16_2 = L16_2 * 0.5
  L16_2 = L16_2 * L9_2
  L14_2.time = L16_2
  
  function L16_2()
    local L0_3, L1_3
    L0_3 = L2_1.current_scene
    L1_3 = L5_2
    if L0_3 == L1_3 then
      L0_3 = L5_2.root_thread
      L0_3.Speed = 1
    end
    L1_2.Texture = nil
    L6_2.Texture = nil
  end
  
  L14_2.on_end = L16_2
  L14_2[1] = L15_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2 = L11_2(L12_2)
  L12_2 = application
  L12_2 = L12_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.Start
  L12_2(L13_2)
end

L3_1.close_scene = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.RenderScreen
  L1_2 = L1_2(L2_2)
  A0_2._transition_image = L1_2
  L1_2 = true
  return L1_2
end

L3_1.on_pre_change = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_transition
  L4_2 = A0_2._transition_image
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2._transition_image = nil
end

L3_1.on_post_change = L5_1
return L3_1
