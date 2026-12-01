local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L3_1 = Sandbox
L3_1 = L3_1.Vector2f
L4_1 = {}
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "ff1010"
L5_1 = L5_1(L6_1)
L4_1.red = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "ff8080"
L5_1 = L5_1(L6_1)
L4_1.red_light = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "0000ff"
L5_1 = L5_1(L6_1)
L4_1.blue = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "00ff00"
L5_1 = L5_1(L6_1)
L4_1.green = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "ffff10"
L5_1 = L5_1(L6_1)
L4_1.yellow = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "ffffC6"
L5_1 = L5_1(L6_1)
L4_1.yellow_light = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "777700"
L5_1 = L5_1(L6_1)
L4_1.orange = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "ffff00"
L5_1 = L5_1(L6_1)
L4_1.gold = L5_1
L5_1 = Sandbox
L5_1 = L5_1.Color
L5_1 = L5_1.FromString
L6_1 = "ffffff"
L5_1 = L5_1(L6_1)
L4_1.white = L5_1
L5_1 = {}

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2
  A0_2.thread_external = A1_2
  A0_2.container = A2_2
  A0_2._inverted = A3_2
  L5_2 = A4_2 or L5_2
  if not A4_2 then
    L5_2 = 1
  end
  A0_2.ui_scale = L5_2
  L5_2 = {}
  A0_2.content = L5_2
end

L2_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L5_1[A1_2]
  if not L2_2 then
    L3_2 = Sandbox
    L3_2 = L3_2.TextDrawAttributes
    L3_2 = L3_2()
    L2_2 = L3_2
    L4_2 = L2_2
    L3_2 = L2_2.SetPassColor
    L5_2 = "Main"
    L6_2 = A1_2
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = L2_2
    L3_2 = L2_2.SetPassColor
    L5_2 = "Outline"
    L6_2 = Sandbox
    L6_2 = L6_2.Color
    L7_2 = 0
    L8_2 = 0
    L9_2 = 0
    L10_2 = 0.75
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2 = L2_2
    L3_2 = L2_2.SetPassColor
    L5_2 = "Shadow"
    L6_2 = Sandbox
    L6_2 = L6_2.Color
    L7_2 = 0
    L8_2 = 0
    L9_2 = 0
    L10_2 = 0.75
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_1[A1_2] = L2_2
  end
  return L2_2
end

