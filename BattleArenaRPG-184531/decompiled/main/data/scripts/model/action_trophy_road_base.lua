local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.chest_drop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.rune_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.relic_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.titan_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.drop"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.endless_bank_model"
L9_1 = L9_1(L10_1)
L10_1 = {}

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = {}
    L4_2 = 0
    L3_2[1] = L4_2
    L4_2 = ipairs
    L5_2 = L2_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.is_trophy_reward_available
      L11_2 = L8_2.id
      L12_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L9_2 = L8_2
        L10_2 = L3_2[1]
        return L9_2, L10_2
      else
        L9_2 = L3_2[2]
        if L9_2 then
          L9_2 = L3_2[2]
          L3_2[1] = L9_2
          L3_2[2] = nil
        else
          L9_2 = L3_2[1]
          L10_2 = L8_2.progress_target
          if L9_2 < L10_2 then
            L9_2 = L8_2.progress_target
            L3_2[2] = L9_2
          end
        end
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.get_current_progress
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L6_2 = 0
    L5_2[1] = L6_2
    L3_2 = L5_2
    L5_2 = pairs
    L6_2 = L2_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.progress_target
      if L4_2 < L10_2 then
        L10_2 = L9_2
        L11_2 = L3_2[1]
        return L10_2, L11_2
      else
        L10_2 = L3_2[2]
        if L10_2 then
          L10_2 = L3_2[2]
          L3_2[1] = L10_2
          L3_2[2] = nil
        else
          L10_2 = L3_2[1]
          L11_2 = L9_2.progress_target
          if L10_2 < L11_2 then
            L10_2 = L9_2.progress_target
            L3_2[2] = L10_2
          end
        end
      end
    end
    L5_2 = L2_2.by_id_sorted
    L6_2 = L2_2.by_id_sorted
    L6_2 = #L6_2
    L5_2 = L5_2[L6_2]
    L6_2 = nil
    return L5_2, L6_2
  end
end

L10_1.get_trophy_next_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_road_field
  L2_2, L3_2 = L2_2(L3_2)
  if not L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.has_trophy_reward1
    L6_2 = L2_2
    L7_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.has_trophy_reward2
    L6_2 = L2_2
    L7_2 = L3_2
    L8_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = false
  return L4_2
end

L10_1.has_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2[A1_2]
  if L3_2 == 0 then
    L3_2 = false
    return L3_2
  end
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = tostring
  L5_2 = A0_2[A1_2]
  L4_2 = L4_2(L5_2)
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = tostring
    L8_2 = A2_2
    L7_2 = L7_2(L8_2)
    if L6_2 == L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L3_2 = false
  return L3_2
end

L10_1.has_trophy_reward1 = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2[A1_2]
  L4_2 = L4_2[A2_2]
  if L4_2 == 0 then
    L4_2 = false
    return L4_2
  end
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = tostring
  L6_2 = A0_2[A1_2]
  L6_2 = L6_2[A2_2]
  L5_2 = L5_2(L6_2)
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = tostring
    L9_2 = A3_2
    L8_2 = L8_2(L9_2)
    if L7_2 == L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L4_2 = false
  return L4_2
end

L10_1.has_trophy_reward2 = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_road_field
  L2_2, L3_2 = L2_2(L3_2)
  if not L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.set_trophy_reward1
    L6_2 = L2_2
    L7_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.set_trophy_reward2
    L6_2 = L2_2
    L7_2 = L3_2
    L8_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L10_1.set_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2[A1_2]
  if L3_2 == 0 then
    A0_2[A1_2] = A2_2
  else
    L3_2 = tostring
    L4_2 = A2_2
    L3_2 = L3_2(L4_2)
    L4_2 = string
    L4_2 = L4_2.gmatch
    L5_2 = tostring
    L6_2 = A0_2[A1_2]
    L5_2 = L5_2(L6_2)
    L6_2 = "([^;]+)"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = L3_2
      L9_2 = ";"
      L10_2 = L7_2
      L3_2 = L8_2 .. L9_2 .. L10_2
    end
    A0_2[A1_2] = L3_2
  end
end

