local L0_129251, L6_129257 = require, "utils.common"
L0_129251 = L0_129251(L6_129257)
L6_129257 = require
local L6_129257, L2_129253 = L6_129257("model.commands.base"), "model.commands.base"
L2_129253 = require
local L2_129253, L3_129254 = L2_129253("model.constants"), "model.constants"
L3_129254 = require
L3_129254 = L3_129254("model.defs")
local L4_129255 = L0_129251.class, L6_129257
local L4_129255, L5_129256 = L4_129255(L6_129257), L6_129257
L5_129256 = {}
L5_129256.place = {type = "number"}
L5_129256.season_id = {type = "number"}
L5_129256.league = {type = "number", optional = true}
L4_129255.arguments_def = L5_129256

function L5_129256(A0_129258, A1_129259)
  local L3_129260 = L4_129255.baseclass._init, A0_129258, "collection_season_reward"
  local L4_129261 = A0_129258, "collection_season_reward", A1_129259
  L3_129260(L4_129261, "collection_season_reward", A1_129259)
  local L5_129262 = "collection_season_reward"
end

L4_129255._init = L5_129256

function L5_129256(A0_129263, A1_129264)
  local L2_129265
  L2_129265 = nil
  if A1_129264.relic_tags and next(A1_129264.relic_tags) then
    local L3_129266, L4_129267 = A0_129263.random_element, A0_129263, A1_129264.relic_tags
    local L3_129266, L5_129268 = L3_129266(L4_129267, A1_129264.relic_tags), A1_129264.relic_tags
    L2_129265 = L3_129266
  end
  L3_129266 = L2_129265 or "any"
  return L3_129266
end

