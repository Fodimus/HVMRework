local L0_131242 = require, "utils.common"
local L0_131242, L1_131243 = L0_131242("utils.common"), "utils.common"
L1_131243 = require
local L1_131243, L2_131244 = L1_131243("model.commands.base"), "model.commands.base"
L2_131244 = require
L2_131244 = L2_131244("model.defs")
local L3_131245 = L0_131242.class, L1_131243
local L3_131245, L4_131246 = L3_131245(L1_131243), L1_131243
L4_131246 = {}
L3_131245.arguments_def = L4_131246

function L4_131246(A0_131247, A1_131248)
  local L3_131249 = L3_131245.baseclass._init, A0_131247, "festive_event_collect"
  local L4_131250 = A0_131247, "festive_event_collect", A1_131248
  L3_131249(L4_131250, "festive_event_collect", A1_131248)
  local L5_131251 = "festive_event_collect"
end

L3_131245._init = L4_131246

function L4_131246(A0_131252, A1_131253)
  local L2_131254
  L2_131254 = A1_131253.ds
  L2_131254 = L2_131254.actions
  L2_131254 = L2_131254.festive_event
  local L3_131255 = L2_131254.get_info, L2_131254, A1_131253.exec_time
  L3_131255 = L3_131255(L2_131254, A1_131253.exec_time)
  if not L3_131255.active then
    A0_131252.throw("event action not active")
  end
  if not L2_131254:collection_is_ready() then
    A0_131252.throw("event collection is not ready")
  end
  local L4_131256 = L2_131254.complete_collection, L2_131254, L3_131255.def
  L4_131256(L2_131254, L3_131255.def.id)
  L4_131256 = L3_131255.def
  L4_131256 = L4_131256.id
  A0_131252.season_id = L4_131256
  L4_131256 = L2_131244.festive_event_settings
  L4_131256 = L4_131256.collect_exp_reward
  local L5_131257, L6_131258 = A1_131253.ds.user.add_team_exp, A1_131253.ds.user, L4_131256
  local L7_131259 = L4_131256, A0_131252
  L5_131257(L6_131258, L7_131259, A0_131252)
  local L8_131260 = A0_131252
end

L3_131245.execute_impl = L4_131246
return L3_131245
