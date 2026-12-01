local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.attribs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  A0_2.not_opened = A3_2
  L4_2 = A0_2.window
  L5_2 = {}
  L4_2.skin_list = L5_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  A0_2.hero_def = A1_2
end

L9_1.set_hero_def = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.hero_data = A1_2
  L2_2 = A0_2.not_opened
  L2_2 = L5_1
  L3_2 = A0_2.hero_data
  L2_2 = not L2_2 and L2_2
  A0_2.hero = L2_2
end

L9_1.set_hero_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = A0_2.window
  L1_2 = L1_2.skin_list
  L1_2 = #L1_2
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.window
    L6_2 = L6_2.skin_list
    L6_2[L5_2] = nil
  end
  L2_2 = L7_1.attrib_names
  L3_2 = L3_1.skins
  L3_2 = L3_2.by_hero_id
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = {}
      L10_2 = L8_2.id
      L9_2.id = L10_2
      L9_2.def = L8_2
      L10_2 = L8_2.icon
      L9_2.icon = L10_2
      L9_2.level = 0
      L10_2 = L8_2.skin_template_def
      L10_2 = L10_2.levels
      L10_2 = #L10_2
      L9_2.max_level = L10_2
      L10_2 = ipairs
      L11_2 = A0_2.hero_data
      L11_2 = L11_2.skins
      if not L11_2 then
        L11_2 = {}
      end
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L14_2.id
        L16_2 = L9_2.id
        if L15_2 == L16_2 then
          L15_2 = L14_2.level
          L9_2.level = L15_2
          break
        end
      end
      L10_2 = L9_2.level
      if L10_2 then
        L10_2 = L9_2.level
      end
      L10_2 = 0 < L10_2 or L10_2
      L9_2.unlocked = L10_2
      L10_2 = {}
      L9_2.attribs = L10_2
      L10_2 = L9_2.unlocked
      if L10_2 then
        L10_2 = L8_2.skin_template_def
        L10_2 = L10_2.levels
        L11_2 = L9_2.level
        L10_2 = L10_2[L11_2]
        if L10_2 then
          goto lbl_75
        end
      end
      L10_2 = nil
      ::lbl_75::
      L11_2 = L8_2.skin_template_def
      L11_2 = L11_2.levels
      L11_2 = L11_2[1]
      L12_2 = L8_2.skin_template_def
      L12_2 = L12_2.levels
      L13_2 = L9_2.max_level
      L12_2 = L12_2[L13_2]
      L13_2 = ipairs
      L14_2 = L2_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = A0_2.hero
        if L18_2 then
          L18_2 = A0_2.hero
          L18_2 = L18_2.orig_attribs
          L18_2 = L18_2[L17_2]
          if L18_2 then
            goto lbl_95
          end
        end
        L18_2 = 0
        ::lbl_95::
        L20_2 = A0_2
        L19_2 = A0_2.skin_attrib_value
        L21_2 = L10_2
        L22_2 = L17_2
        L23_2 = L18_2
        L19_2, L20_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L22_2 = A0_2
        L21_2 = A0_2.skin_attrib_value
        L23_2 = L12_2
        L24_2 = L17_2
        L25_2 = L18_2
        L21_2, L22_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
        if 0 < L19_2 or 0 < L21_2 then
          L23_2 = table
          L23_2 = L23_2.insert
          L24_2 = L9_2.attribs
          L25_2 = {}
          L25_2.name = L17_2
          L25_2.current = L19_2
          L25_2.current_percent = L20_2
          L25_2.max = L21_2
          L25_2.max_percent = L22_2
          L23_2(L24_2, L25_2)
        end
      end
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.window
      L14_2 = L14_2.skin_list
      L15_2 = L9_2
      L13_2(L14_2, L15_2)
    end
    L4_2 = table
    L4_2 = L4_2.sort
    L5_2 = A0_2.window
    L5_2 = L5_2.skin_list
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.def
      L2_3 = L2_3.is_default
      if not L2_3 then
        L2_3 = A1_3.def
        L2_3 = L2_3.is_default
        if not L2_3 then
          L2_3 = A0_3.def
          L2_3 = L2_3.slot_id
          L3_3 = A1_3.def
          L3_3 = L3_3.slot_id
          L2_3 = L2_3 < L3_3
          return L2_3
      end
      else
        L2_3 = A0_3.def
        L2_3 = L2_3.is_default
        return L2_3
      end
    end
    
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "skin_list"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.updateData
  L5_2(L6_2)
end

