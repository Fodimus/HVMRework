local L0_85350, L2_85352 = require, "utils.common"
L0_85350 = L0_85350(L2_85352)
L2_85352 = L0_85350.class
local L3_85353 = require("client.actions.action_with_btn")
L2_85352 = L2_85352(L3_85353, require("client.actions.action_with_btn"))
L2_85352.main_btn_layout = "ui/main/action_icon.layout"
L2_85352.priority = 3.1

function L3_85353(A0_85354)
  local L2_85355 = L1_85351.baseclass._init, A0_85354, "tutor_pack"
  L2_85355(A0_85354, "tutor_pack")
  local L3_85356 = A0_85354
end

L2_85352._init = L3_85353

function L3_85353(A0_85357)
  local L1_85358 = A0_85357:get()
  if L1_85358.active then
    local L2_85359 = require("window.actions.tutor_pack_modal")()
    L2_85359:show()
    local L3_85360, L4_85361 = L2_85359.show, L2_85359
  end
end

L2_85352.on_click = L3_85353

function L3_85353(A0_85362)
  local L1_85363, L2_85364 = A0_85362:get(), A0_85362
  L2_85364 = L1_85363.active
  return L2_85364
end

L2_85352.need_show_btn = L3_85353
return L2_85352
