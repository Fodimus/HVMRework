local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.titan"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.titan_unit"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.random"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "loader.protocol"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._ctx = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_cache
  L2_2(L3_2)
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L1_2.gs_league = nil
  L2_2 = {}
  L1_2.titans_max_gs = L2_2
  A0_2._caches = L1_2
end

L8_1.reset_cache = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_arena
  return L1_2
end

L8_1.get_model = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L8_1.action_is_active = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_active_season
  L4_2, L5_2 = L4_2(L5_2)
  if L4_2 and L5_2 and A2_2 == L4_2 then
    L6_2 = L5_2.to
    L6_2 = A1_2 <= L6_2
    return L6_2
  end
  L6_2 = false
  return L6_2
end

L8_1.season_is_active = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.path_unit_proto
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.path_unit_proto = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_season_units
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.ifind
    L10_2 = A1_2
    
    function L11_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.id
      L2_3 = L8_2
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if not L10_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = {}
      L13_2.id = L8_2
      L13_2.level = 1
      L13_2.rank = 1
      L13_2.stars = 1
      L13_2.is_season = true
      L13_2.is_locked = true
      L14_2 = L3_1.units
      L14_2 = L14_2.by_id
      L14_2 = L14_2[L8_2]
      L13_2.def = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L4_2 = L0_1.extend_list
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

L8_1.add_season_units = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2._caches
  L4_2 = L4_2.gs_league
  if L4_2 ~= A3_2 then
    L4_2 = A0_2._caches
    L5_2 = {}
    L4_2.titans_max_gs = L5_2
  end
  L4_2 = A0_2._caches
  L4_2 = L4_2.titans_max_gs
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L4_2 = A0_2._caches
    L4_2 = L4_2.titans_max_gs
    L4_2 = L4_2[A1_2]
    return L4_2
  end
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = A0_2._ctx
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.team
    L4_2 = L4_2.level
  end
  L5_2 = L4_1.get_ideal
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L5_2.selected_at = L6_2
  L6_2 = L5_1
  L7_2 = L5_2
  L8_2 = {}
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.gs
  L8_2 = A0_2._caches
  L8_2 = L8_2.titans_max_gs
  L8_2[A1_2] = L7_2
  return L7_2
end

