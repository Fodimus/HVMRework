local L0_139270, L6_139276 = require, "utils.common"
L0_139270 = L0_139270(L6_139276)
L6_139276 = require
local L6_139276, L2_139272 = L6_139276("model.commands.base"), "model.commands.base"
L2_139272 = require
local L2_139272, L3_139273 = L2_139272("model.defs"), "model.defs"
L3_139273 = require
L3_139273 = L3_139273("model.constants")
local L4_139274 = L0_139270.class, L6_139276
local L4_139274, L5_139275 = L4_139274(L6_139276), L6_139276
L5_139275 = {}
L5_139275.canceled = {type = "number", optional = true}
L4_139274.arguments_def = L5_139275

function L5_139275(A0_139277, A1_139278)
  local L3_139279 = L4_139274.baseclass._init, A0_139277, "tournament_canceled"
  local L4_139280 = A0_139277, "tournament_canceled", A1_139278
  L3_139279(L4_139280, "tournament_canceled", A1_139278)
  local L5_139281 = "tournament_canceled"
end

L4_139274._init = L5_139275

function L5_139275(A0_139282, A1_139283)
  local L2_139284
  L2_139284 = A1_139283.ds
  L2_139284 = L2_139284.tournament
  local L3_139285 = L2_139284:get_type_def()
  if not L3_139285 then
    return
  end
  if L2_139284:get_id() then
    log.info("tournament is active now")
    return
  end
  if A0_139282.args.canceled and A0_139282.args.canceled == 0 and L2_139284:get_request_lifetime(A1_139283.exec_time) <= L2_139272.tournament_settings.join_timeout then
    return
  end
  L2_139284:cancel()
  local L4_139286 = L2_139284.cancel
  L4_139286 = {}
  L4_139286.id = 0
  L4_139286.amount = L3_139285.join_cost
  if L3_139285.type == "tickets" or L3_139285.type == "multy_tickets" or L3_139285.type == "champion_tickets" then
    L4_139286.type = L3_139273.reward_type.tournament_tickets
  elseif L3_139285.type == "energy" or L3_139285.type == "multy_energy" or L3_139285.type == "champion_energy" then
    L4_139286.type = L3_139273.reward_type.energy
  end
  local L5_139287, L6_139288 = A1_139283.ds.inbox.add_mail, A1_139283.ds.inbox, {
    sender_id = A1_139283.user_id,
    title = "tournament_canceled.mail.title",
    type = L3_139273.mail_type.default_reward,
    text = "tournament_canceled.mail.text",
    created_at = A1_139283.exec_time,
    remove_at = A1_139283.exec_time + 604800,
    accept_action = "get_mail_reward",
    text_params = {
      mechanics = "tournament_close"
    }
  }
  local L8_139290 = {
    sender_id = A1_139283.user_id,
    title = "tournament_canceled.mail.title",
    type = L3_139273.mail_type.default_reward,
    text = "tournament_canceled.mail.text",
    created_at = A1_139283.exec_time,
    remove_at = A1_139283.exec_time + 604800,
    accept_action = "get_mail_reward",
    text_params = {
      mechanics = "tournament_close"
    }
  }, {L4_139286}, L4_139286
  local L9_139291 = {L4_139286}
  L8_139290.rewards = L9_139291
  L5_139287(L6_139288, L8_139290)
end

L4_139274.execute_impl = L5_139275
return L4_139274
