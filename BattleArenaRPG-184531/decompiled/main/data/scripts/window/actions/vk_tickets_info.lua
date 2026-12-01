local L0_225286 = require, "utils.common"
local L0_225286, L1_225287 = L0_225286("utils.common"), "utils.common"
L1_225287 = require
local L1_225287, L2_225288 = L1_225287("ui.modal_base"), "ui.modal_base"
L2_225288 = require
local L2_225288, L3_225289 = L2_225288("utils.time"), "utils.time"
L3_225289 = require
L3_225289 = L3_225289("client.context")
local L4_225290 = L0_225286.class, L1_225287
local L4_225290, L5_225291 = L4_225290(L1_225287), L1_225287
L4_225290.name = "vk_tickets_info"

function L5_225291(A0_225292)
  L4_225290.baseclass._init(A0_225292)
  local L2_225293 = L4_225290.baseclass._init
  A0_225292.layout = "ui/actions/vk_tickets_info.layout"
  A0_225292.time = 1
end

L4_225290._init = L5_225291

function L5_225291(A0_225294)
  L4_225290.baseclass.on_show(A0_225294)
  A0_225294:set_icon()
  if not A0_225294:update_timer() then
    local L1_225295, L2_225296 = A0_225294.root.findWidget, A0_225294.root, "timer_label"
    local L1_225295, L3_225297 = L1_225295(L2_225296, "timer_label"), "timer_label"
    L1_225295.caption = "-"
  end
end

L4_225290.on_show = L5_225291

function L5_225291(A0_225298)
  local L1_225299
  L1_225299 = L3_225289.instance
  local L2_225300 = L1_225299:server_time()
  local L3_225301, L4_225302 = L1_225299.model.actions.get, L1_225299.model.actions, "vk_tickets"
  L3_225301 = L3_225301(L4_225302, "vk_tickets", L2_225300)
  L4_225302 = L3_225301.def
  L4_225302 = L4_225302.icon
  local L5_225303 = A0_225298.root.findWidget, A0_225298.root, "action_icon"
  L5_225303 = L5_225303(A0_225298.root, "action_icon")
  local L6_225304 = L5_225303.findSkinWidget, L5_225303, "icon"
  L6_225304 = L6_225304(L5_225303, "icon")
  local L7_225305, L8_225306 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
  local L10_225308 = "gamedata/art/" .. L4_225302
  L7_225305 = L7_225305(L8_225306, L10_225308)
  L6_225304.image = L7_225305
end

L4_225290.set_icon = L5_225291

function L5_225291(A0_225309)
  local L1_225310
  L1_225310 = L3_225289.instance
  local L2_225311 = L1_225310:server_time()
  local L3_225312, L4_225313 = L1_225310.model.actions.get, L1_225310.model.actions, "vk_tickets"
  L3_225312 = L3_225312(L4_225313, "vk_tickets", L2_225311)
  L4_225313 = L3_225312.active
  if L4_225313 then
    L4_225313 = L3_225312.end_at
    L4_225313 = L4_225313 - L2_225311
    local L5_225314, L6_225315 = A0_225309.root.findWidget, A0_225309.root, "timer_label"
    L5_225314 = L5_225314(L6_225315, "timer_label")
    L6_225315 = L0_225286.format
    local L8_225317 = {L10_225319}, TRSTR["vk_tickets.time_left"], L2_225288.timediff_tostring
    local L10_225319 = TRSTR["vk_tickets.time_left"], L2_225288.timediff_tostring(L4_225313)
    L8_225317.time = L2_225288.timediff_tostring(L4_225313)
    repeat
      L6_225315 = L6_225315(L8_225317)
      L5_225314.caption = L6_225315
      A0_225309.time = 1
      L6_225315 = true
      do return L6_225315 end
      do break end -- pseudo-goto
      A0_225309.time = nil
    until true
  end
end

L4_225290.update_timer = L5_225291

function L5_225291(A0_225320, A1_225321)
  L4_225290.baseclass.update(A0_225320, A1_225321)
  local L4_225323 = L4_225290.baseclass.update
  L4_225323 = A0_225320.time
  if L4_225323 then
    L4_225323 = A0_225320.time
    L4_225323 = L4_225323 - A1_225321
    A0_225320.time = L4_225323
    L4_225323 = A0_225320.time
    if L4_225323 < 0 then
      L4_225323 = A0_225320.update_timer
      L4_225323(A0_225320)
    end
  end
end

L4_225290.update = L5_225291
return L4_225290
