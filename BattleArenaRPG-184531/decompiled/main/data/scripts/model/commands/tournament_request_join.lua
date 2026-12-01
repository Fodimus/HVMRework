local L0_139307, L5_139312 = require, "utils.common"
L0_139307 = L0_139307(L5_139312)
L5_139312 = require
local L5_139312, L2_139309 = L5_139312("model.commands.base"), "model.commands.base"
L2_139309 = require
L2_139309 = L2_139309("model.defs")
local L3_139310 = L0_139307.class, L5_139312
local L3_139310, L4_139311 = L3_139310(L5_139312), L5_139312
L4_139311 = {}
L4_139311.type_id = {
  type = "id",
  table = "tournament_types"
}
L4_139311.heroes = {type = "table"}
L3_139310.arguments_def = L4_139311

function L4_139311(A0_139313, A1_139314)
  local L3_139315 = L3_139310.baseclass._init, A0_139313, "tournament_request_join"
  local L4_139316 = A0_139313, "tournament_request_join", A1_139314
  L3_139315(L4_139316, "tournament_request_join", A1_139314)
  local L5_139317 = "tournament_request_join"
end

L3_139310._init = L4_139311

function L4_139311(A0_139318, A1_139319)
  if not A1_139319.model.user:check_area_unlock("tournament") then
    A0_139318.throw("locked")
  end
  local L2_139320, L3_139321 = A0_139318.divide_units, A0_139318, A0_139318.args
  local L2_139320, L3_139321, L4_139322 = L2_139320(L3_139321, A0_139318.args.heroes)
  L4_139322 = #L2_139320
  if L4_139322 < 1 then
    A0_139318.throw("empty heroes")
  end
  if 5 < L4_139322 then
    A0_139318.throw("too many heroes")
  end
  if 1 < #L3_139321 then
    local L5_139323 = A0_139318.throw, "too many pets"
    L5_139323("too many pets")
  end
  L5_139323 = L2_139309.tournament_types
  L5_139323 = L5_139323.by_id
  L5_139323 = L5_139323[A0_139318.args.type_id]
  if L5_139323.type == "energy" or L5_139323.type == "multy_energy" or L5_139323.type == "champion_energy" then
    if not A1_139319.ds.user:spend_energy(L5_139323.join_cost, A1_139319.exec_time, A0_139318) then
      A0_139318.throw("not enough energy", {
        need = L5_139323.join_cost
      })
    end
  elseif L5_139323.type == "tickets" or L5_139323.type == "multy_tickets" or L5_139323.type == "champion_tickets" then
    A1_139319.ds.user:spend_tournament_tickets(L5_139323.join_cost, A0_139318)
  end
  local L6_139324 = L2_139309.get_tournament_season, L2_139309, A1_139319.exec_time
  L6_139324 = L6_139324(L2_139309, A1_139319.exec_time)
  if not L6_139324 then
    A0_139318.throw("not found season_id")
  end
  A1_139319.ds.squad.tournament:set(A0_139318.args.heroes, A0_139318.throw)
  local L7_139325, L8_139326 = A1_139319.ds.tournament.join, A1_139319.ds.tournament, L5_139323
  local L9_139327 = L5_139323, L6_139324
  local L10_139328 = L6_139324, A1_139319.exec_time
  L7_139325(L8_139326, L9_139327, L10_139328, A1_139319.exec_time)
  local L11_139329 = A1_139319.exec_time
end

L3_139310.execute_impl = L4_139311
return L3_139310
