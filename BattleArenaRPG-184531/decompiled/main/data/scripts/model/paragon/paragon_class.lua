local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.modifiers"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = 86400

function L7_1()
  local L0_2, L1_2
  L0_2 = L1_1.paragon_settings
  L0_2 = L0_2.reset_time
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L5_1.get_reset_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_max_resets
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_resets
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L2_2 - L3_2
  return L3_2
end

L5_1.get_lost_resets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_last_action_time
  L3_2 = L3_2(L4_2)
  if A1_2 < L3_2 then
    A1_2 = L3_2
  end
  L4_2 = 1
  L5_2 = L3_1.apply
  L6_2 = L2_2
  L7_2 = "paragon_attempts"
  L8_2 = L4_2
  L9_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L4_2 = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_bonus_resets
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 + L5_2
  return L4_2
end

L5_1.get_max_resets = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.bonus_resets
  return L1_2
end

L5_1.get_bonus_resets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.is_some_day
  L3_2 = A0_2.info
  L3_2 = L3_2.paid_at
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.info
    L2_2 = L2_2.paid_restarts
    return L2_2
  end
  L2_2 = 0
  return L2_2
end

L5_1.get_paid_resets = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.bought_restarts
  return L1_2
end

L5_1.get_bought_resets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.info
  L2_2 = L2_2.bought_restarts
  L3_2 = L2_2 + A1_2
  L4_2 = assert
  L5_2 = 0 <= L3_2
  L6_2 = "cannot set negative bonus resets"
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.info
  L4_2.bought_restarts = L3_2
end

L5_1.add_bought_resets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_last_action_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.info
  L4_2 = L4_2.last_restart_at
  if L3_2 > L4_2 then
    L4_2 = L3_2
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_begin_of_local_day
  L7_2 = A0_2.get_reset_time
  L7_2 = L7_2()
  L8_2 = L6_1
  L8_2 = L4_2 + L8_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.info
  L6_2 = L6_2.next_generated_at
  if L5_2 < L6_2 then
    L6_2 = A0_2.info
    L5_2 = L6_2.next_generated_at
  end
  return L5_2
end

L5_1.get_next_reset_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_action_time
  L2_2 = L2_2(L3_2)
  if A1_2 < L2_2 then
    A1_2 = L2_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_next_reset_time
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if A1_2 >= L3_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.info
  L4_2 = L4_2.restarts
  return L4_2
end

L5_1.get_resets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_next_reset_time
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 - A1_2
  return L3_2
end

L5_1.get_reload_timeout = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.info
  L2_2 = L2_2.last_action_at
  if A1_2 > L2_2 then
    L2_2 = A0_2.info
    L2_2.last_action_at = A1_2
  end
end

L5_1.update_last_action_time = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.last_action_at
  return L1_2
end

L5_1.get_last_action_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.info
  L2_2 = L2_2.bonus_resets
  L3_2 = L2_2 + A1_2
  L4_2 = assert
  L5_2 = 0 <= L3_2
  L6_2 = "cannot set negative bonus resets"
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.info
  L4_2.bonus_resets = L3_2
end

L5_1.add_bonus_resets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_action_time
  L2_2 = L2_2(L3_2)
  if A1_2 < L2_2 then
    A1_2 = L2_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_begin_of_local_day
  L6_2 = A0_2.get_reset_time
  L6_2 = L6_2()
  L7_2 = L6_1
  L7_2 = A1_2 + L7_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.info
  L5_2 = L5_2.next_generated_at
  if L4_2 > L5_2 then
    L5_2 = A0_2.info
    L5_2.next_generated_at = L4_2
  end
end

L5_1.update_generated_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.info
  L2_2 = L2_2.seed
  if L2_2 == 0 then
    L3_2 = A1_2.rand
    L4_2 = L3_2
    L3_2 = L3_2.rand32
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  return L2_2
end

L5_1.get_seed = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.road = 0
  L1_2 = A0_2.info
  L1_2.road_taken = 0
end

L5_1.reset_road = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.last_restart_at
  L1_2 = 0 < L1_2
  return L1_2
end

L5_1.is_started = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info
  L1_2 = L1_2.road
  L2_2 = L2_1.paragon_common_enemy
  L3_2 = L2_1.paragon_rare_enemy
  L2_2 = L2_2 + L3_2
  L1_2 = L1_2 >= L2_2
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.have_free_reward
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.have_road_reward
    L2_2 = L2_2(L3_2)
    L2_2 = not L2_2 and L2_2
  end
  return L2_2
end

L5_1.is_completed = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info
  L1_2 = L1_2.map_reward_take_at
  L2_2 = A0_2.info
  L2_2 = L2_2.last_restart_at
  L1_2 = L1_2 < L2_2
  return L1_2
end

L5_1.have_free_reward = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.info
  L3_2.map_reward_take_at = A2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A1_2.rewards
  L6_2 = {}
  L7_2 = L1_1.paragon_settings
  L7_2 = L7_2.map_reward_type
  L6_2.type = L7_2
  L7_2 = L3_1.apply
  L8_2 = L3_2
  L9_2 = "paragon_mana_drop"
  L10_2 = L1_1.paragon_settings
  L10_2 = L10_2.map_reward_amount
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.amount = L7_2
  L4_2(L5_2, L6_2)
end

L5_1.on_take_free_reward = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.info
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 1
  end
  L2_2.difficulty = L3_2
end

