local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.parent_visible = true
L5_1.name = "settings_select_avatar"
L5_1.horizont_item_count = 4
L6_1 = L0_1.class
L6_1 = L6_1()
L6_1.widgetType = 1
L6_1.size = 56
L6_1.avatars_count = 5

function L7_1(A0_2, A1_2)
  local L2_2
  A0_2.window = A1_2
  L2_2 = {}
  A0_2.avatars = L2_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.avatars
  L1_2 = #L1_2
  L2_2 = A0_2.avatars_count
  L1_2 = L1_2 < L2_2
  return L1_2
end

L6_1.can_add = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.avatars
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.add = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = 1
  L3_2 = A0_2.avatars_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A1_2
    L6_2 = A1_2.createWidget
    L8_2 = "Widget"
    L9_2 = "PanelEmpty"
    L10_2 = MyGUI
    L10_2 = L10_2.IntCoord
    L11_2 = 0
    L12_2 = 0
    L13_2 = 56
    L14_2 = 56
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L11_2 = L11_2.parse
    L12_2 = "Top Left"
    L11_2 = L11_2(L12_2)
    L12_2 = "subitem_"
    L13_2 = L5_2
    L12_2 = L12_2 .. L13_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = MyGUI
    L7_2 = L7_2.LayoutManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.loadLayout
    L9_2 = "ui/settings/avatar_cell.layout"
    L10_2 = ""
    L11_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = {}
    L9_2 = L5_2 * 56
    L9_2 = L9_2 - 56
    L10_2 = 0
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2.position = L8_2
    L9_2 = L6_2
    L8_2 = L6_2.eventMouseButtonClick
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.on_selected
      L4_3 = A0_3
      L3_3 = A0_3.getUserString
      L5_3 = "avatar"
      L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L6_1.createWidget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 1
  L3_2 = A0_2.avatars_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.avatars
    L6_2 = L6_2[L5_2]
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "subitem_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L6_2 then
      L7_2.visible = true
      L9_2 = A0_2
      L8_2 = A0_2.update_item_layout
      L10_2 = L7_2
      L11_2 = L6_2
      L8_2(L9_2, L10_2, L11_2)
    else
      L7_2.visible = false
    end
  end
end

L6_1.updateWidget = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.selected
  L3_2.selected = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.image
  L3_2.image = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.setUserString
  L5_2 = "avatar"
  L6_2 = A2_2.name
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.update_item_layout = L7_1
L7_1 = L0_1.class
L7_1 = L7_1()
L7_1.widgetType = 2
L7_1.size = 20

function L8_1(A0_2, A1_2)
  A0_2.caption = A1_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h3_ol"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 6
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L9_2 = L9_2 - 6
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Left"
  L7_2 = L7_2(L8_2)
  L8_2 = "text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_2
  L3_2 = L2_2.setProperty
  L5_2 = "TextAlign"
  L6_2 = "Left VCenter"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.caption
  L2_2.caption = L3_2
  return L2_2
end

L7_1.createWidget = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.caption
  L2_2.caption = L3_2
end

L7_1.updateWidget = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = {}
  A0_2.items = L2_2
  A0_2.layout = "ui/settings/select_avatar.layout"
  A0_2.item_layout = ""
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = L3_1.get_avatar_name
    L3_2 = L2_1.instance
    L3_2 = L3_2.avatar
    L2_2 = L2_2(L3_2)
  end
  A0_2.current = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.create_items
  L2_2(L3_2)
end

L5_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.list = L1_2
  L1_2.delegate = A0_2
end

L5_1.fill_items = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_window_back_pressed = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "client_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.colour = "#307192"
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  A0_2.initialized = true
end

L5_1.on_show = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_avatars_by_type
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2.items = L2_2
  L2_2 = {}
  A0_2.categories = L2_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = table
    L2_3 = L2_3.insert
    L3_3 = A0_3
    L4_3 = {}
    L4_3.name = A1_3
    L5_3 = L3_1.get_avatar_image
    L6_3 = A1_3
    L5_3 = L5_3(L6_3)
    L4_3.image = L5_3
    L5_3 = A0_2.current
    L5_3 = L5_3 == A1_3
    L4_3.selected = L5_3
    L2_3(L3_3, L4_3)
  end
  
  L7_2 = ipairs
  L8_2 = L1_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L4_1
    L13_2 = L12_2
    L12_2 = L12_2.is_special_avatar
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L12_2 = L6_2
      L13_2 = L2_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = L6_2
      L13_2 = L3_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = ipairs
  L8_2 = L1_2.pets
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L6_2
    L13_2 = L4_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = ipairs
  L8_2 = L1_2.titans
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L6_2
    L13_2 = L5_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = nil
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = ipairs
    L2_3 = A0_3
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L7_2
      if L6_3 then
        L6_3 = L7_2
        L7_3 = L6_3
        L6_3 = L6_3.can_add
        L6_3 = L6_3(L7_3)
        if L6_3 then
          goto lbl_25
        end
      end
      L6_3 = L7_2
      if L6_3 then
        L6_3 = table
        L6_3 = L6_3.insert
        L7_3 = A0_2.items
        L8_3 = L7_2
        L6_3(L7_3, L8_3)
      end
      L6_3 = L6_1
      L7_3 = A0_2
      L6_3 = L6_3(L7_3)
      L7_2 = L6_3
      ::lbl_25::
      L6_3 = L7_2
      L7_3 = L6_3
      L6_3 = L6_3.add
      L8_3 = L5_3
      L6_3(L7_3, L8_3)
    end
    L1_3 = L7_2
    if L1_3 then
      L1_3 = table
      L1_3 = L1_3.insert
      L2_3 = A0_2.items
      L3_3 = L7_2
      L1_3(L2_3, L3_3)
      L1_3 = nil
      L7_2 = L1_3
    end
  end
  
  L9_2 = next
  L10_2 = L2_2
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L9_2 = L7_1
    L10_2 = TRSTR
    L10_2 = L10_2["avatars.uniquie"]
    L9_2 = L9_2(L10_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.items
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.categories
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L8_2
    L11_2 = L2_2
    L10_2(L11_2)
  end
  L9_2 = L7_1
  L10_2 = TRSTR
  L10_2 = L10_2["settings.change_avatar_descr"]
  L9_2 = L9_2(L10_2)
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A0_2.items
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A0_2.categories
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = L8_2
  L11_2 = L3_2
  L10_2(L11_2)
  L10_2 = next
  L11_2 = L4_2
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L10_2 = L7_1
    L11_2 = TRSTR
    L11_2 = L11_2["settings.change_avatar_pets_descr"]
    L10_2 = L10_2(L11_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.categories
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = L8_2
    L12_2 = L4_2
    L11_2(L12_2)
  end
  L10_2 = next
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L10_2 = L7_1
    L11_2 = TRSTR
    L11_2 = L11_2["settings.change_avatar_titans_descr"]
    L10_2 = L10_2(L11_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.categories
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = L8_2
    L12_2 = L5_2
    L11_2(L12_2)
  end
end

L5_1.create_items = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_window_close_pressed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "select_avatar:select_item"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.current
  if A1_2 == L2_2 then
    L2_2 = false
    return L2_2
  end
  A0_2.current = A1_2
  L2_2 = A0_2.initialized
  if L2_2 then
    A0_2.accepted = true
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
  L2_2 = true
  return L2_2
end

L5_1.on_selected = L8_1
return L5_1
