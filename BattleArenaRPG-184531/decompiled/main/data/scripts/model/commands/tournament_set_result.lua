local L0_139439, L6_139445 = require, "utils.common"
L0_139439 = L0_139439(L6_139445)
L6_139445 = require
local L6_139445, L2_139441 = L6_139445("model.commands.base"), "model.commands.base"
L2_139441 = require
local L2_139441, L3_139442 = L2_139441("model.constants"), "model.constants"
L3_139442 = require
L3_139442 = L3_139442("model.defs")
local L4_139443 = L0_139439.class, L6_139445
local L4_139443, L5_139444 = L4_139443(L6_139445), L6_139445
L5_139444 = {}
L5_139444.place = {type = "number"}
L5_139444.tournament_id = {type = "string"}
L4_139443.arguments_def = L5_139444

function L5_139444(A0_139446, A1_139447)
  local L3_139448 = L4_139443.baseclass._init, A0_139446, "tournament_set_result"
  local L4_139449 = A0_139446, "tournament_set_result", A1_139447
  L3_139448(L4_139449, "tournament_set_result", A1_139447)
  local L5_139450 = "tournament_set_result"
end

L4_139443._init = L5_139444

function L5_139444(A0_139451, A1_139452)
  local L2_139453
  L2_139453 = A1_139452.ds
  L2_139453 = L2_139453.tournament
  local L3_139454 = L2_139453:get_type_def()
  if not L3_139454 then
    log.info("[tournament_set_result] tournament not active")
    return
  end
  if not L2_139453:get_id() or L2_139453:get_id() ~= A0_139451.args.tournament_id then
    log.info("[tournament_set_result] invalid tournament_id")
    return
  end
  local L4_139455, L5_139456 = L2_139453.set_result, L2_139453, A0_139451.args
  L4_139455(L5_139456, A0_139451.args.place)
  local L6_139457 = A0_139451.args.place
end

L4_139443.execute_impl = L5_139444
return L4_139443
