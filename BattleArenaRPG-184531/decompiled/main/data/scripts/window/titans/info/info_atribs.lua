local L0_291894 = require, "client.utils"
local L0_291894, L1_291895 = L0_291894("client.utils"), "client.utils"
L1_291895 = require
local L1_291895, L2_291896 = L1_291895("utils.common"), "utils.common"
L2_291896 = require
local L2_291896, L3_291897 = L2_291896("window.hero_info.hero_info_atribs"), "window.hero_info.hero_info_atribs"
L3_291897 = require
L3_291897 = L3_291897("ui.titan_cell")
local L4_291898 = L1_291895.class, L2_291896
local L4_291898, L5_291899 = L4_291898(L2_291896), L2_291896
L4_291898.name = "titans_info_atribs"

function L5_291899(A0_291900)
  L4_291898.baseclass.baseclass.on_show(A0_291900)
  local L1_291901 = A0_291900.root.findWidget, A0_291900.root, "hero"
  L1_291901 = L1_291901(A0_291900.root, "hero")
  L1_291901:changeWidgetSkin("nx_titan_cell_with_level_49")
  A0_291900.root.caption = TRSTR["titan_info.unit_parameters"]
  L3_291897.fill_layout(L1_291901, A0_291900.hero)
  local L4_291904 = A0_291900.root:findWidget("hero_name"), L0_291894.get_titan_name(A0_291900.hero.def.id)
  L4_291904.caption = L0_291894.get_titan_name(A0_291900.hero.def.id)
  L4_291904 = A0_291900.set_main_params
  L4_291904(A0_291900)
  L4_291904 = A0_291900.attributes_fill
  L4_291904(A0_291900)
  local L3_291903 = A0_291900
end

L4_291898.on_show = L5_291899
return L4_291898
