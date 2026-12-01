local L0_132960, L6_132966 = require, "utils.common"
L0_132960 = L0_132960(L6_132966)
L6_132966 = require
local L6_132966, L2_132962 = L6_132966("model.commands.base"), "model.commands.base"
L2_132962 = require
local L2_132962, L3_132963 = L2_132962("model.defs"), "model.defs"
L3_132963 = require
L3_132963 = L3_132963("model.constants")
local L4_132964 = L0_132960.class, L6_132966
local L4_132964, L5_132965 = L4_132964(L6_132966), L6_132966
L5_132965 = {}
L5_132965.mail_id = {type = "number", optional = true}
L5_132965.challenge_id = {type = "id", table = "challenges"}
L5_132965.league_id = {type = "number"}
L5_132965.place = {type = "number"}
L5_132965.member_place = {type = "number", optional = true}
L4_132964.arguments_def = L5_132965

function L5_132965(A0_132967, A1_132968)
  local L3_132969 = L4_132964.baseclass._init, A0_132967, "open_challenge_chest"
  local L4_132970 = A0_132967, "open_challenge_chest", A1_132968
  L3_132969(L4_132970, "open_challenge_chest", A1_132968)
  local L5_132971 = "open_challenge_chest"
end

L4_132964._init = L5_132965

function L5_132965(A0_132972, A1_132973)
  local L2_132974, L3_132975, L4_132976, L5_132977
  L2_132974 = A0_132972.args
  L2_132974 = L2_132974.mail_id
  L3_132975 = A0_132972.args
  L3_132975 = L3_132975.member_place
  L3_132975 = L3_132975 or 0
  L4_132976 = {}
  A0_132972.rewards = L4_132976
  L4_132976 = A0_132972.args
  L4_132976 = L4_132976.challenge_id
  L5_132977 = L2_132962.challenges
  L5_132977 = L5_132977.by_id
  L5_132977 = L5_132977[L4_132976]
  if L2_132974 then
    local L6_132978 = require("model.commands.get_mail_reward"), require("model.commands.get_mail_reward").execute_impl
    require("model.commands.get_mail_reward").execute_impl(A0_132972, A1_132973)
  end
  L6_132978 = assert
  L6_132978 = L6_132978(L5_132977.rewards.leagues.by_league[A0_132972.args.league_id])
  if not next(L6_132978.places) then
    local L7_132979 = log.info, "[open_challenge_chest]"
    L7_132979("[open_challenge_chest]", "old challenge, have no rewards", L4_132976)
    return
  end
  L7_132979 = L6_132978.places
  L7_132979 = L7_132979[A0_132972.args.place]
  if not L7_132979 then
    local L8_132980 = log.error, "invalid reward configuration, (dnt have rewards for place "
    L8_132980("invalid reward configuration, (dnt have rewards for place " .. A0_132972.args.place .. ")")
    local L9_132981 = "invalid reward configuration, (dnt have rewards for place " .. A0_132972.args.place .. ")"
    return
  end
  L8_132980 = L7_132979.chest_id
  if 0 < L3_132975 then
    L9_132981 = L7_132979.chests_ids
    if L9_132981 and not L8_132980 then
      L9_132981 = L7_132979.chests_ids
      L8_132980 = L9_132981[L3_132975]
    end
  end
  if L8_132980 and L8_132980 ~= 0 then
    L9_132981 = A1_132973.ds
    L9_132981 = L9_132981.pair_chests
    L9_132981 = L9_132981[L8_132980]
    local L10_132982, L11_132983 = L9_132981.is_available_to_get_now, L9_132981, A1_132973.exec_time
    L10_132982, L11_132983 = L10_132982(L11_132983, A1_132973.exec_time)
    if not L10_132982 then
      local L12_132984 = A0_132972.throw, "chest is not available: "
      L12_132984("chest is not available: " .. L11_132983)
      local L13_132985 = "chest is not available: " .. L11_132983
    end
    L12_132984 = L5_132977.play_hero_id
    L13_132985 = nil
    if L12_132984 then
      L13_132985 = L12_132984[A0_132972.args.league_id] or L12_132984[1]
    end
    local L14_132986, L15_132987 = L9_132981.on_chest_got_by_challenge, L9_132981, A1_132973.exec_time
    local L16_132988 = A1_132973.exec_time, L13_132985
    L14_132986(L15_132987, L16_132988, L13_132985)
    local L17_132989 = L13_132985
    A0_132972.force_checker = "chest_select"
  end
end

L4_132964.execute_impl = L5_132965
return L4_132964
