local L0_1, L1_1, L2_1, L3_1
L0_1 = {}

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = setmetatable
  L4_2 = L2_2
  L5_2 = {}
  L6_2 = L0_1
  L5_2.__index = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2
  L4_2 = L2_2
  L3_2 = L2_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  return L2_2
end

L0_1.new = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2.images
  A0_2._images = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._container = L3_2
  A0_2.scene = A1_2
  L3_2 = A0_2._container
  L3_2.Order = -1
end

L0_1._init = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._images
  L1_2 = L1_2.logo
  L2_2 = A0_2.scene
  L2_2 = L2_2.ru_logo
  if L2_2 then
    L2_2 = A0_2._images
    L1_2 = L2_2.logo_ru
  end
  L2_2 = L1_2.Width
  L3_2 = L1_2.Height
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 - L2_2
  L5_2 = L5_2 / 2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 - L3_2
  L6_2 = L6_2 / 2
  L7_2 = L2_2
  L8_2 = L3_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L5_2.container = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L6_2.Image = L1_2
  L6_2.Pos = L4_2
  L7_2 = L5_2.container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = L5_2.container
  L8_2 = L7_2
  L7_2 = L7_2.GetColorModificator
  L7_2 = L7_2(L8_2)
  L5_2.cm = L7_2
  L7_2 = L5_2.cm
  L7_2.Alpha = 0
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = L5_2.cm
  L7_2 = L7_2(L8_2)
  L5_2.ca = L7_2
  L7_2 = A0_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = {}
    L2_3 = application
    L2_3 = L2_3.size
    L2_3 = L2_3.width
    L3_3 = L2_2
    L2_3 = L2_3 - L3_3
    L2_3 = L2_3 / 2
    L3_3 = application
    L3_3 = L3_3.size
    L3_3 = L3_3.height
    L4_3 = L3_2
    L3_3 = L3_3 - L4_3
    L3_3 = L3_3 / 2
    L4_3 = L2_2
    L5_3 = L3_2
    L1_3[1] = L2_3
    L1_3[2] = L3_3
    L1_3[3] = L4_3
    L1_3[4] = L5_3
    L4_2 = L1_3
    L1_3 = L4_2
    L6_2.Pos = L1_3
  end
  
  L5_2.resize = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_3.ca
    L3_3 = A0_3.cm
    L3_3 = L3_3.Alpha
    L2_3.Begin = L3_3
    L2_3.End = 0
    L3_3 = A0_3.processor
    if not L3_3 then
      L3_3 = Sandbox
      L3_3 = L3_3.Processor
      L3_3 = L3_3()
    end
    L3_3.Time = A1_3
    L3_3.Controller = L2_3
    
    function L4_3()
      local L0_4, L1_4
      A0_3.visible = false
      L0_4 = A0_3.container
      L1_4 = L0_4
      L0_4 = L0_4.RemoveFromScene
      L0_4(L1_4)
    end
    
    L3_3.OnEnd = L4_3
    L5_3 = L3_3
    L4_3 = L3_3.Start
    L4_3(L5_3)
    L4_3 = L7_2.scene
    L4_3 = L4_3.root_thread
    L5_3 = L4_3
    L4_3 = L4_3.AddThread
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
  end
  
  L5_2.hide = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    A0_3.visible = true
    L2_3 = A0_3.ca
    L2_3.Begin = 0
    L2_3.End = 1
    L3_3 = Sandbox
    L3_3 = L3_3.Processor
    L3_3 = L3_3()
    L3_3.Time = A1_3
    L3_3.Controller = L2_3
    L5_3 = L3_3
    L4_3 = L3_3.Start
    L4_3(L5_3)
    L4_3 = L7_2.scene
    L4_3 = L4_3.root_thread
    L5_3 = L4_3
    L4_3 = L4_3.AddThread
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
    A0_3.processor = L3_3
  end
  
  L5_2.show = L8_2
  L8_2 = A0_2._container
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L5_2.container
  L8_2(L9_2, L10_2)
  return L5_2
end

