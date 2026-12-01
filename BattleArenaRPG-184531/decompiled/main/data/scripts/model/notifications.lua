local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1
L0_1 = require
L1_1 = "utils.time"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = 86400
L5_1 = 79200
L6_1 = 36000
L7_1 = 600
L8_1 = {}
L8_1.UTCOffset = 0
L8_1.NIGHT_BEGIN = L5_1
L8_1.NIGHT_END = L6_1
L8_1.TIME_INTERVAL = L7_1
L9_1 = "[notifications]"
L10_1 = {}
L10_1.id = "arsenal_chest"
L10_1.priority = 7
L10_1.shiftable = true

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "chests"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = L2_1.dock_chests
  L4_2 = L4_2.by_id_sorted
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.disabled
    if not L11_2 then
      L11_2 = A1_2.model
      L11_2 = L11_2.dock_chests
      L11_2 = L11_2[L9_2]
      L12_2 = L11_2
      L11_2 = L11_2.free_available
      L13_2 = A2_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L13_2 = log
        L13_2 = L13_2.debug
        L14_2 = L9_1
        L15_2 = A0_2.id
        L16_2 = L10_2.chest_type_name
        L17_2 = L12_2
        L13_2(L14_2, L15_2, L16_2, L17_2)
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L5_2
        L15_2 = {}
        L15_2.def = L10_2
        L15_2.time = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if 1 < L9_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = {}
      L13_2.name = "arsenal_chest_mult"
      L14_2 = L10_2.time
      L14_2 = A2_2 + L14_2
      L13_2.time = L14_2
      L13_2.config = A0_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = {}
      L14_2 = "arsenal_chest_"
      L15_2 = L10_2.def
      L15_2 = L15_2.chest_type_name
      L14_2 = L14_2 .. L15_2
      L13_2.name = L14_2
      L14_2 = L10_2.time
      L14_2 = A2_2 + L14_2
      L13_2.time = L14_2
      L13_2.config = A0_2
      L11_2(L12_2, L13_2)
    end
  end
  return L3_2
end

L10_1.schedule = L11_1
L11_1 = {}
L11_1.id = "arena"
L11_1.priority = 10
L11_1.shiftable = true
L12_1 = {}
L12_1.id = "challenge_goal"
L12_1.priority = 11
L12_1.shiftable = true

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "challenge"
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = {}
  L5_2 = A1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.challenge
  L7_2 = L5_2
  L6_2 = L5_2.get_goal_state
  L6_2 = L6_2(L7_2)
  L7_2 = L1_1.challenge_goal_state
  L7_2 = L7_2.accept
  if L6_2 == L7_2 then
    L8_2 = L5_2
    L7_2 = L5_2.goal_end_at
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    if A2_2 < L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L4_2
      L10_2 = {}
      L10_2.name = "challenge_goal"
      L10_2.time = L7_2
      L10_2.config = A0_2
      L8_2(L9_2, L10_2)
    end
  end
  return L4_2
end

