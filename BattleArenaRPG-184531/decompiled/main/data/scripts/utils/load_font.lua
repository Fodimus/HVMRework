local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.load_table"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = Sandbox
L3_1 = {}

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  if A1_2 then
    L6_2 = A1_2
    L7_2 = "/"
    L8_2 = A0_2
    A0_2 = L6_2 .. L7_2 .. L8_2
  end
  L6_2 = L0_1.load_variant
  L7_2 = A0_2
  L8_2 = ".lua"
  L7_2 = L7_2 .. L8_2
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetTexture
  L10_2 = A0_2
  L11_2 = ".nxi"
  L10_2 = L10_2 .. L11_2
  L11_2 = not A4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  if not L8_2 then
    L9_2 = log
    L9_2 = L9_2.error
    L10_2 = "not found font texture: "
    L11_2 = A0_2
    L10_2 = L10_2 .. L11_2
    L9_2(L10_2)
  end
  L8_2.Filtered = A2_2
  L9_2 = 0
  L10_2 = A3_2 or L10_2
  if not A3_2 then
    L10_2 = L2_1.BitmapFont
    L10_2 = L10_2()
  end
  L12_2 = L10_2
  L11_2 = L10_2.SetHeight
  L13_2 = L6_2.height
  L11_2(L12_2, L13_2)
  L11_2 = L6_2.description
  if L11_2 then
    L12_2 = L10_2
    L11_2 = L10_2.SetSize
    L13_2 = L6_2.description
    L13_2 = L13_2.size
    L11_2(L12_2, L13_2)
  else
    L12_2 = L10_2
    L11_2 = L10_2.SetSize
    L13_2 = L6_2.height
    L11_2(L12_2, L13_2)
  end
  L11_2 = L6_2.metrics
  if L11_2 then
    L12_2 = L10_2
    L11_2 = L10_2.SetBaseline
    L13_2 = L6_2.metrics
    L13_2 = L13_2.height
    L14_2 = L6_2.metrics
    L14_2 = L14_2.ascender
    L13_2 = L13_2 - L14_2
    L11_2(L12_2, L13_2)
    L11_2 = L6_2.metrics
    L11_2 = L11_2.x_height
    if L11_2 then
      L12_2 = L10_2
      L11_2 = L10_2.SetXHeight
      L13_2 = L6_2.metrics
      L13_2 = L13_2.x_height
      L11_2(L12_2, L13_2)
    end
  else
    L12_2 = L10_2
    L11_2 = L10_2.SetBaseline
    L13_2 = 0
    L11_2(L12_2, L13_2)
  end
  L11_2 = 1
  if L7_2 then
    L11_2 = 0.5
  end
  L12_2 = ipairs
  L13_2 = L6_2.chars
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L2_1.Image
    L18_2 = L8_2
    L19_2 = L16_2.x
    L19_2 = L19_2 * L11_2
    L20_2 = L16_2.y
    L20_2 = L20_2 * L11_2
    L21_2 = L16_2.w
    L21_2 = L21_2 * L11_2
    L22_2 = L16_2.h
    L22_2 = L22_2 * L11_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    L18_2 = 0
    L19_2 = L9_2
    L20_2 = L16_2.ox
    if L20_2 then
      L20_2 = L16_2.ox
      L18_2 = L18_2 - L20_2
    end
    L20_2 = L16_2.oy
    if L20_2 then
      L20_2 = L16_2.oy
      L19_2 = L19_2 + L20_2
    end
    L20_2 = L2_1.Vector2f
    L21_2 = L18_2 * L11_2
    L22_2 = L19_2 * L11_2
    L20_2 = L20_2(L21_2, L22_2)
    L17_2.Hotspot = L20_2
    L20_2 = L16_2.width
    L20_2 = L20_2 * L11_2
    L22_2 = L10_2
    L21_2 = L10_2.AddGlypth
    L23_2 = L17_2
    L24_2 = L16_2.code
    if not L24_2 then
      L24_2 = L16_2.char
    end
    L25_2 = L20_2
    L21_2(L22_2, L23_2, L24_2, L25_2)
  end
  if A5_2 then
    L12_2 = pairs
    L13_2 = A5_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L18_2 = L10_2
      L17_2 = L10_2.FixupChars
      L19_2 = L15_2
      L20_2 = L16_2
      L17_2(L18_2, L19_2, L20_2)
    end
  end
  L12_2 = table
  L12_2 = L12_2.kernings
  if L12_2 then
    L12_2 = ipairs
    L13_2 = L6_2.kernings
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L18_2 = L10_2
      L17_2 = L10_2.AddKerningPair
      L19_2 = L16_2.from
      L20_2 = L16_2.to
      L21_2 = L16_2.offset
      L21_2 = L21_2 * L11_2
      L17_2(L18_2, L19_2, L20_2, L21_2)
    end
  end
  return L10_2