L10_1.set_trophy_reward1 = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2[A1_2]
  L4_2 = L4_2[A2_2]
  if L4_2 == 0 then
    L4_2 = A0_2[A1_2]
    L4_2[A2_2] = A3_2
  else
    L4_2 = tostring
    L5_2 = A3_2
    L4_2 = L4_2(L5_2)
    L5_2 = string
    L5_2 = L5_2.gmatch
    L6_2 = tostring
    L7_2 = A0_2[A1_2]
    L7_2 = L7_2[A2_2]
    L6_2 = L6_2(L7_2)
    L7_2 = "([^;]+)"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = L4_2
      L10_2 = ";"
      L11_2 = L8_2
      L4_2 = L9_2 .. L10_2 .. L11_2
    end
    L5_2 = A0_2[A1_2]
    L5_2[A2_2] = L4_2
  end
end

L10_1.set_trophy_reward2 = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = pairs
    L5_2 = L3_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.progress_target
      if L9_2 == A1_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  return L2_2
end

L10_1.get_rewards_by_target = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_trophy_rewards
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.by_id_sorted
    L3_2 = L1_2.by_id_sorted
    L3_2 = #L3_2
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = L2_2.progress_target
      return L3_2
    end
  end
  L2_2 = 0
  return L2_2
end

L10_1.get_max_trophy_progress = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_trophy_rewards
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_current_progress
    L2_2 = L2_2(L3_2)
    L3_2 = pairs
    L4_2 = L1_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.progress_target
      if L2_2 < L8_2 then
        L8_2 = L7_2.progress_target
        L8_2 = L8_2 - L2_2
        return L8_2
      end
    end
  end
  L2_2 = 0
  return L2_2
end

L10_1.get_progress_for_next_reward = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.road
    if L2_2 then
      L2_2 = L1_2.road
      L2_2 = L2_2.list
      return L2_2
    end
  end
  L2_2 = nil
  return L2_2
end

L10_1.get_trophy_rewards = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_id
    L3_2 = L3_2[A1_2]
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L10_1.get_trophy_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.has_trophy_reward
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L10_1.is_trophy_reward_taken = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_available
      L10_2 = L7_2.id
      L11_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.endless_bank_ready
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L10_1.has_avail_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_season_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    L5_2 = "season not active"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_trophy_rewards
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.is_trophy_reward_taken
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = false
      L6_2 = "taken"
      return L5_2, L6_2
    end
    L5_2 = L4_2.by_id
    L5_2 = L5_2[A1_2]
    L6_2 = L5_2.donate_id
    if not L6_2 then
      L6_2 = L5_2.pass_level
    end
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.has_pass
      L9_2 = A2_2
      L10_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if not L7_2 then
        L8_2 = false
        L9_2 = "need pass"
        return L8_2, L9_2
      end
      L9_2 = A0_2
      L8_2 = A0_2.get_current_progress
      L8_2 = L8_2(L9_2)
      L9_2 = L5_2.progress_target
      L8_2 = L8_2 >= L9_2
      L9_2 = "low progress"
      return L8_2, L9_2
    else
      L8_2 = A0_2
      L7_2 = A0_2.get_current_progress
      L7_2 = L7_2(L8_2)
      L8_2 = L5_2.progress_target
      L7_2 = L7_2 >= L8_2
      return L7_2
    end
  end
  L5_2 = false
  L6_2 = "no road"
  return L5_2, L6_2
end

L10_1.is_trophy_reward_available = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_event_name
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_season_def
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = L4_2
    L8_2 = " event not active"
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.has_trophy_reward
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = A2_2.throw
    L7_2 = L4_2
    L8_2 = " trophy reward already taken"
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = {}
  A2_2.rewards = L6_2
  L6_2 = {}
  A2_2.chests_rewards = L6_2
  L6_2 = {}
  A2_2.chests = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_trophy_rewards
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = L6_2.by_id
    L7_2 = L7_2[A3_2]
    if L7_2 then
      L7_2 = L6_2.by_id
      L7_2 = L7_2[A3_2]
      L9_2 = A0_2
      L8_2 = A0_2.get_current_progress
      L8_2 = L8_2(L9_2)
      L9_2 = L7_2.progress_target
      if L8_2 < L9_2 then
        L9_2 = A2_2.throw
        L10_2 = "not enough progress"
        L9_2(L10_2)
      end
      L10_2 = A0_2
      L9_2 = A0_2.is_trophy_reward_available
      L11_2 = A3_2
      L12_2 = A1_2.exec_time
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if not L9_2 then
        L9_2 = A2_2.throw
        L10_2 = "trophy rewards is not avail"
        L9_2(L10_2)
      end
      L10_2 = A0_2
      L9_2 = A0_2.get_trophy_road_mechanic
      L9_2 = L9_2(L10_2)
      L11_2 = A0_2
      L10_2 = A0_2.take_one_trophy_reward
      L12_2 = A1_2
      L13_2 = A2_2
      L14_2 = L7_2
      L15_2 = L9_2
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L10_2 = ipairs
      L11_2 = A2_2.chests_rewards
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = A2_2.rewards
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      end
      L10_2 = ipairs
      L11_2 = A2_2.rewards
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L16_2 = A2_2
        L15_2 = A2_2.add_item
        L17_2 = A1_2
        L18_2 = L14_2
        L19_2 = {}
        L15_2(L16_2, L17_2, L18_2, L19_2)
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.set_trophy_reward
  L9_2 = A3_2
  L7_2(L8_2, L9_2)
