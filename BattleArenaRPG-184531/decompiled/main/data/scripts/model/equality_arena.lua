local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L4_1 = "model.pet"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.hero"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.random"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.state
  L4_2 = L4_2.last_season_id
  L5_2 = A0_2.state
  L5_2.season_id = A1_2
  L5_2 = A0_2.state
  L5_2.rating = 0
  L5_2 = A0_2.state
  L5_2.step = 1
  L5_2 = A0_2.state
  L5_2.last_opponents = 0
  L6_2 = A0_2
  L5_2 = A0_2.set_season_data
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.reset_pity_timer
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
  L5_2 = L1_1.eq_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if L5_2 and 0 < L4_2 then
    L6_2 = A1_2 - L4_2
    if L6_2 == 1 then
      L6_2 = A0_2.state
      L7_2 = L5_2.win_muilt
      L6_2.win_mod = L7_2
      L6_2 = A0_2.state
      L7_2 = L5_2.win_muilt_count
      L6_2.win_mod_count = L7_2
  end
  else
    L6_2 = A0_2.state
    L6_2.win_mod = 0
    L6_2 = A0_2.state
    L6_2.win_mod_count = 0
  end
  L6_2 = L1_1.eq_arena_seasons
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A1_2]
  L7_2 = A2_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.set_arena_attack
  L9_2 = L1_1.eq_arena_settings
  L9_2 = L9_2.max_attacks
  L10_2 = L6_2.from
  if not L10_2 then
    L10_2 = A2_2.exec_time
  end
  L7_2(L8_2, L9_2, L10_2)
end

L7_1.on_event_start = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L1_1.eq_arena_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = {}
  L5_2 = L3_2.heroes
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = L6_1
    L6_2 = L3_2.from
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.generate_season_heroes
    L8_2 = L5_2
    L9_2 = A2_2
    L10_2 = L3_2.from
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L4_2 = L6_2
  else
    L5_2 = ipairs
    L6_2 = L3_2.heroes
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = A0_2.state
  L6_2 = table
  L6_2 = L6_2.concat
  L7_2 = L4_2
  L8_2 = ";"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.season_heroes = L6_2
  L5_2 = {}
  L6_2 = L3_2.bonuses
  L6_2 = L6_2[1]
  if not L6_2 then
    L6_2 = L6_1
    L7_2 = L3_2.from
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L8_2 = ipairs
    L9_2 = L1_1.eq_arena_buffs
    L9_2 = L9_2.by_id_sorted
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    L8_2 = 1
    L9_2 = 2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = L6_2
      L12_2 = L6_2.random
      L14_2 = 1
      L15_2 = #L7_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L7_2[L12_2]
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L5_2
      L16_2 = L13_2.id
      L14_2(L15_2, L16_2)
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L7_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
    end
  else
    L6_2 = ipairs
    L7_2 = L3_2.bonuses
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = A0_2.state
  L7_2 = table
  L7_2 = L7_2.concat
  L8_2 = L5_2
  L9_2 = ";"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.season_bonuses = L7_2
end

