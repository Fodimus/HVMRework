local L0_263151 = require, "utils.common"
local L0_263151, L1_263152 = L0_263151("utils.common"), "utils.common"
L1_263152 = require
L1_263152 = L1_263152("window.hire_hero.hire_hero_modal")
local L2_263153 = L0_263151.class, L1_263152
local L2_263153, L3_263154 = L2_263153(L1_263152), L1_263152
L2_263153.name = "hire_one_hero_modal"
L2_263153.parent_visible = true

function L3_263154(A0_263155, A1_263156, A2_263157)
  local L4_263158 = L2_263153.baseclass._init, A0_263155, A1_263156
  local L5_263159 = A0_263155, A1_263156, A2_263157
  L4_263158(L5_263159, A1_263156, A2_263157)
  local L6_263160 = A1_263156
  A0_263155.layout = "ui/mercenary/one_hero_window.layout"
end

L2_263153._init = L3_263154
return L2_263153
