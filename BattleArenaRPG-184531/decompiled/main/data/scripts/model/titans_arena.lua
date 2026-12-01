local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L4_1 = "model.titan"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.action_trophy_road_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.endless_bank_model"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.rune_utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()
L10_1 = pairs
L11_1 = L6_1
L10_1, L11_1, L12_1 = L10_1(L11_1)
for L13_1, L14_1 in L10_1, L11_1, L12_1 do
  L9_1[L13_1] = L14_1
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2.state
  L4_2.season_id = A1_2
  L4_2 = A0_2.state
  L4_2.rating = 0
  L4_2 = A0_2.state
  L4_2.max_rating = 0
  L5_2 = A0_2
  L4_2 = A0_2.update_souls_time
  L6_2 = A2_2
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L1_1.titans_arena_leagues
  L4_2 = L4_2.by_id_sorted
  L5_2 = L1_1.titans_arena_leagues
  L5_2 = L5_2.by_id_sorted
  L5_2 = #L5_2
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.state
  L6_2 = L4_2.id
  L5_2.league = L6_2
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
  L5_2 = A0_2.state
  L5_2.rewarded_league = 0
  L5_2 = L1_1.titans_arena_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L6_2 = A2_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.set_titans_arena_attack
  L8_2 = L1_1.titans_arena_settings
  L8_2 = L8_2.max_attacks
  L9_2 = L5_2.from
  if not L9_2 then
    L9_2 = A2_2.exec_time
  end
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.trophy_road
  L6_2.scores = 0
  L6_2 = A0_2.trophy_road
  L6_2.trophy_rewards = 0
  L6_2 = A0_2.trophy_road
  L6_2.endless_chest_taken = 0
  L6_2 = A3_2.dnt_show_spent
  if not L6_2 then
    L6_2 = {}
  end
  A3_2.dnt_show_spent = L6_2
  L6_2 = A3_2.dnt_show_spent
  L6_2.titans_arena_road_progress = true
  L6_2 = L1_1.titans_arena_settings
  L6_2 = L6_2.daily_reset_time
  L8_2 = A2_2
  L7_2 = A2_2.get_begin_of_the_day
  L9_2 = L6_2
  L10_2 = A2_2.exec_time
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.update_daily_reward
  L10_2 = A2_2
  L11_2 = A2_2.exec_time
  L11_2 = L7_2 <= L11_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2
  L8_2 = A0_2.set_team
  L10_2 = A2_2
  L11_2 = A3_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L5_2.start_titans_restart
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.restart_start_titans
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.send_start_attacks
  L10_2 = A2_2
  L11_2 = L5_2
  L8_2(L9_2, L10_2, L11_2)
end

L9_1.on_event_start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.start_titans
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.restart
    L6_2 = A1_2.exec_time
    L4_2(L5_2, L6_2)
  end
end

L9_1.restart_start_titans = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L1_1.titans_arena_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = {}
  L5_2 = L3_2.titans
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = L5_1
    L6_2 = L3_2.from
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.generate_season_units
    L8_2 = L5_2
    L9_2 = A2_2
    L10_2 = L3_2.from
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L4_2 = L6_2
  else
    L5_2 = ipairs
    L6_2 = L3_2.titans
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
  L5_2.season_units = L6_2
  L5_2 = {}
  L6_2 = L3_2.bonuses
  L6_2 = L6_2[1]
  if not L6_2 then
    L6_2 = L5_1
    L7_2 = L3_2.from
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L8_2 = ipairs
    L9_2 = L1_1.titans_arena_buffs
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

L9_1.set_season_data = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L1_1.titans_arena_season_units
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
  L8_2 = L4_1.get_legend_titans_list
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
    L9_2 = L4_1.get_unic_titans_list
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
      L26_2 = L1_1._titans_by_league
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
      L1_3 = L4_1.is_premium
      L2_3 = A0_3.id
      L1_3 = L1_3(L2_3)
      L1_3 = L4_1.is_unit_active
      L2_3 = A0_3
      L3_3 = A3_2
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L1_3 = L4_1.is_drop_unlocked
        L2_3 = A0_3.id
        L3_3 = A3_2
        L1_3 = not L1_3 and L1_3
      end
      return L1_3
    end
    
    L20_2(L21_2, L22_2)
    L20_2 = L17_2[1]
    if L20_2 then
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
  end
  return L4_2
end

L9_1.generate_season_units = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.state
  L2_2 = L2_2.season_units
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

L9_1.get_season_units = L10_1

function L10_1(A0_2)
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

L9_1.get_season_bonuses = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.squad
  L3_2 = L3_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[1]
  if not L4_2 then
    L4_2 = {}
    L5_2 = {}
    L6_2 = pairs
    L7_2 = A1_2.ds
    L7_2 = L7_2.titans
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2.id
      L11_2(L12_2, L13_2)
    end
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = L4_2
    L6_2(L7_2)
    L6_2 = A1_2.rand
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = 5
    L9_2 = #L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = 1
    L9_2 = L7_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = L6_2
      L12_2 = L6_2.random
      L14_2 = 1
      L15_2 = #L4_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L4_2[L12_2]
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L5_2
      L16_2 = {}
      L16_2.id = L13_2
      L17_2 = L2_1.unit_type
      L17_2 = L17_2.titan
      L16_2.type = L17_2
      L14_2(L15_2, L16_2)
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L4_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
    end
    L8_2 = L5_2[1]
    if L8_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.squad
      L8_2 = L8_2.titans_arena
      L9_2 = L8_2
      L8_2 = L8_2.set
      L10_2 = L5_2
      L11_2 = A2_2.throw
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L9_1.set_team = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.season_id
  L2_2.last_season_id = L3_2
  L2_2 = A0_2.state
  L2_2.season_id = 0
  L2_2 = A0_2.state
  L2_2.rating = 0
  L2_2 = A0_2.state
  L2_2.max_rating = 0
end

