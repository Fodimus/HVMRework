local L0_162073, L4_162077 = require, "utils.common"
L0_162073 = L0_162073(L4_162077)
L4_162077 = require
local L4_162077, L2_162075 = L4_162077("model.defs"), "model.defs"
L2_162075 = require
L2_162075 = L2_162075("model.constants")
local L3_162076 = L0_162073.class()

function L3_162076.init(A0_162078, A1_162079, A2_162080)
  A0_162078.id = A1_162079
  A0_162078.state = L2_162075.pvp_arena_chest_state.closed
  A0_162078.level = 0
  A0_162078.created_at = A2_162080
  A0_162078.next_state_at = 0
end

function L3_162076.start_opening(A0_162081, A1_162082, A2_162083)
  local L3_162084 = assert, A1_162082
  L3_162084(A1_162082)
  L3_162084 = assert
  local L7_162088 = L1_162074.pvp_arena_chest_types.by_id[A0_162081.id], "unknown id ", tostring(A0_162081.id)
  L3_162084 = L3_162084(L7_162088, "unknown id " .. tostring(A0_162081.id))
  L7_162088 = A0_162081.created_at
  if A1_162082 < L7_162088 then
    L7_162088 = A2_162083.throw
    L7_162088("start opening chest before it created")
    local L5_162086 = "start opening chest before it created"
  end
  L7_162088 = L2_162075.pvp_arena_chest_state
  L7_162088 = L7_162088.opening
  A0_162081.state = L7_162088
  L7_162088 = A0_162081.root
  L7_162088 = L7_162088.user
  L7_162088 = L7_162088.pvp_arena
  L7_162088 = L7_162088.last_chest_at
  if A1_162082 < L7_162088 then
    L7_162088 = A0_162081.root
    L7_162088 = L7_162088.user
    L7_162088 = L7_162088.pvp_arena
    A1_162082 = L7_162088.last_chest_at
  end
  L7_162088 = A0_162081.root
  L7_162088 = L7_162088.user
  L7_162088 = L7_162088.pvp_arena
  L7_162088.last_chest_at = A1_162082
  L7_162088 = L3_162084.time_to_open
  L7_162088 = A1_162082 + L7_162088
  A0_162081.next_state_at = L7_162088
end

function L3_162076.is_empty(A0_162089)
  local L1_162090
  L1_162090 = A0_162089.state
  L1_162090 = L1_162074.pvp_arena_chest_types
  L1_162090 = L1_162090.by_id
  L1_162090 = L1_162090[A0_162089.id]
  L1_162090 = L1_162090 == L2_162075.pvp_arena_chest_state.empty or not L1_162090
  return L1_162090
end

function L3_162076.get_def(A0_162091)
  local L1_162092, L2_162093
  L1_162092 = L1_162074.pvp_arena_chest_types
  L1_162092 = L1_162092.by_id
  L2_162093 = A0_162091.id
  L1_162092 = L1_162092[L2_162093]
  return L1_162092
end

function L3_162076.get_state(A0_162094, A1_162095)
  local L2_162096 = A0_162094.get_state_with_time, A0_162094, A1_162095
  local L2_162096, L4_162097 = L2_162096(A0_162094, A1_162095), A0_162094
  L2_162096 = L2_162096.state
  return L2_162096
end

function L3_162076.get_state_with_time(A0_162098, A1_162099)
  if A0_162098.root.user.pvp_arena:is_automode() then
    local L2_162100 = A0_162098.root.pvp_arena_chests.get_automode_chest_state, A0_162098.root.pvp_arena_chests, tonumber
    do return L2_162100(A0_162098.root.pvp_arena_chests, tonumber(A0_162098.key), A1_162099) end
    local L5_162103 = A0_162098.root.pvp_arena_chests
  end
  L2_162100 = {}
  L5_162103 = A0_162098.is_empty
  local L5_162103, L4_162102 = L5_162103(A0_162098), A0_162098
  if L5_162103 then
    L5_162103 = L2_162075.pvp_arena_chest_state
    L5_162103 = L5_162103.empty
    L2_162100.state = L5_162103
  else
    L5_162103 = A0_162098.state
    if not L5_162103 then
      L5_162103 = L2_162075.pvp_arena_chest_state
      L5_162103 = L5_162103.empty
    end
    L2_162100.state = L5_162103
    L5_162103 = L2_162100.state
    L4_162102 = L2_162075.pvp_arena_chest_state
    L4_162102 = L4_162102.opening
    if L5_162103 == L4_162102 then
      L5_162103 = A0_162098.next_state_at
      if A1_162099 >= L5_162103 then
        L5_162103 = L2_162075.pvp_arena_chest_state
        L5_162103 = L5_162103.opened
        L2_162100.state = L5_162103
      else
        L5_162103 = A0_162098.next_state_at
        L2_162100.next_state_at = L5_162103
      end
    end
  end
  return L2_162100
end

function L3_162076.get_open_cost_at(A0_162104, A1_162105)
  local L2_162106 = A0_162104.get_state_with_time, A0_162104, A1_162105
  L2_162106 = L2_162106(A0_162104, A1_162105)
  if L2_162106.state ~= L2_162075.pvp_arena_chest_state.opening then
    return A0_162104:get_open_cost(nil)
  end
  local L3_162107, L4_162108 = A0_162104.get_open_cost, A0_162104, L2_162106.next_state_at
  do return L3_162107(L4_162108, L2_162106.next_state_at - A1_162105) end
  local L5_162109 = L2_162106.next_state_at - A1_162105
end

function L3_162076.get_open_cost(A0_162110, A1_162111)
  if not A1_162111 then
    local L6_162116 = assert, L1_162074.pvp_arena_chest_types.by_id[A0_162110.id], "unknown id ", tostring(A0_162110.id)
    L6_162116 = L6_162116(L1_162074.pvp_arena_chest_types.by_id[A0_162110.id], "unknown id " .. tostring(A0_162110.id))
    A1_162111 = L6_162116.time_to_open
  end
  L6_162116 = math
  L6_162116 = L6_162116.ceil
  local L6_162116, L3_162113 = L6_162116(0.07 * A1_162111 ^ 0.73), 0.07 * A1_162111 ^ 0.73
  if L6_162116 < 1 then
    L6_162116 = 1
  end
  return L6_162116
end

function L3_162076.is_locked(A0_162117, A1_162118)
  local L2_162119
  L2_162119 = A0_162117.key
  local L3_162120 = A0_162117.get_state, A0_162117, A1_162118
  L3_162120 = L3_162120(A0_162117, A1_162118)
  if tonumber(L2_162119) == L2_162075.pvp_arena_chest_locked_slot and L3_162120 == L2_162075.pvp_arena_chest_state.empty then
    local L4_162121, L5_162122 = A0_162117.root.champion_privileges.bonus_is_available, A0_162117.root.champion_privileges, A1_162118
    local L6_162123 = A1_162118, "arena_chest"
    local L4_162121, L7_162124 = L4_162121(L5_162122, L6_162123, "arena_chest"), "arena_chest"
    L5_162122 = not L4_162121
    return L5_162122
  end
  L4_162121 = false
  return L4_162121
end

return L3_162076
