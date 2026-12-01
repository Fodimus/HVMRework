local L0_84010, L3_84013 = require, "utils.common"
L0_84010 = L0_84010(L3_84013)
L3_84013 = require
local L3_84013, L2_84012 = L3_84013("client.context"), "client.context"
L2_84012 = L0_84010.class
local L4_84014 = require("client.actions.action_with_btn")
L2_84012 = L2_84012(L4_84014, require("client.actions.action_with_btn"))
L2_84012.place_area = "right_actions"
L2_84012.main_btn_layout = "ui/main/challenge_icon.layout"
L2_84012.priority = 10

function L4_84014(A0_84015)
  local L2_84016 = L2_84012.baseclass._init, A0_84015, "hike_event"
  L2_84016(A0_84015, "hike_event")
  local L3_84017 = A0_84015
end

L2_84012._init = L4_84014

function L4_84014(A0_84018)
  local L5_84023 = L2_84012.baseclass.get
  local L5_84023, L2_84020 = L5_84023(A0_84018), A0_84018
  L2_84020 = L5_84023.active
  if not L2_84020 then
    return L5_84023
  end
  L2_84020 = L1_84011.instance
  local L3_84021, L4_84022 = L2_84020:server_time(), L2_84020
  L4_84022 = L2_84020.model
  L4_84022 = L4_84022.actions
  L4_84022 = L4_84022.hike_event
  L5_84023.icon = "hike_event/common/action_icon.nxi"
  if L4_84022:has_advance_donate_pass(L3_84021) then
    L5_84023.icon = "hike_event/common/action_icon_pass_advanced.nxi"
  elseif L4_84022:get_pass(L3_84021) then
    L5_84023.icon = "hike_event/common/action_icon_pass.nxi"
  end
  L5_84023.override_title = TRSTR["action.hike_event_" .. L5_84023.def.reskin .. ".title"]
  L5_84023.override_text = TRSTR["action.hike_event_" .. L5_84023.def.reskin .. ".text"]
  local L6_84024 = L5_84023.def.reskin, L4_84022.has_avail_rewards, L4_84022, L3_84021
  local L7_84025 = L4_84022:has_avail_rewards(L3_84021), L4_84022.endless_bank_ready, L4_84022, L3_84021
  local L8_84026, L9_84027 = L4_84022:endless_bank_ready(L3_84021), L2_84020.model.hike_assignments.has_complete, L2_84020.model.hike_assignments, L3_84021
  local L9_84027, L10_84028 = L9_84027(L2_84020.model.hike_assignments, L3_84021), L2_84020.model.hike_assignments
  L10_84028 = L7_84025 or L9_84027 or L8_84026
  L5_84023.need_notification = L10_84028
  return L5_84023
end

L2_84012.get = L4_84014

function L4_84014(A0_84029)
  local L1_84030 = A0_84029:get()
  if L1_84030.active then
    local L2_84031 = require("window.actions.hike_event.general_modal")()
    L2_84031:show()
    local L3_84032, L4_84033 = L2_84031.show, L2_84031
  end
end

L2_84012.on_click = L4_84014

function L4_84014(A0_84034)
  local L1_84035, L2_84036 = A0_84034:get(), A0_84034
  L2_84036 = L1_84035.active
  return L2_84036
end

L2_84012.need_show_btn = L4_84014

function L4_84014(A0_84037, A1_84038)
  local L2_84039 = A0_84037:get()
  local L3_84040 = A1_84038.findWidget, A1_84038, "image"
  L3_84040 = L3_84040(A1_84038, "image")
  if L3_84040 then
    local L4_84041 = L3_84040.findSkinWidget, L3_84040, "icon"
    L4_84041 = L4_84041(L3_84040, "icon")
    local L5_84042, L6_84043 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
    local L8_84045 = "gamedata/art/" .. L2_84039.icon
    L5_84042 = L5_84042(L6_84043, L8_84045)
    L4_84041.image = L5_84042
  end
end

L2_84012.additional_gui_update = L4_84014
return L2_84012
