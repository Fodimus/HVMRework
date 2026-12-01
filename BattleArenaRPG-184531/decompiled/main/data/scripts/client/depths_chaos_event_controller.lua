local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = 300
L5_1 = {}
L5_1.common = "DepthsChaos_demon_15"
L5_1.halloween = "DepthsChaos_demon_1"

function L6_1(A0_2, A1_2)
  local L2_2
  A0_2._ctx = A1_2
  A0_2._season_id = nil
  A0_2._guild_id = nil
  L2_2 = {}
  A0_2.finished_season_top = L2_2
  A0_2.league = nil
  A0_2.members_top = nil
  A0_2.load_time = 0
end

L3_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.depths_chaos_event
  L3_2 = L2_2
  L2_2 = L2_2.get_def
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.reskin
  end
  L3_2 = L5_1[L3_2]
  if not L3_2 then
    L3_2 = L5_1.common
  end
  return L3_2
end

L3_1.get_event_avatar = L6_1

function L6_1(A0_2)
  local L1_2
  A0_2.members_top = nil
  A0_2.points = nil
  A0_2.top_place = nil
  A0_2.user_points = nil
  A0_2.level = nil
  A0_2.league = nil
  A0_2.load_time = 0
  A0_2._load_guild_data = nil
  A0_2._load_guild_members = nil
end

L3_1.reset_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._season_id
  if not L1_2 then
    L1_2 = false
    L2_2 = "no_action"
    return L1_2, L2_2
  end
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_18
    end
  end
  L2_2 = false
  L3_2 = "no_guild"
  do return L2_2, L3_2 end
  ::lbl_18::
  L2_2 = true
  return L2_2
end

L3_1.check_data = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._ctx
  L3_2 = L3_2.guild
  L5_2 = A0_2
  L4_2 = A0_2.check_data
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L3_2.id
    L4_2 = L4_2 == A1_2
  end
  return L4_2
end

L3_1.is_current_guild_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.check_data
  L1_2, L2_2 = L1_2(L2_2)
  if not L1_2 then
    L3_2 = false
    L4_2 = L2_2
    return L3_2, L4_2
  end
  L3_2 = A0_2._current_action
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.active
    if L4_2 then
      L4_2 = L3_2.current_season
      if L4_2 then
        goto lbl_18
      end
    end
    L4_2 = L3_2.prev_def
  end
  ::lbl_18::
  if not L4_2 then
    L5_2 = false
    L6_2 = "no_action"
    return L5_2, L6_2
  end
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.guild_join_time
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L4_2.from
  L6_2 = L5_2 <= L6_2
  L7_2 = "late_join"
  return L6_2, L7_2
end

L3_1.can_join = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_event
  L2_2 = L1_2
  L1_2 = L1_2.get_info
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  if L1_2 then
    L2_2 = L1_2.current_season
    if L2_2 then
      goto lbl_23
    end
    L2_2 = L1_2.prev_def
    if L2_2 then
      goto lbl_23
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.reset_data
  L2_2(L3_2)
  A0_2._season_id = nil
  A0_2._guild_id = nil
  A0_2._current_action = nil
  do return end
  ::lbl_23::
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_2.current_season
    L2_2 = L2_2.id
    if L2_2 then
      goto lbl_39
    end
  end
  L2_2 = L1_2.prev_def
  if L2_2 then
    L2_2 = L1_2.prev_def
    L2_2 = L2_2.id
    if L2_2 then
      goto lbl_39
    end
  end
  L2_2 = L1_2.current_season
  L2_2 = L2_2.id
  ::lbl_39::
  L3_2 = A0_2._ctx
  L3_2 = L3_2.guild
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_joined
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.id
      if L4_2 then
        goto lbl_51
      end
    end
  end
  L4_2 = nil
  ::lbl_51::
  L5_2 = A0_2._season_id
  if L5_2 == L2_2 then
    L5_2 = A0_2._guild_id
    if L5_2 == L4_2 then
      goto lbl_60
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.reset_data
  L5_2(L6_2)
  A0_2._demon_variants = nil
  ::lbl_60::
  A0_2._season_id = L2_2
  A0_2._guild_id = L4_2
  A0_2._current_action = L1_2
end

