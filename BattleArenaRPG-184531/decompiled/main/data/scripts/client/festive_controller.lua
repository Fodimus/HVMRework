local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = 300

function L5_1(A0_2, A1_2)
  local L2_2
  A0_2._ctx = A1_2
  A0_2._season_id = nil
  L2_2 = {}
  A0_2.finished_season_top = L2_2
  A0_2.league = nil
  A0_2.members_top = nil
  A0_2.load_time = 0
end

L3_1._init = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2._load_guild_data
  if not L1_2 then
    A0_2.members_top = nil
    A0_2.points = nil
    A0_2.top_place = nil
    A0_2.user_points = nil
    A0_2.level = nil
  end
end

L3_1.reset_data = L5_1

function L5_1(A0_2)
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

L3_1.check_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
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
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.guild_join_time
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2._current_action
  L3_2 = L3_2.start_at
  L3_2 = L2_2 < L3_2
  L4_2 = "late_join"
  return L3_2, L4_2
end

L3_1.can_join = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.festive_event
  L2_2 = L1_2
  L1_2 = L1_2.get_info
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    A0_2._season_id = nil
    A0_2._current_action = nil
    return
  end
  L2_2 = L1_2.state
  L3_2 = L1_1.challenge_action_state
  L3_2 = L3_2.active
  if L2_2 ~= L3_2 then
    L2_2 = L1_2.state
    L3_2 = L1_1.challenge_action_state
    L3_2 = L3_2.anonce
    if L2_2 ~= L3_2 then
      goto lbl_30
    end
  end
  L2_2 = L1_2.def
  L2_2 = L2_2.id
  A0_2._season_id = L2_2
  A0_2._current_action = L1_2
  goto lbl_39
  ::lbl_30::
  L2_2 = L1_2.state
  L3_2 = L1_1.challenge_action_state
  L3_2 = L3_2.finished
  if L2_2 == L3_2 then
    L2_2 = L1_2.prev_def
    L2_2 = L2_2.id
    A0_2._season_id = L2_2
    A0_2._current_action = L1_2
  end
  ::lbl_39::
end

L3_1.load_info = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.check_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  A0_2._load_guild_members = true
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  if L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.guild
    L1_2 = L1_2.id
    if L1_2 then
      goto lbl_17
    end
  end
  L1_2 = nil
  ::lbl_17::
  L2_2 = {}
  L2_2.cmd = "get_festive_members_top"
  L3_2 = {}
  L3_2.guild_id = L1_2
  L4_2 = A0_2._season_id
  L3_2.season_id = L4_2
  L2_2.params = L3_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2.at = L3_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.exec_server_command
  L5_2 = L2_2
  L6_2 = nil
  L7_2 = nil
  L8_2 = true
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2._load_guild_members = nil
  if L3_2 and L4_2 then
    L5_2 = L4_2.festive_members
    if L5_2 then
      goto lbl_48
    end
  end
  L5_2 = false
  L6_2 = nil
  do return L5_2, L6_2 end
  ::lbl_48::
  L6_2 = A0_2
  L5_2 = A0_2.parse_members_result
  L7_2 = L4_2.festive_members
  L5_2(L6_2, L7_2)
end

L3_1.load_guild_members = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.members_top = A1_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.uid
    L8_2 = A0_2._ctx
    L8_2 = L8_2.user_id
    if L7_2 == L8_2 then
      L7_2 = L6_2.scores
      if not L7_2 then
        L7_2 = 0
      end
      A0_2.user_points = L7_2
      break
    end
  end
end

