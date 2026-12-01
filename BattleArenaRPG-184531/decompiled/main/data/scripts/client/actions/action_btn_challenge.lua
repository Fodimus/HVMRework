local L0_82880, L3_82883 = require, "utils.common"
L0_82880 = L0_82880(L3_82883)
L3_82883 = require
local L3_82883, L2_82882 = L3_82883("utils.time"), "utils.time"
L2_82882 = L0_82880.class
local L4_82884 = require("client.actions.action_btn")
L2_82882 = L2_82882(L4_82884, require("client.actions.action_btn"))

function L4_82884(A0_82885, A1_82886, A2_82887)
  if not A1_82886.active then
    A0_82885._progress_label.caption = TRSTR["challenge.finished"]
  elseif A1_82886.end_at then
    local L6_82890 = A1_82886.end_at - A2_82887, A0_82885._progress_label, L1_82881.timediff_tostring(A1_82886.end_at - A2_82887)
    repeat
      A0_82885._progress_label.caption = L1_82881.timediff_tostring(A1_82886.end_at - A2_82887)
      do break end -- pseudo-goto
      L6_82890 = A0_82885._progress_label
      L6_82890.caption = ""
      L6_82890 = A0_82885._layout
      L6_82890 = L6_82890.findWidget
      L6_82890 = L6_82890(L6_82890, "timer_icon")
      L6_82890.visible = false
    until true
  end
  L6_82890 = A0_82885._layout
  L6_82890 = L6_82890.findWidget
  local L4_82889 = L6_82890, "notification"
  L6_82890 = L6_82890(L4_82889, "notification")
  if L6_82890 then
    L4_82889 = A1_82886.need_notification
    L6_82890.visible = L4_82889
  end
end

L2_82882.update = L4_82884
return L2_82882
