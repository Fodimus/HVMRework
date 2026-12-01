local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.rune_utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "titans"
  return L1_2(L2_2, L3_2)
end

L5_1.is_unlocked = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.state
  L3_2 = L3_2.last_season_id
  if L3_2 and not (A1_2 <= L3_2) then
    L4_2 = A1_2 - L3_2
    if not (1 < L4_2) then
      goto lbl_14
    end
  end
  L4_2 = A0_2.state
  L4_2.last_season_id = 0
  L4_2 = A0_2.state
  L4_2.last_league = 0
  ::lbl_14::
  L4_2 = A0_2.state
  L4_2.season_id = A1_2
  L4_2 = A0_2.state
  L6_2 = A0_2
  L5_2 = A0_2.get_season_league
  L7_2 = A2_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.team
  L7_2 = L7_2.level
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.league = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.set_season_data
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_units_reset
  L6_2 = A2_2
  L7_2 = A2_2.exec_time
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.state
  L4_2.trophy = 0
  L4_2 = A0_2.state
  L4_2.video_count = 0
  L5_2 = A0_2
  L4_2 = A0_2.reset_complexity_road
  L4_2(L5_2)
  L4_2 = L1_1.titans_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = A2_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.set_titan_attack
  L7_2 = L1_1.titans_settings
  L7_2 = L7_2.max_attacks
  L8_2 = L4_2.from
  if not L8_2 then
    L8_2 = A2_2.exec_time
  end
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.reset_enemies
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L5_1.on_event_start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = L1_1.titans_leagues
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level_from
    if A1_2 >= L7_2 then
      L7_2 = L6_2.level_to
      if L7_2 then
        L7_2 = L6_2.level_to
        if not (A1_2 <= L7_2) then
          goto lbl_20
        end
      end
      L7_2 = L6_2.id
      return L7_2
    end
    ::lbl_20::
  end
  L2_2 = nil
  return L2_2
end

L5_1.get_season_league = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.last_league
  return L1_2
end

L5_1.get_prev_league = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.last_season_id
  return L1_2
end

L5_1.get_prev_season = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L1_1.titans_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = {}
  L5_2 = 0
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L1_1.titans_settings
  L8_2 = L8_2.islands_use_buffs
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L6_2[L11_2] = true
  end
  L7_2 = ipairs
  L8_2 = L1_1.titans_map
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.group
    if L5_2 < L12_2 then
      L5_2 = L11_2.group
    end
  end
  L7_2 = L3_2.buffs
  L7_2 = L7_2[1]
  if not L7_2 then
    L7_2 = L3_1
    L8_2 = L3_2.from
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = ipairs
    L10_2 = L1_1.titans_team_buffs
    L10_2 = L10_2.by_id_sorted
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
    L9_2 = 1
    L10_2 = L5_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L6_2[L12_2]
      if L13_2 then
        L14_2 = L7_2
        L13_2 = L7_2.random
        L15_2 = 1
        L16_2 = #L8_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L14_2 = L8_2[L13_2]
        if L14_2 then
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L4_2
          L17_2 = L14_2.id
          L15_2(L16_2, L17_2)
          L15_2 = table
          L15_2 = L15_2.remove
          L16_2 = L8_2
          L17_2 = L13_2
          L15_2(L16_2, L17_2)
        else
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L4_2
          L17_2 = 0
          L15_2(L16_2, L17_2)
        end
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L4_2
        L15_2 = 0
        L13_2(L14_2, L15_2)
      end
    end
  else
    L7_2 = ipairs
    L8_2 = L3_2.buffs
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = A0_2.state
  L8_2 = table
  L8_2 = L8_2.concat
  L9_2 = L4_2
  L10_2 = ";"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.season_buffs = L8_2
  L7_2 = {}
  L8_2 = L3_2.debuffs
  L8_2 = L8_2[1]
  if not L8_2 then
    L8_2 = L3_1
    L9_2 = L3_2.from
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L10_2 = ipairs
    L11_2 = L1_1.titans_team_debuffs
    L11_2 = L11_2.by_id_sorted
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L9_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
    L10_2 = 1
    L11_2 = L5_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = L6_2[L13_2]
      if L14_2 then
        L15_2 = L8_2
        L14_2 = L8_2.random
        L16_2 = 1
        L17_2 = #L9_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L15_2 = L9_2[L14_2]
        if L15_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L7_2
          L18_2 = L15_2.id
          L16_2(L17_2, L18_2)
          L16_2 = table
          L16_2 = L16_2.remove
          L17_2 = L9_2
          L18_2 = L14_2
          L16_2(L17_2, L18_2)
        else
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L7_2
          L18_2 = 0
          L16_2(L17_2, L18_2)
        end
      else
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L7_2
        L16_2 = 0
        L14_2(L15_2, L16_2)
      end
    end
  else
    L8_2 = ipairs
    L9_2 = L3_2.debuffs
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = A0_2.state
  L9_2 = table
  L9_2 = L9_2.concat
  L10_2 = L7_2
  L11_2 = ";"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.season_debuffs = L9_2
