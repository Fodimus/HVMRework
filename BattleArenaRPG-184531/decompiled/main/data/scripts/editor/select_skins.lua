local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "editor/select_skins.layout"
  A0_2._hero_id = A1_2
  A0_2.skin_id = A2_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_skins
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_skins_list
  L1_2(L2_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  A0_2.skin_list = L1_2
  L1_2 = L1_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2._hero_id
  L1_2 = L1_2[L2_2]
  L2_2 = {}
  L3_2 = L1_2.unit_type
  L4_2 = L4_1.unit_type
  L4_2 = L4_2.titan
  if L3_2 == L4_2 then
    L3_2 = L1_1.titans_skins
    L3_2 = L3_2.by_hero_id
    L4_2 = A0_2._hero_id
    L2_2 = L3_2[L4_2]
  else
    L3_2 = L1_2.unit_type
    L4_2 = L4_1.unit_type
    L4_2 = L4_2.hero
    if L3_2 == L4_2 then
      L3_2 = L1_1.skins
      L3_2 = L3_2.by_hero_id
      L4_2 = A0_2._hero_id
      L2_2 = L3_2[L4_2]
    end
  end
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = {}
      L9_2 = L7_2.id
      L8_2.id = L9_2
      L8_2.def = L7_2
      L9_2 = L7_2.icon
      L8_2.icon = L9_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.skin_list
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = A0_2.skin_list
  
  function L5_2(A0_3, A1_3)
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
        L2_3 = L2_3 > L3_3
        return L2_3
    end
    else
      L2_3 = A0_3.def
      L2_3 = L2_3.is_default
      return L2_3
    end
  end
  
  L3_2(L4_2, L5_2)
end

L5_1.load_skins = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skin_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._list = L1_2
  L2_2 = {}
  L3_2 = A0_2.skin_list
  L2_2.skin_list = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.skin_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.skin_list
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
    L4_3 = "ui/mercenary/skin_item.layout"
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
    L5_3 = L3_3.eventMouseButtonPressed
    
    function L7_3(A0_4, A1_4, A2_4, A3_4)
      local L4_4, L5_4, L6_4
      L4_4 = L2_2
      L5_4 = L4_4
      L4_4 = L4_4.on_mouse_pressed
      L6_4 = A1_3
      L4_4(L5_4, L6_4)
    end
    
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.skin_list_update_widget
      L6_3 = A1_3
      L7_3 = A2_3
      L8_3 = A3_3
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "skin_id"
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L5_3 = "ID: "
      L6_3 = tostring
      L7_3 = A2_3.id
      L6_3 = L6_3(L7_3)
      L5_3 = L5_3 .. L6_3
      L4_3.caption = L5_3
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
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
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
  end
  
  L2_2.on_mouse_pressed = L3_2
  L1_2.delegate = L2_2
end

L5_1.create_skins_list = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  L5_2 = L3_1.get_avatar_icon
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
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = 0
    L10_2 = L5_2.TextureH
    L11_2 = L5_2.TextureW
    L10_2 = L10_2 - L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2)
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L6_2[5] = L11_2
    L6_2[6] = L12_2
    L6_2[7] = L13_2
    L6_2[8] = L14_2
    L6_2[9] = L15_2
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
    L7_2 = L3_1.skin_type_to_color
    L8_2 = A2_2.def
    L8_2 = L8_2.type
    L7_2 = L7_2(L8_2)
    L6_2.colour = L7_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_1.get_skin_name
  L9_2 = A2_2.id
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "skin_type"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L3_1.skin_type_to_color
    L10_2 = A2_2.def
    L10_2 = L10_2.type
    L9_2 = L9_2(L10_2)
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "skin_type"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L12_2 = TRSTR
    L13_2 = "hero_skin."
    L14_2 = L4_1.skin_types
    L14_2 = L14_2._tostring
    L15_2 = A2_2.def
    L15_2 = L15_2.type
    L14_2 = L14_2[L15_2]
    L15_2 = "_skin"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2 = L12_2[L13_2]
    L11_2 = L11_2 .. L12_2
    L10_2.caption = L11_2
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "hero_desc_attribs"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "tick"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "lock"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L9_2 = A0_2.skin_id
  L10_2 = A2_2.id
  L9_2 = A0_2.skin_id
  L9_2 = A2_2.def
  L9_2 = L9_2 == L10_2 or L9_2
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "bg"
  L10_2 = L10_2(L11_2, L12_2)
  if L9_2 then
    L11_2 = "#969696"
    if L11_2 then
      goto lbl_125
    end
  end
  L11_2 = "#ffffff"
  ::lbl_125::
  L10_2.colour = L11_2
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "bg_frame"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.visible = L9_2
end

L5_1.skin_list_update_widget = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.id
  A0_2.skin_id = L2_2
  L2_2 = A0_2._list
  L3_2 = L2_2
  L2_2 = L2_2.redrawAllItems
  L2_2(L3_2)
end

L5_1.select_skin = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.skin_id = nil
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_delete_bnt_MouseButtonClick = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_ok_bnt_MouseButtonClick = L6_1
return L5_1
