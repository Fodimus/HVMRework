local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1()
  local L0_2, L1_2
  L0_2 = L1_1.pvp_arena_settings
  L0_2 = L0_2.pvp_arena_soul_chest_reset_time
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L4_1.soul_chest_reset_time = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.soul_chests_count
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.additional_soul_chests_count
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.additional_soul_chests_opened
  L4_2 = L4_2 - L5_2
  if L4_2 < 0 then
    L4_2 = 0
  end
  L5_2 = math
  L5_2 = L5_2.min
  L7_2 = A0_2
  L6_2 = A0_2.get_souls
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 + A1_2
  L7_2 = L3_2 + L4_2
  L8_2 = L2_1.pvp_arena_chest_souls
  L7_2 = L7_2 * L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.souls = L5_2
end

L4_1.add_souls = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.timestamp_to_time
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = nil
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = L1_1.pvp_arena_seasons
  L5_2 = L5_2.by_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.time_to_timestamp
    L10_2 = {}
    L11_2 = L1_2.year
    L10_2.year = L11_2
    L11_2 = L8_2.start
    L11_2 = L11_2.m
    L10_2.month = L11_2
    L11_2 = L8_2.start
    L11_2 = L11_2.d
    L10_2.day_of_month = L11_2
    L11_2 = L8_2.start
    L11_2 = L11_2.hours
    L10_2.hours = L11_2
    L9_2 = L9_2(L10_2)
    if A0_2 >= L9_2 then
      L2_2 = L8_2
    end
    L3_2 = L8_2
  end
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = L3_2
  end
  return L4_2
end

L4_1.get_season_at = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.is_some_day
  L3_2 = A1_2
  L4_2 = A0_2.last_win_reward_at
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.win_rewards_count
    return L2_2
  end
  L2_2 = 0
  return L2_2
end

L4_1.get_win_rewards_count = L5_1

function L5_1(A0_2, A1_2, A2_2)
  A0_2.win_rewards_count = A1_2
  A0_2.last_win_reward_at = A2_2
end

L4_1.set_win_rewards_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.league
  return L2_2
end

L4_1.get_current_league = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  A0_2.league = A1_2
  L2_2 = A0_2.max_league
  if A1_2 > L2_2 then
    A0_2.max_league = A1_2
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L4_1.set_league = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.pvp_arena_leagues
  L1_2 = L1_2.by_id_sorted
  L2_2 = A0_2.rating
  L3_2 = 1
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.rating_in
    if L2_2 >= L9_2 then
      L3_2 = L8_2.id
    else
      break
    end
  end
  return L3_2
end

L4_1.get_league_increase = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = L1_1.pvp_arena_leagues
  L3_2 = L3_2.by_id
  L4_2 = A0_2.league
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L2_2 = L3_2.chest_level
  end
  L4_2 = A0_2.league
  L5_2 = L2_2
  return L4_2, L5_2
end

L4_1.get_current_league_level = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.league
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = L2_2
  L4_2 = A0_2.rating
  L5_2 = L1_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L2_2]
  while L5_2 do
    L6_2 = L5_2.rating_out
    if L4_2 < L6_2 then
      L2_2 = L2_2 - 1
      L6_2 = L1_1.pvp_arena_leagues
      L6_2 = L6_2.by_id
      L5_2 = L6_2[L2_2]
    else
      L6_2 = L1_1.pvp_arena_leagues
      L6_2 = L6_2.by_id
      L7_2 = L2_2 + 1
      L6_2 = L6_2[L7_2]
      if not L6_2 then
        break
      end
      L7_2 = L6_2.rating_in
      if L4_2 < L7_2 then
        break
      end
      L2_2 = L2_2 + 1
      L5_2 = L6_2
    end
  end
  if not L5_2 then
  end
  if L2_2 == 0 then
    L2_2 = 1
  end
  L7_2 = A0_2
  L6_2 = A0_2.set_league
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  if L3_2 ~= L2_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.emmit_event
    L9_2 = {}
    L9_2.name = "pvp_arena_league_change"
    L9_2.start_leaguie = L3_2
    L9_2.first_time = L6_2
    L7_2(L8_2, L9_2)
  end
  return L6_2
end