end

L5_1.set_season_data = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = A0_2.state
  L4_2 = L4_2.season_buffs
  L5_2 = type
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 == "number" and L4_2 == 0 then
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
  L5_2 = L3_2[A1_2]
  if L5_2 and L5_2 ~= 0 then
    L6_2 = L1_1.titans_team_buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L7_2 = L6_2.arg
      L7_2 = L7_2[A2_2]
      if not L7_2 then
        L7_2 = L6_2.arg
        L8_2 = L6_2.arg
        L8_2 = #L8_2
        L7_2 = L7_2[L8_2]
      end
      L8_2 = L6_2
      L9_2 = L7_2
      return L8_2, L9_2
    end
  end
  L6_2 = nil
  L7_2 = nil
  return L6_2, L7_2
end

L5_1.get_season_buff = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = A0_2.state
  L4_2 = L4_2.season_debuffs
  L5_2 = type
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 == "number" and L4_2 == 0 then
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
  L5_2 = L3_2[A1_2]
  if L5_2 and L5_2 ~= 0 then
    L6_2 = L1_1.titans_team_debuffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L7_2 = L6_2.arg
      L7_2 = L7_2[A2_2]
      if not L7_2 then
        L7_2 = L6_2.arg
        L8_2 = L6_2.arg
        L8_2 = #L8_2
        L7_2 = L7_2[L8_2]
      end
      L8_2 = L6_2
      L9_2 = L7_2
      return L8_2, L9_2
    end
  end
  L6_2 = nil
  L7_2 = nil
  return L6_2, L7_2
end

L5_1.get_season_debuff = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = ipairs
  L3_2 = L1_1.titans_map
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.lock_all
    if L7_2 then
      L7_2 = L6_2.generate_info
      L7_2 = L7_2.waves
      if not L7_2 then
        L7_2 = 3
      end
      L8_2 = 1
      L9_2 = L2_1.titans_pve_complexity
      L9_2 = L9_2.expert
      L10_2 = 1
      for L11_2 = L8_2, L9_2, L10_2 do
        L12_2 = 1
        L13_2 = L7_2
        L14_2 = 1
        for L15_2 = L12_2, L13_2, L14_2 do
          L16_2 = L11_2
          L17_2 = "_"
          L18_2 = L6_2.id
          L19_2 = "_"
          L20_2 = L15_2
          L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
          L17_2 = A1_2.ds
          L18_2 = L17_2
          L17_2 = L17_2.remove_key
          L19_2 = "titans_pve_enemies_"
          L20_2 = tostring
          L21_2 = L16_2
          L20_2 = L20_2(L21_2)
          L19_2 = L19_2 .. L20_2
          L17_2(L18_2, L19_2)
        end
      end
    end
  end
end

L5_1.reset_enemies = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.season_id
  L2_2.last_season_id = L3_2
  L2_2 = A0_2.state
  L2_2.season_id = 0
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.league
  L2_2.last_league = L3_2
  L2_2 = A0_2.state
  L2_2.trophy = 0
end

L5_1.on_event_complete = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.trophy
  return L1_2(L2_2)
end

L5_1.get_trophy = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 - A1_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  L4_2 = A0_2.state
  L4_2.trophy = L3_2
end

L5_1.spend_trophy = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = tonumber
  L3_2 = A0_2.state
  L3_2 = L3_2.trophy
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.state
  L4_2 = L2_2 + A1_2
  L3_2.trophy = L4_2
end

L5_1.add_trophy = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.season_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.titans_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L1_2 or L3_2
  if not L2_2 or not L1_2 then
    L3_2 = nil
  end
  L4_2 = L2_2
  return L3_2, L4_2
end

L5_1.get_active_season = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  L6_2 = A0_2
  L5_2 = A0_2.clear_battle
  L5_2(L6_2)
  L5_2 = A0_2.battle
  L5_2.opponent_id = A1_2
  L5_2 = A0_2.battle
  L5_2.battle_id = A2_2
  L5_2 = A0_2.battle
  L5_2.start_at = A3_2
  L5_2 = A0_2.state
  L5_2.complexity = A4_2
end

L5_1.on_battle_start = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2.opponent_id = 0
  L1_2 = A0_2.battle
  L1_2.battle_id = 0
  L1_2 = A0_2.battle
  L1_2.start_at = 0
end

L5_1.clear_battle = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.battle
  L2_2 = L2_2.battle_id
  return L1_2(L2_2)
end

L5_1.get_battle_id = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_battle_id
  L3_2 = L3_2(L4_2)
  if L3_2 ~= 0 then
    L5_2 = A0_2
    L4_2 = A0_2.clear_battle
    L4_2(L5_2)
  end