end

L10_1.take_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A3_2.reward_type
  L6_2 = L2_1.extra_reward_type
  L6_2 = L6_2.legend_soul_stone_rnd
  if L5_2 == L6_2 then
    L5_2 = A3_2.reward_variants
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = {}
    L6_2.variants = L5_2
    L7_2 = A3_2.reward_amount
    L7_2 = L7_2 / L5_2
    L6_2.amount = L7_2
    L7_2 = L6_1.drop_legend_soul_stone_rnd
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = A2_2.chests_rewards
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.chests
    L11_2 = {}
    L11_2.type = "legend"
    L11_2.level = L8_2
    L11_2.mechanics = A4_2
    L11_2.rewards = L7_2
    L9_2(L10_2, L11_2)
  else
    L5_2 = A3_2.reward_type
    L6_2 = L2_1.extra_reward_type
    L6_2 = L6_2.soul_stone_rnd
    if L5_2 == L6_2 then
      L5_2 = A3_2.reward_variants
      if not L5_2 then
        L5_2 = 1
      end
      L6_2 = {}
      L6_2.variants = L5_2
      L7_2 = A3_2.reward_amount
      L7_2 = L7_2 / L5_2
      L6_2.amount = L7_2
      L7_2 = L6_1.drop_soul_stone_rnd
      L8_2 = A1_2
      L9_2 = L6_2
      L10_2 = A2_2.chests_rewards
      L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2.chests
      L11_2 = {}
      L11_2.type = "heroes"
      L11_2.level = L8_2
      L11_2.mechanics = A4_2
      L11_2.rewards = L7_2
      L9_2(L10_2, L11_2)
    else
      L5_2 = A3_2.reward_type
      L6_2 = L2_1.extra_reward_type
      L6_2 = L6_2.titan_soul_stone_rnd
      if L5_2 == L6_2 then
        L5_2 = A3_2.reward_variants
        if not L5_2 then
          L5_2 = 1
        end
        L6_2 = {}
        L6_2.variants = L5_2
        L7_2 = A3_2.reward_amount
        L7_2 = L7_2 / L5_2
        L6_2.amount = L7_2
        L7_2 = L6_1.drop_titan_soul_stone_rnd
        L8_2 = A1_2
        L9_2 = L6_2
        L10_2 = A2_2.chests_rewards
        L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.chests
        L11_2 = {}
        L11_2.type = "heroes"
        L11_2.level = L8_2
        L11_2.mechanics = A4_2
        L11_2.rewards = L7_2
        L9_2(L10_2, L11_2)
      else
        L5_2 = A3_2.reward_type
        L6_2 = L2_1.extra_reward_type
        L6_2 = L6_2.legend_titan_soul_stone_rnd
        if L5_2 == L6_2 then
          L5_2 = A3_2.reward_variants
          if not L5_2 then
            L5_2 = 1
          end
          L6_2 = {}
          L6_2.variants = L5_2
          L7_2 = A3_2.reward_amount
          L7_2 = L7_2 / L5_2
          L6_2.amount = L7_2
          L7_2 = L6_1.drop_legend_titan_soul_stone_rnd
          L8_2 = A1_2
          L9_2 = L6_2
          L10_2 = A2_2.chests_rewards
          L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.chests
          L11_2 = {}
          L11_2.type = "legend"
          L11_2.level = L8_2
          L11_2.mechanics = A4_2
          L11_2.rewards = L7_2
          L9_2(L10_2, L11_2)
        else
          L5_2 = A3_2.reward_type
          L6_2 = L2_1.extra_reward_type
          L6_2 = L6_2.rune_rnd
          if L5_2 == L6_2 then
            L5_2 = L10_1.collect_random_runes
            L6_2 = A1_2
            L7_2 = A3_2
            L8_2 = A2_2
            L5_2(L6_2, L7_2, L8_2)
          else
            L5_2 = A3_2.reward_type
            L6_2 = L2_1.extra_reward_type
            L6_2 = L6_2.titans_rune_rnd
            if L5_2 == L6_2 then
              L5_2 = L10_1.collect_random_runes
              L6_2 = A1_2
              L7_2 = A3_2
              L8_2 = A2_2
              L9_2 = true
              L5_2(L6_2, L7_2, L8_2, L9_2)
            else
              L5_2 = A3_2.reward_type
              L6_2 = L2_1.extra_reward_type
              L6_2 = L6_2.titan_fragment_rnd
              if L5_2 == L6_2 then
                L5_2 = L10_1.collect_random_titan_fragment
                L6_2 = A1_2
                L7_2 = A3_2
                L8_2 = A2_2
                L5_2(L6_2, L7_2, L8_2)
              else
                L5_2 = A3_2.reward_type
                L6_2 = L2_1.extra_reward_type
                L6_2 = L6_2.none
                if L5_2 == L6_2 then
                  L5_2 = A3_2.reward_tag
                  if L5_2 == "" then
                    goto lbl_319
                  end
                  L5_2 = A3_2.reward_tag
                  if L5_2 ~= "titans_advanced" then
                    L5_2 = string
                    L5_2 = L5_2.find
                    L6_2 = A3_2.reward_tag
                    L7_2 = "titans_mythical"
                    L5_2 = L5_2(L6_2, L7_2)
                    if not L5_2 then
                      goto lbl_176
                    end
                  end
                  L5_2 = L10_1.take_titan_chest
                  L6_2 = A1_2
                  L7_2 = A2_2
                  L8_2 = A3_2
                  L9_2 = A4_2
                  L5_2(L6_2, L7_2, L8_2, L9_2)
                  goto lbl_319
                  ::lbl_176::
                  L5_2 = L10_1.take_chest
                  L6_2 = A1_2
                  L7_2 = A2_2
                  L8_2 = A3_2
                  L9_2 = A4_2
                  L5_2(L6_2, L7_2, L8_2, L9_2)
                else
                  L5_2 = A3_2.reward_type
                  L6_2 = L2_1.extra_reward_type
                  L6_2 = L6_2.common_soul_stone_rnd
                  if L5_2 == L6_2 then
                    L5_2 = L10_1.take_common_soul_stone
                    L6_2 = A1_2
                    L7_2 = A2_2
                    L8_2 = A3_2
                    L5_2(L6_2, L7_2, L8_2)
                  else
                    L5_2 = A3_2.reward_type
                    L6_2 = L2_1.extra_reward_type
                    L6_2 = L6_2.relic_rnd
                    if L5_2 == L6_2 then
                      L5_2 = L4_1.get_rnd_relic
                      L6_2 = A1_2
                      L7_2 = A3_2.reward_id
                      L5_2 = L5_2(L6_2, L7_2)
                      L6_2 = table
                      L6_2 = L6_2.insert
                      L7_2 = A2_2.rewards
                      L8_2 = {}
                      L9_2 = L2_1.reward_type
                      L9_2 = L9_2.relic
                      L8_2.type = L9_2
                      L9_2 = L5_2.id
                      L8_2.id = L9_2
                      L9_2 = A3_2.reward_amount
                      L8_2.amount = L9_2
                      L9_2 = L5_2.tag
                      L8_2.tag = L9_2
                      L6_2(L7_2, L8_2)
                    else
                      L5_2 = A3_2.reward_type
                      L6_2 = L2_1.extra_reward_type
                      L6_2 = L6_2.pair_chest
                      if L5_2 == L6_2 then
                        L5_2 = A1_2.ds
                        L5_2 = L5_2.pair_chests
                        L6_2 = A3_2.reward_id
                        L5_2 = L5_2[L6_2]
                        L7_2 = L5_2
                        L6_2 = L5_2.is_available_to_get_now
                        L8_2 = A1_2.exec_time
                        L6_2, L7_2 = L6_2(L7_2, L8_2)
                        if not L6_2 then
                          L8_2 = A2_2.throw
                          L9_2 = "chest is not available: "
                          L10_2 = L7_2
                          L9_2 = L9_2 .. L10_2
                          L8_2(L9_2)
                        end
                        L9_2 = L5_2
                        L8_2 = L5_2.on_chest_got
                        L10_2 = A1_2.exec_time
                        L12_2 = L5_2
                        L11_2 = L5_2.is_play_along
                        L11_2, L12_2 = L11_2(L12_2)
                        L8_2(L9_2, L10_2, L11_2, L12_2)
                        A2_2.force_checker = "chest_select"
                      else
                        L5_2 = A3_2.reward_type
                        L6_2 = L2_1.extra_reward_type
                        L6_2 = L6_2.unic_soul_stone_rnd
                        if L5_2 == L6_2 then
                          L5_2 = A3_2.reward_variants
                          if not L5_2 then
                            L5_2 = 1
                          end
                          L6_2 = {}
                          L6_2.variants = L5_2
                          L7_2 = A3_2.reward_amount
                          L7_2 = L7_2 / L5_2
                          L6_2.amount = L7_2
                          L7_2 = L6_1.drop_unic_soul_stone_rnd
                          L8_2 = A1_2
                          L9_2 = L6_2
                          L10_2 = A2_2.chests_rewards
                          L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
                          L9_2 = table
                          L9_2 = L9_2.insert
                          L10_2 = A2_2.chests
                          L11_2 = {}
                          L11_2.type = "unic_heroes_chest"
                          L11_2.level = L8_2
                          L11_2.mechanics = A4_2
                          L11_2.rewards = L7_2
                          L12_2 = A3_2.index
                          L11_2.index = L12_2
                          L9_2(L10_2, L11_2)
                        else
                          L5_2 = A3_2.reward_type
                          L6_2 = L2_1.extra_reward_type
                          L6_2 = L6_2.unic_titan_soul_stone_rnd
                          if L5_2 == L6_2 then
                            L5_2 = A3_2.reward_variants
                            if not L5_2 then
                              L5_2 = 1
                            end
                            L6_2 = {}
                            L6_2.variants = L5_2
                            L7_2 = A3_2.reward_amount
                            L7_2 = L7_2 / L5_2
                            L6_2.amount = L7_2
                            L7_2 = L6_1.drop_unic_titan_soul_stone_rnd
                            L8_2 = A1_2
                            L9_2 = L6_2
                            L10_2 = A2_2.chests_rewards
                            L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
                            L9_2 = table
                            L9_2 = L9_2.insert
                            L10_2 = A2_2.chests
                            L11_2 = {}
                            L11_2.type = "unic_heroes_chest"
                            L11_2.level = L8_2
                            L11_2.mechanics = A4_2
                            L11_2.rewards = L7_2
                            L12_2 = A3_2.index
                            L11_2.index = L12_2
                            L9_2(L10_2, L11_2)
                          else
                            L5_2 = table
                            L5_2 = L5_2.insert
                            L6_2 = A2_2.rewards
                            L7_2 = {}
                            L8_2 = A3_2.reward_type
                            L7_2.type = L8_2
                            L8_2 = A3_2.reward_id
                            L7_2.id = L8_2
                            L8_2 = A3_2.reward_amount
                            L7_2.amount = L8_2
                            L8_2 = A3_2.reward_tag
                            L7_2.tag = L8_2
                            L5_2(L6_2, L7_2)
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
      end
    end
  end
  ::lbl_319::
