local L0_85613, L3_85616 = require, "utils.common"
L0_85613 = L0_85613(L3_85616)
L3_85616 = require
L3_85616 = L3_85616("utils.time")
local L2_85615 = L0_85613.class()

function L2_85615._init(A0_85617, A1_85618, A2_85619)
  A0_85617._info = A1_85618
  A0_85617._layout = A2_85619
  local L3_85620, L4_85621 = A2_85619.findWidget, A2_85619, "timer_caption"
  local L3_85620, L5_85622 = L3_85620(L4_85621, "timer_caption"), "timer_caption"
  A0_85617._progress_label = L3_85620
end

function L2_85615.update(A0_85623, A1_85624, A2_85625)
  if A0_85623._progress_label then
    if A1_85624.end_at then
      A0_85623._progress_label.caption = L1_85614.timediff_tostring(A1_85624.end_at - A2_85625)
    else
      A0_85623._progress_label.caption = ""
      A0_85623._layout:findWidget("timer_icon").visible = false
    end
  end
  local L3_85626 = A0_85623._layout.findWidget, A0_85623._layout, "notification"
  L3_85626 = L3_85626(A0_85623._layout, "notification")
  if L3_85626 then
    L3_85626.visible = A1_85624.need_notification
  end
  if A0_85623._info.additional_gui_update then
    local L4_85627 = A0_85623._info.additional_gui_update, A0_85623._info, A0_85623._layout
    local L6_85628 = A0_85623._info, A0_85623._layout, A1_85624
    L4_85627(L6_85628, A0_85623._layout, A1_85624)
    local L7_85629 = A0_85623._layout
  end
end

function L2_85615.destroy(A0_85630)
  if A0_85630._layout then
    local L1_85631, L2_85632 = MyGUI.Gui.getInstancePtr().destroyWidget, MyGUI.Gui.getInstancePtr(), A0_85630._layout
    L1_85631(L2_85632, A0_85630._layout)
    local L3_85633 = A0_85630._layout
  end
  A0_85630._layout = nil
  A0_85630._progress_label = nil
end

function L2_85615.set_pos(A0_85634, A1_85635)
  local L2_85636
  L2_85636 = A0_85634._layout
  if L2_85636 then
    L2_85636 = A0_85634._layout
    L2_85636.position = A1_85635
  end
end

function L2_85615.get_size(A0_85637)
  local L1_85638
  L1_85638 = A0_85637._layout
  if L1_85638 then
    L1_85638 = A0_85637._layout
    L1_85638 = L1_85638.size
  end
  return L1_85638
end

return L2_85615
