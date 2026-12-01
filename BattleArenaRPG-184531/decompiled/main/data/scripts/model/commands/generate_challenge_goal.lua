local L0_131544, L5_131549 = require, "utils.common"
L0_131544 = L0_131544(L5_131549)
L5_131549 = require
local L5_131549, L2_131546 = L5_131549("model.commands.base"), "model.commands.base"
L2_131546 = require
L2_131546 = L2_131546("model.constants")
local L3_131547 = L0_131544.class, L5_131549
local L3_131547, L4_131548 = L3_131547(L5_131549), L5_131549
L4_131548 = {}
L4_131548.league_id = {type = "number"}
L4_131548.place = {type = "number"}
L4_131548.challenge_id = {type = "number"}
L3_131547.arguments_def = L4_131548

function L4_131548(A0_131550, A1_131551)
  local L3_131552 = L3_131547.baseclass._init, A0_131550, "generate_challenge_goal"
  local L4_131553 = A0_131550, "generate_challenge_goal", A1_131551
  L3_131552(L4_131553, "generate_challenge_goal", A1_131551)
  local L5_131554 = "generate_challenge_goal"
end

L3_131547._init = L4_131548

function L4_131548(A0_131555, A1_131556)
  local L2_131557 = A1_131556.ds.actions.get, A1_131556.ds.actions, "challenge"
  L2_131557 = L2_131557(A1_131556.ds.actions, "challenge", A1_131556.exec_time)
  if not L2_131557.active then
    log.info("challenge action not active")
    return
  end
  if A0_131555.args.challenge_id ~= A1_131556.ds.actions.challenge.action_id then
    log.info("wrong challenge id")
    return
  end
  if L2_131557.type ~= L2_131546.challenge_type.user then
    log.info("challenge type not user")
    return
  end
  A1_131556.ds.actions.challenge:generate_goal(A0_131555.args.place, A1_131556.exec_time)
  local L3_131558, L4_131559 = A1_131556.ds.actions.challenge.generate_reward, A1_131556.ds.actions.challenge, A0_131555.args
  local L5_131560 = A0_131555.args.league_id, A1_131556.exec_time
  L3_131558(L4_131559, L5_131560, A1_131556.exec_time)
  local L6_131561 = A1_131556.exec_time
end

L3_131547.execute_impl = L4_131548
return L3_131547