end

L10_1.take_one_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A0_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = 1
  L8_2 = A2_2.reward_amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L1_1.generate
    L12_2 = A0_2
    L13_2 = {}
    L14_2 = A2_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = A3_2
    L14_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A2_2.reward_tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A1_2.chests
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L11_2 or L14_2
    if not L11_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A1_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L10_1.take_chest = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A0_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = assert
  L8_2 = L0_1.chest_types
  L8_2 = L8_2.by_type
  L9_2 = A2_2.reward_tag
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    return
  end
  L8_2 = nil
  L9_2 = ipairs
  L10_2 = L0_1.titans_dock_chests
  L10_2 = L10_2.by_id_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.chest_type
    L14_2 = L14_2.drop_line
    L15_2 = L7_2.drop_line
    if L14_2 == L15_2 then
      L8_2 = L13_2
      break
    end
  end
  if L8_2 then
    L9_2 = A0_2.ds
    L9_2 = L9_2.titans_dock_chests
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.on_opened
    L12_2 = A0_2
    L13_2 = A2_2.reward_amount
    L14_2 = A1_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_seed
    L12_2 = A0_2
    L13_2 = L8_2.id
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L5_1
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    L12_2 = 1
    L13_2 = A2_2.reward_amount
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = L1_1.generate
      L17_2 = A0_2
      L18_2 = {}
      L19_2 = A2_2.reward_tag
      L18_2.type = L19_2
      L18_2.level = L5_2
      L18_2.mechanics = A3_2
      L19_2 = A1_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A1_2.chests
      L19_2 = {}
      L20_2 = A2_2.reward_tag
      L19_2.type = L20_2
      L19_2.level = L5_2
      L19_2.rewards = L16_2
      L17_2(L18_2, L19_2)
      L17_2 = ipairs
      L18_2 = L16_2 or L18_2
      if not L16_2 then
        L18_2 = {}
      end
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = table
        L22_2 = L22_2.insert
        L23_2 = A1_2.rewards
        L24_2 = L21_2
        L22_2(L23_2, L24_2)
      end
    end
    L13_2 = L9_2
    L12_2 = L9_2.set_seed
    L14_2 = L11_2.seed
    L12_2(L13_2, L14_2)
  end