L9_1.on_event_complete = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.season_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.titans_arena_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L1_2 or L3_2
  if not L2_2 or not L1_2 then
    L3_2 = nil
  end
  L4_2 = L2_2
  return L3_2, L4_2
end

L9_1.get_active_season = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.on_spend_attacks = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.has_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L1_1.titans_arena_settings
    L2_2 = L2_2.pass_battle_road_progress
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = L1_1.titans_arena_settings
  L2_2 = L2_2.battle_road_progress
  ::lbl_12::
  L4_2 = A0_2
  L3_2 = A0_2.add_scores
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  return L2_2
end

L9_1.add_battle_road_progress = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L6_2 = A0_2
  L5_2 = A0_2.clear_battle
  L5_2(L6_2)
  L5_2 = A0_2.battle
  L5_2.battle_id = A1_2
  L5_2 = A0_2.battle
  L5_2.start_at = A2_2
  if A4_2 ~= "bot" then
    L6_2 = A0_2
    L5_2 = A0_2.add_last_opponents
    L7_2 = A4_2
    L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.aply_pity
  L5_2(L6_2)
end

L9_1.on_battle_start = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.get_last_opponents = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1.titans_arena_settings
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

L9_1.add_last_opponents = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2.battle_id = 0
  L1_2 = A0_2.battle
  L1_2.start_at = 0
end

L9_1.clear_battle = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.battle
  L2_2 = L2_2.battle_id
  return L1_2(L2_2)
end

L9_1.get_battle_id = L10_1

