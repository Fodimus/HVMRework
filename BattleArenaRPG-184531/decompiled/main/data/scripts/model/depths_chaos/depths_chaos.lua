local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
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
L6_1 = "model.action_trophy_road_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.endless_bank_model"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.random"
L8_1 = L8_1(L9_1)
L9_1 = L1_1.class
L9_1 = L9_1()
L10_1 = pairs
L11_1 = L5_1
L10_1, L11_1, L12_1 = L10_1(L11_1)
for L13_1, L14_1 in L10_1, L11_1, L12_1 do
  L9_1[L13_1] = L14_1
end
L10_1 = 86400

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.season_id
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.depths_chaos_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L1_2 or L3_2
  if not L2_2 or not L1_2 then
    L3_2 = nil
  end
  L4_2 = L2_2
  return L3_2, L4_2
end

L9_1.get_active_season = L11_1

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

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.depths_chaos_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.state
  L2_2 = L2_2.season_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L9_1.get_last_active_def = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.active
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.depths_chaos_quests_trophy_road
  L3_2 = L2_2
  L2_2 = L2_2.has_avail_trophy_reward
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = ipairs
  L3_2 = A0_2.root
  L3_2 = L3_2.depths_chaos_quests
  L4_2 = L3_2
  L3_2 = L3_2.get_visible_quests
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_complete
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.has_avail_quest_reward = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = L0_1.depths_chaos_leagues
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.level_from
    if A0_2 >= L6_2 then
      L6_2 = L5_2.level_to
      if L6_2 then
        L6_2 = L5_2.level_to
        if not (A0_2 <= L6_2) then
          goto lbl_17
        end
      end
      L6_2 = L5_2.id
      return L6_2
    end
    ::lbl_17::
  end
  L1_2 = nil
  return L1_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.state
  L4_2.map_win = 0
  L4_2 = A0_2.state
  L4_2.season_id = A3_2
  L4_2 = A0_2.state
  L5_2 = L11_1
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L5_2 = L5_2(L6_2)
  L4_2.group_id = L5_2
  L4_2 = A0_2.state
  L5_2 = A1_2.exec_time
  L4_2.goblin_seed = L5_2
  L4_2 = A0_2.state
  L4_2.goblin_counter = 0
  L4_2 = A0_2.state
  L4_2.next_attack_mail = 0
  L5_2 = A0_2
  L4_2 = A0_2.set_season_data
  L6_2 = A3_2
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_road
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_my_squad
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_battle_buffs
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_map
  L5_2 = L4_2
  L4_2 = L4_2.do_reset
  L6_2 = A1_2
  L7_2 = true
  L8_2 = 1
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.set_depths_chaos_attack
  L6_2 = L0_1.depths_chaos_settings
  L6_2 = L6_2.max_attacks
  L7_2 = A1_2.exec_time
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_cache
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.send_daily_attacks
  L6_2 = A1_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.depths_chaos_coins
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.spend_depths_chaos_coins
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.depths_chaos_coins2
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.spend_depths_chaos_coins2
  L8_2 = L5_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.depths_chaos_used_units
  L7_2 = L6_2
  L6_2 = L6_2.clear
  L6_2(L7_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.depths_chaos_event
  L7_2 = L6_2
  L6_2 = L6_2.on_season_start
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.depths_chaos_quests_trophy_road
  L7_2 = L6_2
  L6_2 = L6_2.on_season_start
  L6_2(L7_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.depths_chaos_quests
  L7_2 = L6_2
  L6_2 = L6_2.on_season_start
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
end

L9_1.on_event_start = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L0_1.depths_chaos_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = {}
  L5_2 = L3_2.units
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = L8_1
    L6_2 = L3_2.from
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.generate_season_units
    L8_2 = L5_2
    L9_2 = L3_2.from
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L4_2 = L6_2
  else
    L5_2 = ipairs
    L6_2 = L3_2.units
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
end

L9_1.set_season_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.state
  L3_2 = L3_2.season_units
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
      L9_2 = L1_2
      L10_2 = tonumber
      L11_2 = L7_2
      L10_2, L11_2 = L10_2(L11_2)
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = tonumber
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L2_2[L8_2] = true
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L9_1.get_season_units = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = {}
  L4_2 = 5
  L5_2 = L0_1.depths_chaos_settings
  L5_2 = L5_2.unic_season_heroes
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = 5 - L5_2
  L7_2 = L0_1.depths_chaos_available_units
  L7_2 = L7_2.by_id
  L8_2 = L6_1.get_legend_list
  L9_2 = A2_2
  L8_2 = L8_2(L9_2)
  L9_2 = L1_1.filter
  L10_2 = L8_2
  
  function L11_2(A0_3)
    local L1_3
    L1_3 = L7_2[A0_3]
    L1_3 = not L1_3
    L1_3 = not L1_3
    return L1_3
  end
  
  L9_2(L10_2, L11_2)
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
    L16_2 = L3_2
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
  if 0 < L5_2 then
    L9_2 = L6_1.get_unic_list
    L10_2 = A2_2
    L9_2 = L9_2(L10_2)
    L10_2 = L1_1.filter
    L11_2 = L9_2
    
    function L12_2(A0_3)
      local L1_3
      L1_3 = L7_2[A0_3]
      L1_3 = not L1_3
      L1_3 = not L1_3
      return L1_3
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = L9_2[1]
    if L10_2 then
      L10_2 = 1
      L11_2 = L5_2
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
        L17_2 = L3_2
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
  end
  L9_2 = L0_1.pvp_arena_leagues
  L9_2 = L9_2.by_id_sorted
  L10_2 = #L9_2
  L10_2 = L9_2[L10_2]
  L10_2 = L10_2.id
  L11_2 = {}
  L12_2 = 5
  L13_2 = L10_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = ipairs
    L17_2 = L0_1._heroes_by_league
    L17_2 = L17_2[L15_2]
    if not L17_2 then
      L17_2 = {}
    end
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      L21_2 = L20_2.id
      L21_2 = L7_2[L21_2]
      if L21_2 then
        L21_2 = L6_1.is_premium
        L22_2 = L20_2.id
        L21_2 = L21_2(L22_2)
        if not L21_2 then
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L11_2
          L23_2 = L20_2.id
          L21_2(L22_2, L23_2)
        end
      end
    end
  end
  L12_2 = 1
  L13_2 = L4_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = A1_2
    L16_2 = A1_2.random
    L18_2 = 1
    L19_2 = #L11_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L11_2[L16_2]
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L3_2
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.remove
    L19_2 = L11_2
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
    L18_2 = L11_2[1]
    if not L18_2 then
      break
    end
  end
  return L3_2
end

L9_1.generate_season_units = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_active_season
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.send_daily_attacks
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L9_1.process_login = L12_1
L12_1 = 86400

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L0_1.depths_chaos_settings
  L3_2 = L3_2.daily_mail_attacks
  if L3_2 and 0 < L3_2 then
    L4_2 = L0_1.depths_chaos_seasons
    L4_2 = L4_2.by_id
    L4_2 = L4_2[A2_2]
    L5_2 = A0_2.state
    L5_2 = L5_2.next_attack_mail
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = nil
    if L4_2 then
      L7_2 = A1_2.exec_time
      if L5_2 <= L7_2 then
        L7_2 = nil
        L8_2 = L4_2.from
        if L5_2 < L8_2 then
          L9_2 = A1_2
          L8_2 = A1_2.get_begin_of_local_day
          L10_2 = 0
          L11_2 = A1_2.exec_time
          L8_2 = L8_2(L9_2, L10_2, L11_2)
          L7_2 = L8_2
        else
          while true do
            L8_2 = A1_2.exec_time
            L9_2 = L12_1
            L8_2 = L8_2 - L9_2
            if not (L5_2 < L8_2) then
              break
            end
            L8_2 = L12_1
            L5_2 = L5_2 + L8_2
          end
          L7_2 = L5_2
        end
        L8_2 = L12_1
        L5_2 = L7_2 + L8_2
        L8_2 = L4_2.to
        if L5_2 > L8_2 then
          L6_2 = L4_2.to
        end
        L8_2 = {}
        L9_2 = L2_1.mail_type
        L9_2 = L9_2.default
        L8_2.type = L9_2
        L8_2.title = "action.depths_chaos.mail_attacks_title"
        L8_2.text = "action.depths_chaos.mail_attacks_text"
        L8_2.accept_action = "get_mail_reward"
        L9_2 = A1_2.exec_time
        L8_2.created_at = L9_2
        L9_2 = L6_2 or L9_2
        if not L6_2 then
          L9_2 = L5_2
        end
        L8_2.remove_at = L9_2
        L9_2 = {}
        L10_2 = {}
        L11_2 = L2_1.reward_type
        L11_2 = L11_2.depths_chaos_attack
        L10_2.type = L11_2
        L10_2.id = 0
        L10_2.amount = L3_2
        L9_2[1] = L10_2
        L8_2.rewards = L9_2
        L9_2 = {}
        L9_2.is_action = "depths_chaos"
        L9_2.season_id = A2_2
        L8_2.text_params = L9_2
        L9_2 = A0_2.state
        L9_2.next_attack_mail = L5_2
        L9_2 = A1_2.ds
        L9_2 = L9_2.inbox
        L10_2 = L9_2
        L9_2 = L9_2.add_mail
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L9_1.send_daily_attacks = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1.depths_chaos_available_units
  L2_2 = L2_2.by_id
  L3_2 = L2_2[A1_2]
  L3_2 = not L3_2
  L3_2 = not L3_2
  return L3_2
end

L9_1.unit_is_available = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_units
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_2[A1_2]
  return L4_2
end

L9_1.unit_is_season = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.depths_chaos_leagues
  L1_2 = L1_2.by_id
  L2_2 = A0_2.group_id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = L0_1.depths_chaos_leagues
    L2_2 = L2_2.by_id
    L3_2 = L0_1.depths_chaos_leagues
    L3_2 = L3_2.by_id_sorted
    L3_2 = #L3_2
    L1_2 = L2_2[L3_2]
  end
  L2_2 = L1_2.league
  return L2_2
end

L9_1.get_league = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.reset
  L1_2.last_reset_day = 0
  L1_2 = A0_2.reset
  L1_2.reset_times = 0
  L1_2 = A0_2.team
  L1_2.level = 1
  L1_2 = A0_2.team
  L1_2.exp = 0
end

L9_1.reset_cache = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_squad
  L3_2 = L2_2
  L2_2 = L2_2.do_reset
  L2_2(L3_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_mercenary
  L3_2 = L2_2
  L2_2 = L2_2.clear
  L2_2(L3_2)
end

L9_1.reset_my_squad = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_squad
  L4_2 = L2_2
  L3_2 = L2_2.do_reborn
  L3_2(L4_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_mercenary
  L4_2 = L3_2
  L3_2 = L3_2.do_reborn
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_used_squad
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.unit_type
    L11_2 = L2_1.unit_type
    L11_2 = L11_2.pet
    if L10_2 ~= L11_2 then
      L4_2 = true
      break
    end
  end
  if not L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.get_squad
    L5_2 = L5_2(L6_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L2_2[L10_2]
      L12_2 = L11_2
      L11_2 = L11_2.set_used
      L11_2(L12_2)
    end
  end
end

L9_1.reborn_my_squad = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.add_scores
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.emmit_quest_event
  L5_2 = "depths_chaos_spend_attack"
  L6_2 = {}
  L6_2.count = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.on_spend_attacks = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_complete
    if L4_2 then
      goto lbl_16
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no need complete depths_chaos"
  L4_2(L5_2)
  ::lbl_16::
  L5_2 = A0_2
  L4_2 = A0_2.collect_road_rewards
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.send_compensation
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_quests_trophy_road
  L5_2 = L4_2
  L4_2 = L4_2.on_season_complete
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_event
  L5_2 = L4_2
  L4_2 = L4_2.on_season_complete
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = ipairs
  L5_2 = A2_2.chests
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2.rewards
    if not L10_2 then
      L10_2 = {}
    end
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L13_2.in_chest = true
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_quests
  L5_2 = L4_2
  L4_2 = L4_2.clear
  L4_2(L5_2)
  L4_2 = A0_2.state
  L4_2.season_id = 0
end

L9_1.complete = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2.resources
  L4_2 = L4_2.depths_chaos_coins
  L6_2 = L3_2
  L5_2 = L3_2.spend_depths_chaos_coins
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L3_2.resources
  L5_2 = L5_2.depths_chaos_coins2
  L7_2 = L3_2
  L6_2 = L3_2.spend_depths_chaos_coins2
  L8_2 = L5_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L0_1.depths_chaos_settings
  L6_2 = L6_2.coins_compensation
  L6_2 = L4_2 * L6_2
  L7_2 = L0_1.depths_chaos_settings
  L7_2 = L7_2.coins2_compensation
  L7_2 = L5_2 * L7_2
  L6_2 = L6_2 + L7_2
  L7_2 = L2_1.gold_limit
  if L6_2 > L7_2 then
    L6_2 = L2_1.gold_limit
  end
  if 0 < L6_2 then
    L7_2 = {}
    L8_2 = L2_1.mail_type
    L8_2 = L8_2.default
    L7_2.type = L8_2
    L7_2.title = "bastion.compensation.mail.title"
    L7_2.text = "bastion.compensation.mail.descr"
    L7_2.accept_action = "get_mail_reward"
    L8_2 = A1_2.exec_time
    L7_2.created_at = L8_2
    L8_2 = A1_2.exec_time
    L9_2 = L0_1.depths_chaos_settings
    L9_2 = L9_2.compensation_letter_time
    L8_2 = L8_2 + L9_2
    L7_2.remove_at = L8_2
    L8_2 = {}
    L9_2 = {}
    L10_2 = L2_1.reward_type
    L10_2 = L10_2.money
    L9_2.type = L10_2
    L9_2.id = 0
    L9_2.amount = L6_2
    L8_2[1] = L9_2
    L7_2.rewards = L8_2
    L8_2 = {}
    L8_2.is_action = "depths_chaos"
    L9_2 = A0_2.state
    L9_2 = L9_2.season_id
    L8_2.season_id = L9_2
    L7_2.text_params = L8_2
    L8_2 = A1_2.ds
    L8_2 = L8_2.inbox
    L9_2 = L8_2
    L8_2 = L8_2.add_mail
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L9_1.send_compensation = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L0_1.depths_chaos_settings
  L4_2 = L4_2.season_top_reward_places
  if A2_2 > L4_2 then
    return
  end
  L5_2 = L0_1.depths_chaos_seasons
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

L9_1.get_season_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[depths_chaos] not active at: "
    L6_2 = A3_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_depths_chaos_attack
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_depths_chaos_attack
  L7_2 = L4_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L0_1.depths_chaos_pass
  L5_2 = L5_2.by_donate_id
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.gems
    if L11_2 == L12_2 then
      L11_2 = L10_2.amount
      if 0 < L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A2_2.rewards
        L13_2 = {}
        L14_2 = L2_1.extra_reward_type
        L14_2 = L14_2.gems
        L13_2.type = L14_2
        L14_2 = A1_2.ds
        L14_2 = L14_2.user
        L15_2 = L14_2
        L14_2 = L14_2.get_vip_bonus_gems
        L16_2 = L10_2.amount
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.amount = L14_2
        L11_2(L12_2, L13_2)
    end
    else
      L11_2 = L10_2.type
      L12_2 = L2_1.extra_reward_type
      L12_2 = L12_2.rune_rnd
      if L11_2 == L12_2 then
        L11_2 = L9_1.collect_random_runes
        L12_2 = A1_2
        L13_2 = {}
        L14_2 = L10_2.tag
        L13_2.reward_tag = L14_2
        L14_2 = L10_2.amount
        L13_2.reward_amount = L14_2
        L14_2 = A2_2
        L11_2(L12_2, L13_2, L14_2)
      else
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A2_2.rewards
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
end

L9_1.do_purchase = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L0_1.depths_chaos_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L0_1.depths_chaos_seasons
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

L9_1.get_last_season_id = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.depths_chaos_pass_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.donate_id
    L4_2 = L2_2.advanced_donate_id
    return L3_2, L4_2
  end
end

L9_1.get_pass_for_level = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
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
  L4_2 = L4_2.depths_chaos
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
        L5_2 = L0_1.depths_chaos_pass_levels
        L5_2 = L5_2.by_id_sorted
        L5_2 = #L5_2
        L6_2 = L5_2
        L7_2 = 1
        L8_2 = -1
        for L9_2 = L6_2, L7_2, L8_2 do
          L10_2 = L0_1.depths_chaos_pass_levels
          L10_2 = L10_2.by_id
          L10_2 = L10_2[L9_2]
          L11_2 = ipairs
          L12_2 = {}
          L13_2 = "advanced_donate_id"
          L14_2 = "donate_id"
          L12_2[1] = L13_2
          L12_2[2] = L14_2
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          for L14_2, L15_2 in L11_2, L12_2, L13_2 do
            L16_2 = L10_2[L15_2]
            L17_2 = A0_2.root
            L17_2 = L17_2.donate
            L17_2 = L17_2[L16_2]
            L17_2 = L17_2.last_purchased_at
            L18_2 = 0 < L17_2
            if L18_2 then
              L19_2 = L10_2.level
              return L19_2
            end
          end
        end
      end
    end
  end
  L5_2 = nil
  return L5_2
end

L9_1.get_pass = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L0_1.depths_chaos_settings
    L4_2 = L2_2
    L5_2 = "_battle_mult"
    L4_2 = L4_2 .. L5_2
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = 1
    end
    return L3_2
  end
end

L9_1.get_max_battle_mod = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L0_1.depths_chaos_settings
    L4_2 = L2_2
    L5_2 = "_scores_mult"
    L4_2 = L4_2 .. L5_2
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = 1
    end
    return L3_2
  end
end

L9_1.get_scores_modifier = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L0_1.depths_chaos_settings
    L4_2 = L2_2
    L5_2 = "_coins_mult"
    L4_2 = L4_2 .. L5_2
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = 1
    end
    return L3_2
  end
end

L9_1.get_coins_modifier = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L0_1.depths_chaos_settings
    L4_2 = L2_2
    L5_2 = "_exp_mult"
    L4_2 = L4_2 .. L5_2
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = 1
    end
    return L3_2
  end
end

L9_1.get_exp_modifier = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.trophy_road
  L1_2.scores = 0
  L1_2 = A0_2.trophy_road
  L1_2.trophy_rewards = 0
  L1_2 = A0_2.trophy_road
  L1_2.endless_chest_taken2 = 0
end

L9_1.reset_road = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_season
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_pass
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L0_1.depths_chaos_pass_levels
    L6_2 = L6_2.by_level
    L6_2 = L6_2[A2_2]
    if not L6_2 then
      L6_2 = {}
    end
    L7_2 = L0_1.depths_chaos_pass_levels
    L7_2 = L7_2.by_level
    L7_2 = L7_2[L5_2]
    if not L7_2 then
      L7_2 = {}
    end
    L8_2 = L6_2.id
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2.id
    if not L9_2 then
      L9_2 = 0
    end
    L8_2 = L8_2 <= L9_2
    L9_2 = L5_2
    return L8_2, L9_2
  end
  L6_2 = false
  L7_2 = nil
  return L6_2, L7_2
end

L9_1.has_pass = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.trophy_road
  L1_2 = L1_2.scores
  return L1_2
end

L9_1.get_current_progress = L13_1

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
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.season_id
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.depths_chaos_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2
  L4_2 = L1_2 or L4_2
  if not L2_2 or not L1_2 then
    L4_2 = nil
  end
  return L3_2, L4_2
end

L9_1.get_season_def = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = "trophy_road"
  L2_2 = "trophy_rewards"
  return L1_2, L2_2
end

L9_1.get_trophy_road_field = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "depths_chaos"
  return L1_2
end

L9_1.get_event_name = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "depths_chaos_road"
  return L1_2
end

L9_1.get_trophy_road_mechanic = L13_1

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
    L6_2 = L6_2.depths_chaos_attack
    if L5_2 == L6_2 then
      L5_2 = false
      L6_2 = "event reward"
      return L5_2, L6_2
    else
      L5_2 = L4_2.reward_type
      L6_2 = L2_1.reward_type
      L6_2 = L6_2.depths_chaos_coins
      if L5_2 == L6_2 then
        L5_2 = false
        L6_2 = "event reward"
        return L5_2, L6_2
      else
        L5_2 = L4_2.reward_type
        L6_2 = L2_1.reward_type
        L6_2 = L6_2.depths_chaos_coins2
        if L5_2 == L6_2 then
          L5_2 = false
          L6_2 = "event reward"
          return L5_2, L6_2
        end
      end
    end
  end
  L4_2 = true
  return L4_2
end

L9_1.is_trophy_available_after_end = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = 1
  L6_2 = A0_2
  L5_2 = A0_2.get_pass
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L0_1.depths_chaos_pass_levels
    L6_2 = L6_2.by_level
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.id
    if 1 < L6_2 then
      L7_2 = L0_1.depths_chaos_settings
      L8_2 = L5_2
      L9_2 = "_pass_endless_bank_multiplier"
      L8_2 = L8_2 .. L9_2
      L4_2 = L7_2[L8_2]
    end
  end
  L6_2 = A2_2.rewards
  if not L6_2 then
    L6_2 = {}
  end
  A2_2.rewards = L6_2
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A2_2.rewards
  L8_2 = {}
  L9_2 = A3_2.type
  L8_2.type = L9_2
  L9_2 = A3_2.amount
  L9_2 = L9_2 * L4_2
  L8_2.amount = L9_2
  L9_2 = A3_2.id
  L8_2.id = L9_2
  L6_2(L7_2, L8_2)
end

L9_1.do_take_endless_bank_reward = L13_1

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
    L5_2 = L0_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.depths_chaos
    L6_2 = L7_1
    L7_2 = L6_2
    L6_2 = L6_2.get_progress_endless_bank
    L8_2 = L5_2
    L10_2 = A0_2
    L9_2 = A0_2.get_endless_chest_taken
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L7_2 = L7_1
    L8_2 = L7_2
    L7_2 = L7_2.get_chest_price
    L9_2 = L5_2
    L11_2 = A0_2
    L10_2 = A0_2.get_endless_chest_taken
    L10_2, L11_2 = L10_2(L11_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L4_2 - L3_2
    L8_2 = L8_2 - L6_2
    if L7_2 <= L8_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.endless_bank_ready = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.trophy_road
  L1_2 = L1_2.endless_chest_taken2
  return L1_2
end

L9_1.get_endless_chest_taken = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.trophy_road
  L2_2.endless_chest_taken2 = A1_2
end

L9_1.set_endless_chest_taken = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 then
    L3_2 = "gems_reset_times"
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = "reset_times"
  ::lbl_7::
  L4_2 = A0_2.reset
  L4_2 = L4_2[L3_2]
  L6_2 = A0_2
  L5_2 = A0_2.get_next_reset_time
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if A1_2 >= L5_2 then
    L4_2 = 0
  end
  if A2_2 then
    L6_2 = L0_1.depths_chaos_settings
    L6_2 = L6_2.reset_gems_price
    if L6_2 then
      goto lbl_23
    end
  end
  L6_2 = L0_1.depths_chaos_settings
  L6_2 = L6_2.reset_price
  ::lbl_23::
  L7_2 = L4_2 + 1
  L7_2 = L6_2[L7_2]
  if not L7_2 then
    L8_2 = #L6_2
    L7_2 = L6_2[L8_2]
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L9_1.get_reset_cost = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A1_2 then
    L2_2 = "gems_last_reset_day"
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = "last_reset_day"
  ::lbl_7::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.depths_chaos_settings
  L4_2 = L4_2.reset_time
  if not L4_2 then
    L4_2 = 0
  end
  L6_2 = L3_2
  L5_2 = L3_2.get_begin_of_the_day
  L7_2 = L4_2
  L8_2 = A0_2.reset
  L8_2 = L8_2[L2_2]
  L9_2 = L10_1
  L8_2 = L8_2 + L9_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.reset
  L6_2 = L6_2[L2_2]
  if L5_2 < L6_2 then
    L6_2 = A0_2.reset
    L5_2 = L6_2[L2_2]
  end
  return L5_2
end

L9_1.get_next_reset_time = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if A2_2 then
    L3_2 = "gems_reset_times"
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = "reset_times"
  ::lbl_7::
  if A2_2 then
    L4_2 = "gems_last_reset_day"
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = "last_reset_day"
  ::lbl_13::
  L5_2 = A1_2.exec_time
  L6_2 = A0_2.reset
  L6_2 = L6_2[L3_2]
  L8_2 = A0_2
  L7_2 = A0_2.get_next_reset_time
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 >= L7_2 then
    L6_2 = 0
    L8_2 = A0_2.reset
    L8_2[L4_2] = L5_2
  end
  L8_2 = A0_2.reset
  L9_2 = L6_2 + 1
  L8_2[L3_2] = L9_2
  L8_2 = 1
  L9_2 = A1_2.ds
  L9_2 = L9_2.depths_chaos_map
  L11_2 = L9_2
  L10_2 = L9_2.is_completed
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L11_2 = A0_2
    L10_2 = A0_2.reset_team_data
    L10_2(L11_2)
    L11_2 = A0_2
    L10_2 = A0_2.reset_battle_buffs
    L12_2 = A1_2
    L10_2(L11_2, L12_2)
    L11_2 = A0_2
    L10_2 = A0_2.reset_my_squad
    L12_2 = A1_2
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.do_reset
    L12_2 = A1_2
    L13_2 = nil
    L14_2 = L8_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
  else
    if A2_2 then
      L11_2 = A0_2
      L10_2 = A0_2.reborn_my_squad
      L12_2 = A1_2
      L10_2(L11_2, L12_2)
      L10_2 = L9_2.state
      L8_2 = L10_2.stage
    else
      L11_2 = A0_2
      L10_2 = A0_2.reset_battle_buffs
      L12_2 = A1_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.reset_my_squad
      L12_2 = A1_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.reset_team_data
      L10_2(L11_2)
    end
    L11_2 = L9_2
    L10_2 = L9_2.do_reset
    L12_2 = A1_2
    L13_2 = nil
    L14_2 = L8_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
    if A2_2 then
      L11_2 = L9_2
      L10_2 = L9_2.prepear_points_rooms
      L12_2 = A1_2
      L13_2 = 1
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

L9_1.do_reset = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.team
  L1_2.level = 1
  L1_2 = A0_2.team
  L1_2.exp = 0
end

L9_1.reset_team_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.team
  L1_2 = L1_2.level
  L2_2 = L0_1.depths_chaos_team_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = L1_2
  if L2_2 then
    L4_2 = L2_2.max_unit_level
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = 1
  ::lbl_13::
  return L3_2, L4_2
end

L9_1.get_team_level_data = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.team
  L1_2 = L1_2.exp
  return L1_2
end

L9_1.get_team_exp = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.team
  L3_2 = L3_2.level
  L4_2 = L3_2 + A1_2
  L5_2 = L0_1.depths_chaos_team_levels
  L5_2 = L5_2.by_level_sorted
  L6_2 = L0_1.depths_chaos_team_levels
  L6_2 = L6_2.by_level_sorted
  L6_2 = #L6_2
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.level
  if L4_2 > L6_2 then
    L4_2 = L5_2.level
  end
  L6_2 = A0_2.team
  L6_2.level = L4_2
  L6_2 = 0
  L7_2 = L3_2
  L8_2 = L4_2 - 1
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L0_1.depths_chaos_team_levels
    L11_2 = L11_2.by_level
    L11_2 = L11_2[L10_2]
    L11_2 = L11_2.exp
    L6_2 = L6_2 + L11_2
  end
  if 0 < L6_2 then
    L8_2 = A2_2
    L7_2 = A2_2.emmit_quest_event
    L9_2 = "depths_chaos_get_exp"
    L10_2 = {}
    L10_2.count = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L9_1.add_team_levels = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.team
  L3_2 = L3_2.level
  L4_2 = A0_2.team
  L4_2 = L4_2.exp
  L5_2 = A1_2 + L4_2
  while 0 < L5_2 do
    L6_2 = L0_1.depths_chaos_team_levels
    L6_2 = L6_2.by_level
    L6_2 = L6_2[L3_2]
    if not L6_2 then
      L7_2 = L0_1.depths_chaos_team_levels
      L7_2 = L7_2.by_level
      L8_2 = L3_2 - 1
      L7_2 = L7_2[L8_2]
      L8_2 = A0_2.team
      L9_2 = L3_2 - 1
      L8_2.level = L9_2
      L8_2 = A0_2.team
      L9_2 = math
      L9_2 = L9_2.min
      L10_2 = L5_2
      L11_2 = L7_2.exp
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.exp = L9_2
      break
    else
      L7_2 = L6_2.exp
      L7_2 = L5_2 - L7_2
      if 0 < L7_2 then
        L5_2 = L7_2
      else
        L8_2 = A0_2.team
        L8_2.exp = L5_2
        L8_2 = A0_2.team
        L8_2.level = L3_2
        break
      end
    end
    L3_2 = L3_2 + 1
  end
  if 0 < A1_2 then
    L7_2 = A2_2
    L6_2 = A2_2.emmit_quest_event
    L8_2 = "depths_chaos_get_exp"
    L9_2 = {}
    L9_2.count = A1_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L9_1.add_team_exp = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.unit_type
    L9_2 = L2_1.unit_type
    L9_2 = L9_2.hero
    if L8_2 == L9_2 then
      L8_2 = L7_2.mercenary
      if not L8_2 then
        L8_2 = A0_2.root
        L8_2 = L8_2.heroes
        L9_2 = L7_2.id
        L8_2 = L8_2[L9_2]
        L9_2 = L8_2
        L8_2 = L8_2.dump
        L8_2 = L8_2(L9_2)
        L9_2 = setmetatable
        L10_2 = {}
        L11_2 = L8_2.relics_chain
        L10_2.relics_chain = L11_2
        L11_2 = L8_2.relics_slots
        L10_2.relics_slots = L11_2
        L11_2 = {}
        L11_2.__index = L7_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
    end
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L9_1.upgrade_units_team = L13_1
L13_1 = {}
L14_1 = {}
L14_1.quality = 1
L14_1.from = 2
L14_1.to = 3
L15_1 = {}
L15_1.quality = 2
L15_1.from = 4
L15_1.to = 6
L16_1 = {}
L16_1.quality = 3
L16_1.from = 7
L16_1.to = 11
L17_1 = {}
L17_1.quality = 4
L17_1.from = 12
L17_1.to = 18
L18_1 = {}
L18_1.quality = 5
L18_1.from = 19
L18_1.to = nil
L13_1[1] = L14_1
L13_1[2] = L15_1
L13_1[3] = L16_1
L13_1[4] = L17_1
L13_1[5] = L18_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.team
  L2_2 = L2_2.level
  L3_2 = L9_1.do_path_unit_proto
  L4_2 = A1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_season_units
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = L3_2.id
  L6_2 = L5_2[L6_2]
  L3_2.is_season = L6_2
  return L3_2
end

L9_1.path_unit_proto = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  A0_2.relic = nil
  A0_2.relic_tag = nil
  L2_2 = {}
  A0_2.relics_chain = L2_2
  L2_2 = {}
  A0_2.relics_slots = L2_2
  A0_2.pet_connection_lv = nil
  A0_2.pet_id = nil
  A0_2.titan_connection_lv = nil
  A0_2.titan_id = nil
  L2_2 = A0_2.skins
  if not L2_2 then
    L2_2 = {}
  end
  A0_2.skins = L2_2
  L2_2 = L0_1.depths_chaos_team_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.max_unit_level
  A0_2.level = L2_2
  L3_2 = L0_1.units
  L3_2 = L3_2.by_id
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = nil
  L5_2 = L3_2.unit_type
  L6_2 = L2_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L4_2 = L3_1
  else
    L4_2 = L4_1
  end
  L5_2 = L4_2.get_ideal
  L6_2 = A0_2.id
  L7_2 = A0_2.level
  L8_2 = A0_2.level
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.stars
  if not L6_2 then
    L6_2 = L5_2.stars
  end
  A0_2.stars = L6_2
  L6_2 = L5_2.rank
  A0_2.rank = L6_2
  L6_2 = L5_2.equip
  if not L6_2 then
    L6_2 = {}
  end
  A0_2.equip = L6_2
  L6_2 = L5_2.skills
  if not L6_2 then
    L6_2 = {}
  end
  A0_2.skills = L6_2
  L6_2 = A0_2.mercenary
  if L6_2 then
    L6_2 = {}
    L7_2 = L3_2.rune_tree_def
    if L7_2 then
      L7_2 = L3_2.rune_tree_def
      L7_2 = L7_2.tree
      if L7_2 then
        goto lbl_68
      end
    end
    L7_2 = nil
    ::lbl_68::
    L8_2 = 0
    L9_2 = L13_1
    L9_2 = #L9_2
    L10_2 = 1
    L11_2 = -1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L13_1[L12_2]
      L14_2 = A0_2.rank
      L15_2 = L13_2.from
      if L14_2 >= L15_2 then
        L8_2 = L13_2.quality
        break
      end
    end
    L9_2 = L0_1.runes_rank_up
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L9_2 = {}
    end
    L9_2 = L9_2.max_level
    if not L9_2 then
      L9_2 = 0
    end
    if 0 < L9_2 and L7_2 then
      L10_2 = ipairs
      L11_2 = L7_2.by_slot_id_sorted
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L14_2.unit_rank
        L16_2 = A0_2.rank
        if L15_2 <= L16_2 then
          L15_2 = L0_1._runes_by_type
          L16_2 = L14_2.rune_type
          L15_2 = L15_2[L16_2]
          if not L15_2 then
            L15_2 = {}
          end
          L16_2 = L1_1.ifind
          L17_2 = L15_2
          
          function L18_2(A0_3)
            local L1_3, L2_3
            L1_3 = A0_3.quality
            L2_3 = L8_2
            L1_3 = L1_3 == L2_3
            return L1_3
          end
          
          L16_2, L17_2 = L16_2(L17_2, L18_2)
          if L17_2 then
            L18_2 = L14_2.slot_id
            L19_2 = "_rune_"
            L20_2 = L17_2.id
            L18_2 = L18_2 .. L19_2 .. L20_2
            L6_2[L18_2] = L9_2
          end
        end
      end
    end
    A0_2.runes = L6_2
  else
    L6_2 = {}
    L7_2 = L3_2.rune_tree_def
    if L7_2 then
      L7_2 = L3_2.rune_tree_def
      L7_2 = L7_2.tree
      if L7_2 then
        goto lbl_135
      end
    end
    L7_2 = nil
    ::lbl_135::
    L8_2 = pairs
    L9_2 = A0_2.runes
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
            L18_2 = A0_2.rank
            if L17_2 <= L18_2 then
              L6_2[L11_2] = L12_2
            end
          end
        end
      end
    end
    A0_2.runes = L6_2
  end
  L6_2 = 1
  L7_2 = ipairs
  L8_2 = L0_1.paragon_upgrade
  L8_2 = L8_2.by_level_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rank
    L13_2 = A0_2.rank
    if L12_2 > L13_2 then
      break
    end
    L6_2 = L11_2.level
  end
  L7_2 = A0_2.paragon
  if L7_2 then
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = A0_2.paragon
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      goto lbl_192
    end
  end
  L7_2 = L6_2
  ::lbl_192::
  A0_2.paragon = L7_2
  return A0_2
end

L9_1.do_path_unit_proto = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_battle_buffs
  L3_2 = L2_2
  L2_2 = L2_2.clear
  L2_2(L3_2)
end

L9_1.reset_battle_buffs = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.map_win = 1
end

L9_1.on_first_map_complete = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.map_win
  L1_2 = L1_2(L2_2)
  if L1_2 == 1 then
    L2_2 = A0_2.state
    L2_2.map_win = 2
  end
end

L9_1.on_map_generate = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[depths_chaos] not active at: "
    L6_2 = A3_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = A2_2.args
  L4_2 = L4_2.product_id
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.depths_chaos
  L5_2 = L5_2.pack_hero_id
  L6_2 = L0_1.units
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    return
  end
  L7_2 = 0
  L8_2 = 0
  L9_2 = ipairs
  L10_2 = L0_1.depths_chaos_heroes_packs
  L10_2 = L10_2.by_id_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = ipairs
    L15_2 = L13_2.packs
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.donate_id
      if L4_2 == L19_2 then
        L19_2 = L18_2.stone
        L7_2 = L19_2 or L7_2
        if not L19_2 then
          L7_2 = 0
        end
        L19_2 = L18_2.attack
        L8_2 = L19_2 or L8_2
        if not L19_2 then
          L8_2 = 0
        end
        break
      end
    end
  end
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = A2_2.rewards
  L11_2 = {}
  L12_2 = L6_2.soul_stone_id
  L11_2.id = L12_2
  L12_2 = L2_1.reward_type
  L12_2 = L12_2.item
  L11_2.type = L12_2
  L11_2.amount = L7_2
  L9_2(L10_2, L11_2)
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = A2_2.rewards
  L11_2 = {}
  L12_2 = L2_1.reward_type
  L12_2 = L12_2.depths_chaos_attack
  L11_2.type = L12_2
  L11_2.amount = L8_2
  L9_2(L10_2, L11_2)
end

L9_1.do_pack_purchase = L14_1
return L9_1
