local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = 100
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = Sandbox
L4_1 = L4_1.Vector2f

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._container = L3_2
  L3_2 = A0_2._container
  L3_2.Order = 3
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  A0_2._transform = L3_2
  L3_2 = A0_2._transform
  L3_2.Scale = A2_2
  L3_2 = L2_1
  A0_2.hp_bar_width = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Vector2f
  L3_2 = L3_2()
  A0_2._position = L3_2
end

L3_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.get_render_scale
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.hp_bar_width
  L5_2 = L5_2 / 2
  L5_2 = L5_2 - 1
  L6_2 = A0_2._position
  L7_2 = A3_2.x
  L7_2 = A1_2 + L7_2
  L6_2.x = L7_2
  L6_2 = A0_2._position
  L7_2 = A3_2.y
  L7_2 = A2_2 + L7_2
  L6_2.y = L7_2
  L6_2 = A0_2._position
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2._position
  L8_2 = L8_2.x
  L8_2 = L8_2 - L5_2
  L8_2 = L8_2 * L4_2
  L8_2 = L8_2 + 0.5
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 / L4_2
  L7_2 = L7_2 + L5_2
  L6_2.x = L7_2
  L6_2 = A0_2._transform
  L7_2 = A0_2._position
  L6_2.Translate = L7_2
end

L3_1.update_pos = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = application
  L1_2 = L1_2.render_scale
  return L1_2
end

L3_1.get_render_scale = L5_1
L5_1 = {}
L6_1 = images
L6_1 = L6_1.icons
L6_1 = L6_1.big_star
L7_1 = images
L7_1 = L7_1.icons
L7_1 = L7_1.big_pur_star
L8_1 = images
L8_1 = L8_1.icons
L8_1 = L8_1.big_gold_star
L5_1[1] = L6_1
L5_1[2] = L7_1
L5_1[3] = L8_1
L6_1 = 14
L7_1 = -6

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A1_2.stars
  L3_2 = L1_1.hero_stars_in_level
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.get_stars_level
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1[L4_2]
  if not L5_2 then
    L5_2 = L5_1[1]
  end
  L7_2 = L5_2
  L6_2 = L5_2.Clone
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.SetSize
  L9_2 = L6_1
  L10_2 = L6_1
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L6_1
  L7_2 = L7_2 * L3_2
  L8_2 = L6_1
  L9_2 = L6_2.Hotspot
  L9_2 = L9_2.y
  if not L9_2 then
    L9_2 = 0
  end
  L9_2 = 2 * L9_2
  L8_2 = L8_2 + L9_2
  L9_2 = -L7_2
  L9_2 = L9_2 * 0.5
  L10_2 = L6_2.Hotspot
  L10_2 = L10_2.x
  if not L10_2 then
    L10_2 = 0
  end
  L9_2 = L9_2 + L10_2
  L10_2 = 1
  L11_2 = L3_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = Sandbox
    L14_2 = L14_2.Sprite
    L14_2 = L14_2()
    L14_2.Image = L6_2
    L15_2 = L4_1
    L16_2 = L9_2
    L17_2 = L7_1
    L17_2 = L8_2 + L17_2
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.Pos = L15_2
    L15_2 = A0_2._container
    L16_2 = L15_2
    L15_2 = L15_2.AddObject
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = L6_1
    L9_2 = L9_2 + L15_2
  end
  L10_2 = L0_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.TextBox
  L12_2 = L12_2()
  L13_2 = fonts
  L13_2 = L13_2.ng_main_12_ol
  L11_2.Font = L13_2
  L13_2 = Sandbox
  L13_2 = L13_2.FontAlign
  L13_2 = L13_2.ALIGN_CENTER
  L11_2.Align = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.TextDrawAttributes
  L11_2 = L11_2()
  L13_2 = L11_2
  L12_2 = L11_2.SetPassColor
  L14_2 = "Outline"
  L15_2 = Sandbox
  L15_2 = L15_2.Color
  L16_2 = 0
  L17_2 = 0
  L18_2 = 0
  L19_2 = 0.75
  L15_2, L16_2, L17_2, L18_2, L19_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L13_2 = L11_2
  L12_2 = L11_2.SetPassColor
  L14_2 = "Shadow"
  L15_2 = Sandbox
  L15_2 = L15_2.Color
  L16_2 = 0
  L17_2 = 0
  L18_2 = 0
  L19_2 = 0.75
  L15_2, L16_2, L17_2, L18_2, L19_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L10_2.DrawAttributes = L11_2
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["titans_arena.unit_lvl_format"]
  L15_2 = A1_2.level
  L13_2.level = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L10_2.Text = L12_2
  L12_2 = L4_1
  L13_2 = 0
  L14_2 = L7_1
  L12_2 = L12_2(L13_2, L14_2)
  L10_2.Pos = L12_2
  A0_2._lable = L10_2
  L12_2 = A0_2._container
  L13_2 = L12_2
  L12_2 = L12_2.AddObject
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
end

L3_1.create_hp_info = L8_1
return L3_1
