local L0_84615, L3_84618 = require, "utils.common"
L0_84615 = L0_84615(L3_84618)
L3_84618 = require
local L3_84618, L2_84617 = L3_84618("client.context"), "client.context"
L2_84617 = L0_84615.class
local L4_84619 = require("client.actions.action_with_btn")
L2_84617 = L2_84617(L4_84619, require("client.actions.action_with_btn"))
L2_84617.main_btn_layout = "ui/main/action_icon.layout"
L2_84617.priority = 10

function L4_84619(A0_84620)
  local L2_84621 = L2_84617.baseclass._init, A0_84620, "repeat_legend_packs"
  L2_84621(A0_84620, "repeat_legend_packs")
  local L3_84622 = A0_84620
end

L2_84617._init = L4_84619

function L4_84619(A0_84623)
  local L1_84624 = A0_84623:get()
  local L2_84625 = L1_84624.active
  if L1_84624.active then
    L2_84625 = require
    L2_84625 = L2_84625("window.actions.repeat_legend_packs")
    local L3_84626 = L2_84625()
    L3_84626:show()
    local L4_84627, L5_84628 = L3_84626.show, L3_84626
  end
end

L2_84617.on_click = L4_84619

function L4_84619(A0_84629)
  local L1_84630 = L2_84617.baseclass.get, A0_84629
  local L1_84630, L2_84631 = L1_84630(A0_84629), A0_84629
  L2_84631 = L1_84630.active
  if not L2_84631 then
    return L1_84630
  end
  L2_84631 = L1_84616.instance
  L2_84631 = L2_84631.model
  L2_84631 = L2_84631.actions
  L2_84631 = L2_84631.repeat_legend_packs
  local L3_84632, L4_84633 = L2_84631:get_accept_time(), L2_84631
  L4_84633 = L1_84630.start_at
  L3_84632 = L3_84632 >= L4_84633
  L1_84630.active = L3_84632
  return L1_84630
end

L2_84617.get = L4_84619

function L4_84619(A0_84634)
  local L1_84635, L2_84636 = A0_84634:get(), A0_84634
  L2_84636 = L1_84635.active
  return L2_84636
end

L2_84617.need_show_btn = L4_84619
return L2_84617