L3_1.parse_members_result = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.check_data
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  A0_2._load_guild_data = true
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  if L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.guild
    L1_2 = L1_2.id
    if L1_2 then
      goto lbl_17
    end
  end
  L1_2 = nil
  ::lbl_17::
  L3_2 = A0_2
  L2_2 = A0_2.load_group_top
  L4_2 = L1_2
  L5_2 = A0_2._season_id
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._load_guild_data = nil
  if L2_2 and L3_2 then
    L4_2 = L3_2.festive_group
    if L4_2 then
      goto lbl_32
    end
  end
  L4_2 = false
  L5_2 = nil
  do return L4_2, L5_2 end
  ::lbl_32::
  L5_2 = A0_2
  L4_2 = A0_2.parse_group_result
  L6_2 = L3_2.festive_group
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.hack_season_rewarded
  L6_2 = L1_2
  L4_2(L5_2, L6_2)
end

L3_1.load_guild_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  A0_2.load_time = L2_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  if L2_2 then
    L2_2 = A0_2._ctx
    L2_2 = L2_2.guild
    L2_2 = L2_2.id
    if L2_2 then
      goto lbl_15
    end
  end
  L2_2 = nil
  ::lbl_15::
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    if L8_2 == L2_2 then
      L8_2 = L7_2.scores
      A0_2.points = L8_2
      L8_2 = L7_2.place
      A0_2.top_place = L8_2
      break
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_level
  L3_2(L4_2)
end

L3_1.parse_group_result = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = ipairs
  L4_2 = L2_1.festive_event_progress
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

L3_1.cacl_level = L5_1

function L5_1(A0_2)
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

L3_1.update_level = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.name
  if L2_2 == "festive_event_collect" then
    L2_2 = A0_2.points
    if L2_2 then
      L2_2 = A0_2.points
      L2_2 = L2_2 + 1
      A0_2.points = L2_2
      L3_2 = A0_2
      L2_2 = A0_2.update_level
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.add_my_points
      L4_2 = 1
      L2_2(L3_2, L4_2)
    end
  end
end

L3_1.process_cmd_result = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.user_points
  if L2_2 then
    L2_2 = A0_2.members_top
    if L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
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

L3_1.add_my_points = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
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

L3_1.is_loaded = L5_1

function L5_1(A0_2, A1_2)
  A0_2.league = A1_2
end

L3_1.set_league = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L3_2.cmd = "get_festive_guild_group"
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

L3_1.load_group_top = L5_1

function L5_1(A0_2, A1_2)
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
  L2_2 = L2_1.festive_event
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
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
      L7_2 = L4_2.festive_group
      L5_2(L6_2, L7_2)
    end
    L5_2 = L4_2.festive_group
    return L5_2
  else
    L5_2 = nil
    return L5_2
  end
end

L3_1.get_event_group = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = A0_2._season_id
  L2_2 = A0_2.finished_season_top
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L2_2 = A0_2.finished_season_top
    L2_2 = L2_2[L1_2]
    L3_2 = L1_2
    return L2_2, L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_event_group
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.finished_season_top
    L3_2[L1_2] = L2_2
    L3_2 = L2_2
    L4_2 = L1_2
    return L3_2, L4_2
  end
  L3_2 = nil
  L4_2 = L1_2
  return L3_2, L4_2
end

L3_1.get_last_season_top = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  if L3_2 then
    L5_2 = A0_2.finished_season_top
    L5_2 = L5_2[A2_2]
    L6_2 = L4_2.festive_group
    L5_2[A1_2] = L6_2
    L5_2 = A0_2.finished_season_top
    L5_2 = L5_2[A2_2]
    L5_2 = L5_2[A1_2]
    return L5_2
  end
end