L8_1.get_titan_max_gs_lv = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.squad
  L1_2 = L1_2.titans_arena
  L2_2 = L1_2
  L1_2 = L1_2.dump
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.units
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    L10_2 = {}
    L10_2.id = L8_2
    L11_2 = L9_2.unit_type
    L10_2.type = L11_2
    L3_2[L7_2] = L10_2
    L10_2 = A0_2._ctx
    L10_2 = L10_2.model
    L10_2 = L10_2.titans
    L10_2 = L10_2[L8_2]
    L11_2 = L10_2
    L10_2 = L10_2.dump
    L10_2 = L10_2(L11_2)
    L12_2 = A0_2
    L11_2 = A0_2.path_unit_proto
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L2_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L4_2 = L3_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L8_1.dump_units = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = nil
  if A1_2 then
    L5_2 = A1_2.opponent
    if L5_2 then
      L5_2 = require
      L6_2 = "client.units_controller"
      L5_2 = L5_2(L6_2)
      L6_2 = json
      L6_2 = L6_2.decode
      L7_2 = A1_2.opponent
      L7_2 = L7_2.team
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        L6_2 = {}
      end
      L7_2 = {}
      L9_2 = A0_2
      L8_2 = A0_2.get_model
      L8_2 = L8_2(L9_2)
      L9_2 = L6_2.titans_arena_squad
      L10_2 = pairs
      L11_2 = L9_2 or L11_2
      if not L9_2 then
        L11_2 = {}
      end
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L5_2.normalize_unit
        L16_2 = tonumber
        L17_2 = L13_2
        L16_2 = L16_2(L17_2)
        L17_2 = L14_2
        L15_2 = L15_2(L16_2, L17_2)
        L17_2 = L8_2
        L16_2 = L8_2.path_unit_proto
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L7_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
      L10_2 = L7_2[1]
      if L10_2 then
        L10_2 = table
        L10_2 = L10_2.sort
        L11_2 = L7_2
        
        function L12_2(A0_3, A1_3)
          local L2_3, L3_3
          L2_3 = A0_3.id
          L3_3 = A1_3.id
          L2_3 = L2_3 < L3_3
          return L2_3
        end
        
        L10_2(L11_2, L12_2)
        L10_2 = {}
        L11_2 = {}
        L12_2 = A1_2.opponent
        L12_2 = L12_2.uid
        L11_2.uid = L12_2
        L12_2 = TRSTR
        L12_2 = L12_2.OPPONENT
        L11_2.name = L12_2
        L12_2 = A1_2.opponent
        L12_2 = L12_2.level
        L11_2.level = L12_2
        L12_2 = A1_2.opponent
        L12_2 = L12_2.level
        L11_2.origin_level = L12_2
        L12_2 = A1_2.opponent
        L12_2 = L12_2.vip_level
        if not L12_2 then
          L12_2 = 0
        end
        L11_2.vip_level = L12_2
        L12_2 = A1_2.opponent
        L12_2 = L12_2.avatar
        L11_2.avatar = L12_2
        L11_2.skip_guild_name = true
        L11_2.bot_type = "player_clon"
        L10_2.user = L11_2
        L11_2 = A1_2.opponent
        L11_2 = L11_2.rating
        if not L11_2 then
          L11_2 = 0
        end
        L10_2.rating = L11_2
        L11_2 = L6_2.battle_options
        if not L11_2 then
          L11_2 = {}
        end
        L10_2.battle_options = L11_2
        L10_2.units = L7_2
        L4_2 = L10_2
        L10_2 = L4_2.user
        L10_2 = L10_2.avatar
        if not L10_2 then
          L10_2 = L7_2[1]
          L11_2 = L3_1.units
          L11_2 = L11_2.by_id
          L12_2 = L10_2.id
          L11_2 = L11_2[L12_2]
          L12_2 = L4_2.user
          L13_2 = L11_2.name
          L12_2.avatar = L13_2
        end
        L10_2 = L4_2.user
        L10_2 = L10_2.level
        if not L10_2 then
          L10_2 = nil
          L11_2 = ipairs
          L12_2 = L7_2
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          for L14_2, L15_2 in L11_2, L12_2, L13_2 do
            if L10_2 then
              L16_2 = L15_2.level
              if not (L10_2 < L16_2) then
                goto lbl_118
              end
            end
            L10_2 = L15_2.level
            ::lbl_118::
          end
          L11_2 = L4_2.user
          L12_2 = L10_2 or L12_2
          if not L10_2 then
            L12_2 = A3_2.max_h_level
          end
          L11_2.level = L12_2
          L11_2 = L4_2.user
          L12_2 = L10_2 or L12_2
          if not L10_2 then
            L12_2 = A3_2.max_h_level
          end
          L11_2.origin_level = L12_2
        end
      end
    end
  end
  if not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.create_bot
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  return L4_2
end

L8_1.parse_search_result = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.get_me
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.avatar
  L5_2 = L6_1
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L7_2 = L5_2
  L6_2 = L5_2.random
  L8_2 = 1
  L9_2 = #A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2[L6_2]
  if L7_2 then
    L8_2 = L3_1.units
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L4_2 = L8_2.name
  end
  L8_2 = {}
  L9_2 = {}
  L10_2 = L3_2.uid
  L9_2.uid = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2.OPPONENT
  L9_2.name = L10_2
  L10_2 = L3_2.level
  L9_2.level = L10_2
  L10_2 = L3_2.level
  L9_2.origin_level = L10_2
  L10_2 = L3_2.vip_level
  L9_2.vip_level = L10_2
  L9_2.avatar = L4_2
  L9_2.skip_guild_name = true
  L9_2.bot_type = nil
  L8_2.user = L9_2
  L10_2 = L2_2
  L9_2 = L2_2.get_current_rating
  L9_2 = L9_2(L10_2)
  L8_2.rating = L9_2
  L9_2 = A0_2._ctx
  L9_2 = L9_2.model
  L9_2 = L9_2.battle_options
  L10_2 = L9_2
  L9_2 = L9_2.dump
  L9_2 = L9_2(L10_2)
  L8_2.battle_options = L9_2
  L9_2 = L0_1.copy
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L8_2.units = L9_2
  return L8_2
