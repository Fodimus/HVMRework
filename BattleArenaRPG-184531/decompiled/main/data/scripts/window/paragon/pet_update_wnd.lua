local L0_274782 = require, "utils.common"
local L0_274782, L1_274783 = L0_274782("utils.common"), "utils.common"
L1_274783 = require
local L1_274783, L2_274784 = L1_274783("window.paragon.update_wnd"), "window.paragon.update_wnd"
L2_274784 = require
L2_274784 = L2_274784("model.attribs")
local L3_274785 = L0_274782.class, L1_274783
local L3_274785, L4_274786 = L3_274785(L1_274783), L1_274783
L3_274785.name = "paragon.update_wnd.pet"

function L4_274786(A0_274787, A1_274788, A2_274789)
  local L4_274790 = L3_274785.baseclass._init, A0_274787, A1_274788
  local L5_274791 = A0_274787, A1_274788, A2_274789
  L4_274790(L5_274791, A1_274788, A2_274789)
  local L6_274792 = A1_274788
  A0_274787.layout = "ui/paragon/pet_update_wnd.layout"
end

L3_274785._init = L4_274786

function L4_274786(A0_274793)
  return L2_274784.pet_base_attrib_names
end

L3_274785.get_attribs = L4_274786
return L3_274785