L0_1.create_logo = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L2_2.complete = false
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L4_2 = {}
  L5_2 = 300
  L6_2 = 110
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L6_2 = L3_2
  L5_2 = L3_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  L8_2 = L4_2[1]
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / 2
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  L9_2 = L4_2[2]
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 / 2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = Sandbox
  L5_2 = L5_2.ContainerShader
  L5_2 = L5_2()
  L6_2 = A0_2.scene
  L6_2 = L6_2.shaders
  L6_2 = L6_2.pattern
  L5_2.Shader = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L5_2.MaskTransform
  L7_2 = L3_2.Translate
  L7_2 = L7_2 * -1
  L6_2.Translate = L7_2
  L6_2 = A0_2._images
  L6_2 = L6_2.background_pattern
  L6_2 = L6_2.Texture
  L5_2.Texture = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.AddObject
  L9_2 = A0_2
  L8_2 = A0_2.make_box
  L10_2 = A0_2._images
  L10_2 = L10_2.background_mask
  L11_2 = {}
  L12_2 = 0
  L13_2 = 0
  L14_2 = L4_2[1]
  L15_2 = L4_2[2]
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2, L10_2, L11_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2 = L3_2
  L6_2 = L3_2.AddObject
  L9_2 = A0_2
  L8_2 = A0_2.make_box
  L10_2 = A0_2._images
  L10_2 = L10_2.background_frame
  L11_2 = {}
  L12_2 = 0
  L13_2 = 0
  L14_2 = L4_2[1]
  L15_2 = L4_2[2]
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2, L10_2, L11_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L6_2 = A1_2.feedback
  if L6_2 then
    L6_2 = {}
    L7_2 = 160
    L8_2 = 70
    L9_2 = 100
    L10_2 = 26
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    if L6_2 then
      goto lbl_86
    end
  end
  L6_2 = {}
  L7_2 = 100
  L8_2 = 70
  L9_2 = 100
  L10_2 = 26
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  ::lbl_86::
  L8_2 = A0_2
  L7_2 = A0_2.make_button
  L9_2 = L3_2
  L10_2 = L6_2
  L11_2 = A1_2.button
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = A0_2._container
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L3_2
  L8_2(L9_2, L10_2)
  L2_2.container = L3_2
  L8_2 = A1_2.caption
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.make_label
    L10_2 = L3_2
    L11_2 = {}
    L12_2 = 40
    L13_2 = 4
    L14_2 = 220
    L15_2 = 16
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = A1_2.caption
    L8_2.Text = L9_2
    L9_2 = A0_2
    L8_2 = A0_2.make_textbox
    L10_2 = L3_2
    L11_2 = {}
    L12_2 = 0
    L13_2 = 25
    L14_2 = L4_2[1]
    L15_2 = 40
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L12_2 = fonts
    L12_2 = L12_2.main_10
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = A1_2.text
    L8_2.Text = L9_2
  else
    L9_2 = A0_2
    L8_2 = A0_2.make_textbox
    L10_2 = L3_2
    L11_2 = {}
    L12_2 = 0
    L13_2 = 20
    L14_2 = L4_2[1]
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L12_2 = fonts
    L12_2 = L12_2.main_10
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = A1_2.text
    L8_2.Text = L9_2
  end
  L8_2 = nil
  L9_2 = A1_2.feedback
  if L9_2 then
    L10_2 = A0_2
    L9_2 = A0_2.make_button
    L11_2 = L3_2
    L12_2 = {}
    L13_2 = 40
    L14_2 = 70
    L15_2 = 100
    L16_2 = 26
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L12_2[3] = L15_2
    L12_2[4] = L16_2
    L13_2 = A1_2.feedback
    L14_2 = A0_2._images
    L14_2 = L14_2.button_red
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L8_2 = L9_2
  end
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L8_2
    if L2_3 then
      L2_3 = L8_2
      L3_3 = L2_3
      L2_3 = L2_3.on_mouse_down
      L4_3 = A1_3
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L2_3 = true
        return L2_3
      end
    end
    L2_3 = L7_2
    L3_3 = L2_3
    L2_3 = L2_3.on_mouse_down
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L2_2.on_mouse_down = L9_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L8_2
    if L2_3 then
      L2_3 = L8_2
      L3_3 = L2_3
      L2_3 = L2_3.on_mouse_up
      L4_3 = A1_3
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L2_3 = application
        L2_3 = L2_3.send_feedback
        L2_3()
        A0_3.complete = true
      end
    end
    L2_3 = L7_2
    L3_3 = L2_3
    L2_3 = L2_3.on_mouse_up
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      A0_3.complete = true
    end
  end
  
  L2_2.on_mouse_up = L9_2
  
  function L9_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.container
    L2_3 = L1_3
    L1_3 = L1_3.RemoveFromScene
    L1_3(L2_3)
  end
  
  L2_2.close = L9_2
  return L2_2
end

