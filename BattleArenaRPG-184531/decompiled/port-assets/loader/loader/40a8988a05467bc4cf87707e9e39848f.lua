local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = {}
L0_1.__index = L0_1
L1_1 = "#76d5ed"
L2_1 = "#ffffff"
L3_1 = json
L3_1 = L3_1.load
L4_1 = "loader_data/mrgsgdpr_langs.json"
L5_1 = application
L5_1 = L5_1.resources
L3_1 = L3_1(L4_1, L5_1)
L4_1 = {}
L5_1 = ipairs
L6_1 = L3_1
L5_1, L6_1, L7_1 = L5_1(L6_1)
for L8_1, L9_1 in L5_1, L6_1, L7_1 do
  L10_1 = L9_1.language
  L4_1[L10_1] = L9_1
end
L5_1 = require
L6_1 = "loader.localization"
L5_1 = L5_1(L6_1)
L6_1 = L5_1.language
L7_1 = L4_1[L6_1]
if not L7_1 then
  L7_1 = L4_1.en
end

function L8_1(A0_2, A1_2)
  A0_2._scene = A1_2
  A0_2.complete = false
end

L0_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = {}
  A0_2._links = L3_2
  L3_2 = string
  L3_2 = L3_2.gsub
  L4_2 = A1_2
  L5_2 = "<a%s+href=\"(.-)\">(.-)</a>"
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L2_3 = string
    L2_3 = L2_3.gsub
    L3_3 = A1_3
    L4_3 = " "
    L5_3 = TRSTR
    L5_3 = L5_3.nbsp
    L2_3 = L2_3(L3_3, L4_3, L5_3)
    L3_3 = A0_2._links
    L3_3 = #L3_3
    L3_3 = L3_3 * 2
    L4_3 = table
    L4_3 = L4_3.insert
    L5_3 = A0_2._links
    L6_3 = {}
    L6_3.link = A0_3
    L6_3.text = L2_3
    L6_3.cp = L3_3
    L4_3(L5_3, L6_3)
    L4_3 = L1_1
    L5_3 = "#{"
    L6_3 = L3_3
    L7_3 = "}"
    L8_3 = L2_3
    L9_3 = "#{"
    L10_3 = L3_3 + 1
    L11_3 = "}"
    L12_3 = A2_2
    L4_3 = L4_3 .. L5_3 .. L6_3 .. L7_3 .. L8_3 .. L9_3 .. L10_3 .. L11_3 .. L12_3
    return L4_3
  end
  
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A1_2 = L3_2
  return A1_2
end