end

L8_1.create_clone = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.need_pity
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = true
    L6_2 = A0_2
    L5_2 = A0_2.create_pity_opponent
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
    return L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_current_league
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.titans_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = {}
  L6_2.cmd = "scan"
  L7_2 = {}
  L8_2 = L2_1.server_scan_type
  L8_2 = L8_2.titans_arena
  L7_2.type = L8_2
  L7_2.league = L4_2
  L9_2 = L3_2
  L8_2 = L3_2.get_current_rating
  L8_2 = L8_2(L9_2)
  L7_2.rating = L8_2
  L6_2.params = L7_2
  L8_2 = L3_2
  L7_2 = L3_2.get_last_opponents
  L9_2 = L3_1.titans_arena_settings
  L9_2 = L9_2.last_opponents
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.last_opponents_ids = L7_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2._ctx
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2.at = L7_2
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.exec_server_command
  L9_2 = L6_2
  L10_2 = nil
  L11_2 = A2_2
  L12_2 = true
  L13_2 = true
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L10_2 = A0_2
  L9_2 = A0_2.parse_search_result
  L11_2 = L8_2
  L12_2 = A1_2
  L13_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = L5_2.max_h_level
  if L10_2 then
    L10_2 = L5_2.max_h_level
    L11_2 = L9_2.user
    L11_2 = L11_2.level
    if L10_2 < L11_2 then
      L10_2 = L9_2.user
      L11_2 = L5_2.max_h_level
      L10_2.level = L11_2
    end
  end
  L10_2 = L7_2
  L11_2 = L9_2
  return L10_2, L11_2
end

L8_1.find_opponent = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.user
  L3_2 = L3_2.uid
  L4_2 = A1_2.user
  L4_2 = L4_2.bot_type
  if L4_2 then
    L4_2 = A1_2.user
    L4_2 = L4_2.bot_type
    if L4_2 ~= "player_clon" then
      L3_2 = "bot"
    end
  end
  L4_2 = L1_1.start_titans_arena_battle
  L5_2 = {}
  L5_2.heroes = A2_2
  L6_2 = A1_2.rating
  if not L6_2 then
    L6_2 = 0
  end
  L5_2.opponent_rating = L6_2
  L5_2.opponent_uid = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = true
    L6_2 = {}
    L7_2 = L4_2.battle_start_at
    L6_2.battle_start_at = L7_2
    L7_2 = L4_2.battle_id
    L6_2.battle_id = L7_2
    return L5_2, L6_2
  end
end

L8_1.start_battle = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "get_titans_arena_season_top"
  L5_2 = {}
  L6_2 = A0_2._ctx
  L6_2 = L6_2.user_id
  L5_2.uid = L6_2
  L5_2.season = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = true
    L5_2 = json
    L5_2 = L5_2.decode
    L6_2 = L2_2
    L5_2, L6_2 = L5_2(L6_2)
    return L4_2, L5_2, L6_2
  else
    L4_2 = nil
    L5_2 = L3_2
    return L4_2, L5_2
  end
end

L8_1.get_season_top = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.action_is_active
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_model
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.get_season_max_rating
    L2_2 = L2_2(L3_2)
    L3_2 = L3_1.titans_arena_leagues
    L3_2 = L3_2.by_id_sorted
    L4_2 = L3_1.titans_arena_leagues
    L4_2 = L4_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.id
    L5_2 = 1
    L6_2 = -1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = L3_1.titans_arena_leagues
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
      L9_2 = L8_2.rating
      if L2_2 >= L9_2 then
        L10_2 = L1_2
        L9_2 = L1_2.league_reward_is_available
        L11_2 = L8_2.id
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L9_2 = true
          return L9_2
        end
      else
        L9_2 = false
        return L9_2
      end
    end
  end