L3_1.load_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.load_info
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_data
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  if not A1_2 then
    A1_2 = A0_2._season_id
  end
  L2_2 = A0_2._guild_id
  L4_2 = A0_2
  L3_2 = A0_2.is_current_guild_data
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = nil
    return L3_2, L4_2
  end
  A0_2._load_guild_members = true
  L3_2 = {}
  L3_2.cmd = "get_depths_chaos_event_members_top"
  L4_2 = {}
  L4_2.guild_id = L2_2
  L4_2.season_id = A1_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2.at = L4_2
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.exec_server_command
  L6_2 = L3_2
  L7_2 = nil
  L8_2 = nil
  L9_2 = true
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.is_current_guild_data
  L8_2 = L2_2
  L9_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L6_2 = false
    L7_2 = nil
    return L6_2, L7_2
  end
  A0_2._load_guild_members = nil
  if L4_2 and L5_2 then
    L6_2 = L5_2.depths_chaos_event_members
    if L6_2 then
      L6_2 = L5_2.depths_chaos_event_members
      L6_2 = L6_2[1]
      if L6_2 then
        goto lbl_65
      end
    end
  end
  L6_2 = false
  L7_2 = nil
  do return L6_2, L7_2 end
  ::lbl_65::
  L7_2 = A0_2
  L6_2 = A0_2.parse_members_result
  L8_2 = L5_2.depths_chaos_event_members
  L6_2(L7_2, L8_2)
  L6_2 = true
  L7_2 = L5_2.depths_chaos_event_members
  return L6_2, L7_2
end

L3_1.load_guild_members = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.members_top = A1_2
  A0_2.user_points = 0
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.place
    if not L7_2 then
      L7_2 = L5_2
    end
    L6_2.place = L7_2
    L7_2 = L6_2.uid
    L8_2 = A0_2._ctx
    L8_2 = L8_2.user_id
    if L7_2 == L8_2 then
      L7_2 = L6_2.scores
      A0_2.user_points = L7_2
    end
  end
end

L3_1.parse_members_result = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.load_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  A0_2._load_guild_data = true
  L1_2 = A0_2._guild_id
  L2_2 = A0_2._season_id
  L4_2 = A0_2
  L3_2 = A0_2.load_group_top
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.is_current_guild_data
  L7_2 = L1_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L5_2 = false
    L6_2 = nil
    return L5_2, L6_2
  end
  if L3_2 and L4_2 then
    L5_2 = L4_2.depths_chaos_event_guild_top
    if L5_2 then
      goto lbl_35
    end
  end
  A0_2._load_guild_data = nil
  L5_2 = false
  L6_2 = nil
  do return L5_2, L6_2 end
  ::lbl_35::
  L6_2 = A0_2
  L5_2 = A0_2.parse_group_result
  L7_2 = L4_2.depths_chaos_event_guild_top
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    A0_2._load_guild_data = nil
    L5_2 = false
    L6_2 = nil
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.load_guild_members
  L7_2 = L2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.is_current_guild_data
  L9_2 = L1_2
  L10_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L7_2 = false
    L8_2 = nil
    return L7_2, L8_2
  end
  A0_2._load_guild_data = nil
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L3_1.load_guild_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  if L2_2 then
    L2_2 = A0_2._ctx
    L2_2 = L2_2.guild
    L2_2 = L2_2.id
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = nil
  ::lbl_11::
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    if L8_2 == L2_2 then
      L8_2 = A0_2._ctx
      L9_2 = L8_2
      L8_2 = L8_2.server_time
      L8_2 = L8_2(L9_2)
      A0_2.load_time = L8_2
      L8_2 = L7_2.scores
      A0_2.points = L8_2
      L8_2 = L7_2.place
      A0_2.top_place = L8_2
      L9_2 = A0_2
      L8_2 = A0_2.set_league
      L10_2 = L7_2.league
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.update_level
      L8_2(L9_2)
      L8_2 = true
      return L8_2
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.parse_group_result = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = ipairs
  L4_2 = L1_1.depths_chaos_event_progress
  L4_2 = L4_2.by_level_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.progress
    if A1_2 >= L8_2 then
      L2_2 = L7_2.level
    else
      break
    end
  end
  return L2_2
end

L3_1.cacl_level = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.points
  if not L1_2 then
    A0_2.level = nil
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.cacl_level
  L3_2 = A0_2.points
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.level = L1_2
end

L3_1.update_level = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.name
  if L2_2 ~= "depths_chaos_event_attack" then
    return
  end
  L2_2 = A1_2.depths_chaos_event_damage
  if not L2_2 then
    return
  end
  L3_2 = A0_2.points
  if L3_2 then
    L3_2 = A0_2.points
    L3_2 = L3_2 + L2_2
    A0_2.points = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.update_level
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.add_my_points
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L3_1.process_cmd_result = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.members_top
  if not L2_2 then
    return
  end
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2.members_top
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.uid
    L9_2 = A0_2._ctx
    L9_2 = L9_2.user_id
    if L8_2 == L9_2 then
      L2_2 = L7_2
      break
    end
  end
  if not L2_2 then
    L3_2 = A0_2._ctx
    L4_2 = L3_2
    L3_2 = L3_2.get_me
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
    L2_2.scores = 0
    L3_2 = A0_2.league
    L2_2.league = L3_2
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.members_top
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L2_2.scores
  L3_2 = L3_2 + A1_2
  L2_2.scores = L3_2
  L3_2 = L2_2.scores
  A0_2.user_points = L3_2