L7_1.set_season_data = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L1_1.eq_arena_season_heroes
  L9_2 = L9_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.is_legend
    if L13_2 then
      L6_2 = L6_2 + 1
    else
      L13_2 = L12_2.is_unic
      if L13_2 then
        L7_2 = L7_2 + 1
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L5_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L8_2 = L5_1.get_legend_list
  L9_2 = A3_2
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  L10_2 = L6_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = A1_2
    L13_2 = A1_2.random
    L15_2 = 1
    L16_2 = #L8_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L8_2[L13_2]
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L4_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L8_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
    L15_2 = L8_2[1]
    if not L15_2 then
      break
    end
  end
  if 0 < L7_2 then
    L9_2 = L5_1.get_unic_list
    L10_2 = A3_2
    L9_2 = L9_2(L10_2)
    L10_2 = 1
    L11_2 = L7_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L15_2 = A1_2
      L14_2 = A1_2.random
      L16_2 = 1
      L17_2 = #L9_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L9_2[L14_2]
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L4_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
      L16_2 = table
      L16_2 = L16_2.remove
      L17_2 = L9_2
      L18_2 = L14_2
      L16_2(L17_2, L18_2)
      L16_2 = L9_2[1]
      if not L16_2 then
        break
      end
    end
  end
  L9_2 = {}
  L10_2 = L1_1.pvp_arena_leagues
  L10_2 = L10_2.by_id_sorted
  L11_2 = #L10_2
  L11_2 = L10_2[L11_2]
  L11_2 = L11_2.id
  L12_2 = ipairs
  L13_2 = L5_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = {}
    L18_2 = L16_2.arena_from
    L19_2 = L16_2.arena_to
    if not L19_2 then
      L19_2 = L11_2
    end
    L20_2 = L18_2
    L21_2 = L19_2
    L22_2 = 1
    for L23_2 = L20_2, L21_2, L22_2 do
      L24_2 = L0_1.extend_list
      L25_2 = L17_2
      L26_2 = L1_1._heroes_by_league
      L26_2 = L26_2[L23_2]
      if not L26_2 then
        L26_2 = {}
      end
      L24_2(L25_2, L26_2)
    end
    L20_2 = L0_1.filter
    L21_2 = L17_2
    
    function L22_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_3.id
      L1_3 = L9_2[L1_3]
      L1_3 = L5_1.is_unit_active
      L2_3 = A0_3
      L3_3 = A3_2
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L1_3 = L5_1.is_drop_unlocked
        L2_3 = A0_3.id
        L3_3 = A3_2
        L1_3 = not L1_3 and L1_3
      end
      return L1_3
    end
    
    L20_2(L21_2, L22_2)
    L21_2 = A1_2
    L20_2 = A1_2.random
    L22_2 = 1
    L23_2 = #L17_2
    L20_2 = L20_2(L21_2, L22_2, L23_2)
    L21_2 = L17_2[L20_2]
    L22_2 = L21_2.id
    L9_2[L22_2] = true
    L22_2 = table
    L22_2 = L22_2.insert
    L23_2 = L4_2
    L24_2 = L21_2.id
    L22_2(L23_2, L24_2)
  end
  return L4_2
end

L7_1.generate_season_heroes = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.state
  L2_2 = L2_2.season_heroes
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

L7_1.get_season_heroes = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.state
  L2_2 = L2_2.season_bonuses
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

L7_1.get_season_bonuses = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.season_id
  L2_2.last_season_id = L3_2
  L2_2 = A0_2.state
  L2_2.season_id = 0
  L2_2 = A0_2.state
  L2_2.rating = 0
  L2_2 = A0_2.battle
  L2_2.win_rating = 0
  L2_2 = A0_2.battle
  L2_2.loose_rating = 0
end

L7_1.on_event_complete = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.season_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.eq_arena_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L1_2 or L3_2
  if not L2_2 or not L1_2 then
    L3_2 = nil
  end
  L4_2 = L2_2
  return L3_2, L4_2
end

L7_1.get_active_season = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L1_1.eq_arena_settings
  L3_2 = L3_2.rating_diff
  L4_2 = A0_2 - A1_2
  L5_2 = L4_2 * A2_2
  L5_2 = L5_2 < 0
  L6_2 = math
  L6_2 = L6_2.abs
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  if L5_2 then
    L7_2 = L1_1.eq_arena_settings
    L7_2 = L7_2.users_rating_diff
    if L6_2 > L7_2 then
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = L1_1.eq_arena_settings
      L8_2 = L8_2.users_rating_diff
      L8_2 = L6_2 - L8_2
      L8_2 = L8_2 / 20
      L7_2 = L7_2(L8_2)
      L3_2 = L3_2 - L7_2
      L8_2 = L1_1.eq_arena_settings
      L8_2 = L8_2.min_rating_diff
      if L3_2 < L8_2 then
        L8_2 = L1_1.eq_arena_settings
        L3_2 = L8_2.min_rating_diff
      end
    end
  end
  return L3_2
end

L7_1.cacl_diff_rating = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.cacl_diff_rating
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = -1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2 + L2_2
  return L3_2
end

L7_1.cacl_win_rating = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.cacl_diff_rating
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = 1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2 - L2_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  return L3_2
end

