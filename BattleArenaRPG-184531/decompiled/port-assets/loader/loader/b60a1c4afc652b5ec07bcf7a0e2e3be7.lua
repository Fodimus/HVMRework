local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "loader.loader_ui"
L0_1 = L0_1(L1_1)
L1_1 = 0.2
L2_1 = 1
L3_1 = 0.2
L4_1 = 0.2
L5_1 = "fonts/Play-Bold.ttf"
L6_1 = 0.84
L7_1 = 72
L8_1 = {}
fonts = L8_1
L8_1 = fonts
L9_1 = Sandbox
L9_1 = L9_1.FreeTypeFont
L9_1 = L9_1.Load
L10_1 = application
L10_1 = L10_1.resources
L11_1 = L5_1
L12_1 = {}
L12_1.size = 10
L12_1.outline = true
L12_1.dpi = L7_1
L12_1.x_scale = L6_1
L13_1 = application
L13_1 = L13_1.fonts_scale
L12_1.scale = L13_1
L9_1 = L9_1(L10_1, L11_1, L12_1)
L8_1.m10 = L9_1
L8_1 = fonts
L9_1 = Sandbox
L9_1 = L9_1.FreeTypeFont
L9_1 = L9_1.Load
L10_1 = application
L10_1 = L10_1.resources
L11_1 = L5_1
L12_1 = {}
L12_1.size = 12
L12_1.outline = true
L12_1.dpi = 72
L12_1.x_scale = L6_1
L13_1 = application
L13_1 = L13_1.fonts_scale
L12_1.scale = L13_1
L9_1 = L9_1(L10_1, L11_1, L12_1)
L8_1.m12 = L9_1
L8_1 = Sandbox
L8_1 = L8_1.SystemFont
if L8_1 then
  L8_1 = Sandbox
  L8_1 = L8_1.SystemFont
  L8_1 = L8_1.Load
  L9_1 = application
  L9_1 = L9_1.app
  L10_1 = "System"
  L11_1 = {}
  L11_1.size = 10
  L12_1 = application
  L12_1 = L12_1.fonts_scale
  L11_1.scale = L12_1
  L11_1.outline = true
  L11_1.x_scale = L6_1
  L8_1 = L8_1(L9_1, L10_1, L11_1)
  L9_1 = Sandbox
  L9_1 = L9_1.SystemFont
  L9_1 = L9_1.Load
  L10_1 = application
  L10_1 = L10_1.app
  L11_1 = "System"
  L12_1 = {}
  L12_1.size = 12
  L13_1 = application
  L13_1 = L13_1.fonts_scale
  L12_1.scale = L13_1
  L12_1.outline = true
  L12_1.x_scale = L6_1
  L9_1 = L9_1(L10_1, L11_1, L12_1)
  L10_1 = fonts
  L11_1 = Sandbox
  L11_1 = L11_1.FontChain
  L12_1 = fonts
  L12_1 = L12_1.m10
  L11_1 = L11_1(L12_1)
  L10_1.m10 = L11_1
  L10_1 = fonts
  L10_1 = L10_1.m10
  L11_1 = L10_1
  L10_1 = L10_1.Add
  L12_1 = L8_1
  L10_1(L11_1, L12_1)
  L10_1 = fonts
  L11_1 = Sandbox
  L11_1 = L11_1.FontChain
  L12_1 = fonts
  L12_1 = L12_1.m12
  L11_1 = L11_1(L12_1)
  L10_1.m12 = L11_1
  L10_1 = fonts
  L10_1 = L10_1.m12
  L11_1 = L10_1
  L10_1 = L10_1.Add
  L12_1 = L9_1
  L10_1(L11_1, L12_1)
  L10_1 = fonts
  L11_1 = Sandbox
  L11_1 = L11_1.Font
  L12_1 = fonts
  L12_1 = L12_1.m10
  L11_1 = L11_1(L12_1)
  L10_1.main_10_ol = L11_1
  L10_1 = fonts
  L11_1 = Sandbox
  L11_1 = L11_1.Font
  L12_1 = fonts
  L12_1 = L12_1.m12
  L11_1 = L11_1(L12_1)
  L10_1.main_12_ol = L11_1
