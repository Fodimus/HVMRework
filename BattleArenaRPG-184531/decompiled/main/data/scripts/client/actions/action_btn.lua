local L0_82812, L3_82815 = require, "utils.common"
L0_82812 = L0_82812(L3_82815)
L3_82815 = require
L3_82815 = L3_82815("utils.time")
local L2_82814 = L0_82812.class()

function L2_82814._init(A0_82816, A1_82817, A2_82818)
  A0_82816._info = A1_82817
  A0_82816._layout = A2_82818
  local L3_82819, L4_82820 = A2_82818.findWidget, A2_82818, "timer_caption"
  local L3_82819, L5_82821 = L3_82819(L4_82820, "timer_caption"), "timer_caption"
  A0_82816._progress_label = L3_82819
end

function L2_82814.update(A0_82822, A1_82823, A2_82824)
  if A0_82822._layout and A0_82822._progress_label then
    if A1_82823.end_at then
      if A1_82823.end_at - A2_82824 < 0 then
      end
      A0_82822._progress_label.caption = L1_82813.timediff_tostring(0)
    else
      A0_82822._progress_label.caption = ""
    end
    if A0_82822._layout:findWidget("timer_icon") then
      A0_82822._layout:findWidget("timer_icon").visible = not not A1_82823.end_at
    end
    local L3_82825 = A0_82822._layout.findWidget, A0_82822._layout, "notification"
    L3_82825 = L3_82825(A0_82822._layout, "notification")
    if L3_82825 then
      L3_82825.visible = A1_82823.need_notification
    end
    if A0_82822._info.additional_gui_update then
      local L4_82826 = A0_82822._info.additional_gui_update, A0_82822._info, A0_82822._layout
      local L6_82827 = A0_82822._info, A0_82822._layout, A1_82823
      L4_82826(L6_82827, A0_82822._layout, A1_82823)
      local L7_82828 = A0_82822._layout
    end
  end
end

function L2_82814.destroy(A0_82829)
  if A0_82829._layout then
    local L1_82830, L2_82831 = MyGUI.Gui.getInstancePtr().destroyWidget, MyGUI.Gui.getInstancePtr(), A0_82829._layout
    L1_82830(L2_82831, A0_82829._layout)
    local L3_82832 = A0_82829._layout
  end
  A0_82829._layout = nil
  A0_82829._progress_label = nil
end

function L2_82814.set_pos(A0_82833, A1_82834)
  local L2_82835
  L2_82835 = A0_82833._layout
  if L2_82835 then
    L2_82835 = A0_82833._layout
    L2_82835.position = A1_82834
  end
end

function L2_82814.get_size(A0_82836)
  local L1_82837
  L1_82837 = A0_82836._layout
  if L1_82837 then
    L1_82837 = A0_82836._layout
    L1_82837 = L1_82837.size
  end
  return L1_82837
end

return L2_82814