end

L5_1.process_login = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A1_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.battle_time
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = A0_2.battle
  L6_2 = L6_2.opponent_id
  L7_2 = A0_2.state
  L7_2 = L7_2.complexity
  L8_2 = A2_2.ds
  L8_2 = L8_2.titans_pve_map
  L9_2 = L8_2
  L8_2 = L8_2.get
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L11_2 = L8_2
  L10_2 = L8_2.is_completed
  L12_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L10_2 = L2_1.titans_map_point_type
    L10_2 = L10_2._tostring
    L11_2 = L8_2.def
    L11_2 = L11_2.type
    L10_2 = L10_2[L11_2]
    L12_2 = A1_2
    L11_2 = A1_2.emmit_quest_event
    L13_2 = "event_titans_battle_win"
    L14_2 = {}
    L14_2.count = 1
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = A0_2
    L11_2 = A0_2.process_quests
    L13_2 = A2_2
    L14_2 = {}
    L14_2.name = "complete_titans_pve_battle"
    L14_2.amount = 1
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = A0_2
    L11_2 = A0_2.process_quests
    L13_2 = A2_2
    L14_2 = {}
    L15_2 = "win_titan_pve_"
    L16_2 = L10_2
    L15_2 = L15_2 .. L16_2
    L14_2.name = L15_2
    L14_2.amount = 1
    L11_2(L12_2, L13_2, L14_2)
    L9_2 = 1
  end
  L11_2 = A0_2
  L10_2 = A0_2.calc_scores
  L12_2 = L3_2
  L13_2 = L7_2
  L14_2 = L8_2
  L15_2 = A1_2.args
  L15_2 = L15_2.log
  L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L13_2 = L8_2
  L12_2 = L8_2.on_battle_win
  L14_2 = L7_2
  L15_2 = L3_2
  L16_2 = A1_2
  L12_2(L13_2, L14_2, L15_2, L16_2)
  L12_2 = {}
  L12_2.season_id = L4_2
  L14_2 = A0_2
  L13_2 = A0_2.get_current_league
  L13_2 = L13_2(L14_2)
  L12_2.league = L13_2
  L12_2.scores = L10_2
  L12_2.first_scores = L11_2
  L12_2.first_battle = L9_2
  A1_2.battle_result = L12_2
  L12_2 = L8_2.def
  L12_2 = L12_2.generate_info
  L12_2 = L12_2.waves
  if not L12_2 then
    L12_2 = 3
  end
  L13_2 = 1
  L14_2 = L12_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = L7_2
    L18_2 = "_"
    L19_2 = L6_2
    L20_2 = "_"
    L21_2 = L16_2
    L17_2 = L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
    L18_2 = A2_2.data_storage
    L19_2 = L18_2
    L18_2 = L18_2.remove_key
    L20_2 = "titans_pve_enemies_"
    L21_2 = tostring
    L22_2 = L17_2
    L21_2 = L21_2(L22_2)
    L20_2 = L20_2 .. L21_2
    L18_2(L19_2, L20_2)
  end
end

L5_1.on_win_battle = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = 0
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = A4_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L2_1.unit_type
    L13_2 = L13_2.hero
    if L12_2 ~= L13_2 then
      L12_2 = L11_2.type
      L13_2 = L2_1.unit_type
      L13_2 = L13_2.titan
      if L12_2 ~= L13_2 then
        goto lbl_22
      end
    end
    L5_2 = L5_2 + 1
    L12_2 = L11_2.is_dead
    if L12_2 then
      L6_2 = L6_2 + 1
    end
    ::lbl_22::
  end
  if 0 < L5_2 then
    L7_2 = L5_2 - L6_2
    L7_2 = L7_2 / L5_2
    if L7_2 then
      goto lbl_31
    end
  end
  L7_2 = 0
  ::lbl_31::
  L8_2 = A3_2.def
  L9_2 = L8_2.generate_info
  L10_2 = 0
  L12_2 = A3_2
  L11_2 = A3_2.is_completed
  L13_2 = A2_2
  L11_2 = L11_2(L12_2, L13_2)
  if not L11_2 then
    L11_2 = L9_2.complexity
    L11_2 = L11_2.by_id
    L11_2 = L11_2[A2_2]
    L11_2 = L11_2.first_points_bonus
    L10_2 = L11_2 or L10_2
    if not L11_2 then
      L10_2 = 0
    end
  end
  L11_2 = L9_2.complexity
  L11_2 = L11_2.by_id
  L11_2 = L11_2[A2_2]
  L12_2 = L11_2.points_min
  L13_2 = L11_2.points_max
  L14_2 = L1_1.titans_settings
  L14_2 = L14_2.battle_rating_speed
  L15_2 = A4_2.all_battle_time
  L14_2 = L14_2 * L15_2
  L14_2 = L14_2 * 0.01
  L15_2 = 1
  if A1_2 > L14_2 then
    L16_2 = A4_2.all_battle_time
    L16_2 = L16_2 - A1_2
    L15_2 = L16_2 / L14_2
  end
  L15_2 = L15_2 * L7_2
  L16_2 = math
  L16_2 = L16_2.floor
  L17_2 = L13_2 * L15_2
  L16_2 = L16_2(L17_2)
  L17_2 = math
  L17_2 = L17_2.max
  L18_2 = L16_2
  L19_2 = L12_2
  L17_2 = L17_2(L18_2, L19_2)
  L16_2 = L17_2 + L10_2
  L17_2 = L16_2
  L18_2 = L10_2
  return L17_2, L18_2