function L10_1(A0_2, A1_2, A2_2)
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
          L8_2 = A0_2
          L7_2 = A0_2.add_battle_road_progress
          L9_2 = L4_2
          L7_2(L8_2, L9_2)
        end
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.clear_battle
    L7_2(L8_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.need_update_souls_road
    L6_2 = A1_2.exec_time
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.update_souls_time
      L6_2 = A1_2
      L7_2 = nil
      L4_2(L5_2, L6_2, L7_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.check_daily_reward
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L9_1.process_login = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_league
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_current_rating
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.titans_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L6_2 = L5_2.loose_rating
  L6_2 = L4_2 - L6_2
  if L6_2 < 0 then
    L6_2 = 0
  end
  L7_2 = A0_2.state
  L7_2.rating = L6_2
  L7_2 = L1_1.titans_arena_leagues
  L7_2 = L7_2.by_id
  L8_2 = L3_2 + 1
  L7_2 = L7_2[L8_2]
  if L7_2 then
    L8_2 = L5_2.rating
    L9_2 = L1_1.titans_arena_settings
    L9_2 = L9_2.downgrade_rating
    L8_2 = L8_2 - L9_2
    if L6_2 < L8_2 then
      A1_2.titans_arena_change_level = true
      A1_2.old_titans_arena_league = L3_2
      L8_2 = L3_2 + 1
      A1_2.new_titans_arena_league = L8_2
      L8_2 = A0_2.state
      L9_2 = L3_2 + 1
      L8_2.league = L9_2
    end
  end
end

L9_1.on_loose_battle = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_league
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_current_rating
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.titans_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L6_2 = L5_2.win_raiting
  L6_2 = L4_2 + L6_2
  L7_2 = A0_2.state
  L7_2.rating = L6_2
  L8_2 = A1_2
  L7_2 = A1_2.emmit_quest_event
  L9_2 = "raise_titans_arena_rating"
  L10_2 = {}
  L11_2 = L6_2 - L4_2
  L10_2.count = L11_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2
  L7_2 = A1_2.emmit_quest_event
  L9_2 = "win_titans_arena_battle"
  L10_2 = {}
  L10_2.count = 1
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.state
  L7_2 = L7_2.max_rating
  if L6_2 > L7_2 then
    L7_2 = A0_2.state
    L7_2.max_rating = L6_2
  end
  L7_2 = L1_1.titans_arena_leagues
  L7_2 = L7_2.by_id
  L8_2 = L3_2 - 1
  L7_2 = L7_2[L8_2]
  if L7_2 then
    L8_2 = L7_2.rating
    if L6_2 >= L8_2 then
      A1_2.titans_arena_change_level = true
      A1_2.old_titans_arena_league = L3_2
      L8_2 = L3_2 - 1
      A1_2.new_titans_arena_league = L8_2
      L8_2 = A0_2.state
      L9_2 = L3_2 - 1
      L8_2.league = L9_2
    end
  end
end

L9_1.on_win_battle = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.league
  return L1_2
end

L9_1.get_current_league = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.rating
  return L1_2
end

L9_1.get_current_rating = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.max_rating
  return L1_2
end

L9_1.get_season_max_rating = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L1_1.titans_arena_settings
  L3_2 = L3_2.season_top_reward_places
  if A2_2 > L3_2 then
    return
  end
  L4_2 = L1_1.titans_arena_seasons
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

L9_1.get_season_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_league
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_season_units
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.titans_arena_leagues
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = L0_1.is_element_in_table
  L6_2 = L3_2
  L7_2 = A1_2.id
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    A1_2.is_season = true
  end
  L5_2 = L4_2.max_h_level
  if L5_2 then
    L5_2 = A1_2.level
    L6_2 = L4_2.max_h_level
    if L5_2 > L6_2 then
      L5_2 = L3_1.get_ideal
      L6_2 = A1_2.id
      L7_2 = L4_2.max_h_level
      L8_2 = L4_2.max_h_level
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = L5_2.level
      A1_2.level = L6_2
      L6_2 = nil
      L7_2 = A1_2.rank
      L8_2 = L5_2.rank
      if L7_2 > L8_2 then
        L7_2 = L5_2.rank
        A1_2.rank = L7_2
        L6_2 = true
      end
      L7_2 = ipairs
      L8_2 = A1_2.skills
      if not L8_2 then
        L8_2 = {}
      end
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = A1_2.level
        if not L12_2 then
          L12_2 = 1
        end
        if L11_2 > L12_2 then
          L13_2 = A1_2.skills
          L13_2[L10_2] = L12_2
        end
      end
      if L6_2 then
        L7_2 = L5_2.equip
        if not L7_2 then
          L7_2 = {}
        end
        A1_2.equip = L7_2
      else
        L7_2 = ipairs
        L8_2 = A1_2.equip
        if not L8_2 then
          L8_2 = {}
        end
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.id
          if L12_2 then
            L12_2 = L11_2.id
            if 0 < L12_2 then
              L12_2 = L1_1.titans_items
              L12_2 = L12_2.by_id
              L13_2 = L11_2.id
              L12_2 = L12_2[L13_2]
              if L12_2 then
                L13_2 = L12_2.level
                L14_2 = A1_2.level
                if not (L13_2 > L14_2) then
                  goto lbl_88
                end
              end
              L11_2.id = 0
              L11_2.level = 0
              goto lbl_94
              ::lbl_88::
              L13_2 = math
              L13_2 = L13_2.min
              L14_2 = L11_2.level
              L15_2 = A1_2.level
              L13_2 = L13_2(L14_2, L15_2)
              L11_2.level = L13_2
            end
          end
          ::lbl_94::
        end
      end
    end
  end
  L5_2 = L4_2.equip_avail
  if not L5_2 then
    L5_2 = {}
    A1_2.equip = L5_2
  end
  L5_2 = L4_2.rune_avail
  if not L5_2 then
    A1_2.runes = nil
  else
    L5_2 = L1_1.units
    L5_2 = L5_2.by_id
    L6_2 = A1_2.id
    L5_2 = L5_2[L6_2]
    L6_2 = {}
    L7_2 = L5_2.rune_tree_def
    if L7_2 then
      L7_2 = L5_2.rune_tree_def
      L7_2 = L7_2.tree
      if L7_2 then
        goto lbl_119
      end
    end
    L7_2 = nil
    ::lbl_119::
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
end

L9_1.path_unit_proto = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_max_rating
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.titans_arena_leagues
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2.rating
  if L4_2 then
    L4_2 = L3_2.rating
    if not (L2_2 < L4_2) then
      goto lbl_17
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_17::
  L5_2 = A0_2
  L4_2 = A0_2.league_reward_is_taken
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.rewards
  if L4_2 then
    L4_2 = L3_2.rewards
    L4_2 = L4_2[1]
    if L4_2 then
      goto lbl_33
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_33::
  L4_2 = true
  return L4_2
end

L9_1.league_reward_is_available = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.state
  L2_2 = L2_2.rewarded_league
  if L2_2 == 0 then
    L2_2 = A0_2.state
    L2_2.rewarded_league = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.state
    L5_2 = L5_2.rewarded_league
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    L3_2 = A0_2.state
    L3_2.rewarded_league = L2_2
  end
end

L9_1.set_rewarded_league = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.state
  L2_2 = L2_2.rewarded_league
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.state
  L4_2 = L4_2.rewarded_league
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.league_reward_is_taken = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L1_1.titans_arena_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.titans_arena_seasons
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

L9_1.get_last_season_id = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1.get_last_season_id
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  if L4_2 ~= L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[titans_arena] not active at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L8_2 = A0_2
  L7_2 = A0_2.get_full_pass_rewards
  L9_2 = A3_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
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
      L14_2 = L14_2.titan_soul_stone_rnd
      if L13_2 == L14_2 then
        L13_2 = L12_2.variants
        if not L13_2 then
          L13_2 = 1
        end
        L14_2 = {}
        L14_2.variants = L13_2
        L15_2 = L12_2.amount
        L15_2 = L15_2 / L13_2
        L14_2.amount = L15_2
        L15_2 = L4_1.drop_titan_soul_stone_rnd
        L16_2 = A1_2
        L17_2 = L14_2
        L18_2 = {}
        L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
        L17_2 = ipairs
        L18_2 = L15_2
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L23_2 = A0_2
          L22_2 = A0_2.add_titan_stone
          L24_2 = A1_2
          L25_2 = A2_2
          L26_2 = L21_2
          L27_2 = L16_2
          L22_2(L23_2, L24_2, L25_2, L26_2, L27_2)
        end
      else
        L13_2 = L12_2.type
        L14_2 = L2_1.extra_reward_type
        L14_2 = L14_2.titans_arena_attack
        if L13_2 == L14_2 then
          L14_2 = A2_2
          L13_2 = A2_2.add_item
          L15_2 = A1_2
          L16_2 = L12_2
          L17_2 = {}
          L13_2(L14_2, L15_2, L16_2, L17_2)
        else
          L13_2 = L12_2.type
          L14_2 = L2_1.extra_reward_type
          L14_2 = L14_2.titans_rune_rnd
          if L13_2 ~= L14_2 then
            L13_2 = L12_2.type
            L14_2 = L2_1.extra_reward_type
            L14_2 = L14_2.rune_rnd
            if L13_2 ~= L14_2 then
              goto lbl_116
            end
          end
          L14_2 = A0_2
          L13_2 = A0_2.collect_random_runes
          L15_2 = A1_2
          L16_2 = L12_2
          L17_2 = A2_2
          L18_2 = L12_2.type
          L19_2 = L2_1.extra_reward_type
          L19_2 = L19_2.titans_rune_rnd
          L18_2 = L18_2 == L19_2
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
          goto lbl_121
          ::lbl_116::
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A2_2.rewards
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
    ::lbl_121::
  end
  L8_2 = A2_2.chests
  if L8_2 then
    L8_2 = ipairs
    L9_2 = A2_2.chests
    L9_2 = L9_2[1]
    L9_2 = L9_2.rewards
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
end

L9_1.do_purchase = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A3_2.id
  L6_2 = L1_1
  L7_2 = L6_2
  L6_2 = L6_2.get_titan_with_stone
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.titans
  L8_2 = L6_2.id
  L7_2 = L7_2[L8_2]
  L8_2 = A1_2.ds
  L8_2 = L8_2.inventory
  L9_2 = L8_2
  L8_2 = L8_2.get_titan_drop
  L10_2 = L6_2.id
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L1_1.titans_evolve_levels
  L9_2 = L9_2.by_id
  L10_2 = L6_2.initial_stars
  if not L10_2 then
    L10_2 = 1
  end
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.summon_fragments
  L11_2 = L7_2
  L10_2 = L7_2.is_unlocked
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 or 0 < L8_2
  if L10_2 then
    L11_2 = A2_2.chests
    if not L11_2 then
      L11_2 = {}
      A2_2.chests = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.chests
      L13_2 = {}
      L13_2.type = "heroes"
      L13_2.level = A4_2
      L13_2.mechanics = "titans_arena_pass"
      L14_2 = {}
      L15_2 = A3_2
      L14_2[1] = L15_2
      L13_2.rewards = L14_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.chests
      L12_2 = L12_2[1]
      L12_2 = L12_2.rewards
      L13_2 = A3_2
      L11_2(L12_2, L13_2)
    end
  else
    L11_2 = A2_2.add_stat_resources
    L12_2 = A2_2.add_stat_resources
    L12_2 = L12_2.soul_stone
    if not L12_2 then
      L12_2 = 0
    end
    L12_2 = L12_2 + L9_2
    L11_2.soul_stone = L12_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = {}
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.titan
    L13_2.type = L14_2
    L14_2 = L6_2.id
    L13_2.id = L14_2
    L13_2.amount = 1
    L11_2(L12_2, L13_2)
    L11_2 = A3_2.amount
    L11_2 = L11_2 - L9_2
    if 0 < L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = {}
      L15_2 = L2_1.reward_type
      L15_2 = L15_2.item
      L14_2.type = L15_2
      L14_2.id = L5_2
      L14_2.amount = L11_2
      L12_2(L13_2, L14_2)
    end
  end
end

L9_1.add_titan_stone = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1.get_last_season_id
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  if L4_2 ~= L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[titans_arena] not active at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = A1_2.ds
  L7_2 = L7_2.actions
  L7_2 = L7_2.titans_arena
  L7_2 = L7_2.pack_unit_id
  L8_2 = L1_1.units
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L7_2]
  if not L8_2 then
    return
  end
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = L1_1.titans_arena_packs
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = ipairs
    L16_2 = L14_2.packs
    L16_2 = L16_2.by_id_sorted
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.donate_id
      if L6_2 == L20_2 then
        L20_2 = L19_2.stone
        L9_2 = L20_2 or L9_2
        if not L20_2 then
          L9_2 = 0
        end
        break
      end
    end
  end
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A2_2.rewards
  L12_2 = {}
  L13_2 = L8_2.soul_stone_id
  L12_2.id = L13_2
  L13_2 = L2_1.reward_type
  L13_2 = L13_2.item
  L12_2.type = L13_2
  L12_2.amount = L9_2
  L10_2(L11_2, L12_2)
end

L9_1.do_pack_purchase = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L1_1.titans_arena_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L9_1.get_pass_donate_id = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L1_1.titans_arena_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L9_1.get_advanced_pass_donate_id = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L1_1.titans_arena_settings
  L1_2 = L1_2.legend_pass_donate_id
  return L1_2
end

L9_1.get_legend_pass_donate_id = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_active_def
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 then
    L4_2 = L3_2.from
    if A1_2 >= L4_2 then
      L4_2 = L3_2.to
      if A1_2 <= L4_2 then
        return L3_2
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L9_1.get_active_at_time_season = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_at_time_season
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L6_2 = A0_2
  L5_2 = A0_2.get_pass_donate_id
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L7_2 = A0_2
  L6_2 = A0_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L8_2 = A0_2
  L7_2 = A0_2.get_legend_pass_donate_id
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.last_purchased_at
  L7_2 = 0 < L4_2
  L8_2 = 0 < L5_2
  L9_2 = 0 < L6_2
  L11_2 = A0_2
  L10_2 = A0_2.has_full_pass
  L12_2 = L3_2.from
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2 or L11_2
  L11_2 = L8_2 or L11_2
  L11_2 = L9_2 or L11_2
  if not L7_2 and not L8_2 and not L9_2 then
    L11_2 = L10_2
  end
  L12_2 = nil
  if A2_2 then
    L14_2 = A0_2
    L13_2 = A0_2.get_legend_pass_donate_id
    L13_2 = L13_2(L14_2)
    if A2_2 == L13_2 then
      L12_2 = L9_2 or L12_2
      if not L9_2 then
        L12_2 = L10_2
      end
    else
      L14_2 = A0_2
      L13_2 = A0_2.get_advanced_pass_donate_id
      L13_2 = L13_2(L14_2)
      if A2_2 == L13_2 then
        L12_2 = L10_2 or L12_2
        L12_2 = L9_2 or L12_2
        if not L10_2 and not L9_2 then
          L12_2 = L8_2
        end
      else
        L14_2 = A0_2
        L13_2 = A0_2.get_pass_donate_id
        L13_2 = L13_2(L14_2)
        if A2_2 == L13_2 then
          L12_2 = L11_2
        end
      end
    end
  else
    L12_2 = L11_2
  end
  L13_2 = L12_2
  L14_2 = L11_2
  return L13_2, L14_2
end

L9_1.has_pass = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = L1_1.titans_arena_settings
  L2_2 = L2_2.all_pass_donate_id_cheap
  L3_2 = L1_1.titans_arena_settings
  L3_2 = L3_2.all_pass_donate_id_mid
  L4_2 = L1_1.titans_arena_settings
  L4_2 = L4_2.all_pass_donate_id_full
  L5_2 = L1_1.titans_arena_settings
  L5_2 = L5_2.legend_pass_donate_id
  L6_2 = L1_1.titans_arena_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L1_1.titans_arena_settings
  L7_2 = L7_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  return L1_2
end

L9_1.get_donate_list = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2 = L2_2(L3_2)
  L3_2 = L9_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not (L2_2 and L3_2) or L2_2 ~= L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_arena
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

L9_1.get_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_all_passes
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 or L4_2
  L4_2 = L2_2 or L4_2
  if not L3_2 and L2_2 then
    L4_2 = L1_1.titans_arena_settings
    L4_2 = L4_2.legend_pass_donate_id
    L4_2 = L2_2 == L4_2
  end
  return L4_2
end

L9_1.has_legend_donate_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L1_1.titans_arena_settings
    L3_2 = L3_2.advanced_pass_donate_id
    L3_2 = L2_2 == L3_2
  end
  return L3_2
end

L9_1.has_advance_donate_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not L2_2
  L3_2 = not L3_2
  return L3_2
end

L9_1.have_common_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.souls_road
  L3_2 = A0_2.souls_road
  L3_2 = L3_2.souls
  L3_2 = L3_2 + A1_2
  L2_2.souls = L3_2
end

L9_1.add_souls = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.souls_road
  L1_2 = L1_2.souls
  return L1_2
end

L9_1.get_souls = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_souls_road
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.road
    L2_2 = L2_2.by_id_sorted
    L2_2 = #L2_2
    L3_2 = L1_2.road
    L3_2 = L3_2.by_id_sorted
    L3_2 = L3_2[L2_2]
    L4_2 = L3_2.progress_target
    return L4_2
  end
  L2_2 = 0
  return L2_2
end

L9_1.get_max_souls = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.souls_road
  L3_2.rewards = 0
  L3_2 = A0_2.souls_road
  L3_2.souls = 0
  L3_2 = A0_2.souls_road
  L3_2 = L3_2.reset_at
  if A2_2 then
    L4_2 = L1_1.titans_arena_seasons
    L4_2 = L4_2.by_id
    L4_2 = L4_2[A2_2]
    L3_2 = L4_2.from
  end
  L4_2 = L1_1.titans_arena_settings
  L4_2 = L4_2.souls_timer
  L5_2 = A1_2.exec_time
  L5_2 = L5_2 - L3_2
  L6_2 = L5_2 / L4_2
  L7_2 = math
  L7_2 = L7_2.modf
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 + 1
  L8_2 = A0_2.souls_road
  L9_2 = L7_2 * L4_2
  L9_2 = L3_2 + L9_2
  L8_2.reset_at = L9_2
  L8_2 = A0_2.souls_road
  L8_2 = L8_2.road_variant
  L9_2 = {}
  L10_2 = ipairs
  L11_2 = L1_1.titans_arena_souls_roads
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.id
    if L15_2 ~= L8_2 then
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L9_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  L10_2 = L9_2[1]
  if not L10_2 then
    L10_2 = L1_1.titans_arena_souls_roads
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L8_2]
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L9_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L10_2 = L5_1
  L11_2 = A0_2.souls_road
  L11_2 = L11_2.reset_at
  L10_2 = L10_2(L11_2)
  L12_2 = L10_2
  L11_2 = L10_2.random_element
  L13_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.souls_road
  L13_2 = L11_2.id
  L12_2.road_variant = L13_2