L7_1.cacl_loose_rating = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2
  L5_2 = A0_2.clear_battle
  L5_2(L6_2)
  L5_2 = A0_2.battle
  L5_2.battle_id = A1_2
  L5_2 = A0_2.battle
  L5_2.start_at = A2_2
  L6_2 = A0_2
  L5_2 = A0_2.add_last_opponents
  L7_2 = A4_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.aply_pity
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.in_hight_league
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = tonumber
    L6_2 = A0_2.state
    L6_2 = L6_2.rating
    L5_2 = L5_2(L6_2)
    if L5_2 < 0 then
      L5_2 = 0
    end
    L6_2 = A0_2.battle
    L7_2 = L7_1.cacl_win_rating
    L8_2 = L5_2
    L9_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.win_rating = L7_2
    L6_2 = A0_2.battle
    L7_2 = L7_1.cacl_loose_rating
    L8_2 = L5_2
    L9_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.loose_rating = L7_2
  end
end

L7_1.on_battle_start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = A0_2.state
  L3_2 = L3_2.last_opponents
  L4_2 = type
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "number" and L3_2 == 0 then
  else
    L4_2 = string
    L4_2 = L4_2.gmatch
    L5_2 = L3_2
    L6_2 = "([^;]+)"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = #L2_2
  if A1_2 < L4_2 then
    L5_2 = L4_2
    L6_2 = A1_2 + 1
    L7_2 = -1
    for L8_2 = L5_2, L6_2, L7_2 do
      L2_2[L8_2] = nil
    end
  end
  return L2_2
end

L7_1.get_last_opponents = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1.eq_arena_settings
  L2_2 = L2_2.last_opponents
  L4_2 = A0_2
  L3_2 = A0_2.get_last_opponents
  L5_2 = L2_2 - 1
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = 1
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.state
  L5_2 = table
  L5_2 = L5_2.concat
  L6_2 = L3_2
  L7_2 = ";"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.last_opponents = L5_2
end

L7_1.add_last_opponents = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L1_2.battle_id = 0
  L1_2 = A0_2.battle
  L1_2.start_at = 0
  L1_2 = A0_2.battle
  L2_2 = A0_2.state
  L2_2 = L2_2.rating
  L1_2.loose_rating = L2_2
  L1_2 = A0_2.battle
  L2_2 = A0_2.state
  L2_2 = L2_2.rating
  L1_2.win_rating = L2_2
end

L7_1.clear_battle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.battle
  L2_2 = L2_2.battle_id
  return L1_2(L2_2)
end

L7_1.get_battle_id = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_battle_id
  L3_2 = L3_2(L4_2)
  if L3_2 ~= 0 then
    L4_2 = A0_2.battle
    L4_2 = L4_2.start_at
    L6_2 = A0_2
    L5_2 = A0_2.get_active_season
    L5_2, L6_2 = L5_2(L6_2)
    if L6_2 then
      L7_2 = L6_2.from
      if L4_2 >= L7_2 then
        L7_2 = L6_2.to
        if L4_2 <= L7_2 then
          L8_2 = A0_2
          L7_2 = A0_2.on_loose_battle
          L9_2 = A2_2
          L10_2 = A1_2
          L7_2(L8_2, L9_2, L10_2)
        end
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.clear_battle
    L7_2(L8_2)
  end
end

L7_1.process_login = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = tonumber
  L4_2 = A0_2.state
  L4_2 = L4_2.step
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.eq_arena_map
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A1_2.throw
    L6_2 = "point not exist"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.in_hight_league
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2.state
    L6_2 = A0_2.battle
    L6_2 = L6_2.loose_rating
    L5_2.rating = L6_2
  else
    L5_2 = L4_2.type
    L6_2 = L2_1.eq_arena_point_type
    L6_2 = L6_2.common
    if L5_2 == L6_2 then
      L3_2 = L3_2 - 1
      if L3_2 < 1 then
        L3_2 = 1
      end
      L5_2 = L1_1.eq_arena_map
      L5_2 = L5_2.by_id
      L4_2 = L5_2[L3_2]
      if not L4_2 then
        L5_2 = A1_2.throw
        L6_2 = "new point not exist"
        L5_2(L6_2)
      end
      L5_2 = A0_2.state
      L5_2.step = L3_2
      A1_2.eq_arena_new_step = L3_2
      L6_2 = A0_2
      L5_2 = A0_2.get_current_league
      L5_2 = L5_2(L6_2)
      L6_2 = L4_2.league
      if L6_2 ~= L5_2 then
        A1_2.old_equality_arena_league = L5_2
        L6_2 = L4_2.league
        A1_2.new_equality_arena_league = L6_2
        L7_2 = A0_2
        L6_2 = A0_2.reset_pity_timer
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
      end
    end
  end