L0_1.show_message = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.self
  if not L2_2 then
    L2_2 = {}
  end
  L2_2.complete = false
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L4_2 = A1_2.window
  L4_2 = L4_2.size
  L6_2 = L3_2
  L5_2 = L3_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  L8_2 = L4_2[1]
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / 2
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  L9_2 = L4_2[2]
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 / 2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = Sandbox
  L5_2 = L5_2.ContainerShader
  L5_2 = L5_2()
  L6_2 = A0_2.scene
  L6_2 = L6_2.shaders
  L6_2 = L6_2.pattern
  L5_2.Shader = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L5_2.MaskTransform
  L7_2 = L3_2.Translate
  L7_2 = L7_2 * -1
  L6_2.Translate = L7_2
  L6_2 = A0_2._images
  L6_2 = L6_2.background_pattern
  L6_2 = L6_2.Texture
  L5_2.Texture = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.make_box
  L8_2 = A0_2._images
  L8_2 = L8_2.background_mask
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L12_2 = L4_2[1]
  L13_2 = L4_2[2]
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.make_box
  L9_2 = A0_2._images
  L9_2 = L9_2.background_frame
  L10_2 = {}
  L11_2 = 0
  L12_2 = 0
  L13_2 = L4_2[1]
  L14_2 = L4_2[2]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L3_2
  L8_2 = L3_2.AddObject
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L2_2.buttons = L8_2
  L8_2 = A1_2.button
  if L8_2 then
    L8_2 = {}
    L9_2 = L4_2[1]
    L9_2 = L9_2 - 100
    L9_2 = L9_2 / 2
    L10_2 = L4_2[2]
    L10_2 = L10_2 - 32
    L10_2 = L10_2 - 10
    L11_2 = 100
    L12_2 = 32
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L8_2[3] = L11_2
    L8_2[4] = L12_2
    L10_2 = A0_2
    L9_2 = A0_2.make_button
    L11_2 = L3_2
    L12_2 = L8_2
    L13_2 = A1_2.button
    L13_2 = L13_2.text
    L14_2 = A1_2.button
    L14_2 = L14_2.skin
    L15_2 = A1_2.button
    L15_2 = L15_2.font
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = A1_2.button
    L10_2 = L10_2.on_up
    L9_2.on_up = L10_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2.buttons
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L8_2 = A0_2._container
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L3_2
  L8_2(L9_2, L10_2)
  L2_2.container = L3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = ipairs
    L3_3 = A0_3.buttons
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L8_3 = L6_3
      L7_3 = L6_3.on_mouse_down
      L9_3 = A1_3
      L7_3 = L7_3(L8_3, L9_3)
      if L7_3 then
        L7_3 = true
        return L7_3
      end
    end
    L2_3 = false
    return L2_3
  end
  
  L2_2.on_mouse_down = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = ipairs
    L3_3 = A0_3.buttons
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L8_3 = L6_3
      L7_3 = L6_3.on_mouse_up
      L9_3 = A1_3
      L7_3 = L7_3(L8_3, L9_3)
      if L7_3 then
        L8_3 = L6_3
        L7_3 = L6_3.on_up
        L7_3(L8_3)
        L7_3 = true
        return L7_3
      end
    end
  end
  
  L2_2.on_mouse_up = L8_2
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.container
    L2_3 = L1_3
    L1_3 = L1_3.RemoveFromScene
    L1_3(L2_3)
  end
  
  L2_2.close = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L4_2[2] = A1_3
    L2_3 = L3_2
    L3_3 = L2_3
    L2_3 = L2_3.GetTransformModificator
    L2_3 = L2_3(L3_3)
    L3_3 = {}
    L4_3 = application
    L4_3 = L4_3.size
    L4_3 = L4_3.width
    L5_3 = L4_2[1]
    L4_3 = L4_3 - L5_3
    L4_3 = L4_3 / 2
    L5_3 = application
    L5_3 = L5_3.size
    L5_3 = L5_3.height
    L6_3 = L4_2[2]
    L5_3 = L5_3 - L6_3
    L5_3 = L5_3 / 2
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L2_3.Translate = L3_3
    L2_3 = {}
    L3_3 = L4_2[1]
    L4_3 = L4_2[2]
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L6_2.Size = L2_3
    L2_3 = {}
    L3_3 = L4_2[1]
    L4_3 = L4_2[2]
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L7_2.Size = L2_3
    L2_3 = A1_2.button
    if L2_3 then
      L2_3 = A0_3.buttons
      L2_3 = L2_3[1]
      L3_3 = L2_3
      L2_3 = L2_3.set_pos
      L4_3 = L4_2[1]
      L4_3 = L4_3 - 100
      L4_3 = L4_3 / 2
      L5_3 = L4_2[2]
      L5_3 = L5_3 - 32
      L5_3 = L5_3 - 10
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L2_2.set_height = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = table
    L2_3 = L2_3.insert
    L3_3 = A0_3.buttons
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.add_button = L8_2
  return L2_2
end