end

L9_1.update_souls_time = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.souls_road
  L2_2 = L2_2.reset_at
  L2_2 = A1_2 > L2_2
  return L2_2
end

L9_1.need_update_souls_road = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.souls_road
  L1_2 = L1_2.road_variant
  L2_2 = L1_1.titans_arena_souls_roads
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  return L2_2
end

L9_1.get_souls_road = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.souls_road
  L2_2 = L2_2.rewards
  if L2_2 == 0 then
    L2_2 = A0_2.souls_road
    L2_2.rewards = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.souls_road
    L5_2 = L5_2.rewards
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    L3_2 = A0_2.souls_road
    L3_2.rewards = L2_2
  end
end

L9_1.set_souls_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.souls_road
  L2_2 = L2_2.rewards
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.souls_road
  L4_2 = L4_2.rewards
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.souls_reward_is_taken = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "not_active"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.need_update_souls_road
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = false
    L4_2 = "need_update"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.souls_reward_is_taken
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = false
    L4_2 = "is_taken"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_souls_road
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.road
    L4_2 = L4_2[A1_2]
    if L4_2 then
      goto lbl_34
    end
  end
  L4_2 = nil
  ::lbl_34::
  if L4_2 then
    L5_2 = L4_2.progress_target
    L6_2 = A0_2.souls_road
    L6_2 = L6_2.souls
    L5_2 = L5_2 <= L6_2
    L6_2 = "not_ready"
    return L5_2, L6_2
  end
  L5_2 = false
  L6_2 = "error"
  return L5_2, L6_2
