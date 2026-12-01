local L0_85528, L3_85531 = require, "utils.common"
L0_85528 = L0_85528(L3_85531)
L3_85531 = require
local L3_85531, L2_85530 = L3_85531("client.context"), "client.context"
L2_85530 = L0_85528.class
local L4_85532 = require("client.actions.action_with_btn")
L2_85530 = L2_85530(L4_85532, require("client.actions.action_with_btn"))
L2_85530.main_btn_layout = "ui/main/action_icon.layout"
L2_85530.priority = 0.8

function L4_85532(A0_85533)
  local L2_85534 = L2_85530.baseclass._init, A0_85533, "week_of_gifts"
  L2_85534(A0_85533, "week_of_gifts")
  local L3_85535 = A0_85533
end

L2_85530._init = L4_85532

function L4_85532(A0_85536)
  local L1_85537 = A0_85536:get()
  local L2_85538 = L1_85537.active
  if L1_85537.active then
    L2_85538 = require
    L2_85538 = L2_85538("window.actions.week_of_gifts.week_of_gifts_modal")
    local L3_85539 = L2_85538()
    L3_85539:show()
    local L4_85540, L5_85541 = L3_85539.show, L3_85539
  end
end

L2_85530.on_click = L4_85532

function L4_85532(A0_85542)
  local L1_85543
  L1_85543 = L1_85529.instance
  local L2_85544 = L2_85530.baseclass.get, A0_85542
  local L2_85544, L3_85545 = L2_85544(A0_85542), A0_85542
  L3_85545 = L1_85543.model
  L3_85545 = L3_85545.actions
  L3_85545 = L3_85545.week_of_gifts
  local L4_85546 = L1_85543:server_time()
  local L5_85547 = L1_85543.get_user_profile_data, L1_85543, "week_of_gifts_start_at"
  L5_85547 = L5_85547(L1_85543, "week_of_gifts_start_at")
  L5_85547 = L5_85547 or 0
  L2_85544.active = L2_85544.active and not L3_85545:is_completed(L4_85546)
  local L6_85548 = L3_85545.has_rewards, L3_85545, L4_85546
  L6_85548 = L5_85547 ~= L3_85545.started_at or L6_85548(L3_85545, L4_85546)
  L2_85544.need_notification = L6_85548
  L6_85548 = L2_85544.variant
  if L6_85548 then
    L6_85548 = TRSTR
    L6_85548 = L6_85548["action.week_of_gifts_" .. L2_85544.variant .. ".title"]
  end
  L2_85544.override_title = L6_85548
  L6_85548 = L2_85544.variant
  L6_85548 = L6_85548 or "normal"
  L2_85544.icon = "actions/week_of_gifts/" .. L6_85548 .. "/icon_week_of_gifts.nxi"
  local L7_85549, L8_85550 = L3_85545.get_access_purchased_at, L3_85545, L4_85546
  local L7_85549, L9_85551 = L7_85549(L8_85550, L4_85546), L4_85546
  if 0 < L7_85549 then
    L2_85544.start_at = L7_85549
  end
  return L2_85544
end

L2_85530.get = L4_85532

function L4_85532(A0_85552)
  return false
end

L2_85530.need_show_btn = L4_85532
return L2_85530
