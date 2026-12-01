local L0_139458, L6_139464 = require, "utils.common"
L0_139458 = L0_139458(L6_139464)
L6_139464 = require
local L6_139464, L2_139460 = L6_139464("model.commands.base"), "model.commands.base"
L2_139460 = require
local L2_139460, L3_139461 = L2_139460("model.defs"), "model.defs"
L3_139461 = require
L3_139461 = L3_139461("model.constants")
local L4_139462 = L0_139458.class, L6_139464
local L4_139462, L5_139463 = L4_139462(L6_139464), L6_139464
L5_139463 = {}
L5_139463.phase_num = {type = "number"}
L5_139463.tournament_id = {type = "string"}
L5_139463.opponent_uid = {type = "string"}
L5_139463.opponent_scores = {type = "number"}
L4_139462.arguments_def = L5_139463

function L5_139463(A0_139465, A1_139466)
  local L3_139467 = L4_139462.baseclass._init, A0_139465, "tournament_start_battle"
  local L4_139468 = A0_139465, "tournament_start_battle", A1_139466
  L3_139467(L4_139468, "tournament_start_battle", A1_139466)
  local L5_139469 = "tournament_start_battle"
end

L4_139462._init = L5_139463

function L5_139463(A0_139470, A1_139471)
  if tostring(A1_139471.ds.tournament.last.id) == A0_139470.args.tournament_id then
    local L3_139472 = A1_139471.ds.tournament.start_battle, A1_139471.ds.tournament, A0_139470.args
    local L4_139473 = A1_139471.ds.tournament, A0_139470.args, A1_139471
    L3_139472(L4_139473, A0_139470.args, A1_139471)
    local L5_139474 = A0_139470.args
  end
end

L4_139462.execute_impl = L5_139463
return L4_139462
