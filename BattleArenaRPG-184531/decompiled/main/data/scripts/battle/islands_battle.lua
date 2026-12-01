local L0_78099 = require, "utils.common"
local L0_78099, L1_78100 = L0_78099("utils.common"), "utils.common"
L1_78100 = require
L1_78100 = L1_78100("battle.battle")
local L2_78101 = L0_78099.class, L1_78100
local L2_78101, L3_78102 = L2_78101(L1_78100), L1_78100

function L3_78102(A0_78103, A1_78104)
  A0_78103.bg = "bg_tutorial"
  local L2_78105 = L2_78101.baseclass._init, A0_78103
  local L3_78106 = A0_78103, A1_78104
  local L4_78107 = A1_78104, false
  L2_78105(L3_78106, L4_78107, false)
  local L5_78108 = false
end

L2_78101._init = L3_78102

function L3_78102(A0_78109)
  assert(A0_78109.bg)
  local L1_78110 = application.background_file, "gamedata/art/backgrounds/"
  local L3_78112 = "gamedata/art/backgrounds/" .. A0_78109.bg
  return L1_78110(L3_78112)
end

L2_78101.get_background_file = L3_78102
return L2_78101