end

L10_1.take_titan_chest = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L5_2 = A0_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = L0_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if L5_2 then
    L6_2 = L5_2.chest_level
    L4_2 = L6_2 or L4_2
    if not L6_2 then
    end
  end
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L7_2 = L8_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L10_2 = L7_2
  L9_2 = L7_2.generate_common_soul_stone_rnd
  L11_2 = L8_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A1_2.chests_rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = {}
  L9_2.type = "common_soul_stone"
  L9_2.level = L4_2
  L9_2.rewards = L8_2
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A1_2.chests
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L10_1.take_common_soul_stone = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A1_2.reward_tag
  L4_2 = L4_2(L5_2)
  if A3_2 then
    L5_2 = L3_1.get_titans_rnd_runes
    L6_2 = A0_2
    L7_2 = L4_2
    L8_2 = A1_2.reward_amount
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      goto lbl_18
    end
  end
  L5_2 = L3_1.get_rnd_runes
  L6_2 = A0_2
  L7_2 = L4_2
  L8_2 = A1_2.reward_amount
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  ::lbl_18::
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = {}
    if A3_2 then
      L14_2 = L2_1.reward_type
      L14_2 = L14_2.titans_rune
      if L14_2 then
        goto lbl_34
      end
    end
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.rune
    ::lbl_34::
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L3_1.register_rnd_runes
  L7_2 = A2_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L10_1.collect_random_runes = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = tonumber
  L4_2 = A1_2.reward_tag
  L3_2 = L3_2(L4_2)
  L4_2 = L7_1.get_rnd_fragments
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = A1_2.reward_amount
  L8_2 = A1_2.reward_variants
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = {}
    L13_2 = L2_1.reward_type
    L13_2 = L13_2.titan_item
    L12_2.type = L13_2
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L13_2 = L9_2.amount
    L12_2.amount = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L7_1.register_rnd_fragments
  L6_2 = A2_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L10_1.collect_random_titan_fragment = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L3_2 = {}
  A2_2.chests_rewards = L3_2
  L3_2 = {}
  A2_2.chests = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_last_active_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.start_at
  if not L4_2 then
    L4_2 = L3_2.from
  end
  L4_2 = L4_2 + 1
  L6_2 = A0_2
  L5_2 = A0_2.get_trophy_rewards
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_trophy_road_mechanic
    L6_2 = L6_2(L7_2)
    L7_2 = ipairs
    L8_2 = L5_2.by_id_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = A0_2
      L12_2 = A0_2.is_trophy_reward_available
      L14_2 = L11_2.id
      L15_2 = L4_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.is_trophy_available_after_end
        L14_2 = L11_2.id
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L13_2 = A0_2
          L12_2 = A0_2.take_one_trophy_reward
          L14_2 = A1_2
          L15_2 = A2_2
          L16_2 = L11_2
          L17_2 = L6_2
          L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L6_2 = ipairs
  L7_2 = A2_2.chests_rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = A2_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A2_2
    L11_2 = A2_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L10_1.collect_road_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = false
  L1_2(L2_2)