L4_1.update_league = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 86400
  L3_2 = A0_2.first_soul_chest_in_row_genereted_at
  if not L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A0_2.first_soul_chest_in_row_genereted_at
  L3_2 = A1_2 - L3_2
  if 0 <= L3_2 then
    L3_2 = true
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.additional_soul_chests_count
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.additional_soul_chests_opened
  if L3_2 > L4_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L4_1.is_chest_available_now = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.first_soul_chest_in_row_genereted_at
  if not L2_2 then
    L2_2 = 1
    return L2_2
  end
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A0_2.first_soul_chest_in_row_genereted_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_1.soul_chest_cd
  L3_2 = L3_2 / L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = 0
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L2_2
  L7_2 = L2_1.soul_chests_in_row
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  return L3_2(L4_2, L5_2, L6_2, L7_2)
end

L4_1.soul_chests_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.perks
  L2_2 = L2_2.arena_soul_chests_count
  L3_2 = L2_2
  L2_2 = L2_2.apply
  L4_2 = 0
  return L2_2(L3_2, L4_2)
end

L4_1.additional_soul_chests_count = L5_1

function L5_1(A0_2, A1_2)
  A0_2.additional_soul_chests_opened = A1_2
end

L4_1.set_additional_soul_chests_opened = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = A0_2.soul_chest_reset_time
  L5_2 = L5_2()
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.first_soul_chest_in_row_genereted_at = L3_2
end

L4_1.set_first_soul_chest_in_row_genereted_at = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.pvp_arena_ratings
  L1_2 = L1_2.by_max_rating_sorted
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  L2_2 = L2_2.sub
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.max_rating
    if A0_2 <= L8_2 then
      L2_2 = L7_2.sub
      break
    end
  end
  return L2_2
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.pvp_arena_ratings
  L1_2 = L1_2.by_max_rating_sorted
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  L2_2 = L2_2.add
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.max_rating
    if A0_2 <= L8_2 then
      L2_2 = L7_2.add
      break
    end
  end
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.win
  L3_2 = A0_2.start
  L2_2 = L2_2 - L3_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  L3_2 = L6_1
  L4_2 = A0_2.start
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = 40 * A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = L3_2 * A1_2
  L5_2 = L5_2(L6_2)
  if L2_2 > L4_2 then
    L2_2 = L4_2
  elseif L5_2 > L2_2 then
    L2_2 = L5_2
  end
  L6_2 = A0_2.start
  L6_2 = L6_2 + L2_2
  A0_2.win = L6_2
  L6_2 = A0_2.lose
  L7_2 = A0_2.start
  L6_2 = L6_2 - L7_2
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = -L6_2
  L7_2 = L7_2(L8_2)
  L6_2 = -L7_2
  L7_2 = L5_1
  L8_2 = A0_2.start
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = -L7_2
  L9_2 = L9_2 * A1_2
  L8_2 = L8_2(L9_2)
  L8_2 = -L8_2
  L9_2 = math
  L9_2 = L9_2.ceil
  L10_2 = 1 * A1_2
  L9_2 = L9_2(L10_2)
  L9_2 = -L9_2
  if L6_2 < L8_2 then
    L6_2 = L8_2
  elseif L9_2 < L6_2 then
    L6_2 = L9_2
  end
  L10_2 = A0_2.start
  L10_2 = L10_2 + L6_2
  A0_2.lose = L10_2
  L10_2 = A0_2.lose
  if L10_2 < 0 then
    A0_2.lose = 0
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if A0_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "is_weak_bot"
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    L1_2 = L1_1.pvp_arena_pity_timer
    L1_2 = L1_2.by_id
    L1_2 = L1_2[A0_2]
    if L1_2 then
      L2_2 = L1_2.defeat_count
      if L2_2 and L2_2 ~= 0 then
        L3_2 = L2_2 + 1
        L3_2 = L2_2 / L3_2
        return L3_2
      else
        L3_2 = log
        L3_2 = L3_2.debug
        L4_2 = "not found weak_bot settings for league"
        L5_2 = A0_2
        L3_2(L4_2, L5_2)
      end
    else
      L2_2 = log
      L2_2 = L2_2.debug
      L3_2 = "not found weak_bot settings for league"
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    end
  end
  L1_2 = 1
  return L1_2
end