L5_1.set_difficulty = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.difficulty
  if L1_2 == 0 then
    L1_2 = 1
    return L1_2
  end
  L1_2 = A0_2.info
  L1_2 = L1_2.difficulty
  return L1_2
end

L5_1.get_difficulty = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.road_taken
  if L1_2 ~= 0 then
    L1_2 = true
    return L1_2
  else
    L1_2 = false
    return L1_2
  end
end

L5_1.road_is_taken = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info
  L1_2 = L1_2.road_taken
  if L1_2 ~= 0 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L1_1.paragon_road
  L1_2 = L1_2.by_n
  L3_2 = A0_2
  L2_2 = A0_2.get_difficulty
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_2.progress_target
  L3_2 = A0_2.info
  L3_2 = L3_2.road
  L3_2 = L2_2 <= L3_2
  return L3_2
end

L5_1.have_road_reward = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.paragon_road
  L3_2 = L3_2.by_n
  L5_2 = A0_2
  L4_2 = A0_2.get_difficulty
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2.info
  L4_2.road_taken = 1
  L4_2 = A0_2.info
  L4_2.road = 0
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A1_2.rewards
  L6_2 = {}
  L7_2 = L3_2.type
  L6_2.type = L7_2
  L7_2 = L3_1.apply
  L8_2 = L2_2
  L9_2 = "paragon_mana_drop"
  L10_2 = L3_2.amount
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.amount = L7_2
  L4_2(L5_2, L6_2)
end

L5_1.on_take_road_reward = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.paragon_opponent_type
  L3_2 = L3_2._tostring
  L3_2 = L3_2[A1_2]
  L4_2 = L1_1.paragon_battle
  L4_2 = L4_2.by_difficulty
  L4_2 = L4_2[A2_2]
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.opponent_type
    if L10_2 == L3_2 then
      L10_2 = L9_2.rewards
      return L10_2
    end
  end
end

L5_1.get_reward_by_type = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.paragon_stages
  L2_2 = L2_2[A1_2]
  return L2_2
end

L5_1.get_opponent = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L2_2 = A0_2.get_opponent
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_reward_by_type
  L5_2 = L2_2.opponent_type
  L7_2 = A0_2
  L6_2 = A0_2.get_difficulty
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2.by_num_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = {}
    L13_2 = L9_2.type
    L12_2.type = L13_2
    L13_2 = L9_2.amount
    L12_2.amount = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.get_context
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.has_modifier
  L7_2 = L5_2
  L8_2 = "paragon_mana_drop"
  L9_2 = L5_2.exec_time
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L7_2 = ipairs
    L8_2 = L4_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L3_1.apply
      L13_2 = L5_2
      L14_2 = "paragon_mana_drop"
      L15_2 = L11_2.amount
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.amount = L12_2
    end
  end
  return L4_2
end

L5_1.get_opponent_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.get_opponent
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.completed
  if L5_2 == 1 then
    L5_2 = false
    L6_2 = "completed"
    return L5_2, L6_2
  end
  L5_2 = L4_2.opponent_type
  L6_2 = L2_1.paragon_opponent_type
  L6_2 = L6_2.none
  if L5_2 == L6_2 then
    L5_2 = false
    L6_2 = "opponent_type_none"
    return L5_2, L6_2
  end
  L5_2 = L4_2.opponent_type
  L6_2 = L2_1.paragon_opponent_type
  L6_2 = L6_2.rare
  if L5_2 == L6_2 then
    L6_2 = A0_2
    L5_2 = A0_2.can_attack_rare_opponent
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if not L5_2 then
      L6_2 = false
      L7_2 = "opponent_type_rare"
      return L6_2, L7_2
    end
  end
  L5_2 = true
  return L5_2
end

L5_1.can_attack_opponent = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1.has_modifier
  L4_2 = A1_2
  L5_2 = "paragon_rare"
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  return L3_2
end

L5_1.can_attack_rare_opponent = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level
  L2_2 = L1_1.paragon_settings
  L2_2 = L2_2.unit_min_level
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L5_1.is_hero_available = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info
  L2_2 = A0_2.info
  L2_2 = L2_2.road
  L2_2 = L2_2 + 1
  L1_2.road = L2_2
end

L5_1.add_win = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.info
  L2_2 = L2_2.hero_resets_reset_at
  if L2_2 == 0 then
    L4_2 = A0_2
    L3_2 = A0_2.get_next_reset_time
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  if A1_2 >= L2_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = A0_2.info
  L3_2 = L3_2.hero_resets
  return L3_2
end

L5_1.get_units_resets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.paragon_settings
  L2_2 = L2_2.reset_cost
  L3_2 = math
  L3_2 = L3_2.min
  L5_2 = A0_2
  L4_2 = A0_2.get_units_resets
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2 + 1
  L5_2 = #L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L2_2[L3_2]
  return L3_2
end

L5_1.get_units_reset_cost = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.info
  L5_2 = A0_2
  L4_2 = A0_2.get_units_resets
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2 + 1
  L3_2.hero_resets = L4_2
  L3_2 = A0_2.info
  L4_2 = math
  L4_2 = L4_2.max
  L6_2 = A0_2
  L5_2 = A0_2.get_next_reset_time
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_begin_of_local_day
  L8_2 = A0_2.get_reset_time
  L8_2 = L8_2()
  L9_2 = L6_1
  L9_2 = A1_2 + L9_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2.hero_resets_reset_at = L4_2
end

L5_1.add_units_reset = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.root
  L2_2 = L2_2.paragon_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.is_dead
    if L6_2 == 1 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.has_dead_units = L7_1
return L5_1
