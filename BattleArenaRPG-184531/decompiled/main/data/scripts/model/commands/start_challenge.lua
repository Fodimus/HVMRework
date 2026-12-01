local L0_137262 = require, "utils.common"
local L0_137262, L1_137263 = L0_137262("utils.common"), "utils.common"
L1_137263 = require
L1_137263 = L1_137263("model.commands.base")
local L2_137264 = L0_137262.class, L1_137263
local L2_137264, L3_137265 = L2_137264(L1_137263), L1_137263
L3_137265 = {}
L2_137264.arguments_def = L3_137265

function L3_137265(A0_137266, A1_137267)
  local L3_137268 = L2_137264.baseclass._init, A0_137266, "start_challenge"
  local L4_137269 = A0_137266, "start_challenge", A1_137267
  L3_137268(L4_137269, "start_challenge", A1_137267)
  local L5_137270 = "start_challenge"
end

L2_137264._init = L3_137265

function L3_137265(A0_137271, A1_137272)
  local L2_137273 = A1_137272.ds.actions.get, A1_137272.ds.actions, "challenge"
  L2_137273 = L2_137273(A1_137272.ds.actions, "challenge", A1_137272.exec_time)
  if not L2_137273.active then
    log.info("challenge action not active")
    return
  end
  local L3_137274, L4_137275 = A1_137272.ds.actions.challenge.start, A1_137272.ds.actions.challenge, A1_137272.exec_time
  local L5_137276 = A1_137272.exec_time, L2_137273.challenge
  L3_137274(L4_137275, L5_137276, L2_137273.challenge.id)
  local L6_137277 = L2_137273.challenge.id
end

L2_137264.execute_impl = L3_137265
return L2_137264