L4_1.apply_weak_bot = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.b
  L2_2 = A0_2.r
  L1_2 = L1_2 - L2_2
  L1_2 = L1_2 / 400
  L1_2 = 10 ^ L1_2
  L1_2 = 1 + L1_2
  L1_2 = 1 / L1_2
  L2_2 = A0_2.r
  L3_2 = A0_2.b
  L2_2 = L2_2 - L3_2
  L2_2 = L2_2 / 400
  L2_2 = 10 ^ L2_2
  L2_2 = 1 + L2_2
  L2_2 = 1 / L2_2
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = A0_2.b
  L5_2 = A0_2.r
  L4_2 = L4_2 - L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = 0
  if 150 < L3_2 then
    L4_2 = 6
  else
    L5_2 = math
    L5_2 = L5_2.exp
    L6_2 = -0.01 * L3_2
    L5_2 = L5_2(L6_2)
    L4_2 = 25 * L5_2
  end
  L5_2 = math
  L5_2 = L5_2.log
  L6_2 = L3_2 + 2
  L5_2 = L5_2(L6_2)
  L6_2 = log
  L6_2 = L6_2.debug
  L7_2 = "Er"
  L8_2 = L1_2
  L9_2 = "Eb"
  L10_2 = L2_2
  L11_2 = "D"
  L12_2 = L3_2
  L13_2 = "K"
  L14_2 = L4_2
  L15_2 = "Max"
  L16_2 = L5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L6_2 = L4_1.apply_weak_bot
  L7_2 = A0_2.weak_bot
  if L7_2 then
    L7_2 = A0_2.league
    if L7_2 then
      goto lbl_56
    end
  end
  L7_2 = nil
  ::lbl_56::
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = {}
  L9_2 = A0_2.r
  L8_2.start = L9_2
  L9_2 = A0_2.r
  L10_2 = L5_2 * L4_2
  L11_2 = 1 - L1_2
  L10_2 = L10_2 * L11_2
  L10_2 = L10_2 * L6_2
  L9_2 = L9_2 + L10_2
  L8_2.win = L9_2
  L9_2 = A0_2.r
  L10_2 = L5_2 * L4_2
  L11_2 = 0 - L1_2
  L10_2 = L10_2 * L11_2
  L10_2 = L10_2 * L6_2
  L9_2 = L9_2 + L10_2
  L8_2.lose = L9_2
  L7_2.r = L8_2
  L8_2 = {}
  L9_2 = A0_2.b
  L8_2.start = L9_2
  L9_2 = A0_2.b
  L10_2 = L5_2 * L4_2
  L11_2 = 1 - L2_2
  L10_2 = L10_2 * L11_2
  L10_2 = L10_2 * L6_2
  L9_2 = L9_2 + L10_2
  L8_2.win = L9_2
  L9_2 = A0_2.b
  L10_2 = L5_2 * L4_2
  L11_2 = 0 - L2_2
  L10_2 = L10_2 * L11_2
  L10_2 = L10_2 * L6_2
  L9_2 = L9_2 + L10_2
  L8_2.lose = L9_2
  L7_2.b = L8_2
  L8_2 = log
  L8_2 = L8_2.debug
  L9_2 = "R"
  L10_2 = L7_2.r
  L10_2 = L10_2.start
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = L7_2.r
  L12_2 = L12_2.win
  L11_2 = L11_2(L12_2)
  L12_2 = "(+"
  L13_2 = math
  L13_2 = L13_2.floor
  L14_2 = L7_2.r
  L14_2 = L14_2.win
  L15_2 = L7_2.r
  L15_2 = L15_2.start
  L14_2 = L14_2 - L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = ")/"
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L7_2.r
  L16_2 = L16_2.lose
  L15_2 = L15_2(L16_2)
  L16_2 = "(-"
  L17_2 = math
  L17_2 = L17_2.floor
  L18_2 = L7_2.r
  L18_2 = L18_2.start
  L19_2 = L7_2.r
  L19_2 = L19_2.lose
  L18_2 = L18_2 - L19_2
  L17_2 = L17_2(L18_2)
  L18_2 = ")"
  L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
  L12_2 = "B"
  L13_2 = L7_2.b
  L13_2 = L13_2.start
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = L7_2.b
  L15_2 = L15_2.win
  L14_2 = L14_2(L15_2)
  L15_2 = "(+"
  L16_2 = math
  L16_2 = L16_2.floor
  L17_2 = L7_2.b
  L17_2 = L17_2.win
  L18_2 = L7_2.b
  L18_2 = L18_2.start
  L17_2 = L17_2 - L18_2
  L16_2 = L16_2(L17_2)
  L17_2 = ")/"
  L18_2 = math
  L18_2 = L18_2.floor
  L19_2 = L7_2.b
  L19_2 = L19_2.lose
  L18_2 = L18_2(L19_2)
  L19_2 = "(-"
  L20_2 = math
  L20_2 = L20_2.floor
  L21_2 = L7_2.b
  L21_2 = L21_2.start
  L22_2 = L7_2.b
  L22_2 = L22_2.lose
  L21_2 = L21_2 - L22_2
  L20_2 = L20_2(L21_2)
  L21_2 = ")"
  L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2 = L7_1
  L9_2 = L7_2.r
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L8_2 = L7_1
  L9_2 = L7_2.b
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L8_2 = L1_1.pvp_arena_settings
  L8_2 = L8_2.max_rating_diff_to_get_rating
  if L3_2 > L8_2 then
    L8_2 = A0_2.b
    L9_2 = A0_2.r
    if L8_2 > L9_2 then
      L8_2 = L7_2.b
      L9_2 = A0_2.b
      L8_2.win = L9_2
    else
      L8_2 = L7_2.r
      L9_2 = A0_2.r
      L8_2.win = L9_2
    end
  end
  L8_2 = log
  L8_2 = L8_2.debug
  L9_2 = "R"
  L10_2 = L7_2.r
  L10_2 = L10_2.start
  L11_2 = L7_2.r
  L11_2 = L11_2.win
  L12_2 = "(+"
  L13_2 = L7_2.r
  L13_2 = L13_2.win
  L14_2 = L7_2.r
  L14_2 = L14_2.start
  L13_2 = L13_2 - L14_2
  L14_2 = ")/"
  L15_2 = L7_2.r
  L15_2 = L15_2.lose
  L16_2 = "(-"
  L17_2 = L7_2.r
  L17_2 = L17_2.start
  L18_2 = L7_2.r
  L18_2 = L18_2.lose
  L17_2 = L17_2 - L18_2
  L18_2 = ")"
  L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
  L12_2 = "B"
  L13_2 = L7_2.b
  L13_2 = L13_2.start
  L14_2 = L7_2.b
  L14_2 = L14_2.win
  L15_2 = "(+"
  L16_2 = L7_2.b
  L16_2 = L16_2.win
  L17_2 = L7_2.b
  L17_2 = L17_2.start
  L16_2 = L16_2 - L17_2
  L17_2 = ")/"
  L18_2 = L7_2.b
  L18_2 = L18_2.lose
  L19_2 = "(-"
  L20_2 = L7_2.b
  L20_2 = L20_2.start
  L21_2 = L7_2.b
  L21_2 = L21_2.lose
  L20_2 = L20_2 - L21_2
  L21_2 = ")"
  L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  return L7_2
