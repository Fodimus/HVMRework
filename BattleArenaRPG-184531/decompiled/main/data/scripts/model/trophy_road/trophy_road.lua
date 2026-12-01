local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.trophy_road_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_current
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 > L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.start_season
    L7_2 = A1_2.exec_time
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L1_1.process_login = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.user
    L1_2 = L1_2.pvp_arena
    L2_2 = L1_2
    L1_2 = L1_2.get_current_league
    L1_2 = L1_2(L2_2)
    L1_2 = 0 < L1_2
  end
  return L1_2
end

L1_1.is_unlocked = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  L1_2 = L1_2.season_id
  L2_2 = type
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" and L1_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = tonumber
  L3_2 = L1_2
  return L2_2(L3_2)
end

L1_1.get_id = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_current
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L2_2 or L4_2
  L4_2 = L2_2 and L2_2 == L3_2
  return L4_2
end

L1_1.is_active = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.trophy_road_rewards
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
end

L1_1.reset = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if not A2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "not found season_id"
    L3_2(L4_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = L0_1.trophy_road_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "not found season def"
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_reward
  L4_2(L5_2)
  L4_2 = A0_2.state
  L4_2.season_id = A2_2
  L5_2 = A0_2
  L4_2 = A0_2.get_current
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if A2_2 == L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.reset
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.league_is_rewarded
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.setup_league_rewarded
      L5_2(L6_2)
    end
    L6_2 = A0_2
    L5_2 = A0_2.get_reward_season_id
    L5_2 = L5_2(L6_2)
    if L5_2 and L5_2 == -1 then
      L7_2 = A0_2
      L6_2 = A0_2.reset_reward_season_id
      L6_2(L7_2)
    end
  end
  L5_2 = true
  return L5_2
end

L1_1.start_season = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_reward_season_id
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2.state
    L3_2.reward_season_id = -1
    return
  end
  L3_2 = L0_1.trophy_road_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = L3_2.league_from
    if L4_2 then
      L4_2 = L3_2.chest_id
      if L4_2 then
        goto lbl_25
      end
    end
  end
  do return end
  ::lbl_25::
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L6_2 = L4_2
  L5_2 = L4_2.get_current_league
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.league_from
  if L5_2 < L6_2 then
    return
  end
  L6_2 = A0_2.state
  L6_2.reward_season_id = L2_2
end

L1_1.set_reward = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = L1_2.rating
  L3_2 = L0_1.pvp_arena_leagues
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = L0_1.pvp_arena_leagues
  L4_2 = L4_2.by_id_sorted
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.rating_in
  if L2_2 < L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = true
  return L5_2
end

L1_1.need_rating_decrease = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.trophy_road_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.perform_reset
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2.rating
  L6_2 = A0_2
  L5_2 = A0_2.need_rating_decrease
  L5_2 = L5_2(L6_2)
  if not L5_2 or not L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.set_max_rating
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.calc_new_arena_raiting
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.rating = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.set_max_rating
  L5_2(L6_2)
  L5_2 = L3_2.battle_id
  if L5_2 ~= 0 then
    L5_2 = L3_2.lose_rating
    L6_2 = L3_2.win_rating
    L8_2 = A0_2
    L7_2 = A0_2.calc_new_arena_raiting
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.lose_rating = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.calc_new_arena_raiting
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.win_rating = L7_2
  end
end

L1_1.change_raiting_client = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = A1_2 - A2_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = L3_2.rating
  L6_2 = L6_2 - L4_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.rating = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.set_max_rating
  L5_2(L6_2)
  L5_2 = L3_2.battle_id
  if L5_2 ~= 0 then
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = L3_2.lose_rating
    L6_2 = L6_2 - L4_2
    L7_2 = 0
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.lose_rating = L5_2
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = L3_2.win_rating
    L6_2 = L6_2 - L4_2
    L7_2 = 0
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.win_rating = L5_2
  end
end

L1_1.change_raiting_server = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L0_1.pvp_arena_leagues
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = L0_1.pvp_arena_leagues
  L3_2 = L3_2.by_id_sorted
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.rating_in
  L4_2 = L0_1.pvp_arena_settings
  L4_2 = L4_2.trophy_road_diff_rating_percent
  L4_2 = L4_2 / 100
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = A1_2 - L3_2
  L6_2 = L6_2 * L4_2
  L6_2 = A1_2 - L6_2
  return L5_2(L6_2)
end

L1_1.calc_new_arena_raiting = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_league
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = L0_1.pvp_arena_settings
  L3_2 = L3_2.trophy_road_arena_start_rewarded
  L3_2 = L1_2 - L3_2
  L4_2 = 1
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.state
  L3_2.league_rewarded_from = L2_2
end

L1_1.setup_league_rewarded = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.league_rewarded_from
  L1_2 = 0 < L1_2
  return L1_2
end

L1_1.league_is_rewarded = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_start_at
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 and A1_2 >= L2_2 or L3_2
  return L3_2
end

L1_1.need_first_start = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1.trophy_road_seasons
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L7_2 = L7_2.from
    if A1_2 >= L7_2 then
      return L6_2
    end
  end
  L3_2 = 0
  return L3_2
end

L1_1.get_current = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if not A2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = nil
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_id
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.need_first_start
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_start_at
    L7_2 = A1_2
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    return L4_2, L5_2, L6_2, L7_2
  end
  L4_2 = A2_2 > L3_2
  L6_2 = A0_2
  L5_2 = A0_2.get_next_start_at
  L7_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  return L4_2, L5_2, L6_2, L7_2
end

L1_1.need_start = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.trophy_road_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.from
  end
  return L4_2
end

L1_1.get_start_at = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.trophy_road_seasons
  L3_2 = L3_2.by_id
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.from
  end
  return L4_2
end

L1_1.get_next_start_at = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = L1_2.rating
  L4_2 = L1_2.max_rating
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.rating
  return L2_2, L3_2
end

L1_1.get_max_rating = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.pvp_arena_leagues
  L4_2 = L4_2.by_id_sorted
  L4_2 = #L4_2
  L4_2 = L4_2 - 1
  if L3_2 < L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L0_1.trophy_road_seasons
  L4_2 = L4_2.by_id
  L5_2 = L2_2 + 1
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L4_2.from
  L5_2 = L5_2 - 1
  L5_2 = L5_2 - A1_2
  L6_2 = L0_1.pvp_arena_settings
  L6_2 = L6_2.trophy_road_anounce_time
  if L5_2 <= L6_2 then
    L6_2 = true
    return L6_2
  end
  L6_2 = false
  return L6_2
end

L1_1.need_show_next_info = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_rating_decrease
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_time_to_next
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.exec_time
  L3_2 = L2_2 - L3_2
  if not (L3_2 <= 0) then
    L4_2 = L0_1.pvp_arena_settings
    L4_2 = L4_2.trophy_road_anounce_time
    if not (L3_2 >= L4_2) then
      goto lbl_24
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_24::
  L4_2 = true
  return L4_2
end

L1_1.need_anounce = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.trophy_road_seasons
  L3_2 = L3_2.by_id
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L3_2.from
  return L4_2
end

L1_1.get_time_to_next = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  L1_2 = L1_2.reward_season_id
  L2_2 = type
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" and L1_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = tonumber
  L3_2 = L1_2
  return L2_2(L3_2)
end

L1_1.get_reward_season_id = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.reward_season_id = 0
end

L1_1.reset_reward_season_id = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = L1_2.rating
  L1_2.max_rating = L2_2
end

L1_1.set_max_rating = L2_1
return L1_1
