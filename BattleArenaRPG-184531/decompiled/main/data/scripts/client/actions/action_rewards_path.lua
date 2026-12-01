local L0_84683, L3_84686 = require, "utils.common"
L0_84683 = L0_84683(L3_84686)
L3_84686 = require
local L3_84686, L2_84685 = L3_84686("client.context"), "client.context"
L2_84685 = L0_84683.class
local L4_84687 = require("client.actions.action_with_btn")
L2_84685 = L2_84685(L4_84687, require("client.actions.action_with_btn"))
L2_84685.main_btn_layout = "ui/main/action_icon.layout"
L2_84685.priority = 0.35

function L4_84687(A0_84688)
  local L2_84689 = L2_84685.baseclass._init, A0_84688, "rewards_path"
  L2_84689(A0_84688, "rewards_path")
  local L3_84690 = A0_84688
end

L2_84685._init = L4_84687

function L4_84687(A0_84691)
  local L1_84692 = A0_84691:get()
  local L2_84693 = L1_84692.active
  if L1_84692.active then
    L2_84693 = require
    L2_84693 = L2_84693("window.actions.rewards_path.rewards_path_modal")
    local L3_84694 = L2_84693()
    L3_84694:show()
    local L4_84695, L5_84696 = L3_84694.show, L3_84694
  end
end

L2_84685.on_click = L4_84687

function L4_84687(A0_84697)
  local L1_84698
  L1_84698 = L1_84684.instance
  local L4_84701, L5_84702 = L2_84685.baseclass, nil
  L4_84701 = L4_84701.get
  L5_84702 = A0_84697
  L4_84701 = L4_84701(L5_84702)
  L5_84702 = L1_84698.model
  L5_84702 = L5_84702.actions
  L5_84702 = L5_84702.rewards_path
  local L6_84703, L7_84704 = L5_84702.has_rewards, L5_84702
  L6_84703 = L6_84703(L7_84704, L1_84698:server_time())
  L4_84701.need_notification = L6_84703
  return L4_84701
end

L2_84685.get = L4_84687

function L4_84687(A0_84705)
  local L1_84706, L2_84707, L3_84708, L4_84709 = A0_84705:get(), A0_84705, nil, nil
  L2_84707 = L1_84684.instance
  L2_84707 = L2_84707.model
  L2_84707 = L2_84707.actions
  L2_84707 = L2_84707.rewards_path
  L3_84708 = L1_84706.active
  if L3_84708 then
    L4_84709 = L2_84707
    L3_84708 = L2_84707.is_completed
    local L5_84710, L6_84711 = L1_84684.instance:server_time()
    L3_84708 = L3_84708(L4_84709, L5_84710, L6_84711)
    L3_84708 = not L3_84708
  end
  return L3_84708
end

L2_84685.need_show_btn = L4_84687
return L2_84685