end

L7_1.on_loose_battle = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = tonumber
  L4_2 = A0_2.state
  L4_2 = L4_2.step
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.eq_arena_map
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A1_2.throw
    L6_2 = "point not exist"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.in_hight_league
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2.state
    L6_2 = A0_2.battle
    L6_2 = L6_2.win_rating
    L5_2.rating = L6_2
  else
    L5_2 = L4_2.league_rank
    L7_2 = A0_2
    L6_2 = A0_2.get_current_league
    L6_2 = L6_2(L7_2)
    L7_2 = L3_2
    L9_2 = A0_2
    L8_2 = A0_2.aply_win_mod
    L8_2 = L8_2(L9_2)
    L3_2 = L3_2 + L8_2
    L9_2 = L1_1.eq_arena_map
    L9_2 = L9_2.by_id_sorted
    L9_2 = #L9_2
    if L3_2 > L9_2 then
      L9_2 = L1_1.eq_arena_map
      L9_2 = L9_2.by_id_sorted
      L3_2 = #L9_2
    end
    L9_2 = L1_1.eq_arena_map
    L9_2 = L9_2.by_id
    L4_2 = L9_2[L3_2]
    if not L4_2 then
      L9_2 = A1_2.throw
      L10_2 = "new point not exist"
      L9_2(L10_2)
    end
    L9_2 = A0_2.state
    L9_2.step = L3_2
    A1_2.eq_arena_new_step = L3_2
    A1_2.eq_arena_old_step = L7_2
    L9_2 = L4_2.league
    if L9_2 == L6_2 then
      L9_2 = L4_2.league_rank
      if L5_2 == L9_2 then
        goto lbl_71
      end
    end
    L10_2 = A2_2
    L9_2 = A2_2.emmit_event
    L11_2 = {}
    L11_2.name = "eq_arena_win"
    L11_2.old_rank = L5_2
    L11_2.old_league = L6_2
    L9_2(L10_2, L11_2)
    A1_2.eq_arena_change_level = true
    L9_2 = L4_2.league
    if L9_2 ~= L6_2 then
      A1_2.old_equality_arena_league = L6_2
      L9_2 = L4_2.league
      A1_2.new_equality_arena_league = L9_2
      L10_2 = A0_2
      L9_2 = A0_2.reset_pity_timer
      L11_2 = A2_2
      L9_2(L10_2, L11_2)
    end
  end
  ::lbl_71::
end

L7_1.on_win_battle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L1_2 = L1_2.win_mod
  L2_2 = A0_2.state
  L2_2 = L2_2.win_mod_count
  return L1_2, L2_2
end

L7_1.get_win_mod = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.step
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L3_2 = L1_1.eq_arena_map
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L1_2]
  return L2_2, L3_2
end

L7_1.get_step = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = 1
  L3_2 = A0_2
  L2_2 = A0_2.get_win_mod
  L2_2, L3_2 = L2_2(L3_2)
  if 0 < L3_2 then
    L1_2 = L1_2 * L2_2
    L4_2 = A0_2.state
    L5_2 = A0_2.state
    L5_2 = L5_2.win_mod_count
    L5_2 = L5_2 - 1
    L4_2.win_mod_count = L5_2
  end
  return L1_2
end

L7_1.aply_win_mod = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_league
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 == 1
  return L2_2
end

L7_1.in_hight_league = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_step
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = {}
  end
  L3_2 = L3_2.league
  if not L3_2 then
    L3_2 = 0
  end
  return L3_2
end

L7_1.get_current_league = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.rating
  return L1_2
end

