local L0_85504, L3_85507 = require, "client.context"
L0_85504 = L0_85504(L3_85507)
L3_85507 = require
local L3_85507, L2_85506 = L3_85507("utils.common"), "utils.common"
L2_85506 = L3_85507.class
local L4_85508 = require("client.actions.action_with_btn")
L2_85506 = L2_85506(L4_85508, require("client.actions.action_with_btn"))
L2_85506.main_btn_layout = "ui/main/action_icon.layout"
L2_85506.priority = 6

function L4_85508(A0_85509)
  local L2_85510 = L2_85506.baseclass._init, A0_85509, "vk_tickets"
  L2_85510(A0_85509, "vk_tickets")
  local L3_85511 = A0_85509
end

L2_85506._init = L4_85508

function L4_85508(A0_85512)
  local L1_85513 = L2_85506.baseclass.get, A0_85512
  local L1_85513, L2_85514 = L1_85513(A0_85512), A0_85512
  L2_85514 = L0_85504.instance
  L2_85514 = L2_85514.model
  L2_85514 = L2_85514.actions
  L2_85514 = L2_85514.vk_tickets
  local L3_85515 = L0_85504.instance:server_time()
  local L4_85516, L5_85517 = L2_85514.get_tickets, L2_85514, L3_85515
  L4_85516 = L4_85516(L5_85517, L3_85515)
  L5_85517 = L1_85505.format
  local L7_85519 = {
    TRSTR["action.vk_tickets.format_text"],
    tickets = L4_85516
  }
  L5_85517 = L5_85517(L7_85519)
  L1_85513.override_text = L5_85517
  return L1_85513
end

L2_85506.get = L4_85508

function L4_85508(A0_85520)
  local L1_85521 = A0_85520:get()
  if L1_85521.active then
    local L2_85522 = require("window.actions.vk_tickets_info")()
    L2_85522:show()
    local L3_85523, L4_85524 = L2_85522.show, L2_85522
  end
end

L2_85506.on_click = L4_85508

function L4_85508(A0_85525)
  local L1_85526, L2_85527 = A0_85525:get(), A0_85525
  L2_85527 = L1_85526.active
  return L2_85527
end

L2_85506.need_show_btn = L4_85508
return L2_85506
