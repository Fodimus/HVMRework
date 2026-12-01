local L0_294711, L4_294715 = require, "utils.common"
L0_294711 = L0_294711(L4_294715)
L4_294715 = require
local L4_294715, L2_294713 = L4_294715("ui.notification_popup"), "ui.notification_popup"
L2_294713 = require
L2_294713 = L2_294713("client.context")
local L3_294714 = L0_294711.class()

function L3_294714._init(A0_294716, A1_294717, A2_294718)
  A0_294716._window = assert(A2_294718)
  local L3_294719 = MyGUI.LayoutManager.getInstancePtr()
  local L4_294720 = L1_294712
  local L6_294722 = L3_294719.loadLayout, L3_294719, "ui/titans/pve/prev_point_popup.layout"
  local L7_294723 = L3_294719, "ui/titans/pve/prev_point_popup.layout", ""
  local L8_294724 = "ui/titans/pve/prev_point_popup.layout", "", A1_294717
  local L6_294722, L9_294725 = L6_294722(L7_294723, L8_294724, "", A1_294717), ""
  L6_294722 = L6_294722[1]
  L4_294720 = L4_294720(L6_294722)
  A0_294716.root = L4_294720
end

function L3_294714.show(A0_294726, A1_294727, A2_294728)
  local L3_294729 = A0_294726.root.findWidget, A0_294726.root, "descr"
  L3_294729 = L3_294729(A0_294726.root, "descr")
  L3_294729.caption = A2_294728
  local L4_294730 = A0_294726.root.findWidget, A0_294726.root, "go_to"
  L4_294730 = L4_294730(A0_294726.root, "go_to")
  L4_294730:eventMouseButtonPressed(function()
    A0_294726.root:hide()
    local L2_294736 = A0_294726._window, A0_294726:find_prev_point()
    L2_294736._show_preview = A0_294726:find_prev_point()
    L2_294736 = A0_294726._window
    L2_294736 = L2_294736.close
    L2_294736(L2_294736)
    local L1_294735 = L2_294736
  end)
  local L5_294731, L6_294732 = A0_294726.root.show_on_widget, A0_294726.root, A1_294727
  L5_294731(L6_294732, A1_294727)
  local L7_294733 = A1_294727
end

function L3_294714.close(A0_294737)
  A0_294737.root:close()
  local L2_294738 = A0_294737.root.close
end

function L3_294714.find_prev_point(A0_294739)
  local L2_294740, L3_294741 = L2_294713.instance.model.titans_pve_map, L2_294713.instance.model.titans_pve_map.find_prev_point, L2_294713.instance.model.titans_pve_map, A0_294739._window
  local L4_294742 = L2_294713.instance.model.titans_pve_map, A0_294739._window.complexity, A0_294739._window
  do return L3_294741(L4_294742, A0_294739._window.complexity, A0_294739._window.opponent.id) end
  local L5_294743 = A0_294739._window.complexity
end

return L3_294714