end

L9_1.is_souls_reward_available = L10_1
L10_1 = 86400

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.exec_time
  if A2_2 then
    L4_2 = L10_1
    L3_2 = L3_2 + L4_2
  end
  L4_2 = L1_1.titans_arena_settings
  L4_2 = L4_2.daily_reset_time
  L6_2 = A1_2
  L5_2 = A1_2.get_begin_of_the_day
  L7_2 = L4_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.daily_reward
  L6_2.next_reward_at = L5_2
end

L9_1.update_daily_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_daily_update
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L9_1.daily_reward_is_ready = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_league
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.titans_daily_rewards
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.rewards
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L1_2
  return L3_2, L4_2
end

L9_1.get_daily_reward = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.daily_reward
  L1_2 = L1_2.next_reward_at
  return L1_2
end

L9_1.get_daily_update = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L2_2 = A0_2.daily_reward_is_ready
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_daily_reward
    L4_2 = A1_2
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
    L3_2 = A0_2
    L2_2 = A0_2.get_current_rating
    L2_2 = L2_2(L3_2)
    if 0 < L2_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_daily_reward
      L3_2, L4_2 = L3_2(L4_2)
      L6_2 = A0_2
      L5_2 = A0_2.get_active_season
      L5_2, L6_2 = L5_2(L6_2)
      L7_2 = {}
      L8_2 = L2_1.mail_type
      L8_2 = L8_2.default
      L7_2.type = L8_2
      L8_2 = {}
      L8_2.button = "take"
      L8_2.mechanics = "titans_arena_mail"
      L8_2.mechanics_k1 = L4_2
      L8_2.league_num = L4_2
      L8_2.is_action = "titans_arena"
      L8_2.season_id = L5_2
      L7_2.text_params = L8_2
      L7_2.title = "titans_arena_daily_mail.title"
      L7_2.text = "titans_arena_daily_mail.text"
      L7_2.accept_action = "get_mail_reward"
      L9_2 = A0_2
      L8_2 = A0_2.get_daily_update
      L8_2 = L8_2(L9_2)
      L7_2.remove_at = L8_2
      L8_2 = {}
      L7_2.rewards = L8_2
      L8_2 = ipairs
      L9_2 = L3_2.by_num_sorted
      if not L9_2 then
        L9_2 = {}
      end
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L7_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
      L8_2 = A1_2.ds
      L8_2 = L8_2.inbox
      L9_2 = L8_2
      L8_2 = L8_2.add_mail
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
end