end

L10_1.has_pass = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = false
  L1_2(L2_2)
end

L10_1.get_current_progress = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = false
  L1_2(L2_2)
end

L10_1.get_season_def = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = assert
  L3_2 = false
  L2_2(L3_2)
end

L10_1.add_scores = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = false
  L1_2(L2_2)
end

L10_1.get_event_name = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = false
  L1_2(L2_2)
end

L10_1.get_trophy_road_mechanic = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = false
  L1_2(L2_2)
end

L10_1.get_trophy_road_field = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = false
  L1_2(L2_2)
end

L10_1.get_last_active_def = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = assert
  L3_2 = false
  L2_2(L3_2)
end

L10_1.is_trophy_available_after_end = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = assert
  L5_2 = false
  L4_2(L5_2)
end

L10_1.do_take_endless_bank_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L10_1.endless_bank_ready = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_trophy_road_field
  L1_2, L2_2 = L1_2(L2_2)
  if not L2_2 then
    L3_2 = A0_2.endless_chest_taken
    return L3_2
  else
    L3_2 = A0_2[L1_2]
    L4_2 = L3_2.endless_chest_taken
    return L4_2
  end
end

L10_1.get_endless_chest_taken = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_road_field
  L2_2, L3_2 = L2_2(L3_2)
  if not L3_2 then
    A0_2.endless_chest_taken = A1_2
  else
    L4_2 = A0_2[L2_2]
    L4_2.endless_chest_taken = A1_2
  end
