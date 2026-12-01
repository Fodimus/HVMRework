local L0_226787 = require, "utils.common"
local L0_226787, L1_226788 = L0_226787("utils.common"), "utils.common"
L1_226788 = require
L1_226788 = L1_226788("ui.popup_modal")
local L2_226789 = L0_226787.class, L1_226788
local L2_226789, L3_226790 = L2_226789(L1_226788), L1_226788
L2_226789.name = "bastion_commands_selector"
L2_226789.parent_visible = true

function L3_226790(A0_226791, A1_226792)
  L2_226789.baseclass._init(A0_226791)
  local L3_226793 = L2_226789.baseclass._init
  A0_226791.layout = "ui/bastion/select_commsnds_window.layout"
  A0_226791.variants = A1_226792
end

L2_226789._init = L3_226790

function L3_226790(A0_226794)
  L2_226789.baseclass.on_show(A0_226794)
  A0_226794:fill_variants()
  local L2_226795 = A0_226794.fill_variants
end

L2_226789.on_show = L3_226790

function L3_226790(A0_226796)
  local L1_226797 = A0_226796.root.findWidget, A0_226796.root, "list"
  L1_226797 = L1_226797(A0_226796.root, "list")
  local L2_226798 = MyGUI.IntSize, L1_226797.width
  local L3_226799 = L1_226797.width, A0_226796.root
  local L2_226798, L4_226800 = L2_226798(L3_226799, A0_226796.root.height - 10), A0_226796.root.height - 10
  L1_226797.size = L2_226798
  L2_226798 = {}
  L3_226799 = A0_226796.variants
  L2_226798.commands = L3_226799
  L2_226798.window = A0_226796
  
  function L3_226799(A0_226801)
    local L1_226802
    L1_226802 = A0_226801.commands
    L1_226802 = #L1_226802
    return L1_226802
  end
  
  L2_226798.getItemsCount = L3_226799
  
  function L3_226799(A0_226803, A1_226804)
    local L2_226805, L3_226806
    L2_226805 = A0_226803.commands
    L3_226806 = A1_226804 + 1
    L2_226805 = L2_226805[L3_226806]
    return L2_226805
  end
  
  L2_226798.getItemData = L3_226799
  
  function L3_226799(A0_226807, A1_226808)
    local L2_226809, L3_226810 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/bastion/select_commands_cell.layout"
    local L4_226811 = "ui/bastion/select_commands_cell.layout", ""
    local L5_226812 = "", A1_226808
    local L2_226809, L6_226813 = L2_226809(L3_226810, L4_226811, L5_226812, A1_226808), A1_226808
    if not L2_226809 then
      L3_226810 = nil
      return L3_226810
    end
    L3_226810 = L2_226809[1]
    return L3_226810
  end
  
  L2_226798.createWidget = L3_226799
  
  function L3_226799(A0_226814, A1_226815, A2_226816, A3_226817)
    if A3_226817.update then
      local L5_226818 = A0_226814.window.fill_element, A0_226814.window, A1_226815
      local L6_226819 = A0_226814.window, A1_226815, A2_226816
      L5_226818(L6_226819, A1_226815, A2_226816)
      local L7_226820 = A1_226815
    end
  end
  
  L2_226798.updateWidget = L3_226799
  
  function L3_226799(A0_226821, A1_226822, A2_226823)
    A0_226821.window.choose_command = A1_226822
    A0_226821.window:close()
    local L3_226824, L4_226825 = A0_226821.window.close, A0_226821.window
  end
  
  L2_226798.onItemClick = L3_226799
  L1_226797.delegate = L2_226798
end

L2_226789.fill_variants = L3_226790

function L3_226790(A0_226826, A1_226827, A2_226828)
  A1_226827:findWidget("cell").visible = true
  A1_226827:findWidget("frame").selected = A2_226828 == A0_226826.choose_command
  local L3_226829, L4_226830 = A1_226827.findWidget, A1_226827, "name"
  local L3_226829, L5_226831 = L3_226829(L4_226830, "name"), "name"
  L3_226829.caption = A2_226828
end

L2_226789.fill_element = L3_226790

function L3_226790()
  local L1_226832
  L1_226832 = 72
  return L1_226832
end

L2_226789.get_max_height = L3_226790
return L2_226789