L12_1.schedule = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "pvp"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = A1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L4_2 = L4_2.first_soul_chest_in_row_genereted_at
  if A2_2 < L4_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L3_2
    L7_2 = {}
    L7_2.name = "arena_can_get_magic_chest"
    L7_2.time = L4_2
    L7_2.config = A0_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.is_automode
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = 0
    L6_2 = 1
    L7_2 = L1_1.pvp_arena_chest_slots
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = A1_2.model
      L10_2 = L10_2.pvp_arena_chests
      L10_2 = L10_2[L9_2]
      L11_2 = L10_2
      L10_2 = L10_2.get_state_with_time
      L12_2 = A2_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2.state
      L12_2 = L1_1.pvp_arena_chest_state
      L12_2 = L12_2.opening
      if L11_2 == L12_2 then
        L11_2 = L10_2.next_state_at
        L5_2 = L5_2 + L11_2
      else
        L11_2 = L10_2.state
        L12_2 = L1_1.pvp_arena_chest_state
        L12_2 = L12_2.closed
        if L11_2 == L12_2 then
          L11_2 = L2_1.pvp_arena_chest_types
          L11_2 = L11_2.by_id
          L12_2 = A1_2.model
          L12_2 = L12_2.pvp_arena_chests
          L12_2 = L12_2[L9_2]
          L12_2 = L12_2.id
          L11_2 = L11_2[L12_2]
          L12_2 = L11_2.time_to_open
          L5_2 = L5_2 + L12_2
        end
      end
    end
    if 0 < L5_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L3_2
      L8_2 = {}
      L8_2.name = "arena_all_opened"
      L8_2.time = L5_2
      L8_2.config = A0_2
      L6_2(L7_2, L8_2)
    end
  else
    L5_2 = false
    L6_2 = false
    L7_2 = 1
    L8_2 = L1_1.pvp_arena_chest_slots
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = A1_2.model
      L11_2 = L11_2.pvp_arena_chests
      L11_2 = L11_2[L10_2]
      L12_2 = L11_2
      L11_2 = L11_2.get_state
      L13_2 = A2_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L1_1.pvp_arena_chest_state
      L12_2 = L12_2.opening
      if L11_2 == L12_2 then
        L6_2 = true
        L12_2 = A1_2.model
        L12_2 = L12_2.pvp_arena_chests
        L12_2 = L12_2[L10_2]
        L12_2 = L12_2.next_state_at
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L3_2
        L15_2 = {}
        L15_2.name = "arena_has_opened"
        L15_2.time = L12_2
        L15_2.config = A0_2
        L13_2(L14_2, L15_2)
      else
        L12_2 = L1_1.pvp_arena_chest_state
        L12_2 = L12_2.closed
        if L11_2 == L12_2 then
          L5_2 = true
        end
      end
    end
    if not L6_2 and L5_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L3_2
      L9_2 = {}
      L9_2.name = "arena_can_open"
      L10_2 = A2_2 + 300
      L9_2.time = L10_2
      L9_2.config = A0_2
      L7_2(L8_2, L9_2)
    end
  end
  return L3_2
end

L11_1.schedule = L13_1
L13_1 = {}
L13_1.id = "guild"
L13_1.priority = 9
L13_1.shiftable = true

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "guild"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = A1_2.model
  L4_2 = L4_2.item_requests
  L5_2 = L4_2
  L4_2 = L4_2.check_request_allow
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L3_2
    L8_2 = {}
    L8_2.name = "guild_can_request_item"
    L9_2 = A2_2 + L5_2
    L8_2.time = L9_2
    L8_2.config = A0_2
    L6_2(L7_2, L8_2)
  end
  return L3_2
end

L13_1.schedule = L14_1
L14_1 = {}
L14_1.id = "daily_quests"
L14_1.priority = 8
L14_1.shiftable = false

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = {}
  L4_2 = L0_1.secs_from_day_start
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.quests_daily
  L5_2 = L5_2.by_id
  L6_2 = A1_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.tz
  L7_2 = pairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.progress_type
    if L12_2 == "login" then
      L12_2 = L11_2.rewards
      L12_2 = #L12_2
      if 0 < L12_2 then
        L12_2 = L11_2.rewards
        L12_2 = L12_2[1]
        L12_2 = L12_2.type
        L13_2 = L1_1.reward_type
        L13_2 = L13_2.energy
        if L12_2 == L13_2 then
          L12_2 = ipairs
          L13_2 = L11_2.triggers
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L17_2 = L16_2.type
            L18_2 = L1_1.quest_trigger_type
            L18_2 = L18_2.daily_time_after
            if L17_2 == L18_2 then
              L17_2 = L16_2.value
              L17_2 = L17_2 - L6_2
              if L4_2 >= L17_2 then
                L18_2 = L4_1
                L17_2 = L17_2 + L18_2
              end
              L18_2 = table
              L18_2 = L18_2.insert
              L19_2 = L3_2
              L20_2 = {}
              L20_2.name = "free_energy"
              L21_2 = L17_2 + A2_2
              L21_2 = L21_2 - L4_2
              L20_2.time = L21_2
              L20_2.config = A0_2
              L18_2(L19_2, L20_2)
              break
            end
          end
        end
      end
    end
  end
  return L3_2
end

