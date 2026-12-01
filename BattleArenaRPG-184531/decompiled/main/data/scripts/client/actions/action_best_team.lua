local L0_82766, L2_82768 = require, "utils.common"
L0_82766 = L0_82766(L2_82768)
L2_82768 = L0_82766.class
local L3_82769 = require("client.actions.action_with_btn")
L2_82768 = L2_82768(L3_82769, require("client.actions.action_with_btn"))
L2_82768.main_btn_layout = "ui/main/action_icon.layout"
L2_82768.priority = 0.3

function L3_82769(A0_82770)
  local L2_82771 = L1_82767.baseclass._init, A0_82770, "best_team"
  L2_82771(A0_82770, "best_team")
  local L3_82772 = A0_82770
end

L2_82768._init = L3_82769

function L3_82769(A0_82773)
  local L1_82774 = L1_82767.baseclass.get, A0_82773
  local L1_82774, L2_82775 = L1_82774(A0_82773), A0_82773
  return L1_82774
end

L2_82768.get = L3_82769

function L3_82769(A0_82776)
  local L1_82777 = A0_82776:get()
  if L1_82777.active then
    local L2_82778 = require("window.actions.best_team_modal")()
    L2_82778:show()
    local L3_82779, L4_82780 = L2_82778.show, L2_82778
  end
end

L2_82768.on_click = L3_82769

function L3_82769(A0_82781)
  local L1_82782, L2_82783 = A0_82781:get(), A0_82781
  L2_82783 = L1_82782.active
  return L2_82783
end

L2_82768.need_show_btn = L3_82769
return L2_82768
