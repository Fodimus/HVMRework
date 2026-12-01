local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.info
  L2_2 = L2_2.clanwar_season
  L3_2 = A0_2.info
  L3_2.clanwar_season = A1_2
  L3_2 = tonumber
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 ~= A1_2
  return L3_2
end

L2_1.set_clanwar_season = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.clanwar_season
  return L1_2
end

L2_1.get_clanwar_season = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info
  L2_2 = A0_2.info
  L2_2 = L2_2.clanwar_season
  L1_2.try_clanwar_approve_season = L2_2
end

L2_1.try_clanwar_approve_season = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info
  L2_2 = A0_2.info
  L2_2 = L2_2.clanwar_season
  L1_2.clanwar_approve_season = L2_2
  L1_2 = A0_2.info
  L1_2.opponents = 0
  L1_2 = A0_2.info
  L1_2.phase = 0
  L1_2 = A0_2.info
  L1_2.phase_is_hight = 0
end

L2_1.clanwar_approve_season = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.info
  L2_2.clanwar_approve_season = 0
  L2_2 = A0_2.info
  L2_2.try_clanwar_approve_season = 0
  L2_2 = A0_2.info
  L3_2 = A0_2.info
  L3_2 = L3_2.withdraw
  L3_2 = L3_2 + 1
  L2_2.withdraw = L3_2
  L2_2 = A0_2.info
  L2_2.last_withdraw = A1_2
end

L2_1.clanwar_withdraw_season = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.withdraw = 0
  L1_2 = A0_2.info
  L1_2.last_withdraw = 0
  L1_2 = A0_2.info
  L1_2.try_clanwar_approve_season = 0
end

L2_1.reset_withdraw = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.clanwar_settings
  L1_2 = L1_2.withdraw_max
  L2_2 = A0_2.info
  L2_2 = L2_2.withdraw
  L2_2 = L1_2 - L2_2
  return L2_2
end

L2_1.get_lost_withdraw = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.clanwar_settings
  L2_2 = L2_2.withdraw_timeout
  L3_2 = A0_2.info
  L3_2 = L3_2.last_withdraw
  L3_2 = L3_2 + L2_2
  L4_2 = L3_2 - A1_2
  return L4_2
end

L2_1.get_withdraw_timeout = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.clanwar_approve_season
  return L1_2
end

L2_1.get_clanwar_approve_season = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.info
  L2_2 = L2_2.try_clanwar_approve_season
  L4_2 = A0_2
  L3_2 = A0_2.get_clanwar_approve_season
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = A1_2
  L7_2 = "clanwar"
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L1_1.clanwar_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if L5_2 then
    L6_2 = L3_2 == L4_2 or L2_2 == L4_2
    L7_2 = L3_2 ~= L4_2
    return L6_2, L7_2
  end
  L6_2 = false
  L7_2 = false
  return L6_2, L7_2
end

L2_1.clanwar_approved = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.info
  L2_2 = L2_2.try_clanwar_approve_season
  L4_2 = A0_2
  L3_2 = A0_2.get_clanwar_approve_season
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = A1_2
  L7_2 = "clanwar"
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L1_1.clanwar_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if L5_2 and L2_2 == L4_2 then
    L6_2 = L3_2 ~= L4_2
    return L6_2
  end
  L6_2 = false
  return L6_2
end

L2_1.wait_approved = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.info
  L2_2 = L2_2.opponents
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "number" and L2_2 == 0 then
  else
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = L2_2
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = tonumber
      L10_2 = L6_2
      L9_2, L10_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  return L1_2
end

L2_1.get_opponents = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_opponents
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.info
  L4_2 = table
  L4_2 = L4_2.concat
  L5_2 = L2_2
  L6_2 = ";"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.opponents = L4_2
end

L2_1.save_opponent = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_opponents
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.is_element_in_table
  L4_2 = L2_2
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L2_1.old_opponent = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.info
  L4_2 = L4_2.phase
  L5_2 = tonumber
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 == A1_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2.info
  L5_2.phase = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.save_opponent
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.info
  if A3_2 then
    L6_2 = 1
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = 0
  ::lbl_22::
  L5_2.phase_is_hight = L6_2
  L5_2 = true
  return L5_2
end

L2_1.on_choose_opponent = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = tonumber
  L3_2 = A0_2.info
  L3_2 = L3_2.phase
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 == L2_2
  return L3_2
end

L2_1.has_enemy_for_phase = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A1_2 then
    L3_2 = false
    L4_2 = "wrong_state"
    return L3_2, L4_2
  end
  L3_2 = tonumber
  L4_2 = A0_2.info
  L4_2 = L4_2.phase
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.clanwar_settings
  L4_2 = L4_2.battles_count
  if L3_2 > L4_2 then
    L4_2 = false
    L5_2 = "wrong_phase"
    return L4_2, L5_2
  end
  if A1_2 ~= L3_2 then
    L4_2 = false
    L5_2 = "need_opponent"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

L2_1.has_enemy_for_attack = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.phase_is_hight
  L1_2 = L1_2 == 1
  return L1_2
end

L2_1.is_hight_for_opponents = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.is_hight_for_opponents
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.clanwar_map_configs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  if L3_2 then
    L5_2 = L4_2.points_hight_min
    if L5_2 then
      goto lbl_12
    end
  end
  L5_2 = L4_2.points_low_min
  ::lbl_12::
  if L3_2 then
    L6_2 = L4_2.points_hight_max
    if L6_2 then
      goto lbl_18
    end
  end
  L6_2 = L4_2.points_low_max
  ::lbl_18::
  L7_2 = L6_2
  L8_2 = L1_1.clanwar_settings
  L8_2 = L8_2.battle_max_rating_time
  if A2_2 > L8_2 then
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = L1_1.clanwar_settings
    L9_2 = L9_2.battle_max_rating_time
    L9_2 = A2_2 - L9_2
    L10_2 = L1_1.clanwar_settings
    L10_2 = L10_2.battle_rating_speed
    L9_2 = L9_2 * L10_2
    L9_2 = L9_2 / 100
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 - L8_2
  end
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L7_2
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2 = L8_2
  return L7_2
end

L2_1.calc_scores = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.root
  L4_2 = L4_2.clanwar_enemy_map_divisions
  L4_2 = L4_2[A1_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_zone
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.calc_boss_scores
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  return L6_2
end

L2_1.calc_boss_scores = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.clanwar_approved
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.clanwar_divisions
    L4_2 = L3_2
    L3_2 = L3_2.get_division
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A0_2.root
      L4_2 = L4_2.clanwar_map_divisions
      L4_2 = L4_2[L3_2]
      L6_2 = L4_2
      L5_2 = L4_2.delete_user_from_defense
      L7_2 = A1_2
      L8_2 = A2_2
      L5_2(L6_2, L7_2, L8_2)
    end
    L4_2 = A0_2.root
    L4_2 = L4_2.clanwar_divisions
    L5_2 = L4_2
    L4_2 = L4_2.delete_user_from_division
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L2_1.on_guild_leave = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.wait_oponent = 1
end

L2_1.set_wait_oponent = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.wait_oponent = 0
end

L2_1.delete_wait_oponent = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.wait_oponent
  L1_2 = L1_2 == 1
  return L1_2
end

L2_1.is_wait_oponent = L3_1
return L2_1
