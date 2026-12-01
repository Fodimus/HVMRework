local L0_79849 = require, "utils.common"
local L0_79849, L1_79850 = L0_79849("utils.common"), "utils.common"
L1_79850 = require
L1_79850 = L1_79850("battle.battle")
local L2_79851 = L0_79849.class, L1_79850
local L2_79851, L3_79852 = L2_79851(L1_79850), L1_79850

function L3_79852(A0_79853, A1_79854, A2_79855, A3_79856)
  A0_79853.bg = A3_79856
  local L4_79857 = L2_79851.baseclass._init, A0_79853
  local L5_79858 = A0_79853, A1_79854
  local L6_79859 = A1_79854, A2_79855
  L4_79857(L5_79858, L6_79859, A2_79855)
  local L7_79860 = A2_79855
end

L2_79851._init = L3_79852

function L3_79852(A0_79861)
  assert(A0_79861.bg)
  local L1_79862 = application.background_file, "gamedata/art/backgrounds/"
  local L3_79864 = "gamedata/art/backgrounds/" .. A0_79861.bg
  return L1_79862(L3_79864)
end

L2_79851.get_background_file = L3_79852
return L2_79851