L2_1.get_text_config = L6_1
L6_1 = L3_1
L7_1 = 0
L8_1 = 0
L6_1 = L6_1(L7_1, L8_1)
L7_1 = L3_1
L8_1 = 0
L9_1 = -45
L7_1 = L7_1(L8_1, L9_1)
L8_1 = L3_1
L9_1 = 0
L10_1 = -75
L8_1 = L8_1(L9_1, L10_1)
L9_1 = L3_1
L10_1 = 0
L11_1 = -90
L9_1 = L9_1(L10_1, L11_1)

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L9_2 = A0_2
  L8_2 = A0_2.get_text_config
  if A4_2 then
    L10_2 = L4_1[A4_2]
    if L10_2 then
      goto lbl_8
    end
  end
  L10_2 = L4_1.white
  ::lbl_8::
  L8_2 = L8_2(L9_2, L10_2)
  if A7_2 then
    L9_2 = fonts
    L9_2 = L9_2.main_12_ol
    if L9_2 then
      goto lbl_17
    end
  end
  L9_2 = fonts
  L9_2 = L9_2.main_10_ol
  ::lbl_17::
  L10_2 = L0_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.TextBox
  L12_2 = L12_2()
  L11_2.Font = L9_2
  L13_2 = Sandbox
  L13_2 = L13_2.FontAlign
  L13_2 = L13_2.ALIGN_CENTER
  L11_2.Align = L13_2
  L11_2.DrawAttributes = L8_2
  L11_2.Text = A1_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Container
  L11_2 = L11_2()
  L12_2 = Sandbox
  L12_2 = L12_2.Container
  L12_2 = L12_2()
  L14_2 = L12_2
  L13_2 = L12_2.AddObject
  L15_2 = L10_2
  L13_2(L14_2, L15_2)
  L14_2 = L11_2
  L13_2 = L11_2.AddObject
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  L11_2.Order = A3_2
  L14_2 = L12_2
  L13_2 = L12_2.GetTransformModificator
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.ui_scale
  L15_2 = L14_2
  L13_2.Scale = L14_2
  L16_2 = A0_2._inverted
  if L16_2 then
    L16_2 = -L14_2
    L13_2.ScaleX = L16_2
  end
  L11_2.Translate = A2_2
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerTranslate
  L17_2 = L13_2
  L16_2 = L16_2(L17_2)
  L17_2 = Sandbox
  L17_2 = L17_2.ControllerAlpha
  L19_2 = L12_2
  L18_2 = L12_2.GetColorModificator
  L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L18_2(L19_2)
  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  L18_2 = nil
  if A6_2 then
    function L19_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      
      L0_3 = A6_2
      L1_3 = L10_2
      L2_3 = L10_2
      L3_3 = L2_3
      L2_3 = L2_3.LocalToGlobal
      L4_3 = {}
      L5_3 = 0
      L6_3 = 0
      L4_3[1] = L5_3
      L4_3[2] = L6_3
      L2_3, L3_3, L4_3, L5_3, L6_3 = L2_3(L3_3, L4_3)
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      L0_3 = A0_2.content
      L1_3 = L11_2
      L0_3[L1_3] = nil
    end
    
    L18_2 = L19_2
  end
  L19_2 = {}
  L19_2.remove_from_scene = L11_2
  L20_2 = {}
  L21_2 = {}
  L22_2 = L16_2
  L23_2 = L6_1
  L21_2.Begin = L23_2
  L23_2 = L7_1
  L21_2.End = L23_2
  L21_2[1] = L22_2
  L20_2.time = 0.3
  L20_2[1] = L21_2
  L21_2 = {}
  L22_2 = {}
  L23_2 = L16_2
  L24_2 = L7_1
  L22_2.Begin = L24_2
  L24_2 = L8_1
  L22_2.End = L24_2
  L22_2[1] = L23_2
  L21_2.time = 0.5
  L21_2.on_end = L18_2
  L21_2[1] = L22_2
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  if A5_2 and 0 < A5_2 then
    L12_2.Visible = false
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L19_2
    L22_2 = 1
    L23_2 = {}
    L24_2 = {}
    L25_2 = L17_2
    L24_2.Begin = 0
    L24_2.End = 1
    L24_2[1] = L25_2
    L23_2.time = A5_2
    
    function L25_2()
      local L0_3, L1_3
      L12_2.Visible = true
    end
    
    L23_2.on_end = L25_2
    L23_2[1] = L24_2
    L20_2(L21_2, L22_2, L23_2)
  end
  if not A6_2 then
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L19_2
    L22_2 = {}
    L23_2 = {}
    L24_2 = {}
    L25_2 = L16_2
    L26_2 = L8_1
    L24_2.Begin = L26_2
    L26_2 = L9_1
    L24_2.End = L26_2
    L24_2[1] = L25_2
    L25_2 = {}
    L26_2 = L17_2
    L25_2.Begin = 1
    L25_2.End = 0
    L25_2[1] = L26_2
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L22_2.time = 0.2
    
    function L24_2()
      local L0_3, L1_3
      L0_3 = A0_2.content
      L1_3 = L11_2
      L0_3[L1_3] = nil
    end
    
    L22_2.on_end = L24_2
    L22_2[1] = L23_2
    L20_2(L21_2, L22_2)
  end
  L20_2 = L1_1.build_sequency
  L21_2 = L19_2
  L20_2 = L20_2(L21_2)
  L21_2 = A0_2.thread_external
  L22_2 = L21_2
  L21_2 = L21_2.AddThread
  L23_2 = L20_2
  L21_2(L22_2, L23_2)
  L22_2 = L20_2
  L21_2 = L20_2.Start
  L21_2(L22_2)
  L21_2 = A0_2.container
  L22_2 = L21_2
  L21_2 = L21_2.AddObject
  L23_2 = L11_2
  L21_2(L22_2, L23_2)
  L21_2 = A0_2.content
  L21_2[L11_2] = true
  return L10_2
end

L2_1.add_popup = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2.content
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2.Translate
    L7_2 = L7_2 + A1_2
    L5_2.Translate = L7_2
  end
end

L2_1.add_offset = L10_1
return L2_1
