local L0_219665 = require, "utils.common"
local L0_219665, L1_219666 = L0_219665("utils.common"), "utils.common"
L1_219666 = require
L1_219666 = L1_219666("window.actions.hero_packs")
local L2_219667 = L0_219665.class, L1_219666
local L2_219667, L3_219668 = L2_219667(L1_219666), L1_219666
L2_219667.parent_visible = false
L2_219667.name = "special_hero_packs_window"

function L3_219668(A0_219669, A1_219670)
  L2_219667.baseclass._init(A0_219669)
  local L3_219671 = L2_219667.baseclass._init
  A0_219669.layout = "ui/actions/special_hero_packs_window.layout"
end

L2_219667._init = L3_219668

function L3_219668(A0_219672)
  L2_219667.baseclass.on_show(A0_219672)
  local L1_219673 = A0_219672.root.findWidget, A0_219672.root, "x_label"
  L1_219673 = L1_219673(A0_219672.root, "x_label")
  local L2_219674 = "x"
  local L4_219676 = A0_219672:get_benefit()
  L2_219674 = L2_219674 .. L4_219676
  L1_219673.caption = L2_219674
end

L2_219667.on_show = L3_219668
return L2_219667
