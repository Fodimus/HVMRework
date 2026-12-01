local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.actions.action_guild_chest"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.actions.timetable_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = L1_1.class
L7_1 = L4_1
L6_1 = L6_1(L7_1)
L6_1.name = "guild_boss"
L7_1 = L3_1.make_chest
L6_1.make_chest = L7_1
L7_1 = L3_1.need_start
L6_1.need_start = L7_1
L7_1 = L3_1.is_active
L6_1.is_active = L7_1
L7_1 = L3_1.is_leaved
L6_1.is_leaved = L7_1
L7_1 = L3_1.get_history_info
L6_1.get_history_info = L7_1
L7_1 = L3_1.stop
L6_1.stop = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L0_1.guild_boss_settings
  L1_2 = L1_2.boss_chest_active_time
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L3_2 = L6_1.name
  L3_2 = L0_1[L3_2]
  L3_2 = L3_2.by_id
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.start_at
    L5_2 = A0_2.def
    L5_2 = L5_2.start_at
    L6_2 = A0_2.def
    L6_2 = L6_2.length
    L5_2 = L5_2 + L6_2
    L4_2 = L4_2 - L5_2
    if L4_2 <= 0 then
      return L1_2
    end
    if L1_2 > L4_2 then
      return L4_2
    end
  end
  return L1_2
end

L6_1.get_reward_ready_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = 0
  return L2_2, L3_2
end

L6_1.get_local_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L6_1.simple_get_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.simple_get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.id
    return L3_2
  end
  L3_2 = L2_2.def
  L3_2 = L3_2.start_at
  if A1_2 > L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.id
    return L3_2
  end
  L3_2 = L2_2.def
  L3_2 = L3_2.id
  L3_2 = L3_2 - 1
  L4_2 = A0_2.name
  L4_2 = L0_1[L4_2]
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = L4_2.id
    return L5_2
  end
  L5_2 = L2_2.def
  L5_2 = L5_2.id
  return L5_2
end

L6_1.get_active_action_id = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_action_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.action_id
  if L2_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.simple_get_info
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2.active
    if not L3_2 then
      L3_2 = false
      L4_2 = nil
      return L3_2, L4_2
    end
    L3_2 = A0_2.action_state
    L4_2 = L2_1.guild_chest_action_state
    L4_2 = L4_2.leave
    L3_2 = L3_2 ~= L4_2
    L4_2 = L2_2
    return L3_2, L4_2
  end
  L3_2 = false
  L4_2 = nil
  return L3_2, L4_2
end

L6_1.is_active_for_me = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.prev_start
  if L3_2 then
    L3_2 = A2_2.prev_start
    if L3_2 == A1_2 then
      L4_2 = A0_2
      L3_2 = A0_2.simple_get_info
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      A2_2 = L3_2
    end
  end
  L3_2 = L6_1.get_reward_ready_time
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.def
  L4_2 = L4_2.length
  L4_2 = A1_2 + L4_2
  L5_2 = A2_2.def
  L5_2 = L5_2.length
  L5_2 = A1_2 + L5_2
  L5_2 = L5_2 + L3_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L6_1.calc_reward_ready_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.get_stage
  L3_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L6_1.get_stage_stop = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L0_1.guild_boss_chest_stages
  return L1_2
end

L6_1.get_reward_chest_stages = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.souls
  L1_2 = 0 < L1_2
  return L1_2
end

L6_1.is_participated = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.simple_get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_active_action_id
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.action_id
  if L4_2 ~= L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2.action_state
  L6_2 = L2_1.guild_chest_action_state
  L6_2 = L6_2.active
  if L5_2 ~= L6_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L3_2.active
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.is_participated
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_reward_chest_stages
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2.by_stage_sorted
      L6_2 = #L5_2
      L6_2 = L5_2[L6_2]
      L6_2 = L6_2.souls
      if A2_2 and A2_2 >= L6_2 then
        L7_2 = true
        return L7_2
      end
      L7_2 = false
      return L7_2
    end
  end
  L5_2 = L3_2.start_at
  if not L5_2 then
    L6_2 = L3_2.def
    L5_2 = L6_2.start_at
  end
  if A1_2 < L5_2 then
    L6_2 = L3_2.prev_start
    if L6_2 then
      L5_2 = L3_2.prev_start
    else
      L6_2 = false
      return L6_2
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.calc_reward_ready_time
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  if A1_2 < L6_2 then
    L8_2 = false
    return L8_2
  end
  if A1_2 > L7_2 then
    L8_2 = false
    return L8_2
  end
  L8_2 = true
  return L8_2
