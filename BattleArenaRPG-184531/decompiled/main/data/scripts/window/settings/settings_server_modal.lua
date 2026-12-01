local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "loader.protocol"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L4_1.parent_visible = true
L4_1.name = "settings_select_server"

function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = L3_1.servers
  L1_2 = {}
  L2_2 = pairs
  L3_2 = L0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = {}
    L9_2.name = L5_2
    L9_2.url = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.name
    L3_3 = A1_3.name
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L4_1.get_servers = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/settings/select_server_window.layout"
  L1_2 = L3_1.server
  L2_2 = L4_1.get_servers
  L2_2 = L2_2()
  A0_2.servers = L2_2
  L2_2 = select
  L3_2 = 2
  L4_2 = L1_1.ifind
  L5_2 = A0_2.servers
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.url
    L2_3 = L1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.current = L2_2
  L2_2 = A0_2.current
  A0_2.origin = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_servers
  L1_2(L2_2)
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.servers
  L2_2.servers = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.servers
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.servers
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
    L4_3 = "ui/settings/select_server_cell.layout"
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
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "frame"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A0_3.window
    L5_3 = L5_3.current
    L5_3 = A2_3 == L5_3
    L4_3.selected = L5_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "name"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = TRSTR
    L6_3 = "server."
    L7_3 = A2_3.name
    L8_3 = ".name"
    L6_3 = L6_3 .. L7_3 .. L8_3
    L5_3 = L5_3[L6_3]
    L4_3.caption = L5_3
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = A0_3.window
    L3_3.current = A1_3
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.close
    L3_3(L4_3)
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L4_1.fill_servers = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.origin
  L1_2 = L1_2.name
  L2_2 = A0_2.current
  L2_2 = L2_2.name
  L1_2 = L1_2 ~= L2_2
  return L1_2
end

L4_1.is_changed = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.current
  L1_2 = L1_2.name
  return L1_2
end

L4_1.get_current = L5_1
return L4_1