L9_1.check_daily_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2 = L2_2(L3_2)
  L3_2 = L9_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 or L4_2
  L4_2 = L2_2 and L2_2 == L3_2
  return L4_2
end

L9_1.is_active = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.is_active
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_active_season
    L5_2, L6_2 = L5_2(L6_2)
    if L6_2 then
      L7_2 = L6_2.to
      if A2_2 < L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A1_2
        L9_2 = {}
        L9_2.name = "titans_arena_season_end"
        L10_2 = L6_2.to
        L9_2.time = L10_2
        L9_2.config = A3_2
        L7_2(L8_2, L9_2)
      end
    end
    if L5_2 then
      L7_2 = L1_1.titans_arena_seasons
      L7_2 = L7_2.by_id
      L8_2 = L5_2 + 1
      L7_2 = L7_2[L8_2]
      if L7_2 then
        L8_2 = L7_2.from
        if A2_2 < L8_2 then
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = A1_2
          L10_2 = {}
          L10_2.name = "titans_arena_season_start"
          L11_2 = L7_2.from
          L10_2.time = L11_2
          L10_2.config = A3_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  else
    L5_2 = A4_2.ds
    L5_2 = L5_2.actions
    L5_2 = L5_2.titans_arena
    L6_2 = L5_2
    L5_2 = L5_2.get_info
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.start_at
    if L6_2 then
      L6_2 = L5_2.start_at
      if A2_2 < L6_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A1_2
        L8_2 = {}
        L8_2.name = "titans_arena_season_start"
        L9_2 = L5_2.start_at
        L8_2.time = L9_2
        L8_2.config = A3_2
        L6_2(L7_2, L8_2)
      end
    end
  end
end

L9_1.schedule_notifications = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A0_2
  while 0 < L2_2 do
    L4_2 = A1_2
    L3_2 = A1_2.random
    L5_2 = 1
    L6_2 = #A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L11_1
    L5_2 = A0_2
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
    L2_2 = L2_2 - 1
  end
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_league
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.titans_arena_pity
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
      L5_2 = L12_1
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

L9_1.reset_pity_timer = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_league
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.titans_arena_pity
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

L9_1.need_pity = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.state
  L1_2 = L1_2.pity_battle
  L1_2 = L1_2 + 1
  L3_2 = A0_2
  L2_2 = A0_2.get_current_league
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.titans_arena_pity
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

L9_1.aply_pity = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.titans_arena_settings
  L3_2 = L3_2.start_mail_attacks
  if not L3_2 then
    L3_2 = 0
  end
  if 0 < L3_2 then
    L4_2 = {}
    L5_2 = L2_1.mail_type
    L5_2 = L5_2.default
    L4_2.type = L5_2
    L4_2.title = "titans_arena.mail_attacks_title"
    L4_2.text = "titans_arena.mail_attacks_text"
    L4_2.accept_action = "get_mail_reward"
    L5_2 = A1_2.exec_time
    L4_2.created_at = L5_2
    L5_2 = A2_2.to
    L4_2.remove_at = L5_2
    L5_2 = {}
    L6_2 = {}
    L7_2 = L2_1.reward_type
    L7_2 = L7_2.titans_arena_attack
    L6_2.type = L7_2
    L6_2.id = 0
    L6_2.amount = L3_2
    L5_2[1] = L6_2
    L4_2.rewards = L5_2
    L5_2 = {}
    L5_2.is_action = "titans_arena"
    L6_2 = A2_2.id
    L5_2.season_id = L6_2
    L4_2.text_params = L5_2
    L5_2 = A1_2.ds
    L5_2 = L5_2.inbox
    L6_2 = L5_2
    L5_2 = L5_2.add_mail
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L9_1.send_start_attacks = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.trophy_road
  L1_2 = L1_2.scores
  return L1_2
end

L9_1.get_current_progress = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_season
  L1_2, L2_2 = L1_2(L2_2)
  return L2_2
end

L9_1.get_season_def = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.trophy_road
  L3_2 = A0_2.trophy_road
  L3_2 = L3_2.scores
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 + L4_2
  L2_2.scores = L3_2
end

L9_1.add_scores = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "titans_arena"
  return L1_2
end

L9_1.get_event_name = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "titans_arena_road"
  return L1_2
end

L9_1.get_trophy_road_mechanic = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = "trophy_road"
  L2_2 = "trophy_rewards"
  return L1_2, L2_2
end

L9_1.get_trophy_road_field = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_season
  return L1_2(L2_2)
end

L9_1.get_last_active_def = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    L4_2 = "season not active"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = false
  L5_2 = "no road"
  do return L4_2, L5_2 end
  ::lbl_19::
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    L5_2 = L4_2.reward_type
    L6_2 = L2_1.reward_type
    L6_2 = L6_2.titans_arena_attack
    if L5_2 == L6_2 then
      L5_2 = false
      L6_2 = "event reward"
      return L5_2, L6_2
    else
      L5_2 = L4_2.reward_type
      L6_2 = L2_1.reward_type
      L6_2 = L6_2.he_coins
      if L5_2 == L6_2 then
        L5_2 = false
        L6_2 = "event reward"
        return L5_2, L6_2
      end
    end
  end
  L4_2 = true
  return L4_2