L0_1.msg_create_message_box = L1_1
L1_1 = {}
L1_1.__index = L1_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.cont
  L3_2 = L2_2
  L2_2 = L2_2.GlobalToLocal
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.x
  L4_2 = A0_2.rect
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = L2_2.y
    L4_2 = A0_2.rect
    L4_2 = L4_2[2]
    if L3_2 > L4_2 then
      L3_2 = L2_2.x
      L4_2 = A0_2.rect
      L4_2 = L4_2[1]
      L5_2 = A0_2.rect
      L5_2 = L5_2[3]
      L4_2 = L4_2 + L5_2
      if L3_2 < L4_2 then
        L3_2 = L2_2.y
        L4_2 = A0_2.rect
        L4_2 = L4_2[2]
        L5_2 = A0_2.rect
        L5_2 = L5_2[4]
        L4_2 = L4_2 + L5_2
        if L3_2 < L4_2 then
          L3_2 = true
          return L3_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L1_1.hit = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.hit
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_pressed
    L4_2 = true
    L2_2(L3_2, L4_2)
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L1_1.on_mouse_down = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_pressed
  L4_2 = false
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.hit
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L1_1.on_mouse_up = L2_1
L2_1 = 0.9

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.pressed
  if L2_2 ~= A1_2 then
    L2_2 = A0_2.tr
    if L2_2 then
      if A1_2 then
        L2_2 = A0_2.tr
        L3_2 = A0_2.pos
        L4_2 = A0_2.pr_tr
        L3_2 = L3_2 + L4_2
        L2_2.Translate = L3_2
        L2_2 = A0_2.tr
        L3_2 = L2_1
        L2_2.Scale = L3_2
      else
        L2_2 = A0_2.tr
        L3_2 = A0_2.pos
        L2_2.Translate = L3_2
        L2_2 = A0_2.tr
        L2_2.Scale = 1
      end
    end
    A0_2.pressed = A1_2
  end
end

L1_1.set_pressed = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.cont
  L4_2 = {}
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
  L3_2 = Sandbox
  L3_2 = L3_2.Vector2f
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.pos = L3_2
end

L1_1.set_pos = L3_1
L0_1.btn_mt = L1_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L7_2 = {}
  L8_2 = A2_2[1]
  L9_2 = A2_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Translate = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.make_box
  L9_2 = A4_2 or L9_2
  if not A4_2 then
    L9_2 = A0_2._images
    L9_2 = L9_2.button_green
  end
  L10_2 = {}
  L11_2 = 0
  L12_2 = 0
  L13_2 = A2_2[3]
  L14_2 = A2_2[4]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L6_2
  L8_2 = L6_2.AddObject
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.make_label
  L10_2 = L6_2
  L11_2 = {}
  L12_2 = 0
  L13_2 = 0
  L14_2 = A2_2[3]
  L15_2 = A2_2[4]
  L15_2 = L15_2 - 2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L12_2 = A5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2.Text = A3_2
  L9_2 = {}
  L9_2.cont = L6_2
  L10_2 = {}
  L11_2 = 0
  L12_2 = 0
  L13_2 = A2_2[3]
  L14_2 = A2_2[4]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L9_2.rect = L10_2
  L9_2.lablel = L8_2
  L9_2.pressed = false
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = A2_2[1]
  L12_2 = A2_2[2]
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.pos = L10_2
  L11_2 = L6_2
  L10_2 = L6_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L9_2.tr = L10_2
  L10_2 = A4_2 or L10_2
  if not A4_2 then
    L10_2 = A0_2._images
    L10_2 = L10_2.button_green
  end
  L7_2.Image = L10_2
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = A2_2[3]
  L12_2 = L2_1
  L12_2 = 1 - L12_2
  L11_2 = L11_2 * L12_2
  L11_2 = L11_2 * 0.5
  L12_2 = A2_2[4]
  L13_2 = L2_1
  L13_2 = 1 - L13_2
  L12_2 = L12_2 * L13_2
  L12_2 = L12_2 * 0.5
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.pr_tr = L10_2
  L10_2 = setmetatable
  L11_2 = L9_2
  L12_2 = L1_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2 = L10_2
  L11_2 = A1_2
  L10_2 = A1_2.AddObject
  L12_2 = L6_2
  L10_2(L11_2, L12_2)
  return L9_2
end

