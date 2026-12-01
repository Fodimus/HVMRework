local L0_83610, L3_83613 = require, "client.context"
L0_83610 = L0_83610(L3_83613)
L3_83613 = require
local L3_83613, L2_83612 = L3_83613("utils.common"), "utils.common"
L2_83612 = L3_83613.class
local L4_83614 = require("client.actions.action_with_btn")
L2_83612 = L2_83612(L4_83614, require("client.actions.action_with_btn"))
L2_83612.main_btn_layout = "ui/main/action_icon.layout"
L2_83612.priority = 9

function L4_83614(A0_83615)
  local L2_83616 = L2_83612.baseclass._init, A0_83615, "first_donate_bonus"
  L2_83616(A0_83615, "first_donate_bonus")
  local L3_83617 = A0_83615
end

L2_83612._init = L4_83614

function L4_83614(A0_83618)
  local L1_83619 = L2_83612.baseclass.get, A0_83618
  local L1_83619, L2_83620 = L1_83619(A0_83618), A0_83618
  L2_83620 = L0_83610.instance
  L2_83620 = L2_83620.model
  L2_83620 = L2_83620.actions
  L2_83620 = L2_83620.first_donate_bonus
  local L3_83621 = L0_83610.instance:server_time()
  if L2_83620:is_active() then
  else
    local L4_83622, L5_83623 = L2_83620.bonus_is_active, L2_83620, L3_83621
    local L4_83622, L6_83624 = L4_83622(L5_83623, L3_83621), L3_83621
    if L4_83622 then
      L4_83622 = TRSTR
      L4_83622 = L4_83622["action.first_donate_bonus.active_text"]
      L1_83619.override_text = L4_83622
    end
  end
  return L1_83619
end

L2_83612.get = L4_83614

function L4_83614(A0_83625)
  local L1_83626
  L1_83626 = L0_83610.instance
  L1_83626 = L1_83626.model
  L1_83626 = L1_83626.actions
  L1_83626 = L1_83626.first_donate_bonus
  if L1_83626:is_active() then
    local L2_83627 = require("window.actions.first_donate_bonus")()
    L2_83627:show()
    local L3_83628, L4_83629 = L2_83627.show, L2_83627
  end
end

L2_83612.on_click = L4_83614

function L4_83614(A0_83630)
  do return L0_83610.instance.model.actions.first_donate_bonus:is_active() end
  local L2_83631, L3_83632 = L0_83610.instance.model.actions.first_donate_bonus, L0_83610.instance.model.actions.first_donate_bonus.is_active
end

L2_83612.need_show_btn = L4_83614
return L2_83612
