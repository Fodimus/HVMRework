local L0_84535, L3_84538 = require, "client.context"
L0_84535 = L0_84535(L3_84538)
L3_84538 = require
local L3_84538, L2_84537 = L3_84538("utils.common"), "utils.common"
L2_84537 = L3_84538.class
local L4_84539 = require("client.actions.action_with_btn")
L2_84537 = L2_84537(L4_84539, require("client.actions.action_with_btn"))
L2_84537.main_btn_layout = "ui/main/action_icon.layout"
L2_84537.priority = 15

function L4_84539(A0_84540)
  local L2_84541 = L2_84537.baseclass._init, A0_84540, "pet_sale"
  L2_84541(A0_84540, "pet_sale")
  local L3_84542 = A0_84540
end

L2_84537._init = L4_84539

function L4_84539(A0_84543)
  local L4_84546 = L2_84537.baseclass.get
  local L4_84546, L2_84545 = L4_84546(A0_84543), A0_84543
  L2_84545 = L4_84546.active
  if not L2_84545 then
    return L4_84546
  end
  L2_84545 = L4_84546.def
  L2_84545 = L2_84545.donate_id
  if L0_84535.instance.model.donate[L2_84545].last_purchased_at >= L4_84546.start_at then
    L4_84546.active = false
    L4_84546.start_at = nil
  end
  return L4_84546
end

L2_84537.get = L4_84539

function L4_84539(A0_84547)
  local L1_84548 = A0_84547:get()
  if L1_84548.active then
    local L2_84549 = require("window.actions.pet_sale")()
    L2_84549:show()
    local L3_84550, L4_84551 = L2_84549.show, L2_84549
  end
end

L2_84537.on_click = L4_84539

function L4_84539(A0_84552)
  local L1_84553, L2_84554 = A0_84552:get(), A0_84552
  L2_84554 = L1_84553.active
  return L2_84554
end

L2_84537.need_show_btn = L4_84539
return L2_84537
