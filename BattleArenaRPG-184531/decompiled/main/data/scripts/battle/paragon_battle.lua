local L0_78946 = require, "utils.common"
local L0_78946, L1_78947 = L0_78946("utils.common"), "utils.common"
L1_78947 = require
L1_78947 = L1_78947("battle.battle")
local L2_78948 = L0_78946.class, L1_78947
local L2_78948, L3_78949 = L2_78948(L1_78947), L1_78947

function L3_78949(A0_78950, A1_78951, A2_78952, A3_78953)
  A0_78950.bg = A3_78953
  local L4_78954 = L2_78948.baseclass._init, A0_78950
  local L5_78955 = A0_78950, A1_78951
  local L6_78956 = A1_78951, A2_78952
  L4_78954(L5_78955, L6_78956, A2_78952)
  local L7_78957 = A2_78952
end

L2_78948._init = L3_78949

function L3_78949(A0_78958)
  assert(A0_78958.bg)
  local L1_78959 = application.background_file, "gamedata/art/backgrounds/"
  local L3_78961 = "gamedata/art/backgrounds/" .. A0_78958.bg
  return L1_78959(L3_78961)
end

L2_78948.get_background_file = L3_78949
return L2_78948
