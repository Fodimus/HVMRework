local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "guild"
  return L1_2(L2_2, L3_2)
end

L3_1.is_unlocked = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.need_update_daily_quests
    L4_2 = A1_2.exec_time
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_daily_quests
      L4_2 = A1_2.exec_time
      L2_2(L3_2, L4_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.season_progress_path
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.process_login = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.guild_battle_pass_daily_quests
  L4_2 = L2_2
  L3_2 = L2_2.need_reset
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L3_1.need_update_daily_quests = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.guild_battle_pass_daily_quests
  L4_2 = L2_2
  L3_2 = L2_2.reset
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.generate
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L3_1.update_daily_quests = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1.guild_bp_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = L2_2[1]
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.from
    L3_2 = A1_2 >= L3_2
  end
  return L3_2
end

L3_1.is_active_for_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = L0_1.guild_bp_seasons
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.from
    if A1_2 >= L7_2 then
      L7_2 = L0_1.guild_bp_seasons
      L7_2 = L7_2.by_id_sorted
      L8_2 = L5_2 + 1
      L7_2 = L7_2[L8_2]
      if L7_2 then
        L8_2 = L7_2.from
        if not (A1_2 < L8_2) then
          goto lbl_19
        end
      end
      return L6_2
    end
    ::lbl_19::
  end
end

L3_1.get_active_season = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = tonumber
  L4_2 = A0_2.state
  L4_2 = L4_2.current_season_id
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L4_2 = L2_2.id
    L4_2 = L4_2 == L3_2
  end
  return L4_2
end

L3_1.is_active = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = tonumber
  L4_2 = A0_2.state
  L4_2 = L4_2.current_season_id
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.guild_bp_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A0_2.state
    L5_2 = L5_2.last_season_id
    L6_2 = L0_1.guild_bp_seasons
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    if not L6_2 then
      L7_2 = false
      return L7_2
    else
      L7_2 = L2_2.id
      if L5_2 == L7_2 then
        L7_2 = false
        return L7_2
      end
    end
    L3_2 = L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_active
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = tonumber
  L6_2 = A0_2.state
  L6_2 = L6_2.finished_season_id
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2 ~= L3_2
  return L6_2
end

L3_1.need_finish_season = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.need_finish_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_active_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = tonumber
  L4_2 = A0_2.state
  L4_2 = L4_2.current_season_id
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.guild_bp_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L2_2.from
  L6_2 = L4_2.from
  L5_2 = L5_2 > L6_2
  return L5_2
end

L3_1.need_start_season = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.state
  L3_2 = L3_2.progress
  L4_2 = A0_2.root
  L4_2 = L4_2.guild_battle_pass_rewards
  L5_2 = L4_2
  L4_2 = L4_2.take_all
  L6_2 = A1_2
  L7_2 = L3_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.state
  L4_2 = L4_2.last_season_id
  L5_2 = A0_2.state
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = A0_2.state
  L7_2 = L7_2.current_season_id
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.finished_season_id = L6_2
  L5_2 = A0_2.state
  L5_2.last_season_id = 0
  L5_2 = A0_2.root
  L5_2 = L5_2.guild_battle_pass_rewards
  L6_2 = L5_2
  L5_2 = L5_2.clear
  L5_2(L6_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.guild_battle_pass_daily_quests
  L6_2 = L5_2
  L5_2 = L5_2.clear
  L5_2(L6_2)
  L5_2 = A0_2.state
  L5_2.progress = 0
  L5_2 = A0_2.root
  L5_2 = L5_2.guild_bp_perks
  L6_2 = L5_2
  L5_2 = L5_2.reset
  L5_2(L6_2)
end

L3_1.finish_season = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.state
  L3_2 = L3_2.last_season_id
  L3_2 = L3_2 == A2_2
  L4_2 = A0_2.state
  L4_2.current_season_id = A2_2
  if L3_2 then
    return
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.guild_battle_pass_daily_quests
  L5_2 = L4_2
  L4_2 = L4_2.generate
  L6_2 = A1_2.exec_time
  L4_2(L5_2, L6_2)
end

L3_1.start_season = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.progress
  return L1_2
end

L3_1.get_progress = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.current_season_id
  return L1_2
end

L3_1.get_current_season_id = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L1_2 = L1_2.current_season_id
  L2_2 = L0_1.guild_bp_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  return L2_2
end

L3_1.get_season_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.season_levels
  L4_2 = L3_2.by_level
  L4_2 = L4_2[A1_2]
  L5_2 = L4_2.donate_id
  if not L5_2 then
    L5_2 = true
    return L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.has_battle_pass_for
  L7_2 = L2_2
  L8_2 = L4_2
  return L5_2(L6_2, L7_2, L8_2)
end

L3_1.has_battle_pass = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.ds
  L4_2 = L4_2.donate
  L5_2 = A2_2.donate_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = L3_2.ds
  L5_2 = L5_2.donate
  L6_2 = A2_2.advanced_donate_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  if 0 < L4_2 then
    L6_2 = L3_1.check_season_includes
    L7_2 = A1_2
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
  end
  L6_2 = L3_1.check_season_includes
  L7_2 = A1_2
  L8_2 = L5_2
  L6_2 = L6_2 or 0 < L5_2 and L6_2
  return L6_2
end

L3_1.has_battle_pass_for = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = A0_2.root
  L3_2 = L3_2.guild_battle_pass_rewards
  L5_2 = L3_2
  L4_2 = L3_2.get_defs_list
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.reward_type
    L11_2 = L2_1.extra_reward_type
    L11_2 = L11_2.battle_pass_unlock
    if L10_2 == L11_2 then
      L10_2 = L9_2.reward_tag
      if L10_2 == A1_2 then
        L2_2 = L9_2
        break
      end
    end
  end
  if L2_2 then
    L6_2 = L3_2
    L5_2 = L3_2.get
    L7_2 = L2_2.id
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.is_complete
    return L6_2(L7_2)
  end
  L5_2 = false
  return L5_2
end

L3_1.pass_is_unlocked = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.from
  L2_2 = A1_2 >= L2_2
  return L2_2
end

L3_1.check_season_includes = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = L1_1.secs_from_day_start
  L3_2 = L1_2.from
  L2_2 = L2_2(L3_2)
  return L2_2
end

L3_1.get_reset_time = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.guild_battle_pass_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_max_show_pp
  L1_2 = L1_2(L2_2)
  return L1_2
end

L3_1.get_show_progress = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "add_guild_progress: "
  L5_2 = A1_2
  L6_2 = A2_2.name
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = tonumber
  L5_2 = A0_2.state
  L5_2 = L5_2.current_season_id
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_modifier
  L7_2 = "guild_progress"
  L8_2 = nil
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.apply_modifier
    L8_2 = A1_2
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    A1_2 = L6_2
  end
  L6_2 = L3_2.guild
  L7_2 = L6_2
  L6_2 = L6_2.is_valid
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L3_2.guild
    L6_2 = L6_2.ds
    L6_2 = L6_2.battle_pass
    L6_2 = L6_2[L4_2]
    L7_2 = L6_2
    L6_2 = L6_2.add_progress
    L8_2 = A1_2
    L9_2 = L3_2.user_id
    L6_2(L7_2, L8_2, L9_2)
    A2_2.need_guild_world = true
  end
end

L3_1.add_guild_progress = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2 * A2_2
  return L3_2
end

L3_1.apply_modifier = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "add_personal_progress: "
  L5_2 = A1_2
  L6_2 = A2_2.name
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_modifier
  L6_2 = "personal_progress"
  L7_2 = nil
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.apply_modifier
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    A1_2 = L5_2
  end
  L5_2 = L3_2.guild
  L6_2 = L5_2
  L5_2 = L5_2.is_valid
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2.state
    L5_2 = L5_2.progress
    L5_2 = L5_2 + A1_2
    L6_2 = A0_2.state
    L6_2.progress = L5_2
  end
end

L3_1.add_personal_progress = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L1_2 = L1_2.current_season_id
  if L1_2 ~= 0 then
    L1_2 = A0_2.state
    L2_2 = A0_2.state
    L2_2 = L2_2.current_season_id
    L1_2.last_season_id = L2_2
  end
  L1_2 = A0_2.state
  L1_2.current_season_id = 0
end

L3_1.on_guild_left = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = "common"
    return L2_2
  end
  L2_2 = L1_2.season_levels
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = "common"
    return L3_2
  end
  L3_2 = L2_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.level
    L10_2 = A0_2
    L9_2 = A0_2.has_battle_pass
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      return L8_2
    end
  end
end

L3_1.get_my_pass_level = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.season_levels
  L3_2 = L2_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L7_2 = L7_2.level
    L9_2 = A0_2
    L8_2 = A0_2.has_battle_pass
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = L2_2.by_id_sorted
      L9_2 = L6_2 + 1
      L8_2 = L8_2[L9_2]
      if not L8_2 then
        L8_2 = log
        L8_2 = L8_2.info
        L9_2 = "[season battle] can not purchase next pass, all already purchased"
        L8_2(L9_2)
        return
      else
        L8_2 = L2_2.by_id_sorted
        L9_2 = L6_2 + 1
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.level
        return L8_2
      end
    end
  end
end

L3_1.get_next_pass_level = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.season_levels
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = {}
  ::lbl_9::
  return L2_2
end

L3_1.get_battle_pass_donate_def = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.get_season_def
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[season_battle] do_purchase error: not found week for id "
    L8_2 = A0_2.state
    L8_2 = L8_2.current_season_id
    L6_2(L7_2, L8_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_battle_pass_donate_def
  L6_2 = L6_2(L7_2)
  L7_2 = pairs
  L8_2 = L6_2.by_id
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.donate_id
    if L12_2 then
      L12_2 = L11_2.donate_id
      L12_2 = L12_2 == A3_2
    end
    L13_2 = L11_2.advanced_donate_id
    if L13_2 then
      L13_2 = L11_2.advanced_donate_id
      L13_2 = L13_2 == A3_2
    end
    if L12_2 or L13_2 then
      L4_2 = L11_2.level
      break
    end
  end
  if not L4_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[season_battle] do_purchase error: not found pass for "
    L9_2 = A3_2
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = L0_1.guild_bp_pass_rewards
  L7_2 = L7_2.by_donate_id
  L7_2 = L7_2[A3_2]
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
    L14_2 = L14_2.none
    if L13_2 ~= L14_2 then
      L14_2 = A2_2
      L13_2 = A2_2.add_item
      L15_2 = A1_2
      L16_2 = L12_2
      L17_2 = {}
      L13_2(L14_2, L15_2, L16_2, L17_2)
    end
  end
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L2_1.reward_type
  L3_2 = L3_2._tostring
  L4_2 = L2_1.reward_type
  L4_2 = L4_2.guild_progress
  L3_2 = L3_2[L4_2]
  if A1_2 ~= L3_2 then
    L3_2 = L2_1.reward_type
    L3_2 = L3_2._tostring
    L4_2 = L2_1.reward_type
    L4_2 = L4_2.personal_progress
    L3_2 = L3_2[L4_2]
    if A1_2 ~= L3_2 then
      goto lbl_88
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_season_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[season_battle] do_purchase error: not found week for id "
    L6_2 = A0_2.state
    L6_2 = L6_2.current_season_id
    L4_2(L5_2, L6_2)
    L4_2 = nil
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_battle_pass_donate_def
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_my_pass_level
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.by_level
  L6_2 = L6_2[L5_2]
  L7_2 = L4_2.by_level
  L7_2 = L7_2.golden
  L8_2 = L6_2.id
  L9_2 = L7_2.id
  if L8_2 > L9_2 then
    L6_2 = L7_2
  end
  if L6_2 then
    L8_2 = L6_2.donate_id
    if L8_2 then
      L8_2 = A0_2.root
      L8_2 = L8_2.donate
      L9_2 = L6_2.donate_id
      L8_2 = L8_2[L9_2]
      L8_2 = L8_2.last_purchased_at
      L9_2 = L3_1.check_season_includes
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2 = 0 < L8_2 and L9_2
      if L9_2 then
        L10_2 = L0_1.guild_bp_settings
        L10_2 = L10_2.bonus
        return L10_2
      end
    end
  end
  if L6_2 then
    L8_2 = L6_2.advanced_donate_id
    if L8_2 then
      L8_2 = A0_2.root
      L8_2 = L8_2.donate
      L9_2 = L6_2.advanced_donate_id
      L8_2 = L8_2[L9_2]
      L8_2 = L8_2.last_purchased_at
      L9_2 = L3_1.check_season_includes
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2 = 0 < L8_2 and L9_2
      if L9_2 then
        L10_2 = L0_1.guild_bp_settings
        L10_2 = L10_2.advanced_bonus
        return L10_2
      end
    end
  end
  ::lbl_88::
  L3_2 = nil
  return L3_2
end

L3_1.get_modifier = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_battle_pass_donate_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.by_level
  L4_2 = L4_2[A2_2]
  if not L4_2 then
    return
  end
  L5_2 = L4_2.donate_id
  if L5_2 then
    L5_2 = L4_2.donate_id
    if A1_2 == L5_2 then
      L5_2 = L0_1.guild_bp_settings
      L5_2 = L5_2.bonus
      return L5_2
  end
  else
    L5_2 = L4_2.advanced_donate_id
    if L5_2 then
      L5_2 = L4_2.advanced_donate_id
      if A1_2 == L5_2 then
        L5_2 = L0_1.guild_bp_settings
        L5_2 = L5_2.advanced_bonus
        return L5_2
      end
    end
  end
end

L3_1.get_modifier_by_donate_id = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L0_1.guild_bp_settings
  L2_2 = L2_2.season_progress_path
  if L2_2 ~= 0 then
    L2_2 = A0_2.state
    L2_2 = L2_2.progress_path
    L3_2 = L0_1.guild_bp_settings
    L3_2 = L3_2.season_progress_path
    if L2_2 ~= L3_2 then
      goto lbl_12
    end
  end
  do return end
  ::lbl_12::
  L2_2 = A1_2.exec_time
  L4_2 = A0_2
  L3_2 = A0_2.get_active_season
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.id
    L4_2 = not L4_2
    L5_2 = L0_1.guild_bp_settings
    L5_2 = L5_2.season_progress_path
    if L4_2 ~= L5_2 then
      goto lbl_25
    end
  end
  do return end
  ::lbl_25::
  L4_2 = A0_2.state
  L5_2 = L0_1.guild_bp_settings
  L5_2 = L5_2.season_progress_path
  L4_2.progress_path = L5_2
  L4_2 = L3_2.season_levels
  L5_2 = L4_2.by_level
  L5_2 = L5_2.golden
  if L5_2 then
    L6_2 = L5_2.donate_id
    if L6_2 then
      L6_2 = A0_2.root
      L6_2 = L6_2.donate
      L7_2 = L5_2.donate_id
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.last_purchased_at
      L7_2 = L3_1.check_season_includes
      L8_2 = L3_2
      L9_2 = L6_2
      L7_2 = 0 < L6_2 and L7_2
      if L7_2 then
        L9_2 = A0_2
        L8_2 = A0_2.create_path_mail
        L10_2 = A1_2
        L11_2 = L3_2
        L12_2 = L0_1.guild_bp_settings
        L12_2 = L12_2.bonus
        L8_2(L9_2, L10_2, L11_2, L12_2)
        return
      end
    end
  end
  if L5_2 then
    L6_2 = L5_2.advanced_donate_id
    if L6_2 then
      L6_2 = A0_2.root
      L6_2 = L6_2.donate
      L7_2 = L5_2.advanced_donate_id
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.last_purchased_at
      L7_2 = L3_1.check_season_includes
      L8_2 = L3_2
      L9_2 = L6_2
      L7_2 = 0 < L6_2 and L7_2
      if L7_2 then
        L9_2 = A0_2
        L8_2 = A0_2.create_path_mail
        L10_2 = A1_2
        L11_2 = L3_2
        L12_2 = L0_1.guild_bp_settings
        L12_2 = L12_2.advanced_bonus
        L8_2(L9_2, L10_2, L11_2, L12_2)
        return
      end
    end
  end
end

L3_1.season_progress_path = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A2_2.from
  L5_2 = A1_2.exec_time
  L5_2 = L5_2 - L4_2
  L6_2 = L1_1.day_of_time
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A1_2.exec_time
  L8_2 = L8_2 + 259200
  L9_2 = A2_2.to
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L2_1.mail_type
  L9_2 = L9_2.default
  L8_2.type = L9_2
  L9_2 = {}
  L9_2.button = "take"
  L9_2.is_action = "guild_battle_pass"
  L9_2.modifier = A3_2
  L8_2.text_params = L9_2
  L8_2.title = "guild_bp.mail.title"
  L8_2.text = "guild_bp.mail.descr"
  L8_2.accept_action = "get_mail_reward"
  L8_2.remove_at = L7_2
  L9_2 = {}
  L8_2.rewards = L9_2
  L9_2 = {}
  L10_2 = "personal_progress"
  L11_2 = "guild_progress"
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    if A3_2 then
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L8_2.rewards
      L17_2 = {}
      L18_2 = L2_1.reward_type
      L18_2 = L18_2[L14_2]
      L17_2.type = L18_2
      L18_2 = L0_1.guild_bp_settings
      L19_2 = L14_2
      L20_2 = "_path"
      L19_2 = L19_2 .. L20_2
      L18_2 = L18_2[L19_2]
      L18_2 = L6_2 * L18_2
      L18_2 = L18_2 / A3_2
      L17_2.amount = L18_2
      L15_2(L16_2, L17_2)
    end
  end
  L10_2 = A1_2.ds
  L10_2 = L10_2.inbox
  L11_2 = L10_2
  L10_2 = L10_2.add_mail
  L12_2 = L8_2
  L10_2(L11_2, L12_2)
end

L3_1.create_path_mail = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.reward_type
    L8_2 = L2_1.extra_reward_type
    L8_2 = L8_2.skin
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2
      L9_2 = {}
      L10_2 = L6_2.reward_id
      L9_2.id = L10_2
      L10_2 = L2_1.extra_reward_type
      L10_2 = L10_2.skin
      L9_2.type = L10_2
      L7_2(L8_2, L9_2)
    else
      L7_2 = L6_2.reward_type
      L8_2 = L2_1.extra_reward_type
      L8_2 = L8_2.skin_rnd
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A0_2
        L9_2 = {}
        L10_2 = L6_2.reward_id
        L9_2.id = L10_2
        L10_2 = L2_1.extra_reward_type
        L10_2 = L10_2.skin_rnd
        L9_2.type = L10_2
        L7_2(L8_2, L9_2)
      end
    end
  end
end

L3_1.find_skins = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_active_season
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.guild_battle_pass_rewards
  L6_2 = L5_2
  L5_2 = L5_2.get_defs_list
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if A2_2 == 0 then
    L6_2 = L3_1.find_skins
    L7_2 = L3_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  return L3_2
end

L3_1.get_skins_exeptions = L4_1
return L3_1
