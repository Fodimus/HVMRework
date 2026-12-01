local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "settings_language"
L2_1.parent_visible = true

function L3_1()
  local L0_2, L1_2
  L0_2 = require
  L1_2 = "loader.localization"
  L0_2 = L0_2(L1_2)
  L0_2 = L0_2.supported_languages
  return L0_2
end

L2_1.get_localisations = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/settings/select_language_window.layout"
  L1_2 = L2_1.get_localisations
  L1_2 = L1_2()
  A0_2.localizations = L1_2
  L1_2 = require
  L2_2 = "loader.localization"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.language
  A0_2.curr_lang = L1_2
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = L0_1.ifind
  L3_2 = A0_2.localizations
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.loc
    L2_3 = A0_2.curr_lang
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  A0_2.localization = L3_2
  L1_2 = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_locs
  L2_2(L3_2)
end

L2_1.on_show = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = L1_2.width
  L4_2 = A0_2.root
  L4_2 = L4_2.height
  L4_2 = L4_2 - 10
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.size = L2_2
  L2_2 = {}
  L3_2 = A0_2.localizations
  L2_2.locs = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.locs
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.locs
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/settings/loc_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.fill_element
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = A0_3.window
    L3_3.localization = A1_3
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.close
    L3_3(L4_3)
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L2_1.fill_locs = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "loc_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.localization
  L4_2 = A2_2 == L4_2
  L3_2.selected = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.name
  L3_2.caption = L4_2
  L3_2 = A2_2.name
  if L3_2 == "AUTO" then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "name"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["button.auto"]
    L3_2.caption = L4_2
  end
  L3_2 = A2_2.icon
  if L3_2 == "any" then
    L3_2 = platform
    L3_2 = L3_2.os
    if L3_2 ~= "ios" then
      L3_2 = platform
      L3_2 = L3_2.os
      if L3_2 ~= "osx" then
        L3_2 = platform
        L3_2 = L3_2.os
        if L3_2 ~= "mac" then
          goto lbl_46
        end
      end
    end
    A2_2.icon = "ios"
    goto lbl_51
    ::lbl_46::
    L3_2 = platform
    L3_2 = L3_2.os
    if L3_2 == "android" then
      A2_2.icon = "android"
    end
  end
  ::lbl_51::
end

L2_1.fill_element = L3_1
return L2_1