end

L6_1.need_stop = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.simple_get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = A0_2.name
    L6_2 = " action not active"
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
    return
  end
  A0_2.chest_souls = 0
  A0_2.chest_stage = 0
  A0_2.souls = 0
  L4_2 = L2_1.guild_chest_action_state
  L4_2 = L4_2.active
  A0_2.action_state = L4_2
  L4_2 = A2_2.args
  L4_2 = L4_2.action_id
  A0_2.action_id = L4_2
  L4_2 = A0_2.name
  L5_2 = "_add_souls"
  L4_2 = L4_2 .. L5_2
  L5_2 = {}
  L6_2 = A2_2.args
  L6_2 = L6_2.action_id
  L5_2.action_id = L6_2
  L5_2.souls = 0
  A2_2[L4_2] = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_boss_tags
  L7_2 = A2_2.args
  L7_2 = L7_2.action_id
  L5_2(L6_2, L7_2)
end

L6_1.start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L0_1.guild_boss
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.boss_config
    L4_2 = L3_2.tags
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = #L4_2
    if L5_2 <= 2 then
      L5_2 = L4_2[1]
      A0_2.positive_tag = L5_2
      L5_2 = L4_2[2]
      A0_2.negative_tag = L5_2
    else
      L5_2 = 100500 * A1_2
      L6_2 = L5_1
      L7_2 = L5_2
      L6_2 = L6_2(L7_2)
      L7_2 = {}
      L8_2 = ipairs
      L9_2 = L4_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L7_2[L11_2] = L12_2
      end
      L8_2 = {}
      L9_2 = 1
      L10_2 = 2
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        L14_2 = L6_2
        L13_2 = L6_2.random
        L15_2 = 1
        L16_2 = #L7_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L8_2
        L16_2 = L7_2[L13_2]
        L14_2(L15_2, L16_2)
        L14_2 = table
        L14_2 = L14_2.remove
        L15_2 = L7_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
      L9_2 = L8_2[1]
      A0_2.positive_tag = L9_2
      L9_2 = L8_2[2]
      A0_2.negative_tag = L9_2
    end
  else
    A0_2.positive_tag = 0
    A0_2.negative_tag = 0
  end
end

L6_1.setup_boss_tags = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active_for_me
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2.positive_tag
    L5_2 = A0_2.negative_tag
    return L4_2, L5_2
  end
end

L6_1.get_boss_tags = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L0_1.guild_boss_chest_stages
  L4_2 = L4_2.by_stage_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L1_2 = L7_2
    L2_2 = L6_2
    L8_2 = L7_2.souls
    if A0_2 <= L8_2 then
      break
    end
  end
  L3_2 = L2_2
  L4_2 = assert
  L5_2 = L1_2
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  return L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
end

L6_1.get_stage = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.active
  if L2_2 then
    L2_2 = L2_1.guild_chest_state
    L2_2 = L2_2.collect_souls
    L3_2 = A0_2.end_at
    return L2_2, L3_2
  end
  L2_2 = A0_2.prev_start
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.id
    L2_2 = L2_2 - 1
    L3_2 = L6_1.name
    L3_2 = L0_1[L3_2]
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    L4_2 = L3_2 or L4_2
    if L3_2 then
      L4_2 = A0_2.prev_start
      L5_2 = L3_2.length
      L4_2 = L4_2 + L5_2
    end
    A0_2.prev_end_at = L4_2
  end
  L2_2 = A0_2.prev_end_at
  if L2_2 then
    L2_2 = A0_2.prev_end_at
    L2_2 = A1_2 - L2_2
    L3_2 = L6_1.get_reward_ready_time
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    if L2_2 > L3_2 then
      L4_2 = L2_1.guild_chest_state
      L4_2 = L4_2.last
      return L4_2
    end
    L4_2 = L2_1.guild_chest_state
    L4_2 = L4_2.ready
    L5_2 = A0_2.prev_end_at
    L5_2 = L5_2 + L3_2
    return L4_2, L5_2
  end
  L2_2 = L2_1.guild_chest_state
  L2_2 = L2_2.none
  L3_2 = A0_2.start_at
  return L2_2, L3_2