L0_1.make_button = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L4_2 = {}
  L5_2 = A1_2[1]
  L6_2 = A1_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L6_2 = A0_2
  L5_2 = A0_2.make_box
  L7_2 = A0_2._images
  L7_2 = L7_2.progress_bg_new
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L11_2 = A1_2[3]
  L12_2 = A1_2[4]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L4_2
  L6_2 = L4_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.AddObject
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L8_2 = A0_2
  L7_2 = A0_2.make_box
  L9_2 = A0_2._images
  L9_2 = L9_2.progress_fg_mask_new
  L10_2 = {}
  L11_2 = 19
  L12_2 = 9.5
  L13_2 = A1_2[3]
  L14_2 = A1_2[4]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L6_2
  L8_2 = L6_2.AddObject
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L9_2 = L3_2
  L8_2 = L3_2.AddObject
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L8_2.bg = L5_2
  L8_2.fg = L7_2
  L8_2._y_pos = A2_2
  L9_2 = A1_2[3]
  L9_2 = L9_2 - 38
  L8_2.width = L9_2
  L9_2 = A1_2[4]
  L9_2 = L9_2 - 20
  L8_2.height = L9_2
  L8_2.max_progress = 100
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = A0_3.width
    L2_3 = L2_3 * 0.6
    L3_3 = A0_3.width
    L3_3 = L3_3 * 0.4
    L4_3 = L3_3 * A1_3
    L5_3 = A0_3.max_progress
    L4_3 = L4_3 / L5_3
    L4_3 = L2_3 + L4_3
    L5_3 = A0_3.fg
    L6_3 = {}
    L7_3 = L4_3
    L8_3 = A0_3.height
    L6_3[1] = L7_3
    L6_3[2] = L8_3
    L5_3.Size = L6_3
  end
  
  L8_2.set_value = L9_2
  
  function L9_2(A0_3, A1_3)
    local L2_3
    L2_3 = A0_3.label
    L2_3.Text = A1_3
  end
  
  L8_2.set_text = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.make_label
  L11_2 = L3_2
  L12_2 = {}
  L13_2 = 0
  L14_2 = 2
  L15_2 = A1_2[3]
  L16_2 = A1_2[4]
  L16_2 = L16_2 - 6
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L13_2 = fonts
  L13_2 = L13_2.main_12_ol
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L8_2.label = L9_2
  L9_2.Text = ""
  L10_2 = A0_2.scene_container
  L11_2 = L10_2
  L10_2 = L10_2.AddObject
  L12_2 = L3_2
  L10_2(L11_2, L12_2)
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = {}
    L2_3 = application
    L2_3 = L2_3.size
    L2_3 = L2_3.width
    L3_3 = A0_3.width
    L2_3 = L2_3 - L3_3
    L2_3 = L2_3 - 29
    L2_3 = L2_3 / 2
    L3_3 = application
    L3_3 = L3_3.size
    L3_3 = L3_3.rect
    L3_3 = L3_3.y
    L4_3 = application
    L4_3 = L4_3.size
    L4_3 = L4_3.rect
    L4_3 = L4_3.h
    L5_3 = A0_3._y_pos
    L4_3 = L4_3 * L5_3
    L3_3 = L3_3 + L4_3
    L3_3 = L3_3 - 14
    L1_3[1] = L2_3
    L1_3[2] = L3_3
    L3_2.Translate = L1_3
  end
  
  L8_2.resize = L10_2
  L11_2 = L8_2
  L10_2 = L8_2.resize
  L10_2(L11_2)
  return L8_2
end

L0_1.create_progress = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = Sandbox
  L4_2 = L4_2.Label
  L4_2 = L4_2()
  L5_2 = A3_2 or L5_2
  if not A3_2 then
    L5_2 = fonts
    L5_2 = L5_2.main_10_ol
  end
  L4_2.Font = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.FontAlign
  L5_2 = L5_2.ALIGN_CENTER
  L4_2.Align = L5_2
  L5_2 = {}
  L6_2 = A2_2[1]
  L7_2 = A2_2[3]
  L7_2 = L7_2 * 0.5
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2[2]
  L8_2 = A2_2[4]
  L8_2 = L8_2 * 0.5
  L7_2 = L7_2 + L8_2
  L7_2 = L7_2 + 4
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L0_1.make_label = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = Sandbox
  L4_2 = L4_2.TextBox
  L4_2 = L4_2()
  L5_2 = A3_2 or L5_2
  if not A3_2 then
    L5_2 = fonts
    L5_2 = L5_2.main_10_ol
  end
  L4_2.Font = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.FontAlign
  L5_2 = L5_2.ALIGN_CENTER
  L4_2.Align = L5_2
  L5_2 = {}
  L6_2 = A2_2[1]
  L7_2 = A2_2[3]
  L7_2 = L7_2 * 0.5
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L5_2 = A2_2[4]
  if L5_2 then
    L5_2 = A2_2[3]
    L4_2.Width = L5_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L0_1.make_textbox = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if A3_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.ColorizedSpriteBox
    L4_2 = L4_2()
    if L4_2 then
      goto lbl_11
    end
  end
  L4_2 = Sandbox
  L4_2 = L4_2.SpriteBox
  L4_2 = L4_2()
  ::lbl_11::
  L4_2.Image = A1_2
  L5_2 = {}
  L6_2 = A2_2[1]
  L7_2 = A2_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L5_2 = {}
  L6_2 = A2_2[3]
  L7_2 = A2_2[4]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Size = L5_2
  if A3_2 then
    L4_2.Color = A3_2
  end
  return L4_2
