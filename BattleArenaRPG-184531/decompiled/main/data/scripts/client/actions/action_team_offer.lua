local L0_85019, L2_85021 = require, "utils.common"
L0_85019 = L0_85019(L2_85021)
L2_85021 = L0_85019.class
local L3_85022 = require("client.actions.action_with_btn")
L2_85021 = L2_85021(L3_85022, require("client.actions.action_with_btn"))
L2_85021.main_btn_layout = "ui/main/action_icon.layout"
L2_85021.priority = 9.5

function L3_85022(A0_85023)
  local L2_85024 = L1_85020.baseclass._init, A0_85023, "team_offer"
  L2_85024(A0_85023, "team_offer")
  local L3_85025 = A0_85023
end

L2_85021._init = L3_85022

function L3_85022(A0_85026)
  local L1_85027 = L1_85020.baseclass.get, A0_85026
  local L1_85027, L2_85028 = L1_85027(A0_85026), A0_85026
  return L1_85027
end

L2_85021.get = L3_85022

function L3_85022(A0_85029)
  local L1_85030 = A0_85029:get()
  if L1_85030.active then
    local L2_85031 = require("window.actions.team_offer_modal")()
    L2_85031:show()
    local L3_85032, L4_85033 = L2_85031.show, L2_85031
  end
end

L2_85021.on_click = L3_85022

function L3_85022(A0_85034)
  local L1_85035, L2_85036 = A0_85034:get(), A0_85034
  L2_85036 = L1_85035.active
  return L2_85036
end

L2_85021.need_show_btn = L3_85022
return L2_85021