end

L4_1.calc_rating_changes = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.last_replay_share_at
  L2_2 = A1_2 - L2_2
  L3_2 = L1_1.pvp_arena_settings
  L3_2 = L3_2.pvp_arena_share_replay_cooldown
  L3_2 = L3_2 - L2_2
  if L3_2 < 0 then
    L4_2 = true
    return L4_2
  else
    L4_2 = false
    L5_2 = L3_2
    return L4_2, L5_2
  end
end

L4_1.can_share_replay = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.max_league
  L2_2 = L1_1.pvp_arena_settings
  L2_2 = L2_2.pvp_arena_chests_automod_league
  if L1_2 < L2_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.pvp_arena_chests_automod
  if not L2_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.check_area_unlock
    L4_2 = "pvp_arena_chests_automod"
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L4_1.chests_automod_available = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.automod_enabled
  if L1_2 then
    L1_2 = A0_2.automod_enabled
    L1_2 = L1_2 == 1
  end
  return L1_2
end

L4_1.is_automode = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = 1
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 0
  ::lbl_7::
  A0_2.automod_enabled = L2_2
end

L4_1.enable_automode = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.rating
  L2_2 = L1_1.pvp_arena_settings
  L2_2 = L2_2.pvp_arena_rating_find_bot
  if L1_2 > L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.last_battle_type
  if L2_2 == 1 then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L4_1.need_bot = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.battle_id
  L2_2 = L2_2 == A1_2
  return L2_2
end

L4_1.is_battle_started = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.souls
  if L1_2 < 0 then
    L2_2 = 0
    if L2_2 then
      goto lbl_8
    end
  end
  L2_2 = L1_2
  ::lbl_8::
  return L2_2
end

L4_1.get_souls = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.win_rating
  L2_2 = A0_2.rating
  A0_2.rating = L1_2
  L3_2 = A0_2.max_rating
  if L1_2 > L3_2 then
    A0_2.max_rating = L1_2
  end
  L3_2 = L1_2 - L2_2
  return L3_2
end

L4_1.set_win_rating = L8_1
return L4_1
