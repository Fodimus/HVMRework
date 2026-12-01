local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "clanwar_division_selector"
L2_1.parent_visible = true
L3_1 = 4

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L2_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/guild/clanwar/select_division_window.layout"
  A0_2.complexity = A1_2
  A0_2.widget = A2_2
  L3_2 = {}
  A0_2.variants = L3_2
end

L2_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = 1
  L2_2 = L3_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2.variants
    L7_2 = {}
    L7_2.complexity = L4_2
    L5_2(L6_2, L7_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.itemSize
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = L1_2.width
  L5_2 = L3_1
  L5_2 = L2_2 * L5_2
  L5_2 = L5_2 + 4
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.size = L3_2
  L3_2 = A0_2.root
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = A0_2.widget
  L5_2 = L5_2.width
  L6_2 = L1_2.height
  L6_2 = L6_2 + 6
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_pve_complexity
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.center_up_root
  L3_2(L4_2)
end

L2_1.on_show = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.widget
  L1_2 = L1_2.absolutePosition
  L1_2 = L1_2.top
  L2_2 = A0_2.root
  L2_2 = L2_2.height
  L1_2 = L1_2 - L2_2
  L2_2 = A0_2.root
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = A0_2.widget
  L4_2 = L4_2.absolutePosition
  L4_2 = L4_2.left
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
end

L2_1.center_up_root = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.variants
  L2_2.divisions = L3_2
  L2_2.window = A0_2
  L2_2.container = L1_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.divisions
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.divisions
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
    L4_3 = "ui/guild/clanwar/select_divisions_cell.layout"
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
    L4_3 = A1_3.complexity
    L3_3.complexity = L4_3
    L3_3 = A0_3.container
    L4_3 = L3_3
    L3_3 = L3_3.updateData
    L3_3(L4_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.close
    L3_3(L4_3)
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L2_1.fill_pve_complexity = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cell"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.complexity
  L5_2 = A0_2.complexity
  L4_2 = L4_2 == L5_2
  L3_2.selected = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "titans_pve.complexity."
  L6_2 = A2_2.complexity
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
end

L2_1.fill_element = L4_1
return L2_1