end

L9_1.is_trophy_available_after_end = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.trophy_road
  L1_2 = L1_2.endless_chest_taken
  return L1_2
end

L9_1.get_current_progress_bank = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    L4_2 = L2_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.progress_target
    L5_2 = L4_2
    L7_2 = A0_2
    L6_2 = A0_2.get_current_progress
    L8_2 = A1_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    return L5_2, L6_2, L7_2, L8_2
  end
end

L9_1.get_endless_bank_progress = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2
  L4_2 = A0_2.get_endless_bank_progress
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 <= L4_2 then
    L6_2 = A2_2.throw
    L7_2 = "not enough scores"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_pass
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A2_2.throw
    L8_2 = "does not have pass"
    L7_2(L8_2)
  end
  L7_2 = L7_1
  L8_2 = L7_2
  L7_2 = L7_2.get_chest_price
  L9_2 = A3_2
  L10_2 = A0_2.trophy_road
  L10_2 = L10_2.endless_chest_taken
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_1
  L9_2 = L8_2
  L8_2 = L8_2.get_progress_endless_bank
  L10_2 = A3_2
  L11_2 = A0_2.trophy_road
  L11_2 = L11_2.endless_chest_taken
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L5_2 - L4_2
  L9_2 = L9_2 - L8_2
  if L7_2 <= L9_2 then
    L10_2 = A2_2.chests
    if not L10_2 then
      L10_2 = {}
    end
    A2_2.chests = L10_2
    L10_2 = A2_2.rewards
    if not L10_2 then
      L10_2 = {}
    end
    A2_2.rewards = L10_2
    L10_2 = A2_2.chests_rewards
    if not L10_2 then
      L10_2 = {}
    end
    A2_2.chests_rewards = L10_2
    L10_2 = A0_2.trophy_road
    L11_2 = A0_2.trophy_road
    L11_2 = L11_2.endless_chest_taken
    L11_2 = L11_2 + 1
    L10_2.endless_chest_taken = L11_2
    L10_2 = 1
    L12_2 = A0_2
    L11_2 = A0_2.has_legend_donate_pass
    L13_2 = A1_2.exec_time
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = L1_1.titans_arena_settings
      L10_2 = L11_2.legend_pass_endless_bank_multiplier
    else
      L12_2 = A0_2
      L11_2 = A0_2.has_advance_donate_pass
      L13_2 = A1_2.exec_time
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L11_2 = L1_1.titans_arena_settings
        L10_2 = L11_2.advanced_pass_endless_bank_multiplier
      end
    end
    L11_2 = A3_2.type
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.titan_soul_stone_rnd
    if L11_2 == L12_2 then
      L11_2 = L4_1.drop_titan_soul_stone_rnd
      L12_2 = A1_2
      L13_2 = {}
      L14_2 = A3_2.amount
      L14_2 = L14_2 * L10_2
      L13_2.amount = L14_2
      L14_2 = A2_2.chests_rewards
      L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.chests
      L15_2 = {}
      L15_2.type = "heroes"
      L15_2.level = L12_2
      L15_2.mechanics = "endless_bank"
      L15_2.rewards = L11_2
      L13_2(L14_2, L15_2)
    end
    L11_2 = ipairs
    L12_2 = A2_2.chests_rewards
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A2_2
      L16_2 = A2_2.add_item
      L18_2 = A1_2
      L19_2 = L15_2
      L20_2 = {}
      L16_2(L17_2, L18_2, L19_2, L20_2)
    end
  end
end

L9_1.take_endless_bank_reward = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_endless_bank_progress
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L1_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.titan_arena
    L6_2 = L7_1
    L7_2 = L6_2
    L6_2 = L6_2.get_progress_endless_bank
    L8_2 = L5_2
    L9_2 = A0_2.trophy_road
    L9_2 = L9_2.endless_chest_taken
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L7_1
    L8_2 = L7_2
    L7_2 = L7_2.get_chest_price
    L9_2 = L5_2
    L10_2 = A0_2.trophy_road
    L10_2 = L10_2.endless_chest_taken
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2 - L3_2
    L8_2 = L8_2 - L6_2
    if L7_2 <= L8_2 then
      L9_2 = math
      L9_2 = L9_2.floor
      L10_2 = L8_2 / L7_2
      L9_2 = L9_2(L10_2)
      L10_2 = true
      L11_2 = L9_2
      return L10_2, L11_2
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.endless_bank_ready = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = A2_2 or L4_2
  L4_2 = 0 < L3_2 and A2_2 and A2_2 < L3_2
  return L4_2
end

L9_1.has_certain_donate_pass = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.has_certain_donate_pass
      L5_2 = L1_1.titans_arena_settings
      L5_2 = L5_2.pass_donate_id
      L6_2 = L2_2.start_at
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.has_certain_donate_pass
      L6_2 = L1_1.titans_arena_settings
      L6_2 = L6_2.advanced_pass_donate_id
      L7_2 = L2_2.start_at
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.has_certain_donate_pass
      L7_2 = L1_1.titans_arena_settings
      L7_2 = L7_2.legend_pass_donate_id
      L8_2 = L2_2.start_at
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A0_2
      L6_2 = A0_2.has_full_pass
      L8_2 = L2_2.start_at
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L5_2 or L7_2
      if not (L3_2 and L4_2) or not L5_2 then
        L7_2 = L6_2
      end
      return L7_2
  end
  else
    L3_2 = false
    return L3_2
  end
end

L9_1.has_all_passes = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_full_pass
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      goto lbl_14
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_14::
  L3_2 = true
  return L3_2
end

