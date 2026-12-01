local L0_80380, L4_80384 = require, "utils.common"
L0_80380 = L0_80380(L4_80384)
L4_80384 = require
local L4_80384, L2_80382 = L4_80384("model.defs"), "model.defs"
L2_80382 = require
local L2_80382, L3_80383 = L2_80382("battle.tournament_battle"), "battle.tournament_battle"
L3_80383 = L0_80380.class
local L5_80385 = require("battle.replay_battle")
L3_80383 = L3_80383(L5_80385, require("battle.replay_battle"))
L5_80385 = L2_80382.show_soul
L3_80383.show_soul = L5_80385
L5_80385 = L2_80382.load_background
L3_80383.load_background = L5_80385
L5_80385 = L2_80382.center_background
L3_80383.center_background = L5_80385
L5_80385 = L2_80382.get_background_file
L3_80383.get_background_file = L5_80385

function L5_80385(A0_80386, A1_80387, A2_80388, A3_80389, A4_80390)
  A0_80386.bg = A4_80390
  A0_80386.player = A2_80388
  A0_80386.opponent = A3_80389
  local L5_80391 = L3_80383.baseclass._init, A0_80386
  local L6_80392 = A0_80386, A1_80387
  local L7_80393 = A1_80387, inverted
  L5_80391(L6_80392, L7_80393, inverted)
end

L3_80383._init = L5_80385
return L3_80383
