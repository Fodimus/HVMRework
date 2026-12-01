local L0_129284, L5_129289 = require, "utils.common"
L0_129284 = L0_129284(L5_129289)
L5_129289 = require
local L5_129289, L2_129286 = L5_129289("model.commands.base"), "model.commands.base"
L2_129286 = require
L2_129286 = L2_129286("model.defs")
local L3_129287 = L0_129284.class, L5_129289
local L3_129287, L4_129288 = L3_129287(L5_129289), L5_129289

function L4_129288(A0_129290, A1_129291)
  local L3_129292 = L3_129287.baseclass._init, A0_129290, "collection_start_action"
  local L4_129293 = A0_129290, "collection_start_action", A1_129291
  L3_129292(L4_129293, "collection_start_action", A1_129291)
  local L5_129294 = "collection_start_action"
end

L3_129287._init = L4_129288
L4_129288 = {}
L4_129288.season = {type = "number"}
L3_129287.arguments_def = L4_129288

function L4_129288(A0_129295, A1_129296)
  local L2_129297
  L2_129297 = A0_129295.args
  L2_129297 = L2_129297.season
  local L3_129298 = A1_129296.ds.collection:calc_league()
  if A1_129296.ds.collection.state.season ~= 0 then
    A0_129295.throw("season already exist")
  end
  local L4_129299 = L2_129286.get_collection_season, L2_129286, A1_129296.exec_time
  L4_129299 = L4_129299(L2_129286, A1_129296.exec_time)
  if not L4_129299 then
    A0_129295.throw("no current season")
  end
  if L4_129299 ~= L2_129297 then
    A0_129295.throw("wrong season")
  end
  local L5_129300, L6_129301 = A1_129296.ds.collection.setup_seed, A1_129296.ds.collection, A1_129296
  L5_129300(L6_129301, A1_129296)
  local L7_129302 = A1_129296
  L5_129300 = A1_129296.ds
  L5_129300 = L5_129300.collection
  L5_129300 = L5_129300.state
  L5_129300.league = L3_129298
  L5_129300 = A1_129296.ds
  L5_129300 = L5_129300.collection
  L5_129300 = L5_129300.state
  L5_129300.season = L2_129297
  L5_129300 = A1_129296.ds
  L5_129300 = L5_129300.collection
  L5_129300 = L5_129300.state
  L6_129301 = A1_129296.ds
  L6_129301 = L6_129301.user
  L6_129301 = L6_129301.stats
  L6_129301 = L6_129301.vip_points
  L5_129300.vip_points = L6_129301
end

L3_129287.execute_impl = L4_129288
return L3_129287
