local L0_127750, L6_127756 = require, "utils.common"
L0_127750 = L0_127750(L6_127756)
L6_127756 = require
local L6_127756, L2_127752 = L6_127756("model.commands.base"), "model.commands.base"
L2_127752 = require
local L2_127752, L3_127753 = L2_127752("model.constants"), "model.constants"
L3_127753 = require
L3_127753 = L3_127753("model.defs")
local L4_127754 = L0_127750.class, L6_127756
local L4_127754, L5_127755 = L4_127754(L6_127756), L6_127756
L5_127755 = {}
L5_127755.league_id = {type = "number"}
L5_127755.challenge_id = {type = "number"}
L4_127754.arguments_def = L5_127755

function L5_127755(A0_127757, A1_127758)
  local L3_127759 = L4_127754.baseclass._init, A0_127757, "accept_challenge_goal"
  local L4_127760 = A0_127757, "accept_challenge_goal", A1_127758
  L3_127759(L4_127760, "accept_challenge_goal", A1_127758)
  local L5_127761 = "accept_challenge_goal"
end

L4_127754._init = L5_127755

function L5_127755(A0_127762, A1_127763)
  local L2_127764 = A1_127763.ds.actions.get, A1_127763.ds.actions, "challenge"
  L2_127764 = L2_127764(A1_127763.ds.actions, "challenge", A1_127763.exec_time)
  if not L2_127764.active then
    log.info("challenge action not active")
    return
  end
  if A0_127762.args.challenge_id ~= A1_127763.ds.actions.challenge.action_id then
    log.info("wrong challenge id")
    return
  end
  if L2_127764.type ~= L2_127752.challenge_type.user then
    log.info("challenge type not user")
    return
  end
  local L3_127765, L4_127766 = A1_127763.ds.actions.challenge:get_goal(), A1_127763.ds.actions.challenge
  L4_127766 = L3_127753.challenge_goals
  L4_127766 = L4_127766.by_id
  L4_127766 = L4_127766[L3_127765]
  L4_127766 = L4_127766.price
  L4_127766 = L4_127766[A0_127762.args.league_id]
  local L7_127769 = A1_127763.ds.user.spend_gems, A1_127763.ds.user, L4_127766, A0_127762
  L7_127769(A1_127763.ds.user, L4_127766, A0_127762)
  local L8_127770 = A1_127763.ds.user
  L7_127769 = A1_127763.ds
  L7_127769 = L7_127769.actions
  L7_127769 = L7_127769.challenge
  L8_127770 = L7_127769
  L7_127769 = L7_127769.accept_goal
  L7_127769(L8_127770)
end

L4_127754.execute_impl = L5_127755
return L4_127754
