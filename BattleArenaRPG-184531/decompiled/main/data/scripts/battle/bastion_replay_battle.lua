local L0_75773, L4_75777 = require, "utils.common"
L0_75773 = L0_75773(L4_75777)
L4_75777 = require
local L4_75777, L2_75775 = L4_75777("model.defs"), "model.defs"
L2_75775 = require
local L2_75775, L3_75776 = L2_75775("battle.bastion_battle"), "battle.bastion_battle"
L3_75776 = L0_75773.class
local L5_75778 = require("battle.replay_battle")
L3_75776 = L3_75776(L5_75778, require("battle.replay_battle"))
L5_75778 = L2_75775.show_soul
L3_75776.show_soul = L5_75778
L5_75778 = L2_75775.load_background
L3_75776.load_background = L5_75778
L5_75778 = L2_75775.center_background
L3_75776.center_background = L5_75778
L5_75778 = L2_75775.get_background_file
L3_75776.get_background_file = L5_75778

function L5_75778(A0_75779, A1_75780, A2_75781, A3_75782, A4_75783)
  A0_75779.bg = A4_75783
  A0_75779.player = A2_75781
  A0_75779.opponent = A3_75782
  local L5_75784 = L3_75776.baseclass._init, A0_75779
  local L6_75785 = A0_75779, A1_75780
  local L7_75786 = A1_75780, inverted
  L5_75784(L6_75785, L7_75786, inverted)
end

L3_75776._init = L5_75778
return L3_75776
