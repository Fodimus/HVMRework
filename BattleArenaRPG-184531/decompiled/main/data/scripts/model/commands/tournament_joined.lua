local L0_139292, L4_139296 = require, "utils.common"
L0_139292 = L0_139292(L4_139296)
L4_139296 = require
L4_139296 = L4_139296("model.commands.base")
local L2_139294 = L0_139292.class, L4_139296
local L2_139294, L3_139295 = L2_139294(L4_139296), L4_139296
L3_139295 = {}
L3_139295.tournament_id = {type = "string"}
L3_139295.season_id = {type = "number"}
L2_139294.arguments_def = L3_139295

function L3_139295(A0_139297, A1_139298)
  local L3_139299 = L2_139294.baseclass._init, A0_139297, "tournament_joined"
  local L4_139300 = A0_139297, "tournament_joined", A1_139298
  L3_139299(L4_139300, "tournament_joined", A1_139298)
  local L5_139301 = "tournament_joined"
end

L2_139294._init = L3_139295

function L3_139295(A0_139302, A1_139303)
  if not A1_139303.ds.tournament:get_type_def() then
    log.info("tournament join request is not exist")
    return
  end
  local L4_139306 = A1_139303.model.user:check_area_unlock("tournament")
  if not L4_139306 then
    L4_139306 = log
    L4_139306 = L4_139306.info
    L4_139306("tournament is locked")
    return
  end
  L4_139306 = A1_139303.ds
  L4_139306 = L4_139306.tournament
  L4_139306 = L4_139306.get_season_id
  local L4_139306, L3_139305 = L4_139306(L4_139306), L4_139306
  L3_139305 = A0_139302.args
  L3_139305 = L3_139305.season_id
  if L4_139306 == L3_139305 then
    L4_139306 = A1_139303.ds
    L4_139306 = L4_139306.tournament
    L4_139306 = L4_139306.last
    L3_139305 = A0_139302.args
    L3_139305 = L3_139305.tournament_id
    L4_139306.id = L3_139305
  end
end

L2_139294.execute_impl = L3_139295
return L2_139294
