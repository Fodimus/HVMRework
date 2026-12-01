local L0_262758 = require, "utils.common"
local L0_262758, L1_262759 = L0_262758("utils.common"), "utils.common"
L1_262759 = require
local L1_262759, L2_262760 = L1_262759("window.heroes_info.hero_not_opened_modal"), "window.heroes_info.hero_not_opened_modal"
L2_262760 = require
local L2_262760, L3_262761 = L2_262760("client.utils"), "client.utils"
L3_262761 = require
local L3_262761, L4_262762 = L3_262761("model.defs"), "model.defs"
L4_262762 = require
L4_262762 = L4_262762("utils.unit_utils")
local L5_262763 = L0_262758.class, L1_262759
local L5_262763, L6_262764 = L5_262763(L1_262759), L1_262759
L5_262763.name = "legend_hero_not_opened_modal"

function L6_262764(A0_262765)
  local L5_262770 = L5_262763.baseclass.fill_evolution
  L5_262770(A0_262765)
  L5_262770 = A0_262765.root
  L5_262770 = L5_262770.findWidget
  L5_262770 = L5_262770(L5_262770, "evolution_panel")
  local L2_262767, L3_262768 = L5_262770.findWidget, L5_262770, "sphere_icon"
  L2_262767 = L2_262767(L3_262768, "sphere_icon")
  L3_262768 = L4_262762.is_premium
  local L3_262768, L4_262769 = L3_262768(A0_262765.hero_def.id)
  if L4_262769 then
    local L6_262771 = "icon_legend_sphere", "icon_", L4_262769
    local L7_262772 = "icon_", L4_262769, "_sphere"
    local L6_262771, L8_262773 = L7_262772 .. L4_262769 .. "_sphere", L4_262769
  end
  L7_262772 = images
  L7_262772 = L7_262772.icons
  L7_262772 = L7_262772.loot
  L7_262772 = L7_262772[L6_262771]
  L2_262767.image = L7_262772
end

L5_262763.fill_evolution = L6_262764
return L5_262763
