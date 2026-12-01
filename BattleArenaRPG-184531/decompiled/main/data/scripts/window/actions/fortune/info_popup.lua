local L0_207454, L3_207457 = require, "utils.common"
L0_207454 = L0_207454(L3_207457)
L3_207457 = require
L3_207457 = L3_207457("ui.notification_popup")
local L2_207456 = L0_207454.class()

function L2_207456._init(A0_207458, A1_207459, A2_207460)
  A0_207458._parent = A2_207460
  local L3_207461 = MyGUI.LayoutManager.getInstancePtr()
  local L4_207462 = L1_207455
  local L6_207464 = L3_207461.loadLayout, L3_207461, "ui/actions/fortune/info_popup.layout"
  local L7_207465 = L3_207461, "ui/actions/fortune/info_popup.layout", ""
  local L8_207466 = "ui/actions/fortune/info_popup.layout", "", A1_207459
  local L6_207464, L9_207467 = L6_207464(L7_207465, L8_207466, "", A1_207459), ""
  L6_207464 = L6_207464[1]
  L4_207462 = L4_207462(L6_207464)
  A0_207458.root = L4_207462
end

function L2_207456.show(A0_207468, A1_207469, A2_207470)
  local L3_207471 = A0_207468.root.findWidget, A0_207468.root, "descr"
  L3_207471 = L3_207471(A0_207468.root, "descr")
  L3_207471.caption = A2_207470
  local L4_207472 = A0_207468.root.findWidget, A0_207468.root, "go_to"
  L4_207472 = L4_207472(A0_207468.root, "go_to")
  L4_207472:eventMouseButtonPressed(function()
    A0_207468.root:hide()
    A0_207468._parent:go_to_arena()
    local L0_207476, L1_207477 = A0_207468._parent.go_to_arena, A0_207468._parent
  end)
  local L5_207473, L6_207474 = A0_207468.root.show_on_widget, A0_207468.root, A1_207469
  L5_207473(L6_207474, A1_207469)
  local L7_207475 = A1_207469
end

function L2_207456.close(A0_207478)
  A0_207478.root:close()
  local L2_207479 = A0_207478.root.close
end

return L2_207456