L7_1.get_current_rating = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.state
  L2_2.rating = 0
  L2_2 = A0_2.state
  L2_2.daily_reset_at = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.in_hight_league
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_battle_id
    L2_2 = L2_2(L3_2)
    if L2_2 ~= 0 then
      L3_2 = math
      L3_2 = L3_2.ceil
      L4_2 = A0_2.battle
      L4_2 = L4_2.win_rating
      L5_2 = A0_2.battle
      L5_2 = L5_2.loose_rating
      L4_2 = L4_2 - L5_2
      L4_2 = L4_2 * 0.5
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2.battle
      L5_2 = math
      L5_2 = L5_2.abs
      L6_2 = L3_2
      L5_2 = L5_2(L6_2)
      L4_2.win_rating = L5_2
      L4_2 = A0_2.battle
      L4_2.loose_rating = 0
    else
      L3_2 = A0_2.battle
      L3_2.win_rating = 0
      L3_2 = A0_2.battle
      L3_2.loose_rating = 0
    end
  end
end

L7_1.on_daily_reset = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L1_1.eq_arena_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L4_2 = L3_2.daily_top_rewards
    if L4_2 then
      goto lbl_10
    end
  end
  L4_2 = nil
  ::lbl_10::
  if L4_2 then
    L5_2 = 1
    L6_2 = L4_2.list
    L6_2 = #L6_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L4_2.list
      L9_2 = L9_2[L8_2]
      L10_2 = L9_2.place_from
      if A2_2 >= L10_2 then
        L10_2 = L9_2.place_to
        if L10_2 then
          L10_2 = L9_2.place_to
          if not (A2_2 <= L10_2) then
            goto lbl_30
          end
        end
        L10_2 = L9_2.rewards
        return L10_2
      end
      ::lbl_30::
    end
  end
end

L7_1.get_daily_rewards = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L1_1.eq_arena_settings
  L3_2 = L3_2.season_top_reward_places
  if A2_2 > L3_2 then
    return
  end
  L4_2 = L1_1.eq_arena_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = L4_2.top_rewards
  end
  if L5_2 then
    L6_2 = 1
    L7_2 = L5_2.list
    L7_2 = #L7_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = L5_2.list
      L10_2 = L10_2[L9_2]
      L11_2 = L10_2.place_from
      if A2_2 >= L11_2 then
        L11_2 = L10_2.place_to
        if L11_2 then
          L11_2 = L10_2.place_to
          if not (A2_2 <= L11_2) then
            goto lbl_32
          end
        end
        L11_2 = L10_2.rewards
        return L11_2
      end
      ::lbl_32::
    end
  end
end