else
  L8_1 = fonts
  L9_1 = fonts
  L9_1 = L9_1.m10
  L10_1 = L9_1
  L9_1 = L9_1.CreateMainChild
  L9_1 = L9_1(L10_1)
  L8_1.main_10_ol = L9_1
  L8_1 = fonts
  L9_1 = fonts
  L9_1 = L9_1.m12
  L10_1 = L9_1
  L9_1 = L9_1.CreateMainChild
  L9_1 = L9_1(L10_1)
  L8_1.main_12_ol = L9_1
end
L8_1 = Sandbox
L8_1 = L8_1.FontPass
L9_1 = fonts
L9_1 = L9_1.m10
L9_1 = L9_1.OutlineData
L10_1 = "Outline"
L8_1 = L8_1(L9_1, L10_1)
L8_1.Color = "#000000"
L9_1 = fonts
L9_1 = L9_1.main_10_ol
L10_1 = L9_1
L9_1 = L9_1.AddPass
L11_1 = L8_1
L9_1(L10_1, L11_1)
L9_1 = Sandbox
L9_1 = L9_1.FontPass
L10_1 = fonts
L10_1 = L10_1.m10
L10_1 = L10_1.MainData
L11_1 = "Main"
L9_1 = L9_1(L10_1, L11_1)
L9_1.UseColor = true
L10_1 = fonts
L10_1 = L10_1.main_10_ol
L11_1 = L10_1
L10_1 = L10_1.AddPass
L12_1 = L9_1
L10_1(L11_1, L12_1)
L10_1 = Sandbox
L10_1 = L10_1.FontPass
L11_1 = fonts
L11_1 = L11_1.m12
L11_1 = L11_1.OutlineData
L12_1 = "Outline"
L10_1 = L10_1(L11_1, L12_1)
L8_1 = L10_1
L8_1.Color = "#000000"
L10_1 = fonts
L10_1 = L10_1.main_12_ol
L11_1 = L10_1
L10_1 = L10_1.AddPass
L12_1 = L8_1
L10_1(L11_1, L12_1)
L10_1 = Sandbox
L10_1 = L10_1.FontPass
L11_1 = fonts
L11_1 = L11_1.m12
L11_1 = L11_1.MainData
L12_1 = "Main"
L10_1 = L10_1(L11_1, L12_1)
L9_1 = L10_1
L9_1.UseColor = true
L10_1 = fonts
L10_1 = L10_1.main_12_ol
L11_1 = L10_1
L10_1 = L10_1.AddPass
L12_1 = L9_1
L10_1(L11_1, L12_1)
L10_1 = {}
L11_1 = L1_1 + L2_1
L11_1 = L11_1 + L3_1
L11_1 = L11_1 + L4_1
L10_1.logo_full_time = L11_1
L11_1 = Sandbox
L11_1 = L11_1.ThreadsMgr
L11_1 = L11_1()
L10_1.root_thread = L11_1
L11_1 = L10_1.root_thread
L11_1.DropEmpty = false
L11_1 = Sandbox
L11_1 = L11_1.Container
L11_1 = L11_1()
L10_1._root = L11_1
L11_1 = Sandbox
L11_1 = L11_1.ContainerBlend
L11_1 = L11_1()
L10_1._container = L11_1
L11_1 = L10_1._root
L12_1 = L11_1
L11_1 = L11_1.AddObject
L13_1 = L10_1._container
L11_1(L12_1, L13_1)
L11_1 = {}
L10_1.controls = L11_1
L11_1 = {}
L10_1.images = L11_1
L11_1 = {}
L10_1.shaders = L11_1
L11_1 = loadfile
L12_1 = "loader_data/load.lua"
L13_1 = "bt"
L14_1 = setmetatable
L15_1 = {}
L16_1 = L10_1.images
L15_1.images = L16_1
L16_1 = L10_1.shaders
L15_1.shaders = L16_1
L16_1 = {}
L17_1 = _G
L16_1.__index = L17_1
L14_1, L15_1, L16_1, L17_1, L18_1 = L14_1(L15_1, L16_1)
L11_1, L12_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
if not L11_1 then
  L13_1 = error
  L14_1 = L12_1
  L15_1 = 2
  L13_1(L14_1, L15_1)