end

L10_1.set_endless_chest_taken = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_trophy_rewards
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.by_id_sorted
    L3_2 = L1_2.by_id_sorted
    L3_2 = #L3_2
    L2_2 = L2_2[L3_2]
    L3_2 = L2_2.progress_target
    L4_2 = L3_2
    L6_2 = A0_2
    L5_2 = A0_2.get_current_progress
    L5_2, L6_2 = L5_2(L6_2)
    return L4_2, L5_2, L6_2
  end
end

L10_1.get_endless_bank_progress = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2
  L4_2 = A0_2.get_endless_bank_progress
  L4_2, L5_2 = L4_2(L5_2)
  if L5_2 <= L4_2 then
    L6_2 = A2_2.throw
    L7_2 = "not enough scores"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.has_pass
  L8_2 = A1_2.exec_time
  L9_2 = nil
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = A2_2.throw
    L8_2 = "does not have pass"
    L7_2(L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_endless_chest_taken
  L7_2 = L7_2(L8_2)
  L8_2 = L9_1
  L9_2 = L8_2
  L8_2 = L8_2.get_chest_price
  L10_2 = A3_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L9_1
  L10_2 = L9_2
  L9_2 = L9_2.get_progress_endless_bank
  L11_2 = A3_2
  L12_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L5_2 - L4_2
  L10_2 = L10_2 - L9_2
  if not L10_2 then
    L11_2 = log
    L11_2 = L11_2.error
    L12_2 = "[take_endless_bank_reward] wrong progress_target"
    L11_2(L12_2)
    return
  end
  if L8_2 <= L10_2 then
    L12_2 = A0_2
    L11_2 = A0_2.set_endless_chest_taken
    L13_2 = L7_2 + 1
    L11_2(L12_2, L13_2)
    L12_2 = A0_2
    L11_2 = A0_2.do_take_endless_bank_reward
    L13_2 = A1_2
    L14_2 = A2_2
    L15_2 = A3_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = ipairs
    L12_2 = A2_2.rewards
    if not L12_2 then
      L12_2 = {}
    end
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A2_2
      L16_2 = A2_2.add_item
      L18_2 = A1_2
      L19_2 = L15_2
      L20_2 = {}
      L16_2(L17_2, L18_2, L19_2, L20_2)
    end
  else
    L11_2 = A2_2.throw
    L12_2 = "endless bank not ready"
    L11_2(L12_2)
  end
end

L10_1.take_endless_bank_reward = L11_1
return L10_1
