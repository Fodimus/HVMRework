local L0_204605, L2_204607 = require, "utils.common"
L0_204605 = L0_204605(L2_204607)
L2_204607 = L0_204605.class
local L3_204608 = require("ui.tab_page_base")
L2_204607 = L2_204607(L3_204608, require("ui.tab_page_base"))

function L3_204608(A0_204609, A1_204610)
  local L3_204611 = L1_204606.baseclass._init, A0_204609, A1_204610
  local L4_204612 = A0_204609, A1_204610, "ui/actions/depths_chaos/quest_top_tab.layout"
  L3_204611(L4_204612, A1_204610, "ui/actions/depths_chaos/quest_top_tab.layout")
  local L5_204613 = A1_204610
end

L2_204607._init = L3_204608
return L2_204607
