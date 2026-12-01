local L0_79901, L2_79903 = require, "utils.common"
L0_79901 = L0_79901(L2_79903)
L2_79903 = L0_79901.class
local L3_79904 = require("battle.replay_battle")
L2_79903 = L2_79903(L3_79904, require("battle.replay_battle"))

function L3_79904(A0_79905, A1_79906, A2_79907, A3_79908)
  A0_79905.bg = A3_79908
  local L4_79909 = L1_79902.baseclass._init, A0_79905
  local L5_79910 = A0_79905, A1_79906
  local L6_79911 = A1_79906, A2_79907
  L4_79909(L5_79910, L6_79911, A2_79907)
  local L7_79912 = A2_79907
end

L2_79903._init = L3_79904

function L3_79904(A0_79913)
  assert(A0_79913.bg)
  local L1_79914 = application.background_file, "gamedata/art/backgrounds/"
  local L3_79916 = "gamedata/art/backgrounds/" .. A0_79913.bg
  return L1_79914(L3_79916)
end

L2_79903.get_background_file = L3_79904
return L2_79903