end

L3_1.loadFont = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.applyFixups = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = L0_1.load_variant
  L4_2 = A1_2
  L5_2 = ".lua"
  L4_2 = L4_2 .. L5_2
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetTexture
  L7_2 = A1_2
  L8_2 = ".nxi"
  L7_2 = L7_2 .. L8_2
  L8_2 = premultiplied
  L8_2 = not L8_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "not found font texture: "
    L8_2 = A1_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  else
    L6_2 = smooth
    L5_2.Filtered = L6_2
  end
  L6_2 = 1
  if L4_2 then
    L6_2 = 0.5
  end
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L3_2.chars
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L2_1.Image
    L14_2 = L5_2
    L15_2 = L12_2.x
    L15_2 = L15_2 * L6_2
    L16_2 = L12_2.y
    L16_2 = L16_2 * L6_2
    L17_2 = L12_2.w
    L17_2 = L17_2 * L6_2
    L18_2 = L12_2.h
    L18_2 = L18_2 * L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    L14_2 = 0
    L15_2 = L7_2
    L16_2 = L12_2.ox
    if L16_2 then
      L16_2 = L12_2.ox
      L14_2 = L14_2 - L16_2
    end
    L16_2 = L12_2.oy
    if L16_2 then
      L16_2 = L12_2.oy
      L15_2 = L15_2 + L16_2
    end
    L16_2 = L2_1.Vector2f
    L17_2 = L14_2 * L6_2
    L18_2 = L15_2 * L6_2
    L16_2 = L16_2(L17_2, L18_2)
    L13_2.Hotspot = L16_2
    L16_2 = L12_2.width
    L16_2 = L16_2 * L6_2
    if A2_2 then
      L17_2 = "SetOutlineCharImage"
      if L17_2 then
        goto lbl_71
      end
    end
    L17_2 = "SetCharImage"
    ::lbl_71::
    L17_2 = A0_2[L17_2]
    L18_2 = A0_2
    L19_2 = L12_2.code
    if not L19_2 then
      L19_2 = UTF8
      L19_2 = L19_2.GetCode
      L20_2 = L12_2.char
      L19_2 = L19_2(L20_2)
    end
    L20_2 = L13_2
    L21_2 = L16_2
    L17_2(L18_2, L19_2, L20_2, L21_2)
  end
end

L3_1.extend_font = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L6_2.substitute_code = 63
    L7_2 = application
    L7_2 = L7_2.fonts_scale
    L6_2.scale = L7_2
    L7_2 = Sandbox
    L7_2 = L7_2.FreeTypeFont
    L7_2 = L7_2.Load
    L8_2 = application
    L8_2 = L8_2.resources
    L9_2 = L6_2.file
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = Sandbox
    L8_2 = L8_2.SystemFont
    L8_2 = L8_2.Load
    L9_2 = application
    L9_2 = L9_2.app
    L10_2 = "System"
    L11_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = Sandbox
    L9_2 = L9_2.FontChain
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L11_2 = L9_2
    L10_2 = L9_2.Add
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    L1_2[L5_2] = L9_2
  end
  return L1_2
end

L3_1.load_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = Sandbox
    L6_2 = L6_2.Font
    L7_2 = L5_2[1]
    L6_2 = L6_2(L7_2)
    L7_2 = 2
    while true do
      L8_2 = L5_2[L7_2]
      if not L8_2 then
        break
      end
      L8_2 = L5_2[L7_2]
      L9_2 = Sandbox
      L9_2 = L9_2.FontPass
      L10_2 = L8_2[2]
      L11_2 = L8_2[1]
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L8_2[3]
      L9_2.UseColor = L10_2
      L10_2 = L8_2[4]
      if L10_2 then
        L10_2 = L8_2[4]
        L9_2.Offset = L10_2
      end
      L11_2 = L6_2
      L10_2 = L6_2.AddPass
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L7_2 = L7_2 + 1
    end
    L8_2 = fonts
    L8_2[L4_2] = L6_2
  end
end

L3_1.build_fonts = L4_1
return L3_1
