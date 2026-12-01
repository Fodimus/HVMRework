local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.chest_drop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    L4_2 = L2_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.progress_target
      return L4_2
    end
  end
  L3_2 = 0
  return L3_2
end

L3_1.get_max_trophy_progress = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_trophy_rewards
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = pairs
    L3_2 = L1_2.by_id_sorted
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.progress_target
      L8_2 = A0_2.state
      L8_2 = L8_2.points
      if L7_2 > L8_2 then
        L7_2 = L6_2.progress_target
        L8_2 = A0_2.state
        L8_2 = L8_2.points
        L7_2 = L7_2 - L8_2
        return L7_2
      end
    end
  end
  L2_2 = 0
  return L2_2
end

L3_1.get_progress_for_next_reward = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = L0_1.start_rewards
  return L1_2
end

L3_1.get_trophy_rewards = L4_1

function L4_1(A0_2, A1_2)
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

L3_1.get_trophy_reward = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.has_trophy_reward
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.is_trophy_reward_taken = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.trophy_rewards
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.state
  L4_2 = L4_2.trophy_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.has_trophy_reward = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_trophy_rewards
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = pairs
    L3_2 = L1_2.by_id_sorted
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A0_2
      L7_2 = A0_2.is_trophy_reward_available
      L9_2 = L6_2.id
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.has_avail_trophy_reward = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.points
  return L1_2
end

L3_1.get_current_progress = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_id
    L3_2 = L3_2[A1_2]
    L4_2 = A0_2.state
    L4_2 = L4_2.points
    L5_2 = L3_2.progress_target
    L5_2 = A0_2
    L4_2 = A0_2.is_trophy_reward_taken
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2 >= L5_2 and L4_2
    return L4_2
  end
  L3_2 = false
  return L3_2
end

L3_1.is_trophy_reward_available = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.state
  L2_2 = L2_2.trophy_rewards
  if L2_2 == 0 then
    L2_2 = A0_2.state
    L2_2.trophy_rewards = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.state
    L5_2 = L5_2.trophy_rewards
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    L3_2 = A0_2.state
    L3_2.trophy_rewards = L2_2
  end
end

L3_1.set_trophy_reward = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.points
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 + L4_2
  L2_2.points = L3_2
end

L3_1.add_points = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A0_2
  L4_2 = A0_2.has_trophy_reward
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "trophy reward already taken"
    L4_2(L5_2)
  end
  L4_2 = {}
  A2_2.chests = L4_2
  L4_2 = {}
  A2_2.rewards = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_trophy_rewards
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.by_id
    L5_2 = L5_2[A3_2]
    if L5_2 then
      L5_2 = L4_2.by_id
      L5_2 = L5_2[A3_2]
      L6_2 = L5_2.progress_target
      L7_2 = A0_2.state
      L7_2 = L7_2.points
      if L6_2 > L7_2 then
        L6_2 = A2_2.throw
        L7_2 = "not enough progress"
        L6_2(L7_2)
      end
      L7_2 = A0_2
      L6_2 = A0_2.is_trophy_reward_available
      L8_2 = A3_2
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        L6_2 = A2_2.throw
        L7_2 = "starts quest trophy rewards is not avail"
        L6_2(L7_2)
      end
      L6_2 = L5_2.reward_type
      L7_2 = L2_1.extra_reward_type
      L7_2 = L7_2.none
      if L6_2 == L7_2 then
        L6_2 = L5_2.reward_tag
        if L6_2 ~= "" then
          L7_2 = A0_2
          L6_2 = A0_2.take_chest
          L8_2 = A1_2
          L9_2 = A2_2
          L10_2 = L5_2
          L6_2(L7_2, L8_2, L9_2, L10_2)
      end
      else
        L6_2 = L5_2.reward_type
        L7_2 = L2_1.extra_reward_type
        L7_2 = L7_2.pair_chest
        if L6_2 == L7_2 then
          L6_2 = A1_2.ds
          L6_2 = L6_2.pair_chests
          L7_2 = L5_2.reward_id
          L6_2 = L6_2[L7_2]
          L8_2 = L6_2
          L7_2 = L6_2.is_available_to_get_now
          L9_2 = A1_2.exec_time
          L7_2, L8_2 = L7_2(L8_2, L9_2)
          if not L7_2 then
            L9_2 = A2_2.throw
            L10_2 = "chest is not available: "
            L11_2 = L8_2
            L10_2 = L10_2 .. L11_2
            L9_2(L10_2)
          end
          L10_2 = L6_2
          L9_2 = L6_2.on_chest_got
          L11_2 = A1_2.exec_time
          L13_2 = L6_2
          L12_2 = L6_2.is_play_along
          L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
          L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
          A2_2.force_checker = "chest_select"
        else
          L6_2 = table
          L6_2 = L6_2.insert
          L7_2 = A2_2.rewards
          L8_2 = {}
          L9_2 = L5_2.reward_type
          L8_2.type = L9_2
          L9_2 = L5_2.reward_id
          L8_2.id = L9_2
          L9_2 = L5_2.reward_amount
          L8_2.amount = L9_2
          L9_2 = L5_2.reward_tag
          L8_2.tag = L9_2
          L6_2(L7_2, L8_2)
        end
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
  end
  L6_2 = A0_2
  L5_2 = A0_2.set_trophy_reward
  L7_2 = A3_2
  L5_2(L6_2, L7_2)
end

L3_1.take_trophy_reward = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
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
  L7_2 = {}
  L8_2 = A3_2.reward_tag
  L7_2.type = L8_2
  L7_2.level = L5_2
  L7_2.mechanics = "start_quests"
  L8_2 = 1
  L9_2 = A3_2.reward_amount
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L1_1.generate
    L13_2 = A1_2
    L14_2 = L7_2
    L15_2 = A2_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = {}
    L14_2 = A3_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.rewards = L12_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A2_2.chests
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = ipairs
    L15_2 = L12_2 or L15_2
    if not L12_2 then
      L15_2 = {}
    end
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = A2_2.rewards
      L21_2 = L18_2
      L19_2(L20_2, L21_2)
    end
  end
end

L3_1.take_chest = L4_1
return L3_1