L0_1.replace_links = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "show game GDPR"
  L1_2(L2_2)
  L1_2 = A0_2._scene
  L1_2 = L1_2.custom_gdpr_text
  if not L1_2 then
    L1_2 = "gdpr_text"
  end
  L2_2 = L7_1[L1_2]
  if not L2_2 then
    L2_2 = L7_1.gdpr_text
  end
  L3_2 = L2_1
  L5_2 = A0_2
  L4_2 = A0_2.replace_links
  L6_2 = L2_2
  L7_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2 = L3_2 .. L4_2
  L4_2 = {}
  L4_2.self = A0_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = 310
  L8_2 = 180
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.size = L6_2
  L4_2.window = L5_2
  L5_2 = {}
  L6_2 = fonts
  L6_2 = L6_2.main_12_ol
  L5_2.font = L6_2
  L6_2 = L7_1.gdpr_submit_button
  L5_2.text = L6_2
  L6_2 = A0_2._scene
  L6_2 = L6_2.images
  L6_2 = L6_2.button_green
  L5_2.skin = L6_2
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_accepted
    L0_3(L1_3)
  end
  
  L5_2.on_up = L6_2
  L4_2.button = L5_2
  L5_2 = A0_2._scene
  L5_2 = L5_2.ui
  L6_2 = L5_2
  L5_2 = L5_2.msg_create_message_box
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._scene
  L5_2 = L5_2.ui
  L6_2 = L5_2
  L5_2 = L5_2.make_textbox
  L7_2 = A0_2.container
  L8_2 = {}
  L9_2 = 20
  L10_2 = 10
  L11_2 = 270
  L12_2 = 20
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L9_2 = fonts
  L9_2 = L9_2.main_12_ol
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L7_1.gdpr_header
  L5_2.Text = L6_2
  L6_2 = L5_2.Pos
  L6_2 = L6_2.y
  L7_2 = L5_2.Size
  L7_2 = L7_2.h
  L6_2 = L6_2 + L7_2
  L6_2 = L6_2 + 15
  L7_2 = A0_2._scene
  L7_2 = L7_2.ui
  L8_2 = L7_2
  L7_2 = L7_2.make_textbox
  L9_2 = A0_2.container
  L10_2 = {}
  L11_2 = 20
  L12_2 = L6_2
  L13_2 = 270
  L14_2 = 90
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L11_2 = fonts
  L11_2 = L11_2.main_12_ol
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2.Text = L3_2
  L8_2 = L7_2.Size
  L8_2 = L8_2.h
  L6_2 = L6_2 + L8_2
  L9_2 = A0_2
  L8_2 = A0_2.set_height
  L10_2 = L6_2 + 64
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.make_links
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L0_1.show = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.Text
  L3_2 = A1_2.Font
  L4_2 = L3_2
  L3_2 = L3_2.GetSymbolImage
  L5_2 = string
  L5_2 = L5_2.byte
  L6_2 = "_"
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if not L3_2 then
    return
  end
  L4_2 = Sandbox
  L4_2 = L4_2.ImageBox
  L4_2 = L4_2()
  L5_2 = L3_2.Texture
  L4_2.Texture = L5_2
  L5_2 = L3_2.TextureRect
  L4_2.TextureRect = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.SetSize
  L7_2 = L3_2.Width
  L8_2 = L4_2.Height
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2
  L5_2 = L4_2.SetOffsets
  L7_2 = L3_2.TextureW
  L7_2 = L7_2 / 2
  L8_2 = L3_2.TextureW
  L8_2 = L8_2 / 2
  L9_2 = 0
  L10_2 = 0
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = ipairs
  L6_2 = A0_2._links
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = log
    L10_2 = L10_2.info
    L11_2 = "a"
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = A1_2
    L10_2 = A1_2.GetControlPointPos
    L12_2 = L9_2.cp
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = A1_2
    L11_2 = A1_2.GetControlPointPos
    L13_2 = L9_2.cp
    L13_2 = L13_2 + 1
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = log
    L12_2 = L12_2.info
    L13_2 = "link:"
    L14_2 = L9_2.text
    L15_2 = L10_2.x
    L16_2 = L11_2.y
    L17_2 = L11_2.x
    L18_2 = L11_2.y
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L12_2 = Sandbox
    L12_2 = L12_2.ColorizedSpriteBox
    L12_2 = L12_2()
    L13_2 = L1_1
    L12_2.Color = L13_2
    L12_2.Image = L4_2
    L13_2 = {}
    L14_2 = L11_2.x
    L15_2 = L10_2.x
    L14_2 = L14_2 - L15_2
    L15_2 = L4_2.Height
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.Size = L13_2
    L13_2 = {}
    L14_2 = L10_2.x
    L15_2 = L10_2.y
    L15_2 = L15_2 + 2
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.Pos = L13_2
    L13_2 = A0_2.container
    L14_2 = L13_2
    L13_2 = L13_2.AddObject
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = {}
    L14_2 = L10_2.x
    L15_2 = L10_2.y
    L16_2 = A1_2.Font
    L16_2 = L16_2.Height
    L15_2 = L15_2 - L16_2
    L16_2 = A1_2.Font
    L16_2 = L16_2.Baseline
    L15_2 = L15_2 + L16_2
    L16_2 = L11_2.x
    L17_2 = L10_2.x
    L16_2 = L16_2 - L17_2
    L17_2 = A1_2.Font
    L17_2 = L17_2.Height
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L13_2[3] = L16_2
    L13_2[4] = L17_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A0_2.buttons
    L16_2 = setmetatable
    L17_2 = {}
    L18_2 = A0_2.container
    L17_2.cont = L18_2
    L17_2.rect = L13_2
    
    function L18_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_link
      L2_3 = L9_2.link
      L0_3(L1_3, L2_3)
    end
    
    L17_2.on_up = L18_2
    L18_2 = A0_2._scene
    L18_2 = L18_2.ui
    L18_2 = L18_2.btn_mt
    L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
end

L0_1.make_links = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = tag
  L4_2 = "on link"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = L2_2
  L2_2 = L2_2.OpenURL
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L0_1.on_link = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = tag
  L3_2 = "on accepted"
  L1_2(L2_2, L3_2)
  A0_2.complete = true
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.GameGDPRAccepted
  L1_2(L2_2)
  A0_2.accepted = true
end

L0_1.on_accepted = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = setmetatable
  L2_2 = {}
  L3_2 = L0_1
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2._init
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L0_1.create = L8_1
return L0_1