end

L5_1.calc_scores = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.league
  return L1_2
end

L5_1.get_current_league = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L1_1.titans_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.titans_seasons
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

L5_1.get_last_season_id = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.get_last_season_id
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  if L4_2 ~= L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[titans_pve] not active at: "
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
      L14_2 = L14_2.titan_attack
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
            goto lbl_84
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
        goto lbl_89
        ::lbl_84::
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
    ::lbl_89::
  end
end

L5_1.do_purchase = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L1_1.titans_settings
    L3_2 = L3_2.all_pass_donate_id_cheap
    if L2_2 ~= L3_2 then
      L3_2 = L1_1.titans_settings
      L3_2 = L3_2.all_pass_donate_id_mid
      if L2_2 ~= L3_2 then
        L3_2 = L1_1.titans_settings
        L3_2 = L3_2.all_pass_donate_id_full
        if L2_2 ~= L3_2 then
          L3_2 = L1_1.titans_settings
          L3_2 = L3_2.legend_pass_donate_id
          if L2_2 ~= L3_2 then
            goto lbl_29
          end
        end
      end
    end
    L3_2 = L1_1.titans_settings
    L3_2 = L3_2.legend_coins_mult
    do return L3_2 end
    goto lbl_40
    ::lbl_29::
    L3_2 = L1_1.titans_settings
    L3_2 = L3_2.advanced_pass_donate_id
    if L2_2 == L3_2 then
      L3_2 = L1_1.titans_settings
      L3_2 = L3_2.advanced_coins_mult
      return L3_2
    else
      L3_2 = L1_1.titans_settings
      L3_2 = L3_2.coins_mult
      return L3_2
    end
  end
  ::lbl_40::
end

L5_1.get_modifier = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.get_last_season_id
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  if L4_2 ~= L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[titans_pve] not active at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = ipairs
  L8_2 = L1_1.titan_attack_packs
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.donate_id
    if L12_2 == L6_2 then
      L12_2 = ipairs
      L13_2 = L11_2.variants
      L13_2 = L13_2.by_n_sorted
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = A2_2.rewards
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    end
  end
end

L5_1.do_purchase_attack_pack = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = require
  L5_2 = "model.titans.season_packs"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.actions
  L5_2 = L5_2.titans_pve
  L6_2 = L5_2
  L5_2 = L5_2.get_info
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[titans_season_packs] not active at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
    return
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_active_pack
  L8_2 = A1_2.ds
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[titans_season_packs] have not active pack at: "
    L9_2 = A3_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L7_2 = A2_2.args
  L7_2 = L7_2.product_id
  L8_2 = ipairs
  L9_2 = L6_2.sale_def
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.sale
    L13_2 = L13_2.donate_id
    if L13_2 == L7_2 then
      L14_2 = L4_2
      L13_2 = L4_2.collect_rewards
      L15_2 = A1_2
      L16_2 = A2_2
      L17_2 = A3_2
      L18_2 = L12_2
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
      break
    end
  end
end