end
L13_1 = type
L14_1 = L11_1
L13_1 = L13_1(L14_1)
if L13_1 ~= "function" then
  L13_1 = error
  L14_1 = "expected function, got "
  L15_1 = type
  L16_1 = L11_1
  L15_1 = L15_1(L16_1)
  L16_1 = "("
  L17_1 = tostring
  L18_1 = L11_1
  L17_1 = L17_1(L18_1)
  L18_1 = ")"
  L14_1 = L14_1 .. L15_1 .. L16_1 .. L17_1 .. L18_1
  L15_1 = 2
  L13_1(L14_1, L15_1)
end
L13_1 = L11_1
L13_1()

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.ui
  L2_2 = L2_2.stage_label
  L2_2.Text = A1_2
end

L10_1.set_stage_text = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.ui
  L3_2 = L3_2.progress
  L4_2 = L3_2
  L3_2 = L3_2.set_text
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_stage_text
    L5_2 = ""
    L3_2(L4_2, L5_2)
  end
end

L10_1.set_load_text = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.ui
  L2_2 = L2_2.ver_label
  L2_2.Text = A1_2
end

L10_1.show_version = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.progress_value
  if A1_2 > L2_2 then
    A0_2.progress_value = A1_2
  end
  L2_2 = A0_2.ui
  L2_2 = L2_2.progress
  L3_2 = L2_2
  L2_2 = L2_2.set_value
  L4_2 = A0_2.progress_value
  L2_2(L3_2, L4_2)
end

L10_1.set_progress = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = 0
  end
  A0_2.progress_value = L2_2
  L2_2 = A0_2.ui
  L2_2 = L2_2.progress
  L3_2 = L2_2
  L2_2 = L2_2.set_value
  L4_2 = A0_2.progress_value
  L2_2(L3_2, L4_2)
end

L10_1.reset_progress = L13_1
L13_1 = {}
L14_1 = {}
L14_1.time = L1_1
L13_1.show = L14_1
L14_1 = {}
L14_1.time = L2_1
L14_1.can_process = true
L13_1.present = L14_1
L14_1 = {}
L14_1.time = L3_1
L13_1.hide = L14_1
L14_1 = {}
L14_1.time = L4_1
L13_1.show_scene = L14_1
L14_1 = L13_1.show
L15_1 = L13_1.present
L14_1.next = L15_1
L14_1 = L13_1.present
L15_1 = L13_1.hide
L14_1.next = L15_1
L14_1 = L13_1.hide
L15_1 = L13_1.show_scene
L14_1.next = L15_1
L14_1 = L13_1.hide

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ui
  L1_2 = L1_2.logo
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L3_2 = L3_1
  L1_2(L2_2, L3_2)
end

L14_1.action = L15_1
L14_1 = L13_1.show_scene

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ui
  L1_2 = L1_2.background
  L2_2 = L1_2
  L1_2 = L1_2.show
  L3_2 = L4_1
  L1_2(L2_2, L3_2)
end

