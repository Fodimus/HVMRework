local L0_267264 = require, "utils.common"
local L0_267264, L1_267265 = L0_267264("utils.common"), "utils.common"
L1_267265 = require
local L1_267265, L2_267266 = L1_267265("client.actions.action_btn"), "client.actions.action_btn"
L2_267266 = require
L2_267266 = L2_267266("utils.time")
local L3_267267 = L0_267264.class, L1_267265
local L3_267267, L4_267268 = L3_267267(L1_267265), L1_267265

function L4_267268(A0_267269, A1_267270, A2_267271)
  if A0_267269._layout and A0_267269._progress_label then
    if A1_267270.end_at then
      if A1_267270.end_at - A2_267271 < 0 then
        A0_267269._progress_label.caption = ""
      else
        local L6_267274 = A1_267270.end_at - A2_267271, A0_267269._progress_label, L2_267266.timediff_tostring(A1_267270.end_at - A2_267271)
        repeat
          A0_267269._progress_label.caption = L2_267266.timediff_tostring(A1_267270.end_at - A2_267271)
          do break end -- pseudo-goto
          L6_267274 = A0_267269._progress_label
          L6_267274.caption = ""
        until true
      end
    end
    L6_267274 = A0_267269._layout
    L6_267274 = L6_267274.findWidget
    L6_267274 = L6_267274(L6_267274, "timer_icon")
    if L6_267274 then
      L6_267274 = A0_267269._layout
      L6_267274 = L6_267274.findWidget
      L6_267274 = L6_267274(L6_267274, "timer_icon")
      L6_267274.visible = A0_267269._progress_label.caption ~= ""
    end
    L6_267274 = A0_267269._layout
    L6_267274 = L6_267274.findWidget
    local L4_267273 = L6_267274, "notification"
    L6_267274 = L6_267274(L4_267273, "notification")
    if L6_267274 then
      L4_267273 = A1_267270.need_notification
      L6_267274.visible = L4_267273
    end
  end
end

L3_267267.update = L4_267268
return L3_267267