end

L8_1.has_league_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = 0
  L5_2 = nil
  L6_2 = nil
  L8_2 = A0_2
  L7_2 = A0_2.action_is_active
  L9_2 = A0_2._ctx
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  if not L7_2 then
    L7_2 = L2_2
    L8_2 = L3_2
    L9_2 = L4_2
    L10_2 = 0
    return L7_2, L8_2, L9_2, L10_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_model
  L7_2 = L7_2(L8_2)
  if not A1_2 then
    L9_2 = L7_2
    L8_2 = L7_2.get_current_progress
    L8_2 = L8_2(L9_2)
    A1_2 = L8_2
  end
  L9_2 = L7_2
  L8_2 = L7_2.get_trophy_rewards
  L8_2 = L8_2(L9_2)
  L9_2 = false
  if L8_2 then
    L10_2 = A0_2._ctx
    L11_2 = L10_2
    L10_2 = L10_2.server_time
    L10_2 = L10_2(L11_2)
    L11_2 = ipairs
    L12_2 = L8_2.by_id_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.progress_target
      if A1_2 < L16_2 then
        L5_2 = L15_2
        break
      else
        L6_2 = L15_2
        L17_2 = L7_2
        L16_2 = L7_2.is_trophy_reward_available
        L18_2 = L15_2.id
        L19_2 = L10_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L4_2 = L4_2 + 1
        end
      end
    end
    if not L5_2 then
      L11_2 = L8_2.by_id_sorted
      L12_2 = L8_2.by_id_sorted
      L12_2 = #L12_2
      L5_2 = L11_2[L12_2]
      L9_2 = true
    end
  end
  if L5_2 then
    L10_2 = L5_2.progress_target
    if L6_2 then
      L11_2 = L6_2.progress_target
      if L11_2 then
        goto lbl_68
      end
    end
    L11_2 = 0
    ::lbl_68::
    L2_2 = L10_2 or L2_2
    if not L9_2 or not L10_2 then
      L2_2 = L10_2 - L11_2
    end
    L3_2 = A1_2 or L3_2
    if not L9_2 or not A1_2 then
      L3_2 = A1_2 - L11_2
    end
    if L9_2 then
      L6_2 = nil
    end
  end
  L10_2 = L2_2
  L11_2 = L3_2
  L12_2 = L4_2
  if L6_2 then
    L13_2 = L6_2.progress_target
    if L13_2 then
      goto lbl_90
    end
  end
  L13_2 = 0
  ::lbl_90::
  return L10_2, L11_2, L12_2, L13_2
end

L8_1.get_trophy_progress_data = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = nil
  L3_2 = nil
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.get_season_bonuses
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = true
    L11_2 = L3_1.titans_arena_buffs
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L9_2]
    L12_2 = nil
    L13_2 = ipairs
    L14_2 = L11_2.fields
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      if not L12_2 then
        L18_2 = TRSTR
        L19_2 = "ATTR_"
        L20_2 = L17_2
        L19_2 = L19_2 .. L20_2
        L12_2 = L18_2[L19_2]
      else
        L10_2 = false
        L18_2 = L12_2
        L19_2 = ", "
        L20_2 = TRSTR
        L21_2 = "ATTR_"
        L22_2 = L17_2
        L21_2 = L21_2 .. L22_2
        L20_2 = L20_2[L21_2]
        L12_2 = L18_2 .. L19_2 .. L20_2
      end
    end
    L13_2 = L11_2.full_value
    if L13_2 then
      L13_2 = ""
      if L13_2 then
        goto lbl_45
      end
    end
    L13_2 = "%"
    ::lbl_45::
    L14_2 = L0_1.format
    L15_2 = {}
    if L10_2 then
      L16_2 = TRSTR
      L16_2 = L16_2[A1_2]
      if L16_2 then
        goto lbl_58
      end
    end
    L16_2 = TRSTR
    L17_2 = A1_2
    L18_2 = "_c"
    L17_2 = L17_2 .. L18_2
    L16_2 = L16_2[L17_2]
    ::lbl_58::
    L15_2.fields = L12_2
    L17_2 = L11_2.arg
    L18_2 = L13_2
    L17_2 = L17_2 .. L18_2
    L15_2.value = L17_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    if not L2_2 then
      L2_2 = L14_2
    else
      L15_2 = L2_2
      L16_2 = "\n"
      L17_2 = L14_2
      L2_2 = L15_2 .. L16_2 .. L17_2
    end
    if not L3_2 then
      L3_2 = L12_2
    else
      L15_2 = L3_2
      L16_2 = ", "
      L17_2 = L12_2
      L3_2 = L15_2 .. L16_2 .. L17_2
    end
  end
  L5_2 = L2_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2[A1_2]
  L7_2.fields = L3_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L6_2(L7_2)
  return L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
