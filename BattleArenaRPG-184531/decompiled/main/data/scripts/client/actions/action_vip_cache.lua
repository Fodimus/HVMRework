local L0_85458, L2_85460 = require, "utils.common"
L0_85458 = L0_85458(L2_85460)
L2_85460 = L0_85458.class
local L3_85461 = require("client.actions.action_with_btn")
L2_85460 = L2_85460(L3_85461, require("client.actions.action_with_btn"))
L2_85460.main_btn_layout = "ui/main/action_icon.layout"
L2_85460.priority = 0.9

function L3_85461(A0_85462)
  local L2_85463 = L1_85459.baseclass._init, A0_85462, "vip_cache"
  L2_85463(A0_85462, "vip_cache")
  local L3_85464 = A0_85462
end

L2_85460._init = L3_85461

function L3_85461(A0_85465)
  local L1_85466 = L1_85459.baseclass.get, A0_85465
  local L1_85466, L2_85467 = L1_85466(A0_85465), A0_85465
  L2_85467 = TRSTR
  L2_85467 = L2_85467["action.vip_cache.title"]
  L1_85466.override_title = L2_85467
  L2_85467 = TRSTR
  L2_85467 = L2_85467["vip_cache.descr"]
  L1_85466.override_text = L2_85467
  L1_85466.icon = "actions/icon_vip_cache.nxi"
  return L1_85466
end

L2_85460.get = L3_85461

function L3_85461(A0_85468)
  local L1_85469 = A0_85468:get()
  if L1_85469.active then
    local L2_85470 = require("window.actions.vip_cache.modal")()
    L2_85470:show()
    local L3_85471, L4_85472 = L2_85470.show, L2_85470
  end
end

L2_85460.on_click = L3_85461

function L3_85461(A0_85473)
  local L1_85474, L2_85475 = A0_85473:get(), A0_85473
  L2_85475 = L1_85474.active
  return L2_85475
end

L2_85460.need_show_btn = L3_85461
return L2_85460
