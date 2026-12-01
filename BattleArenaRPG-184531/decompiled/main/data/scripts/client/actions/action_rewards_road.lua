local L0_84712, L4_84716 = require, "utils.common"
L0_84712 = L0_84712(L4_84716)
L4_84716 = require
local L4_84716, L2_84714 = L4_84716("model.defs"), "model.defs"
L2_84714 = require
local L2_84714, L3_84715 = L2_84714("client.context"), "client.context"
L3_84715 = L0_84712.class
local L5_84717 = require("client.actions.action_with_btn")
L3_84715 = L3_84715(L5_84717, require("client.actions.action_with_btn"))
L3_84715.main_btn_layout = "ui/main/action_icon.layout"
L3_84715.priority = 0.8

function L5_84717(A0_84718)
  local L2_84719 = L3_84715.baseclass._init, A0_84718, "rewards_road"
  L2_84719(A0_84718, "rewards_road")
  local L3_84720 = A0_84718
end

L3_84715._init = L5_84717

function L5_84717(A0_84721)
  local L1_84722 = A0_84721:get()
  local L2_84723 = L1_84722.active
  if L1_84722.active then
    L2_84723 = require
    L2_84723 = L2_84723("window.actions.rewards_road.rewards_road_modal")
    local L3_84724 = L2_84723()
    L3_84724:show()
    local L4_84725, L5_84726 = L3_84724.show, L3_84724
  end
end

L3_84715.on_click = L5_84717

function L5_84717(A0_84727)
  local L1_84728
  L1_84728 = L2_84714.instance
  local L2_84729 = L3_84715.baseclass.get, A0_84727
  local L2_84729, L3_84730 = L2_84729(A0_84727), A0_84727
  L3_84730 = L1_84728.model
  L3_84730 = L3_84730.actions
  L3_84730 = L3_84730.rewards_road
  local L4_84731 = L1_84728:server_time()
  local L5_84732 = L1_84728.get_user_profile_data, L1_84728, "rewards_road_start_at"
  L5_84732 = L5_84732(L1_84728, "rewards_road_start_at")
  L5_84732 = L5_84732 or 0
  L2_84729.active = L2_84729.active and not L3_84730:is_completed(L4_84731)
  local L6_84733, L7_84734 = L3_84730.has_rewards, L3_84730, L4_84731
  L6_84733 = L5_84732 ~= L3_84730.started_at or L6_84733(L7_84734, L4_84731)
  L2_84729.need_notification = L6_84733
  return L2_84729
end

L3_84715.get = L5_84717

function L5_84717(A0_84736)
  local L1_84737, L2_84738 = A0_84736:get(), A0_84736
  L2_84738 = L1_84737.active
  return L2_84738
end

L3_84715.need_show_btn = L5_84717
return L3_84715