L14_1.schedule = L15_1
L15_1 = {}
L15_1.id = "daily_gift"
L15_1.priority = 1
L15_1.shiftable = true

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = require
  L5_2 = "model.daily_gift_drop"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.is_time_to_get_gift
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = A2_2
  L7_2 = L4_2.time_next_reset
  L8_2 = A1_2
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2 - 14400
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L3_2
  L8_2 = {}
  L8_2.name = "daily_gift"
  L8_2.time = L5_2
  L8_2.config = A0_2
  L6_2(L7_2, L8_2)
  return L3_2
end

L15_1.schedule = L16_1
L16_1 = {}
L16_1.id = "skill_points"
L16_1.priority = 1
L16_1.shiftable = true

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_max_skillpoints
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_skillpoints
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 > L6_2 then
    L7_2 = A1_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.stats
    L7_2 = L7_2.skillpoints_last_update_at
    L8_2 = A1_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L8_2 = L8_2.skillpoints
    L9_2 = L5_2 - L8_2
    L10_2 = L2_1.settings
    L10_2 = L10_2.skill_level_up_points_cd
    L9_2 = L9_2 * L10_2
    L9_2 = L9_2 + L7_2
    if L4_2 < L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = {}
      L12_2.name = "skill_points"
      L12_2.time = L9_2
      L12_2.config = A0_2
      L10_2(L11_2, L12_2)
    end
  end
  return L3_2
end

L16_1.schedule = L17_1
L17_1 = {}
L17_1.id = "energy_full"
L17_1.priority = 1
L17_1.shiftable = true

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = {}
  L4_2 = A1_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_energy_info
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.current
  L6_2 = L4_2.max
  if L5_2 >= L6_2 then
    return
  end
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L3_2
  L7_2 = {}
  L7_2.name = "energy_full"
  L8_2 = L4_2.max_get_time
  L8_2 = A2_2 + L8_2
  L7_2.time = L8_2
  L7_2.config = A0_2
  L5_2(L6_2, L7_2)
  return L3_2
end

L17_1.schedule = L18_1
L18_1 = {}
L18_1.id = "game_events"
L18_1.priority = 1
L18_1.shiftable = false

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = nil
  L2_2 = A0_2.name
  if L2_2 == "offer_shop_need_hero_pack" then
    L2_2 = L2_1.offer_pack_items
    L2_2 = L2_2.by_action_name
    L3_2 = A0_2.name
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = L2_2[1]
      if L3_2 then
        L3_2 = L2_2[1]
        L3_2 = L3_2.rewards
        L3_2 = L3_2[1]
        if L3_2 then
          L3_2 = L2_2[1]
          L3_2 = L3_2.rewards
          L3_2 = L3_2[1]
          L1_2 = L3_2.id
        end
      end
    end
  end
  return L1_2
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = nil
  L2_2 = A0_2.name
  if L2_2 == "cyber" then
    L2_2 = A0_2.start_at
    if L2_2 then
      L2_2 = L2_1
      L3_2 = L2_2
      L2_2 = L2_2.get_cyber_season
      L4_2 = A0_2.start_at
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L3_2 = L2_1.collection_seasons
        L3_2 = L3_2.by_id
        L3_2 = L3_2[L2_2]
        if L3_2 then
          L4_2 = L3_2.reskin
          if L4_2 then
            L4_2 = "_"
            L5_2 = L3_2.reskin
            L1_2 = L4_2 .. L5_2
          end
        end
      end
    end
  end
  return L1_2
