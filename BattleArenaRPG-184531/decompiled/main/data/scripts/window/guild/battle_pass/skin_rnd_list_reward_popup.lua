local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.guild.battle_pass.skin_rnd_reward_popup"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = {}
  A0_2.skins_list = L4_2
  L4_2 = A2_2.extra_skin_rnd_reward_list
  if L4_2 then
    L4_2 = ipairs
    L5_2 = A2_2.extra_skin_rnd_reward_list
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.skins_list
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = L4_1.show
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.show = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "description"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "description_bottom"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "status"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "preview"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "content"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "skins_cont"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = A0_2.skins_list
  L13_2 = A1_2.skins_rnd
  L11_2(L12_2, L13_2)
  L11_2 = ipairs
  L12_2 = A0_2.skins_list
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L1_1.skins_random_lists
    L16_2 = L16_2.by_id
    L16_2 = L16_2[L15_2]
    L17_2 = ipairs
    L18_2 = L16_2.skins
    L18_2 = L18_2.by_variant_sorted
    L17_2, L18_2, L19_2 = L17_2(L18_2)
    for L20_2, L21_2 in L17_2, L18_2, L19_2 do
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L10_2
      L24_2 = L21_2
      L22_2(L23_2, L24_2)
    end
  end
  L11_2 = 4
  L12_2 = 45
  L14_2 = L9_2
  L13_2 = L9_2.destroyAllChilds
  L13_2(L14_2)
  L13_2 = 0
  L14_2 = 0
  L15_2 = 0
  L16_2 = ipairs
  L17_2 = L10_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L22_2 = L9_2
    L21_2 = L9_2.createWidget
    L23_2 = "MaskImageWidget"
    L24_2 = "nx_hero_cell_with_skin_ava"
    L25_2 = MyGUI
    L25_2 = L25_2.IntCoord
    L26_2 = L13_2
    L27_2 = L14_2
    L28_2 = L12_2
    L29_2 = L12_2
    L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
    L26_2 = MyGUI
    L26_2 = L26_2.Align
    L26_2 = L26_2()
    L27_2 = ""
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L21_2.inheritsPick = true
    L22_2 = L20_2.skin
    L24_2 = L21_2
    L23_2 = L21_2.findSkinWidget
    L25_2 = "hero_icon"
    L23_2 = L23_2(L24_2, L25_2)
    L24_2 = L3_1.get_avatar_image
    L25_2 = L22_2.icon
    L24_2 = L24_2(L25_2)
    L23_2.image = L24_2
    L24_2 = L21_2
    L23_2 = L21_2.findSkinWidget
    L25_2 = "hero_frame"
    L23_2 = L23_2(L24_2, L25_2)
    if L23_2 then
      L24_2 = L2_1.skin_type_to_color
      L25_2 = L22_2.type
      L24_2 = L24_2(L25_2)
      L23_2.colour = L24_2
    end
    L24_2 = L21_2.width
    L24_2 = L13_2 + L24_2
    L13_2 = L24_2 + 3
    L15_2 = L15_2 + 1
    if L15_2 == L11_2 then
      L24_2 = L21_2.height
      L24_2 = L14_2 + L24_2
      L14_2 = L24_2 + 3
      L15_2 = 0
      L13_2 = 0
    end
  end
  L16_2 = L11_2
  L17_2 = L16_2 * L12_2
  L18_2 = L16_2 - 1
  L18_2 = 3 * L18_2
  L17_2 = L17_2 + L18_2
  L18_2 = math
  L18_2 = L18_2.max
  L19_2 = 180
  L20_2 = L17_2
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L3_2.size = L19_2
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L4_2.size = L19_2
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L5_2.size = L19_2
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L18_2
  L21_2 = 240
  L19_2 = L19_2(L20_2, L21_2)
  L6_2.size = L19_2
  L19_2 = 6
  L20_2 = A1_2.color
  L21_2 = A1_2.title
  L20_2 = L20_2 .. L21_2
  L3_2.caption = L20_2
  L20_2 = MyGUI
  L20_2 = L20_2.IntPoint
  L21_2 = 0
  L22_2 = 0
  L20_2 = L20_2(L21_2, L22_2)
  L3_2.position = L20_2
  L20_2 = MyGUI
  L20_2 = L20_2.IntSize
  L21_2 = L18_2
  L22_2 = L3_2.textSize
  L22_2 = L22_2.height
  L20_2 = L20_2(L21_2, L22_2)
  L3_2.size = L20_2
  L20_2 = L3_2.top
  L21_2 = L3_2.height
  L20_2 = L20_2 + L21_2
  L20_2 = L20_2 + L19_2
  L21_2 = A1_2.description
  if L21_2 then
    L4_2.visible = true
    L21_2 = A1_2.description
    L4_2.caption = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = L4_2.textSize
    L23_2 = L23_2.height
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.size = L21_2
    L21_2 = L4_2.height
    L21_2 = L20_2 + L21_2
    L20_2 = L21_2 + L19_2
  else
    L4_2.visible = false
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = 0
    L21_2 = L21_2(L22_2, L23_2)
    L4_2.size = L21_2
  end
  L21_2 = MyGUI
  L21_2 = L21_2.IntPoint
  L22_2 = L18_2 - L17_2
  L22_2 = L22_2 / 2
  L23_2 = L20_2
  L21_2 = L21_2(L22_2, L23_2)
  L9_2.position = L21_2
  L21_2 = MyGUI
  L21_2 = L21_2.IntSize
  L22_2 = L17_2
  L23_2 = #L10_2
  L23_2 = L23_2 / L11_2
  L23_2 = L12_2 * L23_2
  L23_2 = L23_2 + L19_2
  L21_2 = L21_2(L22_2, L23_2)
  L9_2.size = L21_2
  L21_2 = L9_2.height
  L21_2 = L20_2 + L21_2
  L20_2 = L21_2 + L19_2
  L21_2 = A1_2.description_bottom
  if L21_2 then
    L5_2.visible = true
    L21_2 = A1_2.description_bottom
    L5_2.caption = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L5_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = L5_2.textSize
    L23_2 = L23_2.height
    L21_2 = L21_2(L22_2, L23_2)
    L5_2.size = L21_2
    L21_2 = L5_2.height
    L21_2 = L20_2 + L21_2
    L20_2 = L21_2 + L19_2
  else
    L5_2.visible = false
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2)
    L5_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = L18_2
    L23_2 = 0
    L21_2 = L21_2(L22_2, L23_2)
    L5_2.size = L21_2
  end
  L21_2 = A2_2.skip_bnt
  if not L21_2 then
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = 60
    L23_2 = 22
    L21_2 = L21_2(L22_2, L23_2)
    L7_2.size = L21_2
    L21_2 = L7_2.width
    L21_2 = L18_2 - L21_2
    L21_2 = L21_2 / 2
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = math
    L23_2 = L23_2.floor
    L24_2 = L21_2
    L23_2 = L23_2(L24_2)
    L23_2 = L23_2 + 9
    L24_2 = L20_2 + 12
    L22_2 = L22_2(L23_2, L24_2)
    L7_2.position = L22_2
    L22_2 = L7_2.height
    L22_2 = L20_2 + L22_2
    L20_2 = L22_2 + L19_2
    L23_2 = L7_2
    L22_2 = L7_2.eventMouseButtonPressed
    
    function L24_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
      L0_3 = require
      L1_3 = "window.new_skins_modal"
      L0_3 = L0_3(L1_3)
      L1_3 = A1_2.skins_rnd
      L2_3 = {}
      L3_3 = A1_2.status
      L2_3.status = L3_3
      L2_3.preview = true
      L3_3 = A0_2._action
      L0_3 = L0_3(L1_3, L2_3, L3_3)
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
    end
    
    L22_2(L23_2, L24_2)
  else
    L7_2.visible = false
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 60
    L23_2 = L6_2.top
    L24_2 = L6_2.height
    L23_2 = L23_2 + L24_2
    L21_2 = L21_2(L22_2, L23_2)
    L7_2.position = L21_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntSize
    L22_2 = 60
    L23_2 = 0
    L21_2 = L21_2(L22_2, L23_2)
    L7_2.size = L21_2
  end
  L21_2 = MyGUI
  L21_2 = L21_2.IntPoint
  L22_2 = 12
  L23_2 = 12
  L21_2 = L21_2(L22_2, L23_2)
  L8_2.position = L21_2
  L21_2 = MyGUI
  L21_2 = L21_2.IntSize
  L22_2 = L18_2
  L23_2 = L20_2
  L21_2 = L21_2(L22_2, L23_2)
  L8_2.size = L21_2
  L21_2 = A0_2.root
  L21_2 = L21_2.widget
  L22_2 = MyGUI
  L22_2 = L22_2.IntSize
  L23_2 = L8_2.width
  L23_2 = L23_2 + 18
  L24_2 = L20_2 + 24
  L22_2 = L22_2(L23_2, L24_2)
  L21_2.size = L22_2
end

L5_1.update_info = L6_1
return L5_1