end

L6_1.get_chest_state = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = {}
  L5_2.ignore_last_info = false
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = 0
  end
  L5_2.last_souls = L6_2
  L6_2 = A4_2 or L6_2
  if not A4_2 then
    L6_2 = 0
  end
  L5_2.last_action_id = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_active_action_id
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.local_action_id = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.simple_get_info
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.action = L6_2
  L6_2 = L6_1.get_chest_state
  L7_2 = L5_2.action
  L8_2 = A1_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L5_2.next_at = L7_2
  L5_2.state = L6_2
  L6_2 = L5_2.local_action_id
  L7_2 = L5_2.last_action_id
  if L6_2 ~= L7_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_history_info
    L8_2 = A1_2
    L9_2 = L5_2
    L10_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    if L6_2 then
      return L5_2
    end
  end
  if A3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_me_info
    L8_2 = A1_2
    L9_2 = L5_2
    return L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L5_2.last_souls
  L5_2.souls = L6_2
  L6_2 = L0_1.guild_boss_chest_stages
  L6_2 = L6_2.by_stage_sorted
  L7_2 = L0_1.guild_boss_chest_stages
  L7_2 = L7_2.by_stage_sorted
  L7_2 = #L7_2
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.souls
  L7_2 = L5_2.souls
  if L6_2 < L7_2 then
    L5_2.souls = L6_2
  end
  L7_2 = L5_2.state
  L8_2 = L2_1.guild_chest_state
  L8_2 = L8_2.ready
  if L7_2 ~= L8_2 then
    L7_2 = L5_2.state
    L8_2 = L2_1.guild_chest_state
    L8_2 = L8_2.not_collected
    if L7_2 ~= L8_2 then
      goto lbl_70
    end
  end
  L7_2 = L2_1.guild_chest_state
  L7_2 = L7_2.last
  L5_2.state = L7_2
  ::lbl_70::
  L7_2 = L5_2.state
  L8_2 = L2_1.guild_chest_state
  L8_2 = L8_2.none
  if L7_2 ~= L8_2 then
    L7_2 = L5_2.state
    L8_2 = L2_1.guild_chest_state
    L8_2 = L8_2.last
    if L7_2 ~= L8_2 then
      L7_2 = L5_2.local_action_id
      L8_2 = L5_2.last_action_id
      if L7_2 ~= L8_2 then
        L5_2.souls = 0
        L5_2.ignore_last_info = true
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.fill_chest_stage
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  if not A3_2 then
    L7_2 = L5_2.state
    L8_2 = L2_1.guild_chest_state
    L8_2 = L8_2.collect_souls
    if L7_2 == L8_2 then
      L7_2 = L5_2.souls
      if L7_2 == L6_2 then
        L7_2 = L2_1.guild_chest_state
        L7_2 = L7_2.last
        L5_2.state = L7_2
      end
    end
  end
  return L5_2
end