end

L3_1.add_my_points = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.is_current_guild_data
  L3_2 = A0_2._guild_id
  L4_2 = A0_2._season_id
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    L1_2 = A0_2.level
    L1_2 = A0_2.members_top
    L1_2 = A0_2._load_guild_data
    L1_2 = A0_2._load_guild_members
    L1_2 = L1_2 ~= nil and L1_2
  end
  return L1_2
end

L3_1.is_guild_data_ready = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_guild_data_ready
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._ctx
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.load_time
    L2_2 = L1_2 - L2_2
    L3_2 = L4_1
    L2_2 = L2_2 < L3_2
    return L2_2
  end
  L1_2 = false
  return L1_2
end

L3_1.is_loaded = L6_1

function L6_1(A0_2, A1_2)
  A0_2.league = A1_2
end

L3_1.set_league = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L3_2.cmd = "get_depths_chaos_event_guild_top"
  L4_2 = {}
  L4_2.guild_id = A1_2
  L4_2.season_id = A2_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2.at = L4_2
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.exec_server_command
  L6_2 = L3_2
  L7_2 = nil
  L8_2 = nil
  L9_2 = true
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.process_server_response
  L8_2 = {}
  L9_2 = L3_2.cmd
  L8_2.name = L9_2
  L9_2 = L4_2
  L10_2 = L5_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L5_2 = L7_2
  L4_2 = L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L3_1.load_group_top = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_joined
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_1.depths_chaos_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.depths_chaos_event
    L4_2 = L3_2
    L3_2 = L3_2.get_def
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_24
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_24::
  L4_2 = A0_2
  L3_2 = A0_2.load_group_top
  L5_2 = A0_2._ctx
  L5_2 = L5_2.guild
  L5_2 = L5_2.id
  L6_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = A0_2._season_id
    if A1_2 == L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.parse_group_result
      L7_2 = L4_2.depths_chaos_event_guild_top
      L5_2(L6_2, L7_2)
    end
    L5_2 = L4_2.depths_chaos_event_guild_top
    return L5_2
  else
    L5_2 = nil
    return L5_2
  end
end

L3_1.get_event_group = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.finished_season_top
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    L3_2 = A0_2.finished_season_top
    L4_2 = {}
    L3_2[A2_2] = L4_2
  end
  L3_2 = A0_2.finished_season_top
  L3_2 = L3_2[A2_2]
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L3_2 = A0_2.finished_season_top
    L3_2 = L3_2[A2_2]
    L3_2 = L3_2[A1_2]
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.load_group_top
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L3_2 or L5_2
  L5_2 = L4_2 or L5_2
  if L3_2 and L4_2 then
    L5_2 = L4_2.depths_chaos_event_guild_top
  end
  L6_2 = ipairs
  L7_2 = L5_2 or L7_2
  if not L5_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    if L11_2 == A1_2 then
      L11_2 = A0_2.finished_season_top
      L11_2 = L11_2[A2_2]
      L11_2[A1_2] = L5_2
      return L5_2
    end
  end
end

L3_1.get_finished_season_top = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L1_1.depths_chaos_event_progress
  L2_2 = L2_2.by_level_sorted
  L3_2 = nil
  L4_2 = nil
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L3_2 then
      L11_2 = L10_2.progress
      if A1_2 < L11_2 then
        L4_2 = L10_2
        break
      end
    end
    if L3_2 then
      L5_2 = L5_2 + 1
    end
    L3_2 = L10_2
  end
  if not L3_2 then
    L6_2 = nil
    return L6_2
  end
  if L4_2 then
    L6_2 = L4_2.progress
    L7_2 = L3_2.progress
    L6_2 = L6_2 - L7_2
    if L6_2 then
      goto lbl_34
    end
  end
  L6_2 = 0
  ::lbl_34::
  L7_2 = {}
  L8_2 = L3_2.level
  L7_2.level = L8_2
  L7_2.defeated = L5_2
  if L4_2 then
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = 0
    L10_2 = math
    L10_2 = L10_2.min
    L11_2 = L6_2
    L12_2 = L4_2.progress
    L12_2 = L12_2 - A1_2
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    if L8_2 then
      goto lbl_53
    end
  end
  L8_2 = 0
  ::lbl_53::
  L7_2.hp = L8_2
  L7_2.max_hp = L6_2
  L8_2 = L3_2.anim_state
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.anim_state = L8_2
  return L7_2
end