end

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get_all
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.model
    L10_2 = L10_2.actions
    L11_2 = L10_2
    L10_2 = L10_2.get_notification_time
    L12_2 = L9_2
    L13_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = L19_1
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L12_2 = L20_1
      L13_2 = L9_2
      L12_2 = L12_2(L13_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L3_2
      L15_2 = {}
      L15_2.name = "game_actions"
      L16_2 = L9_2.name
      L15_2.action_name = L16_2
      L15_2.time = L10_2
      L15_2.config = A0_2
      L15_2.text_params = L11_2
      L15_2.reskin = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  return L3_2
end

L18_1.schedule = L21_1
L21_1 = {}
L21_1.id = "boss_attackpoints"
L21_1.priority = 1
L21_1.shiftable = true

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "guild_boss"
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if not L5_2 then
    return
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_boss_attackpoints_info
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.current
  L7_2 = L5_2.max
  if L6_2 >= L7_2 then
    return
  end
  L6_2 = L5_2.max_get_time
  L6_2 = A2_2 + L6_2
  L7_2 = L4_2.end_at
  if L7_2 then
    L7_2 = L4_2.end_at
    if L6_2 > L7_2 then
      return
    end
  end
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = L3_2
  L9_2 = {}
  L9_2.name = "boss_attackpoints"
  L9_2.time = L6_2
  L9_2.config = A0_2
  L7_2(L8_2, L9_2)
  return L3_2
end

L21_1.schedule = L22_1
L22_1 = {}
L22_1.id = "subscribe_end"
L22_1.priority = 7
L22_1.shiftable = true

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = pairs
  L6_2 = L2_1.donate
  L6_2 = L6_2.by_id
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.model
    L10_2 = L10_2.donate
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2.def
    L11_2 = L11_2.type
    L12_2 = L1_1.donate_type
    L12_2 = L12_2.subscribe
    if L11_2 ~= L12_2 then
      L11_2 = L10_2.def
      L11_2 = L11_2.type
      L12_2 = L1_1.donate_type
      L12_2 = L12_2.autoprolongation_subscribe
      if L11_2 ~= L12_2 then
        goto lbl_46
      end
    end
    L12_2 = L10_2
    L11_2 = L10_2.state
    L13_2 = L4_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L1_1.donate_state
    L12_2 = L12_2.active
    if L11_2 == L12_2 then
      L11_2 = L10_2.last_purchased_at
      L13_2 = L10_2
      L12_2 = L10_2.get_period
      L12_2 = L12_2(L13_2)
      L13_2 = L11_2 + L12_2
      if L4_2 < L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L3_2
        L15_2 = {}
        L15_2.name = "subscribe_end"
        L16_2 = L11_2 + L12_2
        L15_2.time = L16_2
        L15_2.config = A0_2
        L13_2(L14_2, L15_2)
      end
    end
    ::lbl_46::
  end
  return L3_2
end

L22_1.schedule = L23_1
L23_1 = {}
L23_1.id = "seasons"
L23_1.priority = 5
L23_1.shiftable = true

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.season_battle
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  return L3_2
end

L23_1.schedule = L24_1
L24_1 = {}
L24_1.id = "beginner_booster_end"
L24_1.priority = 7
L24_1.shiftable = true

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "beginner_booster"
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = {}
  L5_2 = A1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.beginner_booster
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L4_2
  L8_2 = A2_2
  L9_2 = A0_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  return L4_2
end

L24_1.schedule = L25_1
L25_1 = {}
L25_1.id = "daily_inbox_rewards"
L25_1.priority = 7
L25_1.shiftable = true

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "daily_inbox_rewards"
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = {}
  L5_2 = A1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.daily_inbox_rewards
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L4_2
  L8_2 = A2_2
  L9_2 = A0_2
  L10_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  return L4_2
end

L25_1.schedule = L26_1
L26_1 = {}
L26_1.id = "campaign_bp"
L26_1.priority = 5
L26_1.shiftable = true

function L27_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.campaign_battle_pass
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  return L3_2
end

L26_1.schedule = L27_1
L27_1 = {}
L27_1.id = "assignments"
L27_1.priority = 5
L27_1.shiftable = true

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.assignments
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  return L3_2
end

L27_1.schedule = L28_1
L28_1 = {}
L28_1.id = "eq_arena"
L28_1.priority = 12
L28_1.shiftable = true

function L29_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2
  L10_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  return L3_2
end

L28_1.schedule = L29_1
L29_1 = {}
L29_1.id = "titans_arena"
L29_1.priority = 12
L29_1.shiftable = true

function L30_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.titans_arena
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2
  L10_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  return L3_2
end

L29_1.schedule = L30_1
L30_1 = {}
L30_1.id = "hero_event"
L30_1.priority = 14
L30_1.shiftable = true

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "hero_event"
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = L4_2.start_at
    if L5_2 then
      L5_2 = L4_2.start_at
      if A2_2 < L5_2 then
        L5_2 = L4_2.start_at
        L6_2 = A1_2.model
        L6_2 = L6_2.actions
        L6_2 = L6_2.hero_event
        L7_2 = L6_2
        L6_2 = L6_2.get_next_start
        L8_2 = L5_2
        L6_2, L7_2 = L6_2(L7_2, L8_2)
        if L7_2 then
          L8_2 = L7_2.reskin
          if L8_2 then
            goto lbl_30
          end
        end
        L8_2 = "common"
        ::lbl_30::
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = {}
        L12_2 = "hero_event."
        L13_2 = L8_2
        L12_2 = L12_2 .. L13_2
        L11_2.name = L12_2
        L11_2.time = L5_2
        L11_2.config = A0_2
        L11_2.is_night = false
        L9_2(L10_2, L11_2)
      end
    end
  end
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = A1_2.model
    L5_2 = L5_2.user
    L6_2 = L5_2
    L5_2 = L5_2.get_he_attack_info
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.current
    L7_2 = L5_2.max
    if L6_2 < L7_2 then
      L6_2 = L5_2.max_get_time
      L6_2 = A2_2 + L6_2
      L7_2 = L4_2.end_at
      if L6_2 < L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L3_2
        L9_2 = {}
        L9_2.name = "he_attacks_full"
        L9_2.time = L6_2
        L9_2.config = A0_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  return L3_2
end

L30_1.schedule = L31_1
L31_1 = {}
L31_1.id = "bingo_titans"
L31_1.priority = 13
L31_1.shiftable = true

function L32_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.bingo_titans
  L6_2 = L5_2
  L5_2 = L5_2.schedule_notifications
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2
  L10_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  return L3_2
end

L31_1.schedule = L32_1
L32_1 = {}
L32_1.id = "depths_chaos"
L32_1.priority = 14
L32_1.shiftable = true

function L33_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "depths_chaos"
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = L4_2.start_at
    if L5_2 then
      L5_2 = L4_2.start_at
      if A2_2 < L5_2 then
        L5_2 = L4_2.start_at
        L6_2 = A1_2.model
        L6_2 = L6_2.actions
        L6_2 = L6_2.depths_chaos
        L7_2 = L6_2
        L6_2 = L6_2.get_next_start
        L8_2 = L5_2
        L6_2, L7_2 = L6_2(L7_2, L8_2)
        if L7_2 then
          L8_2 = L7_2.reskin
          if L8_2 then
            goto lbl_30
          end
        end
        L8_2 = "common"
        ::lbl_30::
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = {}
        L12_2 = "depths_chaos."
        L13_2 = L8_2
        L12_2 = L12_2 .. L13_2
        L11_2.name = L12_2
        L11_2.time = L5_2
        L11_2.config = A0_2
        L11_2.is_night = false
        L9_2(L10_2, L11_2)
        if L7_2 then
          L9_2 = A1_2.model
          L9_2 = L9_2.depths_chaos_event
          L10_2 = L9_2
          L9_2 = L9_2.get_def
          L11_2 = L7_2
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L3_2
            L11_2 = {}
            L11_2.name = "depths_chaos_event"
            L11_2.time = L5_2
            L11_2.config = A0_2
            L11_2.is_night = false
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  end
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = A1_2.model
    L5_2 = L5_2.user
    L6_2 = L5_2
    L5_2 = L5_2.get_depths_chaos_attack_info
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.current
    L7_2 = L5_2.max
    if L6_2 < L7_2 then
      L6_2 = L5_2.max_get_time
      L6_2 = A2_2 + L6_2
      L7_2 = L4_2.end_at
      if L6_2 < L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L3_2
        L9_2 = {}
        L9_2.name = "depths_chaos_attack_full"
        L9_2.time = L6_2
        L9_2.config = A0_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  return L3_2
end

L32_1.schedule = L33_1
L33_1 = {}
L34_1 = L12_1
L35_1 = L10_1
L36_1 = L11_1
L37_1 = L13_1
L38_1 = L14_1
L39_1 = L15_1
L40_1 = L16_1
L41_1 = L17_1
L42_1 = L21_1
L43_1 = L18_1
L44_1 = L22_1
L45_1 = L23_1
L46_1 = L24_1
L47_1 = L25_1
L48_1 = L27_1
L49_1 = L26_1
L50_1 = L28_1
L51_1 = L29_1
L52_1 = L30_1
L53_1 = L31_1
L54_1 = L32_1
L33_1[1] = L34_1
L33_1[2] = L35_1
L33_1[3] = L36_1
L33_1[4] = L37_1
L33_1[5] = L38_1
L33_1[6] = L39_1
L33_1[7] = L40_1
L33_1[8] = L41_1
L33_1[9] = L42_1
L33_1[10] = L43_1
L33_1[11] = L44_1
L33_1[12] = L45_1
L33_1[13] = L46_1
L33_1[14] = L47_1
L33_1[15] = L48_1
L33_1[16] = L49_1
L33_1[17] = L50_1
L33_1[18] = L51_1
L33_1[19] = L52_1
L33_1[20] = L53_1
L33_1[21] = L54_1
L8_1.notification_list = L33_1
L33_1 = {}
L33_1.id = "markets"
L33_1.priority = 1
L33_1.shiftable = true

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.check_area_unlock
  L6_2 = "market"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.model
  L4_2 = L4_2.shop_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_next_refresh_time_from
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A1_2
  L7_2 = {}
  L7_2.name = "shops_update"
  L7_2.time = L4_2
  L7_2.config = A0_2
  L5_2(L6_2, L7_2)
end

L33_1.schedule_markets_update = L34_1

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.check_area_unlock
  L6_2 = "market"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.model
  L4_2 = L4_2.shop_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_next_refresh_time_from
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  while true do
    L5_2 = A2_2.model
    L5_2 = L5_2.shop_market
    L6_2 = L5_2
    L5_2 = L5_2.get_next_refresh_time_from
    L7_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 ~= L4_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A1_2
      L8_2 = {}
      L8_2.name = "port_update"
      L8_2.time = L5_2
      L8_2.config = A0_2
      L6_2(L7_2, L8_2)
      break
    end
    A3_2 = L5_2 + 1
  end
end

L33_1.schedule_port_updates = L34_1

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.schedule_markets_update
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L4_2 = A0_2.schedule_port_updates
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  return L3_2
end

L33_1.schedule = L34_1
L34_1 = table
L34_1 = L34_1.insert
L35_1 = L8_1.notification_list
L36_1 = L33_1
L34_1(L35_1, L36_1)

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.secs_from_day_start
  L2_2 = L8_1.UTCOffset
  L2_2 = A0_2 + L2_2
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1
  L2_2 = L1_2 > L2_2
  return L2_2
end

L8_1.is_day_time = L34_1

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  L4_2 = A0_2 < A3_2 and A2_2 < A1_2
  return L4_2
end

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.config
    L1_3 = L1_3.priority
    L1_3 = L2_2[L1_3]
    if L1_3 then
      L2_3 = table
      L2_3 = L2_3.insert
      L3_3 = L1_3
      L4_3 = A0_3
      L2_3(L3_3, L4_3)
    else
      L2_3 = {}
      L3_3 = A0_3
      L4_3 = A0_3.config
      L4_3 = L4_3.priority
      L2_3.priority = L4_3
      L2_3[1] = L3_3
      L1_3 = L2_3
      L2_3 = A0_3.config
      L2_3 = L2_3.priority
      L2_2[L2_3] = L1_3
    end
  end
  
  L4_2 = ipairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_2
    L10_2 = L8_2
    L9_2(L10_2)
  end
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.sort
    L11_2 = L9_2
    
    function L12_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.time
      L3_3 = A1_3.time
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  return L4_2
end

L8_1.prepare_notifications = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = {}
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L2_3 = A1_3.time
    L3_3 = A2_2
    L3_3 = L2_3 + L3_3
    L4_3 = #A0_3
    L4_3 = L4_3 + 1
    L5_3 = ipairs
    L6_3 = A0_3
    L5_3, L6_3, L7_3 = L5_3(L6_3)
    for L8_3, L9_3 in L5_3, L6_3, L7_3 do
      L10_3 = L34_1
      L11_3 = L9_3.time
      L12_3 = L9_3.time
      L13_3 = A2_2
      L12_3 = L12_3 + L13_3
      L13_3 = L2_3
      L14_3 = L3_3
      L10_3 = L10_3(L11_3, L12_3, L13_3, L14_3)
      if L10_3 then
        L10_3 = log
        L10_3 = L10_3.debug
        L11_3 = L9_1
        L12_3 = A1_3.config
        L12_3 = L12_3.id
        L13_3 = "intersect"
        L14_3 = L9_3.config
        L14_3 = L14_3.id
        L15_3 = "skip add"
        L10_3(L11_3, L12_3, L13_3, L14_3, L15_3)
        L10_3 = false
        return L10_3
      else
        L10_3 = L9_3.time
        if L3_3 <= L10_3 then
          L4_3 = L8_3
          break
        end
      end
    end
    L5_3 = log
    L5_3 = L5_3.debug
    L6_3 = L9_1
    L7_3 = "add"
    L8_3 = A1_3.config
    L8_3 = L8_3.id
    L9_3 = "at"
    L10_3 = L4_3
    L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
    L5_3 = table
    L5_3 = L5_3.insert
    L6_3 = A0_3
    L7_3 = L4_3
    L8_3 = A1_3
    L5_3(L6_3, L7_3, L8_3)
    L5_3 = true
    return L5_3
  end
  
  L4_2.add = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L3_3 = A1_3.time
    L4_3 = A2_2
    L4_3 = L3_3 + L4_3
    L5_3 = 1
    while true do
      L6_3 = A0_3[L5_3]
      if not L6_3 then
        break
      end
      L6_3 = A0_3[L5_3]
      L7_3 = L34_1
      L8_3 = L6_3.time
      L9_3 = L6_3.time
      L10_3 = A2_2
      L9_3 = L9_3 + L10_3
      L10_3 = L3_3
      L11_3 = L4_3
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
      if L7_3 then
        break
      end
      L5_3 = L5_3 + 1
    end
    while true do
      L6_3 = A0_3[L5_3]
      if not L6_3 then
        break
      end
      L6_3 = A0_3[L5_3]
      if not L6_3 then
        break
      end
      L7_3 = L34_1
      L8_3 = L6_3.time
      L9_3 = L6_3.time
      L10_3 = A2_2
      L9_3 = L9_3 + L10_3
      L10_3 = L3_3
      L11_3 = L4_3
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
      if L7_3 then
        L7_3 = L6_3.time
        L8_3 = A2_2
        L3_3 = L7_3 + L8_3
        L7_3 = A2_2
        L4_3 = L3_3 + L7_3
        L5_3 = L5_3 + 1
      else
        break
      end
    end
    A1_3.time = L3_3
    L6_3 = table
    L6_3 = L6_3.insert
    L7_3 = A0_3
    L8_3 = L5_3
    L9_3 = A1_3
    L6_3(L7_3, L8_3, L9_3)
    L6_3 = true
    return L6_3
  end
  
  L4_2.add_shifted = L5_2
  L5_2 = ipairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = L4_2
      L15_2 = L4_2.add
      L17_2 = L14_2
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L14_2.scheduled = true
        L15_2 = A3_2
        L16_2 = L14_2.time
        L15_2 = L15_2(L16_2)
        L15_2 = not L15_2
        L14_2.is_night = L15_2
      end
    end
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.scheduled
      if not L15_2 then
        L15_2 = L14_2.config
        L15_2 = L15_2.shiftable
        if L15_2 then
          L16_2 = L4_2
          L15_2 = L4_2.add_shifted
          L17_2 = L14_2
          L15_2 = L15_2(L16_2, L17_2)
          if L15_2 then
            L14_2.scheduled = true
            L15_2 = A3_2
            L16_2 = L14_2.time
            L15_2 = L15_2(L16_2)
            L15_2 = not L15_2
            L14_2.is_night = L15_2
          end
        end
      end
    end
  end
  return L4_2
end

L8_1.scedule_events = L35_1

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  L5_2 = ipairs
  L6_2 = L8_1.notification_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = L4_2[L10_2]
    L11_2 = type
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 == "nil" then
      L10_2 = true
    end
    L9_2.is_chosen = L10_2
    if L10_2 then
      L12_2 = L9_2
      L11_2 = L9_2.schedule
      L13_2 = A0_2
      L14_2 = A1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = L3_1.extend_list
        L13_2 = L3_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  return L3_2
end

L8_1.collect_notifications = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L8_1.prepare_notifications
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L8_1.scedule_events
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = L7_1
  L7_2 = L8_1.is_day_time
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

L8_1.schedule_notifications = L35_1

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.collect_notifications
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L8_1.schedule_notifications
  L5_2 = L3_2
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

L8_1.get_sheduled_events = L35_1
return L8_1