function L4_129255.execute_impl(A0_129269, A1_129270)
  local L2_129271, L3_129272
  L2_129271 = A0_129269.args
  local L2_129271, L7_129276 = L2_129271.league, nil
  L2_129271 = L2_129271 or 1
  L3_129272 = L3_129254.collection_seasons
  L3_129272 = L3_129272.by_id
  L7_129276 = A0_129269.args
  L7_129276 = L7_129276.season_id
  L3_129272 = L3_129272[L7_129276]
  if not L3_129272 then
    L7_129276 = log
    L7_129276 = L7_129276.error
    L7_129276("not found season")
    return
  end
  L7_129276 = L3_129272.top_rewards
  L7_129276 = L7_129276.leagues
  L7_129276 = L7_129276[L2_129271]
  if not L7_129276 then
    local L5_129274 = log.error, "not found league in season"
    L5_129274("not found league in season")
    local L6_129275 = "not found league in season"
    return
  end
  L5_129274 = L7_129276.rewards
  L6_129275 = A0_129269.args
  L6_129275 = L6_129275.place
  L5_129274 = L5_129274[L6_129275]
  if L5_129274 then
    L6_129275 = L3_129272.type
    L6_129275 = L6_129275 or "collection"
    if L6_129275 == "cyber" and L3_129272.reskin and L3_129272.reskin ~= "" then
      local L8_129277 = "", "_", L3_129272.reskin
      L8_129277 = "_" .. L3_129272.reskin
    end
    if L5_129274.relic_id and L5_129274.relic_id ~= 0 then
      if L3_129254.relics.by_id[L5_129274.relic_id] then
        local L14_129282 = {
          type = L2_129253.mail_type.default,
          title = L6_129275 .. ".season.mail.title" .. L8_129277,
          text = L6_129275 .. ".season.mail.reward_text",
          accept_action = "get_mail_chest",
          created_at = A1_129270.exec_time,
          remove_at = A1_129270.exec_time + L3_129254[L6_129275 .. "_settings"].season_rewards_letter_time,
          text_params = {
            place = A0_129269.args.place,
            season_id = A0_129269.args.season_id,
            chest_icon = "pairs",
            chest_type = L2_129253.extra_reward_type._tostring[L2_129253.extra_reward_type.pair_chest],
            button = "take",
            mechanics = L6_129275,
            chest_id = L5_129274.chest_id,
            is_action = L6_129275
          },
          ["rewards"] = {}
        }, L3_129254.relics.by_id[L5_129274.relic_id], table.insert, ({
          type = L2_129253.mail_type.default,
          title = L6_129275 .. ".season.mail.title" .. L8_129277,
          text = L6_129275 .. ".season.mail.reward_text",
          accept_action = "get_mail_chest",
          created_at = A1_129270.exec_time,
          remove_at = A1_129270.exec_time + L3_129254[L6_129275 .. "_settings"].season_rewards_letter_time,
          text_params = {
            place = A0_129269.args.place,
            season_id = A0_129269.args.season_id,
            chest_icon = "pairs",
            chest_type = L2_129253.extra_reward_type._tostring[L2_129253.extra_reward_type.pair_chest],
            button = "take",
            mechanics = L6_129275,
            chest_id = L5_129274.chest_id,
            is_action = L6_129275
          },
          ["rewards"] = {}
        }).rewards, {
          type = L2_129253.reward_type.relic,
          id = L3_129254.relics.by_id[L5_129274.relic_id].id,
          tag = L5_129256(A1_129270.rand, L5_129274),
          amount = 1
        }, L5_129256, A1_129270.rand, L5_129274
        local L15_129283 = L3_129254.relics.by_id[L5_129274.relic_id], table.insert, ({
          type = L2_129253.mail_type.default,
          title = L6_129275 .. ".season.mail.title" .. L8_129277,
          text = L6_129275 .. ".season.mail.reward_text",
          accept_action = "get_mail_chest",
          created_at = A1_129270.exec_time,
          remove_at = A1_129270.exec_time + L3_129254[L6_129275 .. "_settings"].season_rewards_letter_time,
          text_params = {
            place = A0_129269.args.place,
            season_id = A0_129269.args.season_id,
            chest_icon = "pairs",
            chest_type = L2_129253.extra_reward_type._tostring[L2_129253.extra_reward_type.pair_chest],
            button = "take",
            mechanics = L6_129275,
            chest_id = L5_129274.chest_id,
            is_action = L6_129275
          },
          ["rewards"] = {}
        }).rewards, {
          type = L2_129253.reward_type.relic,
          id = L3_129254.relics.by_id[L5_129274.relic_id].id,
          tag = L5_129256(A1_129270.rand, L5_129274),
          amount = 1
        }, L5_129256(A1_129270.rand, L5_129274)
        repeat
          table.insert(({
            type = L2_129253.mail_type.default,
            title = L6_129275 .. ".season.mail.title" .. L8_129277,
            text = L6_129275 .. ".season.mail.reward_text",
            accept_action = "get_mail_chest",
            created_at = A1_129270.exec_time,
            remove_at = A1_129270.exec_time + L3_129254[L6_129275 .. "_settings"].season_rewards_letter_time,
            text_params = {
              place = A0_129269.args.place,
              season_id = A0_129269.args.season_id,
              chest_icon = "pairs",
              chest_type = L2_129253.extra_reward_type._tostring[L2_129253.extra_reward_type.pair_chest],
              button = "take",
              mechanics = L6_129275,
              chest_id = L5_129274.chest_id,
              is_action = L6_129275
            },
            ["rewards"] = {}
          }).rewards, {
            type = L2_129253.reward_type.relic,
            id = L3_129254.relics.by_id[L5_129274.relic_id].id,
            tag = L5_129256(A1_129270.rand, L5_129274),
            amount = 1
          })
          do break end -- pseudo-goto
          log.error("not found relic")
        until true
      end
    end
    L15_129283 = L5_129274.type
    if L15_129283 then
      L15_129283 = L5_129274.amount
      if L15_129283 then
        L15_129283 = L5_129274.amount
        if 0 < L15_129283 then
          L15_129283 = table
          L15_129283 = L15_129283.insert
          L15_129283(L14_129282.rewards, {
            type = L5_129274.type,
            amount = L5_129274.amount
          })
        end
      end
    end
    L15_129283 = A1_129270.ds
    L15_129283 = L15_129283.inbox
    L15_129283 = L15_129283.add_mail
    L15_129283(L15_129283, L14_129282)
    local L11_129280 = L15_129283
  end
end

return L4_129255