end

L8_1.fill_season_bonus_caption = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = L6_1
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
  L2_2 = require
  L3_2 = "utils.unit_utils"
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_current_league
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.titans_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L3_1.titans_arena_leagues
  L6_2 = L6_2.by_id
  L7_2 = L4_2 + 1
  L6_2 = L6_2[L7_2]
  L7_2 = L5_2.max_h_level
  if not L7_2 then
    L7_2 = A0_2._ctx
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.team
    L7_2 = L7_2.level
  end
  if L6_2 then
    L8_2 = L6_2.max_h_level
    if L8_2 then
      goto lbl_34
    end
  end
  L8_2 = 1
  ::lbl_34::
  L9_2 = L3_1.titans_arena_pity
  L9_2 = L9_2.by_league_id
  L9_2 = L9_2[L4_2]
  L11_2 = A0_2
  L10_2 = A0_2.get_model
  L10_2 = L10_2(L11_2)
  L11_2 = L10_2
  L10_2 = L10_2.get_season_units
  L10_2 = L10_2(L11_2)
  L11_2 = {}
  L12_2 = {}
  L13_2 = 0
  L14_2 = A0_2._ctx
  L15_2 = L14_2
  L14_2 = L14_2.server_time
  L14_2 = L14_2(L15_2)
  L15_2 = L9_2.arena_from
  L16_2 = L9_2.arena_to
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = ipairs
    L20_2 = L3_1._titans_by_league
    L20_2 = L20_2[L18_2]
    if not L20_2 then
      L20_2 = {}
    end
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = L2_2.is_unit_active
      L25_2 = L23_2
      L26_2 = L14_2
      L24_2 = L24_2(L25_2, L26_2)
      if L24_2 then
        L24_2 = L0_1.is_element_in_table
        L25_2 = L10_2
        L26_2 = L23_2.id
        L24_2 = L24_2(L25_2, L26_2)
        if not L24_2 then
          L24_2 = table
          L24_2 = L24_2.insert
          L25_2 = L11_2
          L26_2 = L23_2
          L24_2(L25_2, L26_2)
        end
        L24_2 = A0_2._ctx
        L24_2 = L24_2.model
        L24_2 = L24_2.titans
        L25_2 = L23_2.id
        L24_2 = L24_2[L25_2]
        L26_2 = L24_2
        L25_2 = L24_2.is_unlocked
        L25_2 = L25_2(L26_2)
        if L25_2 then
          L13_2 = L13_2 + 1
        end
      end
    end
  end
  if L13_2 < 1 then
    L13_2 = 1
  end
  L16_2 = L1_2
  L15_2 = L1_2.random
  L17_2 = L9_2.min_units
  if not L17_2 then
    L17_2 = 1
  end
  L18_2 = L9_2.max_units
  if not L18_2 then
    L18_2 = 5
  end
  L15_2 = L15_2(L16_2, L17_2, L18_2)
  if L13_2 < L15_2 then
    L15_2 = L13_2
  end
  L16_2 = 1
  L17_2 = L15_2
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L20_2 = L11_2[1]
    if not L20_2 then
      break
    end
    L21_2 = L1_2
    L20_2 = L1_2.random
    L22_2 = 1
    L23_2 = #L11_2
    L20_2 = L20_2(L21_2, L22_2, L23_2)
    L21_2 = L11_2[L20_2]
    L22_2 = table
    L22_2 = L22_2.remove
    L23_2 = L11_2
    L24_2 = L20_2
    L22_2(L23_2, L24_2)
    L23_2 = L1_2
    L22_2 = L1_2.random
    L24_2 = L8_2
    L25_2 = L7_2
    L22_2 = L22_2(L23_2, L24_2, L25_2)
    L23_2 = L4_1.get_ideal
    L24_2 = L21_2.id
    L25_2 = L22_2
    L26_2 = L22_2
    L23_2 = L23_2(L24_2, L25_2, L26_2)
    L25_2 = A0_2
    L24_2 = A0_2.path_unit_proto
    L26_2 = L23_2
    L24_2(L25_2, L26_2)
    L25_2 = L1_2
    L24_2 = L1_2.random
    L26_2 = L9_2.stars_min
    L27_2 = L9_2.stars_max
    L24_2 = L24_2(L25_2, L26_2, L27_2)
    L23_2.stars = L24_2
    L23_2.selected_at = L14_2
    L24_2 = table
    L24_2 = L24_2.insert
    L25_2 = L12_2
    L26_2 = L23_2
    L24_2(L25_2, L26_2)
  end
  L17_2 = A0_2
  L16_2 = A0_2.create_clone
  L18_2 = L12_2
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L16_2.user
  L17_2.bot_type = "weak_bot"
  L17_2 = L5_2.max_h_level
  if L17_2 then
    L17_2 = L5_2.max_h_level
    L18_2 = L16_2.user
    L18_2 = L18_2.level
    if L17_2 < L18_2 then
      L17_2 = L16_2.user
      L18_2 = L5_2.max_h_level
      L17_2.level = L18_2
    end
  end
  return L16_2