L6_1.get_chest_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.get_stage
  L3_2 = A1_2.souls
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = {}
  L4_2.idx = L2_2
  L5_2 = L3_2.chest_type_name
  L4_2.chest = L5_2
  L5_2 = L3_2.souls
  L4_2.souls = L5_2
  A1_2.stage = L4_2
  L4_2 = A1_2.state
  L5_2 = L2_1.guild_chest_state
  L5_2 = L5_2.ready
  if L4_2 ~= L5_2 then
    L4_2 = A1_2.state
    L5_2 = L2_1.guild_chest_state
    L5_2 = L5_2.wait
    if L4_2 ~= L5_2 then
      L4_2 = A1_2.state
      L5_2 = L2_1.guild_chest_state
      L5_2 = L5_2.last
      if L4_2 ~= L5_2 then
        goto lbl_44
      end
    end
  end
  L4_2 = A1_2.souls
  L5_2 = A1_2.stage
  L5_2 = L5_2.souls
  if not (L4_2 < L5_2) or L2_2 == 1 then
  else
    L2_2 = L2_2 - 1
    L4_2 = L0_1.guild_boss_chest_stages
    L4_2 = L4_2.by_stage
    L3_2 = L4_2[L2_2]
  end
  L4_2 = {}
  L5_2 = L3_2.chest_type_name
  L4_2.type = L5_2
  L4_2.level = 1
  L4_2.stage = L2_2
  A1_2.chest = L4_2
  ::lbl_44::
end

L6_1.fill_chest_stage = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.action_id
  if L1_2 == 0 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = A0_2.chest_stage
  if L1_2 == 0 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = L0_1.guild_boss_chest_stages
  L1_2 = L1_2.by_stage
  L2_2 = A0_2.chest_stage
  L1_2 = L1_2[L2_2]
  L2_2 = {}
  L3_2 = L1_2.chest_type_name
  L2_2.type = L3_2
  L3_2 = A0_2.chest_level
  L2_2.level = L3_2
  L3_2 = A0_2.chest_stage
  L2_2.stage = L3_2
  return L2_2
end

L6_1.get_chest = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.souls
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.action_id
  L4_2 = L4_2 ~= 0
  L5_2 = L4_2 or L5_2
  L5_2 = L4_2 and 0 < L3_2
  L6_2 = L0_1.guild_boss_chest_stages
  L6_2 = L6_2.by_stage_sorted
  L7_2 = A2_2.last_action_id
  L8_2 = A2_2.local_action_id
  if L7_2 == L8_2 then
    L7_2 = A2_2.last_souls
    A2_2.souls = L7_2
  else
    A2_2.ignore_last_info = true
    A2_2.souls = 0
  end
  L7_2 = #L6_2
  L7_2 = L6_2[L7_2]
  L7_2 = L7_2.souls
  L8_2 = L6_2[1]
  L8_2 = L8_2.souls
  L9_2 = A2_2.state
  L10_2 = L2_1.guild_chest_state
  L10_2 = L10_2.ready
  if L9_2 == L10_2 then
    L9_2 = A2_2.souls
    if L8_2 > L9_2 then
      L9_2 = L2_1.guild_chest_state
      L9_2 = L9_2.not_collected
      A2_2.state = L9_2
    end
  else
    L9_2 = A2_2.state
    L10_2 = L2_1.guild_chest_state
    L10_2 = L10_2.collect_souls
    if L9_2 == L10_2 then
      L9_2 = A2_2.souls
      if L7_2 <= L9_2 then
        if not L5_2 then
          L9_2 = L2_1.guild_chest_state
          L9_2 = L9_2.not_collected
          A2_2.state = L9_2
        else
          L9_2 = L2_1.guild_chest_state
          L9_2 = L9_2.ready
          A2_2.state = L9_2
        end
      end
    end
  end
  L9_2 = A2_2.state
  L10_2 = L2_1.guild_chest_state
  L10_2 = L10_2.ready
  if L9_2 == L10_2 then
    L9_2 = A2_2.next_at
    L10_2 = A0_2.action_state
    L11_2 = L2_1.guild_chest_action_state
    L11_2 = L11_2.active
    if L10_2 == L11_2 then
      L10_2 = L2_1.guild_chest_state
      L10_2 = L10_2.wait
      A2_2.state = L10_2
      A2_2.next_at = A1_2
    else
      L10_2 = A0_2.action_state
      L11_2 = L2_1.guild_chest_action_state
      L11_2 = L11_2.chest_taken
      if L10_2 == L11_2 then
        L10_2 = A2_2.action
        L10_2 = L10_2.active
        if L10_2 then
          L11_2 = L2_1.guild_chest_state
          L11_2 = L11_2.taken
          if L11_2 then
            goto lbl_96
          end
        end
        L11_2 = L2_1.guild_chest_state
        L11_2 = L11_2.last
        ::lbl_96::
        A2_2.state = L11_2
        A2_2.next_at = L9_2
      end
    end
    if not L5_2 then
      L10_2 = L2_1.guild_chest_state
      L10_2 = L10_2.last
      A2_2.state = L10_2
      A2_2.next_at = L9_2
    end
  else
    L9_2 = A2_2.state
    L10_2 = L2_1.guild_chest_state
    L10_2 = L10_2.collect_souls
    if L9_2 == L10_2 and not L4_2 then
      L9_2 = L2_1.guild_chest_state
      L9_2 = L9_2.last
      A2_2.state = L9_2
      A2_2.last_souls = 0
      A2_2.next_at = A1_2
    end
  end
  L9_2 = A2_2.souls
  if L7_2 < L9_2 then
    A2_2.souls = L7_2
  end
  L10_2 = A0_2
  L9_2 = A0_2.fill_chest_stage
  L11_2 = A2_2
  L9_2(L10_2, L11_2)
  L9_2 = A2_2.state
  L10_2 = L2_1.guild_chest_state
  L10_2 = L10_2.ready
  if L9_2 == L10_2 then
    L9_2 = A0_2.chest_stage
    if L9_2 ~= 0 then
      L9_2 = A0_2.chest_stage
      L10_2 = L0_1.guild_boss_chest_stages
      L10_2 = L10_2.by_stage
      L10_2 = L10_2[L9_2]
      L11_2 = A0_2.chest_level
      L12_2 = {}
      L13_2 = L10_2.chest_type_name
      L12_2.type = L13_2
      L12_2.level = L11_2
      L12_2.stage = L9_2
      A2_2.chest = L12_2
    end
  end
  return A2_2