L7_1.get_season_rewards = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_league
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_season_heroes
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.eq_arena_leagues
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = L1_1.units
  L5_2 = L5_2.by_id
  L6_2 = A1_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L0_1.is_element_in_table
  L7_2 = L3_2
  L8_2 = A1_2.id
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    A1_2.is_season = true
  end
  L6_2 = A1_2.is_season
  if not L6_2 then
    L6_2 = L4_2.legend_avail
    if not L6_2 then
      L6_2 = L5_1.is_premium
      L7_2 = A1_2.id
      L6_2 = L6_2(L7_2)
      if L6_2 then
        A1_2.is_locked = true
        A1_2.is_legend_locked = true
      end
    end
  end
  L6_2 = A1_2.is_season
  if not L6_2 then
    L6_2 = L4_2.max_h_arena
    if L6_2 then
      L6_2 = L5_2.get_level
      L7_2 = L4_2.max_h_arena
      if L6_2 > L7_2 then
        A1_2.is_locked = true
      end
    end
  end
  L6_2 = L4_2.max_h_level
  if L6_2 then
    L6_2 = A1_2.level
    L7_2 = L4_2.max_h_level
    if L6_2 > L7_2 then
      L6_2 = nil
      L7_2 = L5_2.unit_type
      L8_2 = L2_1.unit_type
      L8_2 = L8_2.pet
      if L7_2 == L8_2 then
        L6_2 = L3_1
      else
        L6_2 = L4_1
      end
      L7_2 = L6_2.get_ideal
      L8_2 = A1_2.id
      L9_2 = L4_2.max_h_level
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L4_2.max_h_level
      A1_2.level = L8_2
      L8_2 = nil
      L9_2 = A1_2.rank
      L10_2 = L7_2.rank
      if L9_2 > L10_2 then
        L9_2 = L7_2.rank
        A1_2.rank = L9_2
        L8_2 = true
      end
      L9_2 = ipairs
      L10_2 = A1_2.skills
      if not L10_2 then
        L10_2 = {}
      end
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L7_2.skills
        if not L14_2 then
          L14_2 = {}
        end
        L14_2 = L14_2[L12_2]
        if not L14_2 then
          L14_2 = 1
        end
        if L13_2 > L14_2 then
          L15_2 = A1_2.skills
          L15_2[L12_2] = L14_2
        end
      end
      if L8_2 then
        L9_2 = L7_2.equip
        if not L9_2 then
          L9_2 = {}
        end
        A1_2.equip = L9_2
      else
        L9_2 = ipairs
        L10_2 = A1_2.equip
        if not L10_2 then
          L10_2 = {}
        end
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L13_2.id
          if L14_2 then
            L14_2 = L13_2.id
            if 0 < L14_2 then
              L14_2 = L1_1.items
              L14_2 = L14_2.by_id
              L15_2 = L13_2.id
              L14_2 = L14_2[L15_2]
              if L14_2 then
                L15_2 = L14_2.level
                L16_2 = A1_2.level
                if not (L15_2 > L16_2) then
                  goto lbl_127
                end
              end
              L13_2.id = 0
              L13_2.level = 0
            end
          end
          ::lbl_127::
        end
      end
    end
  end
  L6_2 = L4_2.skin_avail
  if not L6_2 then
    A1_2.skins = nil
  end
  L6_2 = L4_2.rune_avail
  if not L6_2 then
    A1_2.runes = nil
  else
    L6_2 = {}
    L7_2 = L5_2.rune_tree_def
    if L7_2 then
      L7_2 = L5_2.rune_tree_def
      L7_2 = L7_2.tree
      if L7_2 then
        goto lbl_147
      end
    end
    L7_2 = nil
    ::lbl_147::
    L8_2 = pairs
    L9_2 = A1_2.runes
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      if 0 < L12_2 then
        L13_2 = string
        L13_2 = L13_2.match
        L14_2 = L11_2
        L15_2 = "^(%d+)_rune_(%d+)"
        L13_2, L14_2 = L13_2(L14_2, L15_2)
        L15_2 = tonumber
        L16_2 = L13_2
        L15_2 = L15_2(L16_2)
        if L15_2 and L7_2 then
          L16_2 = L7_2.by_slot_id
          L16_2 = L16_2[L15_2]
          if L16_2 then
            L17_2 = L16_2.unit_rank
            L18_2 = A1_2.rank
            if L17_2 <= L18_2 then
              L6_2[L11_2] = L12_2
            end
          end
        end
      end
    end
    A1_2.runes = L6_2
  end
  L6_2 = L4_2.paragon_avail
  if not L6_2 then
    A1_2.paragon = nil
  end
  L6_2 = L4_2.potential_avail
  if not L6_2 then
    A1_2.potential = 0
  end
end

L7_1.path_unit_proto = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L1_1.eq_arena_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.eq_arena_seasons
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.from
    if A0_2 >= L7_2 then
      L1_2 = L6_2.id
      break
    end
  end
  return L1_2
end

L7_1.get_last_season_id = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L4_2 = L4_2(L5_2)
  L5_2 = L7_1.get_last_season_id
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  if L4_2 ~= L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[equality_arena] not active at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = L1_1.eq_arena_pass
  L7_2 = L7_2.by_donate_id
  L7_2 = L7_2[L6_2]
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = ipairs
  L9_2 = L7_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L2_1.extra_reward_type
    L14_2 = L14_2.gems
    if L13_2 == L14_2 then
      L13_2 = L12_2.amount
      if 0 < L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = {}
        L16_2 = L2_1.extra_reward_type
        L16_2 = L16_2.gems
        L15_2.type = L16_2
        L16_2 = A1_2.ds
        L16_2 = L16_2.user
        L17_2 = L16_2
        L16_2 = L16_2.get_vip_bonus_gems
        L18_2 = L12_2.amount
        L16_2 = L16_2(L17_2, L18_2)
        L15_2.amount = L16_2
        L13_2(L14_2, L15_2)
    end
    else
      L13_2 = L12_2.type
      L14_2 = L2_1.extra_reward_type
      L14_2 = L14_2.arena_attack
      if L13_2 == L14_2 then
        L14_2 = A2_2
        L13_2 = A2_2.add_item
        L15_2 = A1_2
        L16_2 = L12_2
        L17_2 = {}
        L13_2(L14_2, L15_2, L16_2, L17_2)
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

