local L0_85365, L3_85368 = require, "utils.common"
L0_85365 = L0_85365(L3_85368)
L3_85368 = require
local L3_85368, L2_85367 = L3_85368("client.context"), "client.context"
L2_85367 = L0_85365.class
local L4_85369 = require("client.actions.action_with_btn")
L2_85367 = L2_85367(L4_85369, require("client.actions.action_with_btn"))
L2_85367.main_btn_layout = "ui/main/action_icon.layout"
L2_85367.priority = 0.5

function L4_85369(A0_85370)
  local L2_85371 = L2_85367.baseclass._init, A0_85370, "twiste_choose"
  L2_85371(A0_85370, "twiste_choose")
  local L3_85372 = A0_85370
end

L2_85367._init = L4_85369

function L4_85369(A0_85373)
  local L3_85376 = L2_85367.baseclass.get
  local L3_85376, L2_85375 = L3_85376(A0_85373), A0_85373
  L2_85375 = L3_85376.def
  L2_85375 = L2_85375.reskin
  L2_85375 = L2_85375 or "common"
  L3_85376.override_title = TRSTR["twiste_choose.title." .. L2_85375]
  local L4_85377 = TRSTR, "twiste_choose.descr.", L2_85375
  local L5_85378 = "twiste_choose.descr." .. L2_85375
  L4_85377 = L4_85377[L5_85378]
  L3_85376.override_text = L4_85377
  L4_85377 = L1_85366.instance
  L4_85377 = L4_85377.model
  L4_85377 = L4_85377.twiste_choose
  L5_85378 = L4_85377.get_tickets
  local L6_85379 = L4_85377
  L5_85378 = L5_85378(L6_85379, L1_85366.instance:server_time())
  L6_85379 = L4_85377.free_ticket_ready
  local L7_85380, L8_85381 = L4_85377, L1_85366.instance:server_time()
  L6_85379 = L6_85379(L7_85380, L8_85381, L1_85366.instance:server_time())
  L7_85380 = 0 < L5_85378 or L6_85379
  L3_85376.need_notification = L7_85380
  return L3_85376
end

L2_85367.get = L4_85369

function L4_85369(A0_85382)
  local L1_85383 = A0_85382:get()
  if L1_85383.active then
    local L2_85384 = require("window.actions.twiste_choose.modal")()
    L2_85384:show()
    local L3_85385, L4_85386 = L2_85384.show, L2_85384
  end
end

L2_85367.on_click = L4_85369

function L4_85369(A0_85387)
  local L1_85388, L2_85389 = A0_85387:get(), A0_85387
  L2_85389 = L1_85388.active
  return L2_85389
end

L2_85367.need_show_btn = L4_85369
return L2_85367