L5_1.do_purchase_titan_packs = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_season
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L5_1.get_last_season_id
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  if not (L3_2 and L5_2) or L3_2 ~= L5_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L7_2 = L1_1.titans_settings
  L7_2 = L7_2.pass_donate_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.last_purchased_at
  L7_2 = A0_2.root
  L7_2 = L7_2.donate
  L8_2 = L1_1.titans_settings
  L8_2 = L8_2.advanced_pass_donate_id
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.last_purchased_at
  L8_2 = A0_2.root
  L8_2 = L8_2.donate
  L9_2 = L1_1.titans_settings
  L9_2 = L9_2.legend_pass_donate_id
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.last_purchased_at
  L9_2 = 0 < L6_2
  L10_2 = 0 < L7_2
  L11_2 = 0 < L8_2
  L13_2 = A0_2
  L12_2 = A0_2.has_full_pass
  L14_2 = L4_2.from
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L9_2 or L13_2
  L13_2 = L10_2 or L13_2
  L13_2 = L11_2 or L13_2
  if not L9_2 and not L10_2 and not L11_2 then
    L13_2 = L12_2
  end
  L14_2 = nil
  if A2_2 then
    L15_2 = L1_1.titans_settings
    L15_2 = L15_2.legend_pass_donate_id
    if A2_2 == L15_2 then
      L14_2 = L11_2 or L14_2
      if not L11_2 then
        L14_2 = L12_2
      end
    else
      L15_2 = L1_1.titans_settings
      L15_2 = L15_2.advanced_pass_donate_id
      if A2_2 == L15_2 then
        L14_2 = L12_2 or L14_2
        L14_2 = L11_2 or L14_2
        if not L12_2 and not L11_2 then
          L14_2 = L10_2
        end
      else
        L15_2 = L1_1.titans_settings
        L15_2 = L15_2.pass_donate_id
        if A2_2 == L15_2 then
          L14_2 = L13_2
        end
      end
    end
  else
    L14_2 = L13_2
  end
  L15_2 = L14_2
  L16_2 = L13_2
  return L15_2, L16_2
end

L5_1.has_pass = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = L1_1.titans_settings
  L2_2 = L2_2.all_pass_donate_id_cheap
  L3_2 = L1_1.titans_settings
  L3_2 = L3_2.all_pass_donate_id_mid
  L4_2 = L1_1.titans_settings
  L4_2 = L4_2.all_pass_donate_id_full
  L5_2 = L1_1.titans_settings
  L5_2 = L5_2.legend_pass_donate_id
  L6_2 = L1_1.titans_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L1_1.titans_settings
  L7_2 = L7_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  return L1_2
end

L5_1.get_donate_list = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not (L2_2 and L3_2) or L2_2 ~= L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_pve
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

L5_1.get_pass = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L5_1.get_last_season_id
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L3_2 and L2_2 == L4_2 then
    L5_2 = L1_1.titans_settings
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

L5_1.have_common_pass = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 == L3_2
  return L4_2
end

L5_1.is_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.titans_settings
  L2_2 = L2_2.unit_min_level
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = L1_1.titans_settings
    L2_2 = L2_2.unit_min_level
    L3_2 = L1_1.titans_settings
    L3_2 = L3_2.unit_min_level
    L3_2 = #L3_2
    L2_2 = L2_2[L3_2]
  end
  L3_2 = A0_2.level
  L3_2 = L2_2 <= L3_2
  return L3_2
end

L5_1.is_hero_available = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.titans_settings
  L2_2 = L2_2.titan_min_level
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = L1_1.titans_settings
    L2_2 = L2_2.titan_min_level
    L3_2 = L1_1.titans_settings
    L3_2 = L3_2.titan_min_level
    L3_2 = #L3_2
    L2_2 = L2_2[L3_2]
  end
  L3_2 = A0_2.level
  L3_2 = L2_2 <= L3_2
  return L3_2
end

L5_1.is_titan_available = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.exec_time
  L6_2 = A0_2
  L5_2 = A0_2.get_reset_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_active_season
  L6_2, L7_2 = L6_2(L7_2)
  if not L7_2 then
    return
  end
  L9_2 = A1_2
  L8_2 = A1_2.get_begin_of_local_day
  L10_2 = 0
  L11_2 = L4_2 + 86400
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  if L5_2 > L8_2 then
    L8_2 = L5_2
  end
  if not A3_2 then
    L10_2 = A0_2
    L9_2 = A0_2.need_reset
    L11_2 = L4_2
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      goto lbl_29
    end
  end
  L9_2 = A0_2.root
  L9_2 = L9_2.titans_pve_heroes
  L10_2 = L9_2
  L9_2 = L9_2.reset
  L9_2(L10_2)
  L9_2 = A0_2.units_state
  L9_2.resets = 0
  ::lbl_29::
  L9_2 = A0_2.units_state
  L9_2.next_resets_at = L8_2
end

L5_1.update_units_reset = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_reset_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L5_1.need_reset = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.units_state
  L1_2 = L1_2.next_resets_at
  return L1_2
end

L5_1.get_reset_time = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L1_1.pricing_system
    L5_2 = L5_2.by_times
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L6_2 = L5_2.titans_pve_reset
      if L6_2 then
        return L6_2
      end
    end
  end
end

L5_1.find_max_reset_price = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_resets
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.pricing_system
  L3_2 = L3_2.by_times
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.titans_pve_reset
    if L4_2 then
      goto lbl_14
    end
  end
  L4_2 = nil
  ::lbl_14::
  if not L4_2 then
    L5_2 = L5_1.find_max_reset_price
    L6_2 = L2_2 + 1
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L5_2 = L4_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L5_1.get_units_reset_cost = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = 0
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_reset_time
  L4_2 = L4_2(L5_2)
  if L3_2 > L4_2 then
    L5_2 = 0
    return L5_2
  end
  L5_2 = A0_2.units_state
  L5_2 = L5_2.resets
  return L5_2