L7_1.do_purchase = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L4_2 = L4_2(L5_2)
  L5_2 = L7_1.get_last_season_id
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  if L4_2 ~= L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[equality_arena] not active at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = A1_2.ds
  L7_2 = L7_2.actions
  L7_2 = L7_2.equality_arena
  L7_2 = L7_2.pack_hero_id
  L8_2 = L1_1.units
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L7_2]
  if not L8_2 then
    return
  end
  L9_2 = 0
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L1_1.eq_arena_packs
  L12_2 = L12_2.by_id_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = ipairs
    L17_2 = L15_2.packs
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      L21_2 = L20_2.donate_id
      if L6_2 == L21_2 then
        L21_2 = L20_2.stone
        L9_2 = L21_2 or L9_2
        if not L21_2 then
          L9_2 = 0
        end
        L21_2 = L20_2.attack
        L10_2 = L21_2 or L10_2
        if not L21_2 then
          L10_2 = 0
        end
      end
    end
  end
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = A2_2.rewards
  L13_2 = {}
  L14_2 = L8_2.soul_stone_id
  L13_2.id = L14_2
  L14_2 = L2_1.reward_type
  L14_2 = L14_2.item
  L13_2.type = L14_2
  L13_2.amount = L9_2
  L11_2(L12_2, L13_2)
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = A2_2.rewards
  L13_2 = {}
  L14_2 = L2_1.reward_type
  L14_2 = L14_2.arena_attack
  L13_2.type = L14_2
  L13_2.amount = L10_2
  L11_2(L12_2, L13_2)
end

L7_1.do_pack_purchase = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L7_1.get_last_season_id
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if not (L2_2 and L4_2) or L2_2 ~= L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = L1_1.eq_arena_settings
  L6_2 = L6_2.pass_donate_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L7_2 = L1_1.eq_arena_settings
  L7_2 = L7_2.advanced_pass_donate_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.last_purchased_at
  if 0 < L5_2 then
    L7_2 = L3_2.from
  end
  L7_2 = L5_2 >= L7_2
  return L7_2
end

L7_1.has_pass = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L1_1.eq_arena_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L1_1.eq_arena_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L7_1.get_donate_list = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2 = L2_2(L3_2)
  L3_2 = L7_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not (L2_2 and L3_2) or L2_2 ~= L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L4_2.current_season
    if L5_2 then
      L5_2 = L4_2.current_season
      L5_2 = L5_2.id
      if L5_2 == L3_2 then
        L6_2 = A0_2
        L5_2 = A0_2.get_donate_list
        L5_2 = L5_2(L6_2)
        L6_2 = ipairs
        L7_2 = L5_2
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = A0_2.root
          L11_2 = L11_2.donate
          L11_2 = L11_2[L10_2]
          L11_2 = L11_2.last_purchased_at
          L12_2 = 0 < L11_2
          if L12_2 then
            return L10_2
          end
        end
      end
    end
  end
  L5_2 = nil
  return L5_2
end

L7_1.get_pass = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L7_1.get_last_season_id
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L3_2 and L2_2 == L4_2 then
    L5_2 = L1_1.eq_arena_settings
    L5_2 = L5_2.pass_donate_id
    L6_2 = A0_2.root
    L6_2 = L6_2.donate
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.last_purchased_at
    L7_2 = 0 < L6_2
    return L7_2
  end
  L5_2 = false
  return L5_2
end

L7_1.have_common_pass = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2 = L2_2(L3_2)
  L3_2 = L7_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 == L3_2
  return L4_2
end