end

L0_1.make_box = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.AddObject
  L4_2 = A0_2._container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_background
  L2_2 = L2_2(L3_2)
  A0_2.background = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2.scene_container = L2_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.scene_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scene_container
  L3_2 = L2_2
  L2_2 = L2_2.SetColorModificator
  L4_2 = A0_2.background
  L4_2 = L4_2.container
  L5_2 = L4_2
  L4_2 = L4_2.GetColorModificator
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 - 250
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.rect
  L4_2 = L4_2.y
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.rect
  L5_2 = L5_2.h
  L5_2 = L5_2 * 0.93
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 - 14
  L5_2 = 250
  L6_2 = 32
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L4_2 = A0_2
  L3_2 = A0_2.create_progress
  L5_2 = L2_2
  L6_2 = 0.93
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.progress = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Label
  L3_2 = L3_2()
  A0_2.ver_label = L3_2
  L3_2 = A0_2.ver_label
  L4_2 = fonts
  L4_2 = L4_2.main_10_ol
  L3_2.Font = L4_2
  L3_2 = A0_2.ver_label
  L4_2 = Sandbox
  L4_2 = L4_2.FontAlign
  L4_2 = L4_2.ALIGN_RIGHT
  L3_2.Align = L4_2
  L3_2 = A0_2.ver_label
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.rect
  L5_2 = L5_2.x
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.rect
  L6_2 = L6_2.w
  L5_2 = L5_2 + L6_2
  L5_2 = L5_2 - 4
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.rect
  L6_2 = L6_2.h
  L6_2 = L6_2 - 10
  L6_2 = L6_2 + 4
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Pos = L4_2
  L3_2 = A0_2.scene_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.ver_label
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.make_label
  L5_2 = A0_2.scene_container
  L6_2 = {}
  L7_2 = L2_2[1]
  L7_2 = L7_2 + 2.5
  L8_2 = L2_2[2]
  L9_2 = L2_2[4]
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 + 16
  L9_2 = L2_2[3]
  L10_2 = L2_2[4]
  L10_2 = L10_2 - 6
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L7_2 = fonts
  L7_2 = L7_2.main_10_ol
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.stage_label = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.create_busy_indicator
  L5_2 = A0_2.scene_container
  L6_2 = {}
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 - 64
  L7_2 = L7_2 / 2
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 - 64
  L8_2 = L8_2 / 2
  L9_2 = 64
  L10_2 = 64
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.busy = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.create_logo
  L3_2 = L3_2(L4_2)
  A0_2.logo = L3_2
end

L0_1.show = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.background
  if L1_2 then
    L1_2 = A0_2.background
    L2_2 = L1_2
    L1_2 = L1_2.resize
    L1_2(L2_2)
  end
  L1_2 = A0_2.ver_label
  if L1_2 then
    L1_2 = A0_2.ver_label
    L2_2 = {}
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.x
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.rect
    L4_2 = L4_2.w
    L3_2 = L3_2 + L4_2
    L3_2 = L3_2 - 4
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.rect
    L4_2 = L4_2.h
    L4_2 = L4_2 - 10
    L4_2 = L4_2 + 4
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L1_2.Pos = L2_2
  end
  L1_2 = A0_2.stage_label
  if L1_2 then
    L1_2 = {}
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.width
    L3_2 = A0_2.progress
    L3_2 = L3_2.width
    L2_2 = L2_2 - L3_2
    L2_2 = L2_2 / 2
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.y
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.rect
    L4_2 = L4_2.h
    L5_2 = A0_2.progress
    L5_2 = L5_2._y_pos
    L4_2 = L4_2 * L5_2
    L3_2 = L3_2 + L4_2
    L3_2 = L3_2 - 14
    L4_2 = A0_2.progress
    L4_2 = L4_2.width
    L5_2 = A0_2.progress
    L5_2 = L5_2.height
    L1_2[1] = L2_2
    L1_2[2] = L3_2
    L1_2[3] = L4_2
    L1_2[4] = L5_2
    L2_2 = A0_2.stage_label
    L3_2 = {}
    L4_2 = L1_2[1]
    L5_2 = L1_2[3]
    L5_2 = L5_2 * 0.5
    L4_2 = L4_2 + L5_2
    L4_2 = L4_2 + 2.5
    L5_2 = L1_2[2]
    L6_2 = L1_2[4]
    L5_2 = L5_2 - L6_2
    L6_2 = L1_2[4]
    L6_2 = L6_2 * 0.5
    L5_2 = L5_2 + L6_2
    L5_2 = L5_2 + 6
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.Pos = L3_2
  end
  L1_2 = A0_2.busy
  if L1_2 then
    L1_2 = A0_2.busy
    L1_2 = L1_2._tr
    L2_2 = {}
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L3_2 = L3_2 / 2
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.height
    L4_2 = L4_2 / 2
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L1_2.Translate = L2_2
  end
  L1_2 = A0_2.progress
  if L1_2 then
    L1_2 = A0_2.progress
    L2_2 = L1_2
    L1_2 = L1_2.resize
    L1_2(L2_2)
  end
  L1_2 = A0_2.logo
  if L1_2 then
    L1_2 = A0_2.logo
    L2_2 = L1_2
    L1_2 = L1_2.resize
    L1_2(L2_2)
  end