L9_1.is_single_pass_available = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = {}
  L4_2 = L1_1.titans_arena_settings
  L4_2 = L4_2.all_pass_donate_id_mid
  L5_2 = L1_1.titans_arena_settings
  L5_2 = L5_2.all_pass_donate_id_cheap
  L6_2 = L1_1.titans_arena_settings
  L6_2 = L6_2.all_pass_donate_id_full
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.has_certain_donate_pass
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.has_full_pass = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L1_1.titans_arena_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = L2_2.start_at
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L1_1.titans_arena_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L2_2.start_at
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L1_1.titans_arena_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = L2_2.start_at
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L3_2 and not L4_2 and not L5_2 then
    L6_2 = L1_1.titans_arena_settings
    L6_2 = L6_2.all_pass_donate_id_full
    return L6_2
  elseif not L3_2 and not L4_2 and L5_2 then
    L6_2 = L1_1.titans_arena_settings
    L6_2 = L6_2.all_pass_donate_id_cheap
    return L6_2
  elseif (not (not L3_2 or L4_2) or not L3_2 and L4_2) and not L5_2 then
    L6_2 = L1_1.titans_arena_settings
    L6_2 = L6_2.all_pass_donate_id_mid
    return L6_2
  else
    L6_2 = nil
    return L6_2
  end
end

L9_1.get_full_reward_price_id = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L1_1.titans_arena_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L1_1.titans_arena_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L1_1.titans_arena_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = false
  L7_2 = L1_1.titans_arena_settings
  L7_2 = L7_2.pass_donate_id
  if A1_2 == L7_2 then
    L6_2 = L4_2 or L6_2
    if L4_2 then
      L6_2 = L5_2
    end
  else
    L7_2 = L1_1.titans_arena_settings
    L7_2 = L7_2.advanced_pass_donate_id
    if A1_2 == L7_2 then
      L6_2 = L3_2 or L6_2
      if L3_2 then
        L6_2 = L5_2
      end
    else
      L7_2 = L1_1.titans_arena_settings
      L7_2 = L7_2.legend_pass_donate_id
      L6_2 = L3_2 or L6_2
      if A1_2 == L7_2 and L3_2 then
        L6_2 = L4_2
      end
    end
  end
  return L6_2
end

L9_1.is_last_pass_purchase = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.tag
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = L8_1.get_titans_rnd_runes
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A2_2.amount
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      goto lbl_18
    end
  end
  L6_2 = L8_1.get_rnd_runes
  L7_2 = A1_2
  L8_2 = L5_2
  L9_2 = A2_2.amount
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  ::lbl_18::
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A3_2.rewards
    L14_2 = {}
    if A4_2 then
      L15_2 = L2_1.reward_type
      L15_2 = L15_2.titans_rune
      if L15_2 then
        goto lbl_34
      end
    end
    L15_2 = L2_1.reward_type
    L15_2 = L15_2.rune
    ::lbl_34::
    L14_2.type = L15_2
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L14_2.level = 1
    L15_2 = L11_2.amount
    L14_2.amount = L15_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = L8_1.register_rnd_runes
  L8_2 = A3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L9_1.collect_random_runes = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = {}
  L4_2 = {}
  L3_2.rewards = L4_2
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L4_2.current_season
    if L5_2 then
      L5_2 = L4_2.current_season
      L5_2 = L5_2.pass
      if L5_2 then
        L5_2 = L1_1.titans_arena_settings
        L5_2 = L5_2.all_pass_donate_id_full
        if A2_2 ~= L5_2 then
          L5_2 = L1_1.titans_arena_settings
          L5_2 = L5_2.all_pass_donate_id_cheap
          if A2_2 ~= L5_2 then
            L5_2 = L1_1.titans_arena_settings
            L5_2 = L5_2.all_pass_donate_id_mid
            if A2_2 ~= L5_2 then
              L6_2 = A0_2
              L5_2 = A0_2.is_last_pass_purchase
              L7_2 = A2_2
              L8_2 = L4_2.start_at
              L5_2 = L5_2(L6_2, L7_2, L8_2)
              if not L5_2 then
                goto lbl_98
              end
            end
          end
        end
        L5_2 = ipairs
        L6_2 = {}
        L7_2 = L1_1.titans_arena_settings
        L7_2 = L7_2.pass_donate_id
        L8_2 = L1_1.titans_arena_settings
        L8_2 = L8_2.advanced_pass_donate_id
        L9_2 = L1_1.titans_arena_settings
        L9_2 = L9_2.legend_pass_donate_id
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L6_2[3] = L9_2
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L11_2 = A0_2
          L10_2 = A0_2.has_certain_donate_pass
          L12_2 = L9_2
          L13_2 = L4_2.start_at
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          if not L10_2 then
            L10_2 = L4_2.current_season
            L10_2 = L10_2.pass
            L10_2 = L10_2.list
            L10_2 = L10_2.by_donate_id
            L10_2 = L10_2[L9_2]
            L11_2 = ipairs
            L12_2 = L10_2.rewards
            if not L12_2 then
              L12_2 = {}
            end
            L11_2, L12_2, L13_2 = L11_2(L12_2)
            for L14_2, L15_2 in L11_2, L12_2, L13_2 do
              L16_2 = table
              L16_2 = L16_2.insert
              L17_2 = L3_2.rewards
              L18_2 = L15_2
              L16_2(L17_2, L18_2)
            end
          end
        end
        L5_2 = L4_2.current_season
        L5_2 = L5_2.pass
        L5_2 = L5_2.list
        L5_2 = L5_2.by_donate_id
        L6_2 = L1_1.titans_arena_settings
        L6_2 = L6_2.all_pass_donate_id_full
        L5_2 = L5_2[L6_2]
        L6_2 = ipairs
        L7_2 = L5_2.rewards
        if not L7_2 then
          L7_2 = {}
        end
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2.rewards
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
        goto lbl_117
        ::lbl_98::
        L5_2 = L4_2.current_season
        L5_2 = L5_2.pass
        L5_2 = L5_2.list
        L5_2 = L5_2.by_donate_id
        L5_2 = L5_2[A2_2]
        L6_2 = ipairs
        L7_2 = L5_2.rewards
        if not L7_2 then
          L7_2 = {}
        end
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2.rewards
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  ::lbl_117::
  return L3_2
end

L9_1.get_full_pass_rewards = L13_1
return L9_1