end

L8_1.create_pity_opponent = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L1_2 = L6_1
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.titans_arena_leagues
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = L3_1.titans_arena_leagues
  L5_2 = L5_2.by_id
  L6_2 = L3_2 + 1
  L5_2 = L5_2[L6_2]
  L6_2 = A0_2._ctx
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L7_2 = L4_2.max_h_level
  if not L7_2 then
    L7_2 = L6_2
  end
  if L5_2 then
    L8_2 = L5_2.max_h_level
    if L8_2 then
      goto lbl_32
    end
  end
  L8_2 = 1
  ::lbl_32::
  if L3_2 == 1 then
    if L6_2 < L8_2 then
      L9_2 = L3_1.titans_arena_settings
      L9_2 = L9_2.legend_level_range
      L7_2 = L8_2 + L9_2
    else
      L9_2 = L3_1.team_levels
      L9_2 = L9_2.by_level_sorted
      L10_2 = L3_1.team_levels
      L10_2 = L10_2.by_level_sorted
      L10_2 = #L10_2
      L9_2 = L9_2[L10_2]
      L8_2 = L6_2
      L10_2 = math
      L10_2 = L10_2.min
      L11_2 = L3_1.titans_arena_settings
      L11_2 = L11_2.legend_level_range
      L11_2 = L6_2 + L11_2
      L12_2 = L9_2.max_titan_level
      L10_2 = L10_2(L11_2, L12_2)
      L7_2 = L10_2
    end
  end
  L9_2 = require
  L10_2 = "utils.unit_utils"
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = 0
  L12_2 = A0_2._ctx
  L13_2 = L12_2
  L12_2 = L12_2.server_time
  L12_2 = L12_2(L13_2)
  L13_2 = L3_1.pvp_arena_leagues
  L13_2 = L13_2.by_id_sorted
  L14_2 = #L13_2
  L14_2 = L13_2[L14_2]
  L14_2 = L14_2.id
  L15_2 = 1
  L16_2 = L14_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = ipairs
    L20_2 = L3_1._titans_by_league
    L20_2 = L20_2[L18_2]
    if not L20_2 then
      L20_2 = {}
    end
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = L9_2.is_unit_active
      L25_2 = L23_2
      L26_2 = L12_2
      L24_2 = L24_2(L25_2, L26_2)
      if L24_2 then
        L24_2 = table
        L24_2 = L24_2.insert
        L25_2 = L10_2
        L26_2 = L23_2
        L24_2(L25_2, L26_2)
        L24_2 = A0_2._ctx
        L24_2 = L24_2.model
        L24_2 = L24_2.titans
        L25_2 = L23_2.id
        L24_2 = L24_2[L25_2]
        L26_2 = L24_2
        L25_2 = L24_2.is_unlocked
        L25_2 = L25_2(L26_2)
        if L25_2 then
          L11_2 = L11_2 + 1
        end
      end
    end
  end
  if L11_2 < 1 then
    L11_2 = 1
  end
  L15_2 = {}
  L16_2 = L4_2.max_bot_units
  if not L16_2 then
    L16_2 = 5
  end
  L17_2 = math
  L17_2 = L17_2.min
  L18_2 = L11_2
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = L1_2
  L18_2 = L1_2.random
  L20_2 = L17_2
  L21_2 = L16_2
  L18_2 = L18_2(L19_2, L20_2, L21_2)
  L19_2 = 1
  L20_2 = L18_2
  L21_2 = 1
  for L22_2 = L19_2, L20_2, L21_2 do
    L23_2 = L10_2[1]
    if not L23_2 then
      break
    end
    L24_2 = L1_2
    L23_2 = L1_2.random
    L25_2 = L8_2
    L26_2 = L7_2
    L23_2 = L23_2(L24_2, L25_2, L26_2)
    L25_2 = L1_2
    L24_2 = L1_2.random
    L26_2 = 1
    L27_2 = #L10_2
    L24_2 = L24_2(L25_2, L26_2, L27_2)
    L25_2 = L10_2[L24_2]
    L26_2 = table
    L26_2 = L26_2.remove
    L27_2 = L10_2
    L28_2 = L24_2
    L26_2(L27_2, L28_2)
    L26_2 = L4_1.get_ideal
    L27_2 = L25_2.id
    L28_2 = L23_2
    L29_2 = L23_2
    L26_2 = L26_2(L27_2, L28_2, L29_2)
    L28_2 = A0_2
    L27_2 = A0_2.path_unit_proto
    L29_2 = L26_2
    L27_2(L28_2, L29_2)
    L27_2 = math
    L27_2 = L27_2.max
    L28_2 = L4_2.bot_stars_min
    if not L28_2 then
      L28_2 = 1
    end
    L29_2 = L25_2.initial_stars
    L27_2 = L27_2(L28_2, L29_2)
    L28_2 = math
    L28_2 = L28_2.max
    L29_2 = L27_2
    L30_2 = L4_2.bot_stars_max
    if not L30_2 then
      L30_2 = 5
    end
    L28_2 = L28_2(L29_2, L30_2)
    L30_2 = L1_2
    L29_2 = L1_2.random
    L31_2 = L27_2
    L32_2 = L28_2
    L29_2 = L29_2(L30_2, L31_2, L32_2)
    L26_2.stars = L29_2
    L26_2.selected_at = L12_2
    L29_2 = table
    L29_2 = L29_2.insert
    L30_2 = L15_2
    L31_2 = L26_2
    L29_2(L30_2, L31_2)
  end
  L20_2 = A0_2
  L19_2 = A0_2.create_clone
  L21_2 = L15_2
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = L19_2.user
  L20_2.bot_type = "bot"
  L20_2 = L4_2.max_h_level
  if L20_2 then
    L20_2 = L4_2.max_h_level
    L21_2 = L19_2.user
    L21_2 = L21_2.level
    if L20_2 < L21_2 then
      L20_2 = L19_2.user
      L21_2 = L4_2.max_h_level
      L20_2.level = L21_2
    end
  end
  return L19_2
end

L8_1.create_bot = L9_1
return L8_1