L3_1.get_progress = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_progress
  L3_2 = A0_2.points
  if not L3_2 then
    L3_2 = 0
  end
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.defeated
    L3_2 = L1_2.max_hp
    if L3_2 == 0 then
      L3_2 = math
      L3_2 = L3_2.max
      L4_2 = 0
      L5_2 = L2_2 - 1
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
    L4_2 = A0_2
    L3_2 = A0_2.get_demon_variant
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2.name_index
    L1_2.name_index = L4_2
    L4_2 = L3_2.animation_index
    L1_2.animation_index = L4_2
  end
  return L1_2
end

L3_1.get_demon = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.guild
  if not A2_2 then
    L5_2 = A0_2._current_action
    A2_2 = L5_2 or A2_2
    if L5_2 then
      L5_2 = A0_2._current_action
      A2_2 = L5_2.current_season
    end
  end
  A3_2 = L4_2 or A3_2
  if not A3_2 and L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_joined
    L5_2 = L5_2(L6_2)
    A3_2 = L5_2 or A3_2
    if L5_2 then
      A3_2 = L4_2.id
    end
  end
  L5_2 = A2_2 or L5_2
  if A2_2 then
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.depths_chaos_event
    L6_2 = L5_2
    L5_2 = L5_2.get_def
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
  end
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.demons
  end
  if L6_2 then
    L7_2 = #L6_2
    if L7_2 ~= 0 then
      goto lbl_39
    end
  end
  L7_2 = {}
  L7_2.name_index = 1
  L7_2.animation_index = 1
  do return L7_2 end
  ::lbl_39::
  if not A3_2 then
    L7_2 = {}
    L7_2.name_index = 1
    L8_2 = L6_2[1]
    L7_2.animation_index = L8_2
    return L7_2
  end
  L7_2 = L5_2.names
  if L7_2 then
    L8_2 = #L7_2
    if L8_2 ~= 0 then
      goto lbl_56
    end
  end
  L8_2 = {}
  L9_2 = 1
  L8_2[1] = L9_2
  L7_2 = L8_2
  ::lbl_56::
  L8_2 = tostring
  L9_2 = A2_2.id
  L8_2 = L8_2(L9_2)
  L9_2 = ":"
  L10_2 = tostring
  L11_2 = A3_2
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L9_2 = A0_2._demon_variants
  if L9_2 then
    L10_2 = L9_2.key
    if L10_2 == L8_2 then
      goto lbl_87
    end
  end
  L10_2 = A2_2.id
  L11_2 = A3_2 * 1000
  L10_2 = L10_2 + L11_2
  L11_2 = {}
  L11_2.key = L8_2
  L12_2 = {}
  L11_2.names = L12_2
  L12_2 = {}
  L11_2.animations = L12_2
  L12_2 = L2_1
  L13_2 = L10_2
  L12_2 = L12_2(L13_2)
  L11_2.random = L12_2
  L12_2 = {}
  L11_2.variants = L12_2
  L9_2 = L11_2
  A0_2._demon_variants = L9_2
  ::lbl_87::
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = A1_2 or L12_2
  if not A1_2 then
    L12_2 = 0
  end
  L10_2 = L10_2(L11_2, L12_2)
  A1_2 = L10_2
  while true do
    L10_2 = L9_2.variants
    L10_2 = #L10_2
    if not (A1_2 >= L10_2) then
      break
    end
    L10_2 = L9_2.names
    L10_2 = #L10_2
    if L10_2 == 0 then
      L10_2 = ipairs
      L11_2 = L7_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L9_2.names
        L15_2[L13_2] = L14_2
      end
    end
    L10_2 = L9_2.animations
    L10_2 = #L10_2
    if L10_2 == 0 then
      L10_2 = ipairs
      L11_2 = L6_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L9_2.animations
        L15_2[L13_2] = L14_2
      end
    end
    L10_2 = table
    L10_2 = L10_2.remove
    L11_2 = L9_2.names
    L12_2 = L9_2.random
    L13_2 = L12_2
    L12_2 = L12_2.random
    L14_2 = 1
    L15_2 = L9_2.names
    L15_2 = #L15_2
    L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2, L15_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = table
    L11_2 = L11_2.remove
    L12_2 = L9_2.animations
    L13_2 = L9_2.random
    L14_2 = L13_2
    L13_2 = L13_2.random
    L15_2 = 1
    L16_2 = L9_2.animations
    L16_2 = #L16_2
    L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2, L16_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    L12_2 = L9_2.variants
    L13_2 = L9_2.variants
    L13_2 = #L13_2
    L13_2 = L13_2 + 1
    L14_2 = {}
    L14_2.name_index = L10_2
    L14_2.animation_index = L11_2
    L12_2[L13_2] = L14_2
  end
  L10_2 = L9_2.variants
  L11_2 = A1_2 + 1
  L10_2 = L10_2[L11_2]
  return L10_2
end

L3_1.get_demon_variant = L6_1
return L3_1