end

L0_1.resize = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.RemoveFromScene
  L1_2(L2_2)
  L1_2 = A0_2.background
  if L1_2 then
    L1_2 = A0_2.background
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
  end
end

L0_1.close = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = Sandbox
  L1_2 = L1_2.Background
  L1_2 = L1_2()
  L1_2.Fullscreen = false
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.AddObject
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L3_2 = "loader_data/bg.jpg"
  L4_2 = A0_2.scene
  L4_2 = L4_2.ru_bg
  if L4_2 then
    L3_2 = "loader_data/bg_ru.jpg"
  end
  L5_2 = L1_2
  L4_2 = L1_2.Load
  L6_2 = L3_2
  L7_2 = application
  L7_2 = L7_2.resources
  L4_2(L5_2, L6_2, L7_2)
  L1_2.Filtered = true
  L2_2.Order = -1
  L4_2 = {}
  L4_2.visual = L1_2
  L4_2.container = L2_2
  L5_2 = L1_2.Width
  L4_2.width = L5_2
  L5_2 = L1_2.Height
  L4_2.height = L5_2
  L5_2 = L4_2.container
  L6_2 = L5_2
  L5_2 = L5_2.GetColorModificator
  L5_2 = L5_2(L6_2)
  L5_2.Color = "#000000"
  L6_2 = A0_2
  L7_2 = A0_2.scene
  L7_2 = L7_2._root
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = L4_2.container
  L7_2(L8_2, L9_2)
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = A0_3.container
    L3_3 = L2_3
    L2_3 = L2_3.GetColorModificator
    L2_3 = L2_3(L3_3)
    L3_3 = Sandbox
    L3_3 = L3_3.ControllerColor
    L4_3 = L2_3
    L3_3 = L3_3(L4_3)
    L3_3.Begin = "#000000"
    L3_3.End = "#ffffff"
    L4_3 = Sandbox
    L4_3 = L4_3.Processor
    L4_3 = L4_3()
    L4_3.Time = A1_3
    L4_3.Controller = L3_3
    L6_3 = L4_3
    L5_3 = L4_3.Start
    L5_3(L6_3)
    L5_3 = L6_2.scene
    L5_3 = L5_3.root_thread
    L6_3 = L5_3
    L5_3 = L5_3.AddThread
    L7_3 = L4_3
    L5_3(L6_3, L7_3)
  end
  
  L4_2.show = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = application
    L1_3 = L1_3.size
    L1_3 = L1_3.height
    L2_3 = A0_3.height
    L1_3 = L1_3 / L2_3
    L2_3 = application
    L2_3 = L2_3.size
    L2_3 = L2_3.width
    L3_3 = A0_3.width
    L2_3 = L2_3 / L3_3
    if L1_3 < L2_3 then
      L1_3 = L2_3
    end
    L3_3 = L2_2
    L4_3 = L3_3
    L3_3 = L3_3.GetTransformModificator
    L3_3 = L3_3(L4_3)
    L3_3.Scale = L1_3
    L3_3 = L2_2
    L4_3 = L3_3
    L3_3 = L3_3.GetTransformModificator
    L3_3 = L3_3(L4_3)
    L4_3 = {}
    L5_3 = application
    L5_3 = L5_3.size
    L5_3 = L5_3.width
    L6_3 = A0_3.width
    L6_3 = L6_3 * L1_3
    L5_3 = L5_3 - L6_3
    L5_3 = L5_3 / 2
    L6_3 = application
    L6_3 = L6_3.size
    L6_3 = L6_3.height
    L7_3 = A0_3.height
    L7_3 = L7_3 * L1_3
    L6_3 = L6_3 - L7_3
    L4_3[1] = L5_3
    L4_3[2] = L6_3
    L3_3.Translate = L4_3
  end
  
  L4_2.resize = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.visual
    L2_3 = L1_3
    L1_3 = L1_3.Clear
    L1_3(L2_3)
  end
  
  L4_2.release = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.resize
  L7_2(L8_2)
  return L4_2
