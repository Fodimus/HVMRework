local L0_85335, L2_85337 = require, "utils.common"
L0_85335 = L0_85335(L2_85337)
L2_85337 = L0_85335.class
local L3_85338 = require("client.actions.action_with_btn")
L2_85337 = L2_85337(L3_85338, require("client.actions.action_with_btn"))
L2_85337.main_btn_layout = "ui/main/action_icon.layout"
L2_85337.priority = 3

function L3_85338(A0_85339)
  local L2_85340 = L1_85336.baseclass._init, A0_85339, "tutor_multy_pack"
  L2_85340(A0_85339, "tutor_multy_pack")
  local L3_85341 = A0_85339
end

L2_85337._init = L3_85338

function L3_85338(A0_85342)
  local L1_85343 = A0_85342:get()
  if L1_85343.active then
    local L2_85344 = require("window.actions.tutor_multy_pack_modal")()
    L2_85344:show()
    local L3_85345, L4_85346 = L2_85344.show, L2_85344
  end
end

L2_85337.on_click = L3_85338

function L3_85338(A0_85347)
  local L1_85348, L2_85349 = A0_85347:get(), A0_85347
  L2_85349 = L1_85348.active
  return L2_85349
end

L2_85337.need_show_btn = L3_85338
return L2_85337