end

L5_1.get_resets = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_resets
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.units_state
  L4_2 = L2_2 + 1
  L3_2.resets = L4_2
end

L5_1.add_units_resets = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans_pve_quests
  L5_2 = ipairs
  L6_2 = L1_1.titans_pve_quests
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.is_element_in_table
    L11_2 = L9_2.progress_type
    L12_2 = A2_2.name
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = L4_2
      L10_2 = L4_2.get
      L12_2 = L9_2.id
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = L10_2
      L11_2 = L10_2.add_progress
      L13_2 = A2_2.amount
      L11_2(L12_2, L13_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.bingo_titans_quests
  L6_2 = ipairs
  L7_2 = L1_1.bingo_titans_quests
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.progress_type
    L12_2 = A2_2.name
    if L11_2 == L12_2 then
      L12_2 = L5_2
      L11_2 = L5_2.get
      L13_2 = L10_2.id
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L11_2
      L12_2 = L11_2.add_progress
      L14_2 = A2_2.amount
      L12_2(L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L3_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.get_state
    L13_2 = A1_2.exec_time
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L2_1.quest_state
    L12_2 = L12_2.active
    if L11_2 == L12_2 then
      L13_2 = L10_2
      L12_2 = L10_2.get_progress_target
      L12_2 = L12_2(L13_2)
      L14_2 = L10_2
      L13_2 = L10_2.get_progress
      L13_2 = L13_2(L14_2)
      if L12_2 <= L13_2 then
        L13_2 = L2_1.quest_state
        L13_2 = L13_2.complete
        L10_2.state = L13_2
      end
    end
  end
end

L5_1.process_quests = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L1_1.titans_settings
  L4_2 = L4_2.season_top_reward_places
  if A2_2 > L4_2 then
    return
  end
  L5_2 = L1_1.titans_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.top_rewards
  end
  L7_2 = L6_2.leagues
  L7_2 = L7_2.by_league
  L7_2 = L7_2[A3_2]
  if L7_2 then
    L8_2 = 1
    L9_2 = L7_2.places
    L9_2 = #L9_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = L7_2.places
      L12_2 = L12_2[L11_2]
      L13_2 = L12_2.place_from
      if A2_2 >= L13_2 then
        L13_2 = L12_2.place_to
        if L13_2 then
          L13_2 = L12_2.place_to
          if not (A2_2 <= L13_2) then
            goto lbl_35
          end
        end
        L13_2 = L12_2.rewards
        return L13_2
      end
      ::lbl_35::
    end
  end
end

L5_1.get_season_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = A1_2.relic_tags
  if L3_2 then
    L3_2 = next
    L4_2 = A1_2.relic_tags
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.random_element
      L5_2 = A1_2.relic_tags
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
  end
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = "any"
  end
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A2_2.relic_skill
  if L5_2 then
    L5_2 = A2_2.top_relic
    L5_2 = L5_2.leagues
    L5_2 = L5_2[A3_2]
    if L5_2 then
      L6_2 = L5_2.rewards
      if L6_2 then
        L6_2 = L5_2.rewards
        L6_2 = L6_2[A4_2]
        if L6_2 then
          L7_2 = L6_2.relic_stars
          if L7_2 then
            L7_2 = L6_2.relic_stars
            if L7_2 ~= 0 then
              L7_2 = L6_2.relic_quality
              if L7_2 then
                L7_2 = L6_2.relic_quality
                if L7_2 ~= 0 then
                  L7_2 = L1_1
                  L8_2 = L7_2
                  L7_2 = L7_2.get_relic_def
                  L9_2 = A2_2.relic_skill
                  L10_2 = L6_2.relic_quality
                  L11_2 = L6_2.relic_stars
                  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
                  if L7_2 then
                    L8_2 = {}
                    L9_2 = L2_1.reward_type
                    L9_2 = L9_2.relic
                    L8_2.type = L9_2
                    L9_2 = L7_2.id
                    L8_2.id = L9_2
                    L9_2 = L6_1
                    L10_2 = A1_2.rand
                    L11_2 = L6_2
                    L9_2 = L9_2(L10_2, L11_2)
                    L8_2.tag = L9_2
                    L8_2.amount = 1
                    return L8_2
                  else
                    L8_2 = log
                    L8_2 = L8_2.error
                    L9_2 = "not found relic"
                    L8_2(L9_2)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

L5_1.get_relic = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.video_count
  L3_2 = L3_2 + A1_2
  L2_2.video_count = L3_2
  L2_2 = A0_2.state
  L2_2 = L2_2.video_count
  L4_2 = A0_2
  L3_2 = A0_2.get_def_video_views_count
  L3_2 = L3_2(L4_2)
  if L2_2 >= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.substrate_video_views_count
    L2_2(L3_2)
    L2_2 = true
    return L2_2
  end
end

L5_1.add_video_views_count = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.state
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = A0_2.state
  L3_2 = L3_2.video_count
  L5_2 = A0_2
  L4_2 = A0_2.get_def_video_views_count
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.video_count = L2_2
end

L5_1.substrate_video_views_count = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.video_count
  return L1_2
end

L5_1.get_video_views_count = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L1_1.titans_settings
  L1_2 = L1_2.video_ad_count
  return L1_2
end

L5_1.get_def_video_views_count = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.complexity_road
  L1_2.rewards_1 = 0
  L1_2 = A0_2.complexity_road
  L1_2.rewards_2 = 0
  L1_2 = A0_2.complexity_road
  L1_2.rewards_3 = 0
  L1_2 = A0_2.complexity_road
  L1_2.rewards_4 = 0
end

L5_1.reset_complexity_road = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 then
    L4_2 = L3_2.complexity_roads
    if L4_2 then
      L4_2 = L3_2.complexity_roads
      L4_2 = L4_2.list
      L4_2 = L4_2.by_complexity
      L4_2 = L4_2[A1_2]
      return L4_2
    end
  end
end

L5_1.get_complexity_road = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = A0_2.root
  L4_2 = L4_2.titans_pve_map
  L5_2 = ipairs
  L6_2 = L1_1.titans_map
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L2_2 = L2_2 + 1
    L11_2 = L4_2
    L10_2 = L4_2.get
    L12_2 = L9_2.id
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.is_completed
    L13_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L3_2 = L3_2 + 1
    end
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end

L5_1.get_complexity_progress = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.complexity_road
  L4_2 = "rewards_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  if L3_2 == 0 then
    L4_2 = A0_2.complexity_road
    L5_2 = "rewards_"
    L6_2 = A1_2
    L5_2 = L5_2 .. L6_2
    L4_2[L5_2] = A2_2
  else
    L4_2 = tostring
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    L5_2 = string
    L5_2 = L5_2.gmatch
    L6_2 = tostring
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    L7_2 = "([^;]+)"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = L4_2
      L10_2 = ";"
      L11_2 = L8_2
      L4_2 = L9_2 .. L10_2 .. L11_2
    end
    L5_2 = A0_2.complexity_road
    L6_2 = "rewards_"
    L7_2 = A1_2
    L6_2 = L6_2 .. L7_2
    L5_2[L6_2] = L4_2
  end
end

L5_1.set_complexity_reward = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.get_active_season
  L5_2 = L5_2(L6_2)
  L6_2 = L5_1.get_last_season_id
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  if L5_2 ~= L6_2 then
    L7_2 = false
    L8_2 = "season not active"
    return L7_2, L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_complexity_road
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.is_trophy_reward_taken
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L8_2 = false
      L9_2 = "taken"
      return L8_2, L9_2
    end
    if not A4_2 then
      L9_2 = A0_2
      L8_2 = A0_2.get_complexity_progress
      L10_2 = A1_2
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      A4_2 = L9_2
    end
    L8_2 = L7_2.road
    L8_2 = L8_2[A2_2]
    L9_2 = L8_2.progress_target
    L9_2 = A4_2 >= L9_2
    return L9_2
  end
  L8_2 = false
  L9_2 = "no road"
  return L8_2, L9_2
end

L5_1.is_complexity_reward_available = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.get_last_season_id
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L2_2 ~= L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = 1
  L5_2 = 4
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_complexity_road
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L10_2 = A0_2
      L9_2 = A0_2.get_complexity_progress
      L11_2 = L7_2
      L9_2, L10_2 = L9_2(L10_2, L11_2)
      L11_2 = pairs
      L12_2 = L8_2.road
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.is_trophy_reward_taken
        L18_2 = L7_2
        L19_2 = L14_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if not L16_2 then
          L16_2 = L15_2.progress_target
          if L10_2 >= L16_2 then
            L16_2 = true
            return L16_2
          end
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L5_1.is_any_road_reward_available = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.complexity_road
  L4_2 = "rewards_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  if L3_2 == 0 then
    L4_2 = false
    return L4_2
  end
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = tostring
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = tostring
    L9_2 = A2_2
    L8_2 = L8_2(L9_2)
    if L7_2 == L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L4_2 = false
  return L4_2
end

L5_1.is_trophy_reward_taken = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_active_season
    L2_2, L3_2 = L2_2(L3_2)
    L4_2 = {}
    L5_2 = A0_2.root
    L5_2 = L5_2.titans_pve_road
    L7_2 = L5_2
    L6_2 = L5_2.has_titan_skin_reward
    L6_2 = L6_2(L7_2)
    L4_2.road = L6_2
    L7_2 = A0_2.root
    L7_2 = L7_2.actions
    L7_2 = L7_2.titans_pve
    L8_2 = L7_2
    L7_2 = L7_2.get_info
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = {}
    L9_2 = ipairs
    L10_2 = L7_2.current_season
    L10_2 = L10_2.pass
    L10_2 = L10_2.list
    L10_2 = L10_2.by_donate_id_sorted
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = ipairs
      L15_2 = L13_2.rewards
      if not L15_2 then
        L15_2 = {}
      end
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = L18_2.type
        L20_2 = L2_1.reward_type
        L20_2 = L20_2.titans_skin
        if L19_2 == L20_2 then
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = L8_2
          L21_2 = L18_2.id
          L19_2(L20_2, L21_2)
        end
      end
    end
    L4_2.pass = L8_2
    L9_2 = L4_2
    L10_2 = L3_2.to
    return L9_2, L10_2
  end
end

L5_1.titan_skins_in_action = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = A2_2 or L4_2
  L4_2 = 0 < L3_2 and A2_2 and A2_2 < L3_2
  return L4_2
end

L5_1.has_certain_donate_pass = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_pve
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
      L5_2 = L1_1.titans_settings
      L5_2 = L5_2.pass_donate_id
      L6_2 = L2_2.start_at
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.has_certain_donate_pass
      L6_2 = L1_1.titans_settings
      L6_2 = L6_2.advanced_pass_donate_id
      L7_2 = L2_2.start_at
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.has_certain_donate_pass
      L7_2 = L1_1.titans_settings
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

L5_1.has_all_passes = L7_1

function L7_1(A0_2, A1_2, A2_2)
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

L5_1.is_single_pass_available = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = {}
  L4_2 = L1_1.titans_settings
  L4_2 = L4_2.all_pass_donate_id_mid
  L5_2 = L1_1.titans_settings
  L5_2 = L5_2.all_pass_donate_id_cheap
  L6_2 = L1_1.titans_settings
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

L5_1.has_full_pass = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L1_1.titans_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = L2_2.start_at
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L1_1.titans_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L2_2.start_at
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L1_1.titans_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = L2_2.start_at
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L3_2 and not L4_2 and not L5_2 then
    L6_2 = L1_1.titans_settings
    L6_2 = L6_2.all_pass_donate_id_full
    return L6_2
  elseif not L3_2 and not L4_2 and L5_2 then
    L6_2 = L1_1.titans_settings
    L6_2 = L6_2.all_pass_donate_id_cheap
    return L6_2
  elseif (not (not L3_2 or L4_2) or not L3_2 and L4_2) and not L5_2 then
    L6_2 = L1_1.titans_settings
    L6_2 = L6_2.all_pass_donate_id_mid
    return L6_2
  else
    L6_2 = nil
    return L6_2
  end
end

L5_1.get_full_reward_price_id = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L1_1.titans_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L1_1.titans_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L1_1.titans_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = false
  L7_2 = L1_1.titans_settings
  L7_2 = L7_2.pass_donate_id
  if A1_2 == L7_2 then
    L6_2 = L4_2 or L6_2
    if L4_2 then
      L6_2 = L5_2
    end
  else
    L7_2 = L1_1.titans_settings
    L7_2 = L7_2.advanced_pass_donate_id
    if A1_2 == L7_2 then
      L6_2 = L3_2 or L6_2
      if L3_2 then
        L6_2 = L5_2
      end
    else
      L7_2 = L1_1.titans_settings
      L7_2 = L7_2.legend_pass_donate_id
      L6_2 = L3_2 or L6_2
      if A1_2 == L7_2 and L3_2 then
        L6_2 = L4_2
      end
    end
  end
  return L6_2
end

L5_1.is_last_pass_purchase = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.tag
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = L4_1.get_titans_rnd_runes
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A2_2.amount
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      goto lbl_18
    end
  end
  L6_2 = L4_1.get_rnd_runes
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
  L7_2 = L4_1.register_rnd_runes
  L8_2 = A3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L5_1.collect_random_runes = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = {}
  L4_2 = {}
  L3_2.rewards = L4_2
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_pve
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
        L5_2 = L1_1.titans_settings
        L5_2 = L5_2.all_pass_donate_id_full
        if A2_2 ~= L5_2 then
          L5_2 = L1_1.titans_settings
          L5_2 = L5_2.all_pass_donate_id_cheap
          if A2_2 ~= L5_2 then
            L5_2 = L1_1.titans_settings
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
        L7_2 = L1_1.titans_settings
        L7_2 = L7_2.pass_donate_id
        L8_2 = L1_1.titans_settings
        L8_2 = L8_2.advanced_pass_donate_id
        L9_2 = L1_1.titans_settings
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
        L6_2 = L1_1.titans_settings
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

L5_1.get_full_pass_rewards = L7_1
return L5_1