L9_1.fill_skins = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = 0
  L5_2 = 0
  if A1_2 then
    L6_2 = A2_2
    L7_2 = "_INC"
    L6_2 = L6_2 .. L7_2
    L6_2 = A1_2[L6_2]
    L4_2 = L6_2 or L4_2
    if not L6_2 then
      L4_2 = 0
    end
    L6_2 = A2_2
    L7_2 = "_MIN"
    L6_2 = L6_2 .. L7_2
    L6_2 = A1_2[L6_2]
    if not L6_2 then
      L6_2 = 0
    end
    if 0 < L4_2 then
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = A3_2 * L4_2
      L8_2 = L8_2 / 100
      L8_2 = L8_2 + 0.5
      L7_2 = L7_2(L8_2)
      L5_2 = L7_2 or L5_2
      if not (L6_2 < L7_2) or not L7_2 then
        L5_2 = L6_2
      end
    end
  end
  L6_2 = L5_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L9_1.skin_attrib_value = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.on_window_close = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_icon"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findSkinWidget
    L6_2 = "hero_icon"
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = L2_1.get_avatar_icon
  L6_2 = A2_2.icon
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = {}
    L7_2 = math
    L7_2 = L7_2.abs
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = 0
    L10_2 = L5_2.TextureH
    L11_2 = L5_2.TextureW
    L10_2 = L10_2 - L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = 0
    L10_2 = L5_2.TextureH
    L11_2 = L5_2.TextureW
    L10_2 = L10_2 - L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L8_2(L9_2, L10_2)
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L6_2[5] = L11_2
    L6_2[6] = L12_2
    L6_2[7] = L13_2
    L6_2[8] = L14_2
    L6_2[9] = L15_2
    L6_2[10] = L16_2
    L6_2[11] = L17_2
    L6_2[12] = L18_2
    L6_2[13] = L19_2
    L6_2[14] = L20_2
    L6_2[15] = L21_2
    L6_2[16] = L22_2
    L6_2[17] = L23_2
    L6_2[18] = L24_2
    L6_2[19] = L25_2
    L6_2[20] = L26_2
    L8_2 = L5_2
    L7_2 = L5_2.SetTextureRect
    L9_2 = L5_2.TextureX
    L10_2 = L6_2[1]
    L10_2 = L10_2 / 2
    L9_2 = L9_2 + L10_2
    L10_2 = L5_2.TextureY
    L11_2 = L6_2[2]
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L11_2 = L5_2.TextureW
    L12_2 = L6_2[1]
    L11_2 = L11_2 - L12_2
    L12_2 = L5_2.TextureH
    L13_2 = L6_2[2]
    L12_2 = L12_2 - L13_2
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L4_2.image = L5_2
  L7_2 = L4_2
  L6_2 = L4_2.findSkinWidget
  L8_2 = "hero_frame"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L2_1.skin_type_to_color
    L8_2 = A2_2.def
    L8_2 = L8_2.type
    L7_2 = L7_2(L8_2)
    L6_2.colour = L7_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2.level
  if 0 < L8_2 then
    L8_2 = A2_2.level
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = "/"
    L10_2 = A2_2.max_level
    if not L10_2 then
      L10_2 = 0
    end
    L8_2 = L8_2 .. L9_2 .. L10_2
    if L8_2 then
      goto lbl_79
    end
  end
  L8_2 = ""
  ::lbl_79::
  L9_2 = L2_1.get_skin_name
  L10_2 = A2_2.id
  L9_2 = L9_2(L10_2)
  L10_2 = " #0fe7ff"
  L11_2 = L8_2
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.caption = L9_2
  L9_2 = L2_1.skin_type_to_color
  L10_2 = A2_2.def
  L10_2 = L10_2.type
  L9_2 = L9_2(L10_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "skin_type"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "skin_type"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L9_2
    L13_2 = TRSTR
    L14_2 = "hero_skin."
    L15_2 = L8_1.skin_types
    L15_2 = L15_2._tostring
    L16_2 = A2_2.def
    L16_2 = L16_2.type
    L15_2 = L15_2[L16_2]
    L16_2 = "_skin"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L12_2 = L12_2 .. L13_2
    L11_2.caption = L12_2
  end
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "lock"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A2_2.unlocked
  L12_2 = not L12_2
  L11_2.visible = L12_2
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "hero_desc_attribs"
  L11_2 = L11_2(L12_2, L13_2)
  while true do
    L13_2 = L11_2
    L12_2 = L11_2.getChildCount
    L12_2 = L12_2(L13_2)
    if not (0 < L12_2) then
      break
    end
    L12_2 = MyGUI
    L12_2 = L12_2.Gui
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.destroyWidget
    L15_2 = L11_2
    L14_2 = L11_2.getChildAt
    L16_2 = 0
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L14_2(L15_2, L16_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  end
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = A2_2.attribs
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L19_2 = L11_2
    L18_2 = L11_2.createWidget
    L20_2 = "TextBox"
    L21_2 = "nx_label_h4"
    L22_2 = MyGUI
    L22_2 = L22_2.IntCoord
    L23_2 = 0
    L24_2 = L12_2
    L25_2 = 117
    L26_2 = 12
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
    L23_2 = MyGUI
    L23_2 = L23_2.Align
    L23_2 = L23_2.parse
    L24_2 = "Left Top"
    L23_2 = L23_2(L24_2)
    L24_2 = ""
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L19_2 = MyGUI
    L19_2 = L19_2.Align
    L19_2 = L19_2.parse
    L20_2 = "Left VCenter"
    L19_2 = L19_2(L20_2)
    L18_2.textAlign = L19_2
    L19_2 = A2_2.level
    if 0 < L19_2 then
      L19_2 = TRSTR
      L20_2 = "ATTR_"
      L21_2 = L17_2.name
      L20_2 = L20_2 .. L21_2
      L19_2 = L19_2[L20_2]
      L20_2 = ":   #29FF4D+"
      L21_2 = L17_2.current_percent
      L22_2 = "% #0fe7ff(+"
      L23_2 = L4_1.int_to_string
      L24_2 = L17_2.current
      L23_2 = L23_2(L24_2)
      L24_2 = ")"
      L19_2 = L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2
      L18_2.caption = L19_2
    else
      L19_2 = L0_1.format
      L20_2 = {}
      L21_2 = TRSTR
      L21_2 = L21_2["hero_skin.attrib_up_to"]
      L22_2 = TRSTR
      L23_2 = "ATTR_"
      L24_2 = L17_2.name
      L23_2 = L23_2 .. L24_2
      L22_2 = L22_2[L23_2]
      L20_2.attrib_name = L22_2
      L20_2.color = "#29FF4D"
      L22_2 = L17_2.max_percent
      L20_2.value = L22_2
      L22_2 = A0_2.not_opened
      if L22_2 then
        L22_2 = ""
        if L22_2 then
          goto lbl_205
        end
      end
      L22_2 = "#0fe7ff(+"
      L23_2 = L4_1.int_to_string
      L24_2 = L17_2.max
      L23_2 = L23_2(L24_2)
      L24_2 = ")"
      L22_2 = L22_2 .. L23_2 .. L24_2
      ::lbl_205::
      L20_2.max_value = L22_2
      L20_2[1] = L21_2
      L19_2 = L19_2(L20_2)
      L18_2.caption = L19_2
    end
    L12_2 = L12_2 + 12
  end
  L13_2 = L11_2.size
  L13_2.height = L12_2
  L11_2.size = L13_2
end

L9_1.skin_list_update_widget = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skin_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.window
  L3_2 = L3_2.skin_list
  L2_2.skin_list = L3_2
  L3_2 = A0_2.window
  L2_2.window = L3_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_skin_item_layout
  L3_2 = L3_2(L4_2)
  L2_2.item_layout = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.skin_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.skin_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.item_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L4_3 = L3_3.position
    L5_3 = A1_3.height
    L6_3 = L3_3.height
    L5_3 = L5_3 - L6_3
    L5_3 = L5_3 / 2
    L4_3.top = L5_3
    L3_3.position = L4_3
    L6_3 = L3_3
    L5_3 = L3_3.eventMouseButtonClick
    
    function L7_3(A0_4, A1_4, A2_4, A3_4)
      local L4_4, L5_4, L6_4
      L4_4 = L2_2
      L5_4 = L4_4
      L4_4 = L4_4.on_mouse_click
      L6_4 = A1_3
      L4_4(L5_4, L6_4)
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = A0_3.window
    L6_3 = L5_3
    L5_3 = L5_3.skin_list_create_widget
    L7_3 = A1_3
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.skin_list_update_widget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A3_3
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = A0_3
    L3_3 = A0_3.getItemData
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.select_skin
    L6_3 = A1_3
    L7_3 = L3_3
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L2_2.on_mouse_click = L3_2
  
  function L3_2(A0_3)
    local L1_3
  end
  
  L2_2.onBeginScroll = L3_2
  L1_2.delegate = L2_2
end

L9_1.create_skin_list = L10_1
return L9_1
