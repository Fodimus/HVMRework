local L0_139330, L6_139336 = require, "utils.common"
L0_139330 = L0_139330(L6_139336)
L6_139336 = require
local L6_139336, L2_139332 = L6_139336("model.commands.base"), "model.commands.base"
L2_139332 = require
local L2_139332, L3_139333 = L2_139332("model.constants"), "model.constants"
L3_139333 = require
L3_139333 = L3_139333("model.defs")
local L4_139334 = L0_139330.class, L6_139336
local L4_139334, L5_139335 = L4_139334(L6_139336), L6_139336
L5_139335 = {}
L5_139335.place = {type = "number"}
L5_139335.season_id = {type = "number"}
L5_139335.league = {type = "number", optional = true}
L4_139334.arguments_def = L5_139335

function L5_139335(A0_139337, A1_139338)
  local L3_139339 = L4_139334.baseclass._init, A0_139337, "tournament_season_reward"
  local L4_139340 = A0_139337, "tournament_season_reward", A1_139338
  L3_139339(L4_139340, "tournament_season_reward", A1_139338)
  local L5_139341 = "tournament_season_reward"
end

L4_139334._init = L5_139335

function L5_139335(A0_139342, A1_139343)
  local L2_139344
  L2_139344 = nil
  if A1_139343.relic_tags and next(A1_139343.relic_tags) then
    local L3_139345, L4_139346 = A0_139342.random_element, A0_139342, A1_139343.relic_tags
    local L3_139345, L5_139347 = L3_139345(L4_139346, A1_139343.relic_tags), A1_139343.relic_tags
    L2_139344 = L3_139345
  end
  L3_139345 = L2_139344 or "any"
  return L3_139345
end

function L4_139334.execute_impl(A0_139348, A1_139349)
  local L2_139350, L3_139351
  L2_139350 = A0_139348.args
  local L2_139350, L7_139355, L8_139356 = L2_139350.league, nil, nil
  L2_139350 = L2_139350 or 1
  L3_139351 = L3_139333.tournament_seasons
  L3_139351 = L3_139351.by_id
  L7_139355 = A0_139348.args
  L7_139355 = L7_139355.season_id
  L3_139351 = L3_139351[L7_139355]
  if not L3_139351 then
    L7_139355 = log
    L7_139355 = L7_139355.error
    L8_139356 = "not found season"
    L7_139355(L8_139356)
    return
  end
  L7_139355 = L3_139351.top_rewards
  L7_139355 = L7_139355.leagues
  L7_139355 = L7_139355[L2_139350]
  if not L7_139355 then
    L8_139356 = log
    L8_139356 = L8_139356.error
    L8_139356("not found league in season")
    local L6_139354 = "not found league in season"
    return
  end
  L8_139356 = L7_139355.rewards
  L6_139354 = A0_139348.args
  L6_139354 = L6_139354.place
  L8_139356 = L8_139356[L6_139354]
  L6_139354 = nil
  if not L7_139355.rewards[1] then
    return
  end
  if L8_139356 then
    L6_139354 = {
      type = L2_139332.mail_type.default,
      title = "tournament.season.mail.title",
      text = "tournament.season.mail.reward_text",
      accept_action = "get_mail_chest",
      created_at = A1_139349.exec_time,
      remove_at = A1_139349.exec_time + L3_139333.tournament_settings.season_rewards_letter_time,
      text_params = {
        place = A0_139348.args.place,
        season_id = A0_139348.args.season_id,
        chest_icon = "pairs",
        chest_type = L2_139332.extra_reward_type._tostring[L2_139332.extra_reward_type.pair_chest],
        button = "take",
        mechanics = "tournament",
        chest_id = L8_139356.chest_id,
        is_action = "tournament"
      }
    }
    L6_139354.rewards = {}
    if L3_139351.relic_skill and L8_139356.relic_stars and L8_139356.relic_stars ~= 0 and L8_139356.relic_quality and L8_139356.relic_quality ~= 0 then
      if L3_139333:get_relic_def(L3_139351.relic_skill, L8_139356.relic_quality, L8_139356.relic_stars) then
        local L14_139362 = L7_139355.rewards[1], not L7_139355.rewards[1], L3_139333:get_relic_def(L3_139351.relic_skill, L8_139356.relic_quality, L8_139356.relic_stars), table.insert, L6_139354.rewards, {
          type = L2_139332.reward_type.relic,
          id = L3_139333:get_relic_def(L3_139351.relic_skill, L8_139356.relic_quality, L8_139356.relic_stars).id,
          tag = L5_139335(A1_139349.rand, L8_139356),
          amount = 1
        }, L5_139335, A1_139349.rand, L8_139356
        local L15_139363 = not L7_139355.rewards[1], L3_139333:get_relic_def(L3_139351.relic_skill, L8_139356.relic_quality, L8_139356.relic_stars), table.insert, L6_139354.rewards, {
          type = L2_139332.reward_type.relic,
          id = L3_139333:get_relic_def(L3_139351.relic_skill, L8_139356.relic_quality, L8_139356.relic_stars).id,
          tag = L5_139335(A1_139349.rand, L8_139356),
          amount = 1
        }, L5_139335(A1_139349.rand, L8_139356)
        repeat
          break -- pseudo-goto
        until true
      end
    end
    if not (L8_139356.type and L8_139356.amount and 0 < L8_139356.amount) then
      goto lbl_171
    end
    repeat
      table.insert(L6_139354.rewards, {
        type = L8_139356.type,
        amount = L8_139356.amount
      })
      do break end -- pseudo-goto
      L6_139354 = {
        type = L2_139332.mail_type.default,
        title = "tournament.season.mail_loose.title",
        text = "tournament.season.mail.text",
        created_at = A1_139349.exec_time,
        remove_at = A1_139349.exec_time + L3_139333.tournament_settings.season_rewards_letter_time,
        text_params = {
          place = A0_139348.args.place,
          is_action = "tournament",
          season_id = A0_139348.args.season_id
        }
      }
    until true
  end
  ::lbl_171::
  A1_139349.ds.inbox:add_mail(L6_139354)
  local L11_139359 = A1_139349.ds.inbox.add_mail
end

return L4_139334