L7_1.is_active = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L6_2 = A0_2
  L5_2 = A0_2.is_active
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_current_rating
    L5_2 = L5_2(L6_2)
    if 0 < L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.get_active_season
      L6_2, L7_2 = L6_2(L7_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A1_2
      L10_2 = {}
      L10_2.name = "eq_arena.season"
      L11_2 = L7_2.to
      L10_2.time = L11_2
      L10_2.config = A3_2
      L8_2(L9_2, L10_2)
      L8_2 = L7_2.from
      L9_2 = L1_1.eq_arena_settings
      L9_2 = L9_2.reset_daily
      if L9_2 then
        L9_2 = L1_1.eq_arena_settings
        L9_2 = L9_2.reset_time
        L11_2 = A4_2
        L10_2 = A4_2.get_begin_of_the_day
        L12_2 = L9_2
        L13_2 = A2_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        if L8_2 >= L10_2 then
          L10_2 = L10_2 + 86400
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2
        L13_2 = {}
        L13_2.name = "eq_arena.daily"
        L14_2 = L10_2 + 86400
        L13_2.time = L14_2
        L13_2.config = A3_2
        L11_2(L12_2, L13_2)
      else
        L9_2 = L1_1.eq_arena_settings
        L9_2 = L9_2.reset_interval
        L10_2 = A2_2 - L8_2
        L11_2 = math
        L11_2 = L11_2.fmod
        L12_2 = L10_2
        L13_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L9_2 - L11_2
        L13_2 = A2_2 + L12_2
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = A1_2
        L16_2 = {}
        L16_2.name = "eq_arena.daily"
        L16_2.time = L13_2
        L16_2.config = A3_2
        L14_2(L15_2, L16_2)
      end
    end
  end
end

L7_1.schedule_notifications = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A0_2
  while 0 < L2_2 do
    L4_2 = A1_2
    L3_2 = A1_2.random
    L5_2 = 1
    L6_2 = #A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L8_1
    L5_2 = A0_2
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
    L2_2 = L2_2 - 1
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_league
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.eq_arena_pity
  L3_2 = L3_2.by_league_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.state
  L4_2.pity_a = 0
  L4_2 = A0_2.state
  L4_2.pity_battle = 0
  if L3_2 then
    L4_2 = L3_2.pity_avail
    if L4_2 then
      L4_2 = {}
      L5_2 = 1
      L6_2 = L3_2.battle_count
      L7_2 = 1
      for L8_2 = L5_2, L6_2, L7_2 do
        L9_2 = L3_2.pity_aply
        if L8_2 <= L9_2 then
          L9_2 = 1
          if L9_2 then
            goto lbl_27
          end
        end
        L9_2 = 0
        ::lbl_27::
        L4_2[L8_2] = L9_2
      end
      L5_2 = L9_1
      L6_2 = L4_2
      L7_2 = A1_2.rand
      L5_2(L6_2, L7_2)
      L5_2 = A0_2.state
      L6_2 = table
      L6_2 = L6_2.concat
      L7_2 = L4_2
      L8_2 = ";"
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.pity_a = L6_2
    end
  end
end

L7_1.reset_pity_timer = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_league
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.eq_arena_pity
  L2_2 = L2_2.by_league_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.pity_avail
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = {}
  L4_2 = A0_2.state
  L4_2 = L4_2.pity_a
  L5_2 = type
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 == "number" and L4_2 == 0 then
    L5_2 = false
    return L5_2
  else
    L5_2 = string
    L5_2 = L5_2.gmatch
    L6_2 = L4_2
    L7_2 = "([^;]+)"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = tonumber
      L12_2 = L8_2
      L11_2, L12_2 = L11_2(L12_2)
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L5_2 = A0_2.state
  L5_2 = L5_2.pity_battle
  L5_2 = L5_2 + 1
  L6_2 = L3_2[L5_2]
  L6_2 = L6_2 == 1
  return L6_2
end

L7_1.need_pity = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.state
  L1_2 = L1_2.pity_battle
  L1_2 = L1_2 + 1
  L3_2 = A0_2
  L2_2 = A0_2.get_current_league
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.eq_arena_pity
  L3_2 = L3_2.by_league_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L1_2 = 0
  else
    L4_2 = L3_2.battle_count
    if L4_2 then
      L4_2 = L3_2.battle_count
      if L1_2 >= L4_2 then
        L1_2 = 0
      end
    end
  end
  L4_2 = A0_2.state
  L4_2.pity_battle = L1_2
end

L7_1.aply_pity = L10_1
return L7_1