L3_1.get_finished_season_top = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L2_1.festive_event_settings
  L2_2 = L2_2.hack_season_id
  L3_2 = A0_2._season_id
  L3_2 = L3_2 - 1
  if L2_2 == L3_2 then
    L4_2 = A0_2._load_hack_season
    if not L4_2 then
      L4_2 = A0_2._ctx
      L4_2 = L4_2.model
      L4_2 = L4_2.actions
      L4_2 = L4_2.festive_event
      L5_2 = L4_2
      L4_2 = L4_2.hack_rewarded
      L4_2 = L4_2(L5_2)
      L4_2 = not L4_2
      L5_2 = L2_1.festive_event
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L3_2]
      if L5_2 and L4_2 then
        A0_2._load_hack_season = true
        L7_2 = A0_2
        L6_2 = A0_2.load_group_top
        L8_2 = A1_2
        L9_2 = L3_2
        L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
        if L6_2 and L7_2 then
          L8_2 = L7_2.festive_group
          if L8_2 then
            goto lbl_39
          end
        end
        A0_2._load_hack_season = nil
        L8_2 = false
        do return L8_2 end
        ::lbl_39::
        L8_2 = 0
        L9_2 = ipairs
        L10_2 = L7_2.festive_group
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L13_2.id
          if L14_2 == A1_2 then
            L14_2 = L13_2.scores
            L8_2 = L14_2 or L8_2
            if not L14_2 then
              L8_2 = 0
            end
            break
          end
        end
        L10_2 = A0_2
        L9_2 = A0_2.cacl_level
        L11_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = require
        L11_2 = "model.commands"
        L10_2 = L10_2(L11_2)
        L11_2 = L10_2.festive_set_hack
        L12_2 = {}
        L12_2.season = L3_2
        L12_2.level = L9_2
        L11_2 = L11_2(L12_2)
        L12_2 = A0_2._ctx
        L13_2 = L12_2
        L12_2 = L12_2.execute
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
end

L3_1.hack_season_rewarded = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.actual_notification
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.festive_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.active
    if not L4_2 then
      L4_2 = L3_2.start_at
      if L4_2 then
        L4_2 = L3_2.start_at
        if A2_2 < L4_2 then
          L5_2 = A0_2
          L4_2 = A0_2.add_notification
          L6_2 = A1_2
          L7_2 = L3_2
          L8_2 = A2_2
          L4_2(L5_2, L6_2, L7_2, L8_2)
        end
      end
    end
  end
  return A1_2
end

L3_1.schedule_notifications = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L2_1.festive_event_settings
  L4_2 = L4_2.notification_timer
  if not L4_2 then
    L4_2 = 3600
  end
  L5_2 = A2_2.start_at
  L5_2 = L5_2 - L4_2
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.get_user_name
  L6_2 = L6_2(L7_2)
  L7_2 = TRSTR
  L8_2 = "festive_event."
  L9_2 = A2_2.def
  L9_2 = L9_2.reskin
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  if A3_2 < L5_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A1_2
    L10_2 = 1
    L11_2 = {}
    L11_2.name = "festive_event"
    L11_2.time = L5_2
    L11_2.is_night = false
    L12_2 = L0_1.format
    L13_2 = {}
    L14_2 = TRSTR
    L14_2 = L14_2["action.festive_event.notification.text"]
    L13_2.name = L6_2
    L13_2.event = L7_2
    L13_2[1] = L14_2
    L12_2 = L12_2(L13_2)
    L11_2.description = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.get_notifications_config
    L12_2 = L12_2(L13_2)
    L11_2.config = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = A0_2._ctx
  L8_2 = L8_2.guild
  if L8_2 then
    L10_2 = L8_2
    L9_2 = L8_2.is_joined
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.is_valid
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A1_2
        L11_2 = {}
        L11_2.name = "festive_event"
        L12_2 = A2_2.start_at
        L11_2.time = L12_2
        L11_2.is_night = false
        L12_2 = L0_1.format
        L13_2 = {}
        L14_2 = TRSTR
        L14_2 = L14_2["notification.festive_event.text"]
        L13_2.name = L6_2
        L13_2.event = L7_2
        L13_2[1] = L14_2
        L12_2 = L12_2(L13_2)
        L11_2.description = L12_2
        L13_2 = A0_2
        L12_2 = A0_2.get_notifications_config
        L12_2 = L12_2(L13_2)
        L11_2.config = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L3_1.add_notification = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.id = "festive_event"
  return L1_2
end

L3_1.get_notifications_config = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.notifications
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.game_events
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "nil" then
    L2_2 = true
  end
  return L2_2
end

L3_1.actual_notification = L5_1
return L3_1