L14_1.action = L15_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.progress_value = 0
  L1_2 = application
  L1_2 = L1_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._root
  L1_2(L2_2, L3_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.SetMouseContext
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = L0_1.new
  L2_2 = A0_2
  L3_2 = {}
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.ui = L1_2
  L1_2 = A0_2.ui
  L2_2 = L1_2
  L1_2 = L1_2.show
  L3_2 = A0_2._container
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.ui
  L1_2 = L1_2.logo
  L2_2 = L1_2
  L1_2 = L1_2.show
  L3_2 = L1_1
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.ui
  L1_2 = L1_2.progress
  L2_2 = L1_2
  L1_2 = L1_2.set_value
  L3_2 = A0_2.progress_value
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.ui
  L1_2 = L1_2.busy
  A0_2.busy = L1_2
  L1_2 = os
  L1_2 = L1_2.timems
  L1_2 = L1_2()
  A0_2.start_time = L1_2
  L1_2 = L13_1.show
  A0_2.logo_state = L1_2
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.root_thread
  L1_2(L2_2, L3_2)
end

L10_1.present = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.logo_state
  if L1_2 then
    L1_2 = os
    L1_2 = L1_2.timems
    L1_2 = L1_2()
    L2_2 = A0_2.start_time
    L1_2 = L1_2 - L2_2
    L2_2 = A0_2.logo_state
    L2_2 = L2_2.time
    L2_2 = L2_2 * 1000
    if L1_2 > L2_2 then
      L1_2 = os
      L1_2 = L1_2.timems
      L1_2 = L1_2()
      A0_2.start_time = L1_2
      L1_2 = A0_2.logo_state
      L1_2 = L1_2.next
      A0_2.logo_state = L1_2
      L1_2 = A0_2.logo_state
      if L1_2 then
        L1_2 = A0_2.logo_state
        L1_2 = L1_2.action
        if L1_2 then
          L1_2 = A0_2.logo_state
          L1_2 = L1_2.action
          L2_2 = A0_2
          L1_2(L2_2)
        end
      end
    end
  end
  L1_2 = A0_2.logo_state
  L1_2 = A0_2.logo_state
  L1_2 = not L1_2 or L1_2
  return L1_2
end

L10_1.process_logo = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.logo_state
  L1_2 = not L1_2
  return L1_2
end

L10_1.show_complete = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.ui
  if L1_2 then
    L1_2 = A0_2.ui
    L2_2 = L1_2
    L1_2 = L1_2.resize
    L1_2(L2_2)
  end
end

L10_1.on_resize = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.RenderScreen
  L1_2 = L1_2(L2_2)
  L2_2 = application
  L2_2 = L2_2.scene
  L3_2 = L2_2
  L2_2 = L2_2.RemoveObject
  L4_2 = A0_2._root
  L2_2(L3_2, L4_2)
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A0_2.root_thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
  end
  return L1_2
end

L10_1.destroy = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = A0_2._handler
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_down
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.on_mouse_down = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = A0_2._handler
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_up
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.on_mouse_up = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ui
  L3_2 = L2_2
  L2_2 = L2_2.show_message
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._handler = L2_2
  while true do
    L3_2 = L2_2.complete
    if L3_2 then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
  end
  A0_2._handler = nil
  L4_2 = L2_2
  L3_2 = L2_2.close
  L3_2(L4_2)
end

L10_1.show_error = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  while true do
    L3_2 = A0_2
    L2_2 = A0_2.show_complete
    L2_2 = L2_2(L3_2)
    if L2_2 then
      break
    end
    L3_2 = A0_2
    L2_2 = A0_2.process_logo
    L2_2(L3_2)
    L2_2 = coroutine
    L2_2 = L2_2.yield
    L2_2()
  end
  L2_2 = {}
  L2_2.title = ""
  L3_2 = A1_2.text
  if not L3_2 then
    L3_2 = ""
  end
  L2_2.text = L3_2
  L3_2 = A1_2.button
  if not L3_2 then
    L3_2 = "cancel"
  end
  L2_2.btn = L3_2
  L3_2 = A1_2.feedback
  if L3_2 then
    L3_2 = A1_2.feedback
    L2_2.btn2 = L3_2
  end
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.popup
    if L1_3 then
      L1_3 = A0_3.popup
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
      A0_3.popup = nil
    end
    A0_3.complete = true
  end
  
  L2_2.close = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = "system_popup cancel"
    L1_3(L2_3)
    A0_3.complete = true
  end
  
  L2_2.on_cancel = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = "system_popup cancel2"
    L1_3(L2_3)
    L1_3 = application
    L1_3 = L1_3.send_feedback
    L1_3()
    A0_3.complete = true
  end
  
  L2_2.on_cancel2 = L3_2
  
  function L3_2(A0_3)
    local L1_3
    A0_3.complete = true
  end
  
  L2_2.on_close = L3_2
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.ShowPopup
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  while true do
    L3_2 = L2_2.complete
    if L3_2 then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
  end
  return L2_2
end

L10_1.show_system_error = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.on_mouse_down
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = A2_2
  L8_2 = A3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L10_1.onDown = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
end

L10_1.onMove = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.on_mouse_up
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = A2_2
  L8_2 = A3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L10_1.onUp = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  while true do
    L2_2 = A0_2
    L1_2 = A0_2.show_complete
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L2_2 = A0_2
    L1_2 = A0_2.process_logo
    L1_2(L2_2)
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
  L1_2 = require
  L2_2 = "loader.gdpr_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.create
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  A0_2._handler = L2_2
  while true do
    L3_2 = L2_2.accepted
    if L3_2 then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
  end
  A0_2._handler = nil
  L4_2 = L2_2
  L3_2 = L2_2.close
  L3_2(L4_2)
end

L10_1.show_gdpr = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = require
  L3_2 = "loader.gdpr_erasure_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.create
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  A0_2._handler = L3_2
  while true do
    L4_2 = L3_2.complete
    if L4_2 then
      break
    end
    L4_2 = coroutine
    L4_2 = L4_2.yield
    L4_2()
  end
  A0_2._handler = nil
  L5_2 = L3_2
  L4_2 = L3_2.close
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.show_error
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2.connect_error
  L6_2.text = L7_2
  L7_2 = TRSTR
  L7_2 = L7_2.try_again
  L6_2.button = L7_2
  L7_2 = TRSTR
  L7_2 = L7_2.feedback
  L6_2.feedback = L7_2
  L4_2(L5_2, L6_2)
end

L10_1.show_gdpr_delele_shedule = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.popup_type
  if L2_2 == "gdpr_delete_scheduled" then
    L3_2 = A0_2
    L2_2 = A0_2.show_gdpr_delele_shedule
    L4_2 = {}
    L5_2 = TRSTR
    L6_2 = A1_2.title
    L5_2 = L5_2[L6_2]
    L4_2.caption = L5_2
    L5_2 = TRSTR
    L6_2 = A1_2.description
    L5_2 = L5_2[L6_2]
    L4_2.text = L5_2
    L5_2 = TRSTR
    L6_2 = A1_2.buttons
    L6_2 = L6_2[1]
    L6_2 = L6_2.text
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      L5_2 = TRSTR
      L5_2 = L5_2.CANCEL
    end
    L4_2.cancel_button = L5_2
    L5_2 = TRSTR
    L6_2 = A1_2.buttons
    L6_2 = L6_2[2]
    L6_2 = L6_2.text
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      L5_2 = TRSTR
      L5_2 = L5_2.EXIT
    end
    L4_2.exit_button = L5_2
    L5_2 = A1_2.params
    L5_2 = L5_2.time_left
    L4_2.time_left = L5_2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_error
    L4_2 = {}
    L5_2 = TRSTR
    L6_2 = A1_2.title
    L5_2 = L5_2[L6_2]
    L4_2.caption = L5_2
    L5_2 = TRSTR
    L6_2 = A1_2.description
    L5_2 = L5_2[L6_2]
    L4_2.text = L5_2
    L5_2 = next
    L6_2 = A1_2.buttons
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = TRSTR
      L6_2 = A1_2.buttons
      L6_2 = L6_2[1]
      L6_2 = L6_2.text
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_63
      end
    end
    L5_2 = TRSTR
    L5_2 = L5_2.OK
    ::lbl_63::
    L4_2.button = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2.feedback
    L4_2.feedback = L5_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.show_popup = L14_1
return L10_1
