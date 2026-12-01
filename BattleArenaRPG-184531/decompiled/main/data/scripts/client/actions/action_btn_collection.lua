local L0_82891, L3_82894 = require, "utils.common"
L0_82891 = L0_82891(L3_82894)
L3_82894 = require
local L3_82894, L2_82893 = L3_82894("utils.time"), "utils.time"
L2_82893 = L0_82891.class
local L4_82895 = require("client.actions.action_btn")
L2_82893 = L2_82893(L4_82895, require("client.actions.action_btn"))

function L4_82895(A0_82896, A1_82897, A2_82898)
  local L3_82899
  L3_82899 = A0_82896._layout
  if not A1_82897.active or not A1_82897.btn_icon then
    return
  end
  local L4_82900 = L3_82899.findWidget, L3_82899, "image"
  L4_82900 = L4_82900(L3_82899, "image")
  local L5_82901 = L4_82900.findSkinWidget, L4_82900, "icon"
  L5_82901 = L5_82901(L4_82900, "icon")
  L5_82901.image = application.resources:GetDelayedImage("gamedata/art/" .. A1_82897.btn_icon)
  L5_82901 = A1_82897.end_at
  if L5_82901 then
    L5_82901 = A1_82897.end_at
    L5_82901 = A1_82897.end_at
    L5_82901 = A2_82898 < L5_82901 and L5_82901 - A2_82898
  end
  A0_82896._progress_label.caption = L5_82901 and L1_82892.timediff_tostring(L5_82901) or ""
  local L6_82902 = L3_82899.findWidget, L3_82899, "notification"
  L6_82902 = L6_82902(L3_82899, "notification")
  if L6_82902 then
    L6_82902.visible = A1_82897.need_notification
  end
  if A0_82896._info.additional_gui_update then
    local L7_82903, L8_82904 = A0_82896._info.additional_gui_update, A0_82896._info, L3_82899
    local L9_82905 = L3_82899, A1_82897
    L7_82903(L8_82904, L9_82905, A1_82897)
    local L10_82906 = A1_82897
  end
end

L2_82893.update = L4_82895
return L2_82893