end

L0_1.create_background = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L3_2._container = L4_2
  L3_2._root = A0_2
  L4_2 = 0
  L5_2 = 1
  L6_2 = 12
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = Sandbox
    L9_2 = L9_2.Container
    L9_2 = L9_2()
    L9_2.Angle = L4_2
    L10_2 = Sandbox
    L10_2 = L10_2.Sprite
    L10_2 = L10_2()
    L11_2 = A0_2._images
    L11_2 = L11_2.camomile_dark
    L10_2.Image = L11_2
    L11_2 = math
    L11_2 = L11_2.pi
    L11_2 = L11_2 / 6
    L4_2 = L4_2 + L11_2
    L12_2 = L9_2
    L11_2 = L9_2.AddObject
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    if L8_2 <= 3 then
      L11_2 = Sandbox
      L11_2 = L11_2.ColorizedSprite
      L11_2 = L11_2()
      L12_2 = A0_2._images
      L12_2 = L12_2.camomile_light
      L11_2.Image = L12_2
      L13_2 = L9_2
      L12_2 = L9_2.AddObject
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      L12_2 = L8_2 / 3
      L11_2.Alpha = L12_2
    end
    L11_2 = L3_2._container
    L12_2 = L11_2
    L11_2 = L11_2.AddObject
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  L5_2 = L3_2._container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L3_2._tr = L5_2
  L5_2 = L3_2._container
  L6_2 = L5_2
  L5_2 = L5_2.GetColorModificator
  L5_2 = L5_2(L6_2)
  L3_2._clr = L5_2
  L5_2 = L3_2._clr
  L5_2.Alpha = 0
  L5_2 = L3_2._tr
  L6_2 = {}
  L7_2 = A2_2[1]
  L8_2 = A2_2[3]
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L8_2 = A2_2[2]
  L9_2 = A2_2[4]
  L9_2 = L9_2 / 2
  L8_2 = L8_2 + L9_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L3_2._show_hide_pr = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.ControllerAlpha
  L6_2 = L3_2._clr
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2._show_hide_pr
  L6_2.Controller = L5_2
  L3_2._shown = false
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3._shown
    if not L1_3 then
      A0_3._shown = true
      L1_3 = A0_3._clr
      L1_3 = L1_3.Alpha
      L5_2.Begin = L1_3
      L5_2.End = 1
      L1_3 = A0_3._show_hide_pr
      L1_3.Time = 0.3
      L1_3 = A0_3._show_hide_pr
      L2_3 = L1_3
      L1_3 = L1_3.Start
      L1_3(L2_3)
      L1_3 = A0_3._root
      L1_3 = L1_3.scene
      L1_3 = L1_3.root_thread
      L2_3 = L1_3
      L1_3 = L1_3.AddThread
      L3_3 = A0_3._show_hide_pr
      L1_3(L2_3, L3_3)
    end
  end
  
  L3_2.show = L6_2
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3._shown
    if L1_3 then
      A0_3._shown = false
      L1_3 = A0_3._clr
      L1_3 = L1_3.Alpha
      L5_2.Begin = L1_3
      L5_2.End = 0
      L1_3 = A0_3._show_hide_pr
      L1_3.Time = 0.3
      L1_3 = A0_3._show_hide_pr
      L2_3 = L1_3
      L1_3 = L1_3.Start
      L1_3(L2_3)
      L1_3 = A0_3._root
      L1_3 = L1_3.scene
      L1_3 = L1_3.root_thread
      L2_3 = L1_3
      L1_3 = L1_3.AddThread
      L3_3 = A0_3._show_hide_pr
      L1_3(L2_3, L3_3)
    end
  end
  
  L3_2.hide = L6_2
  L6_2 = A0_2.scene
  L6_2 = L6_2.root_thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = 0
    while true do
      L1_3 = math
      L1_3 = L1_3.pi
      L1_3 = L1_3 / 6
      L0_3 = L0_3 + L1_3
      L1_3 = math
      L1_3 = L1_3.pi
      L1_3 = L1_3 * 2
      if L0_3 > L1_3 then
        L1_3 = math
        L1_3 = L1_3.pi
        L1_3 = L1_3 * 2
        L0_3 = L0_3 - L1_3
      end
      L1_3 = L3_2._tr
      L1_3.Angle = L0_3
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L2_3 = 0.1
      L1_3(L2_3)
    end
  end
  
  L6_2(L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.AddObject
  L8_2 = L3_2._container
  L6_2(L7_2, L8_2)
  return L3_2
end

L0_1.create_busy_indicator = L3_1
return L0_1
