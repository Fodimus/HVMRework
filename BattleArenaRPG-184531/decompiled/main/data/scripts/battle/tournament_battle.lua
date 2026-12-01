local L0_80360 = require, "utils.common"
local L0_80360, L1_80361 = L0_80360("utils.common"), "utils.common"
L1_80361 = require
local L1_80361, L2_80362 = L1_80361("battle.battle"), "battle.battle"
L2_80362 = require
local L2_80362, L3_80363 = L2_80362("model.defs"), "model.defs"
L3_80363 = require
local L3_80363, L4_80364 = L3_80363("client.context"), "client.context"
L4_80364 = require
L4_80364 = L4_80364("model.random")
local L5_80365 = L0_80360.class, L1_80361
local L5_80365, L6_80366 = L5_80365(L1_80361), L1_80361
L6_80366 = require
local L6_80366, L7_80367 = L6_80366("battle.pvp_battle"), "battle.pvp_battle"
L7_80367 = L6_80366.center_background
L5_80365.center_background = L7_80367
L7_80367 = L6_80366.show_soul
L5_80365.show_soul = L7_80367

function L7_80367(A0_80368, A1_80369)
  A0_80368.bg = "bg_tournament"
  local L2_80370 = L5_80365.baseclass._init, A0_80368
  local L3_80371 = A0_80368, A1_80369
  local L4_80372 = A1_80369, false
  L2_80370(L3_80371, L4_80372, false)
  local L5_80373 = false
end

L5_80365._init = L7_80367

function L7_80367(A0_80374)
  assert(A0_80374.bg)
  local L1_80375 = application.background_file, "gamedata/art/backgrounds/"
  local L3_80377 = "gamedata/art/backgrounds/" .. A0_80374.bg
  return L1_80375(L3_80377)
end

L5_80365.get_background_file = L7_80367

function L7_80367(A0_80378)
  L5_80365.baseclass.load_background(A0_80378)
  A0_80378:center_background()
  local L2_80379 = A0_80378.center_background
end

L5_80365.load_background = L7_80367
return L5_80365