end

L6_1.get_me_info = L7_1

function L7_1()
  local L0_2, L1_2
  L0_2 = L0_1.guild_boss_settings
  L0_2 = L0_2.battle_join_price
  return L0_2
end

L6_1.get_battle_join_price = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.start_id
  if L1_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  return L1_2
end

L6_1.get_last_battle = L7_1

function L7_1(A0_2, A1_2)
  A0_2.start_id = A1_2
end

L6_1.set_battle = L7_1

function L7_1(A0_2)
  local L1_2
  A0_2.start_id = 0
end

L6_1.clear_battle = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L6_1.get_battle_join_price
  L2_2 = L2_2()
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.add_boss_attackpoints
  L5_2 = L2_2
  L6_2 = A1_2.exec_time
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.return_boss_attackpoints = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_battle
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.return_boss_attackpoints
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.clear_battle
    L2_2(L3_2)
  end
end

L6_1.process_login = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_active_action_id
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2.name
  L4_2 = L0_1[L4_2]
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = setmetatable
    L6_2 = {}
    L7_2 = {}
    L8_2 = L4_2.boss_config
    L7_2.__index = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_boss_tags
    L8_2 = A1_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2 or L8_2
    if not L6_2 then
      L8_2 = ""
    end
    L5_2.positive_tag = L8_2
    L8_2 = L7_2 or L8_2
    if not L7_2 then
      L8_2 = ""
    end
    L5_2.negative_tag = L8_2
    return L5_2
  end
end

L6_1.get_boss_config = L7_1

function L7_1(A0_2, A1_2)
  A0_2.calculated_action_id = A1_2
end

L6_1.send_reward = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.calculated_action_id
  return L1_2
end

L6_1.get_last_calculated = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.is_active_for_me
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L0_1.guild_boss
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L6_2 = L5_2.start_at
      L6_2 = A1_2 < L6_2
      return L6_2
    end
  end
  L5_2 = false
  return L5_2
end

L6_1.can_attack = L7_1
return L6_1
