local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.drop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.drop_with_arena"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.chest_drop"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.common"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.unit_utils"
L8_1 = L8_1(L9_1)
L9_1 = {}

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_seed
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.state
  L3_2.season = A2_2
end

L9_1.start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.rand
  L3_2 = L2_2
  L2_2 = L2_2.rand32
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.state
  L3_2.seed = L2_2
end

L9_1.setup_seed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.state
  L1_2 = L1_2.seed
  L2_2 = L3_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.rand32
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.state
  L4_2.seed = L3_2
end

L9_1.update_seed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L3_2 = true
      return L3_2
  end
  else
    L3_2 = false
    return L3_2
  end
end

L9_1.is_action_active = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.treasure_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.treasure_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.to
    if A1_2 > L8_2 then
      L2_2 = L7_2
      break
    end
  end
  return L2_2
end

L9_1.last_finished_season = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.treasure_levels
  L1_2 = L1_2.by_id_sorted
  L1_2 = #L1_2
  L2_2 = A0_2.state
  L2_2 = L2_2.level
  L2_2 = L1_2 < L2_2
  return L2_2
end

L9_1.is_ready = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L1_2.final_reward_type
  L2_2.type = L3_2
  L3_2 = L1_2.final_reward_id
  L2_2.id = L3_2
  L3_2 = L1_2.final_reward_amount
  L2_2.amount = L3_2
  return L2_2
end

L9_1.get_final_reward = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.level
  L1_2 = 0 < L1_2
  return L1_2
end

L9_1.battle_is_started = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.treasure_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.state
  L2_2 = L2_2.season
  L1_2 = L1_2[L2_2]
  return L1_2
end

L9_1.get_season_def = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.treasure_rewards
  return L1_2
end

L9_1.get_rewards = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.treasure_special_rewards
  return L1_2
end

L9_1.get_special_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.state
  L2_2.level = 1
  L2_2 = A0_2.state
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_chest_level
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.chest_level = L3_2
end

L9_1.on_battle_start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.cancel
  L2_2(L3_2)
end

L9_1.complete = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L1_2.level = 0
  L1_2 = A0_2.state
  L1_2.repeat_level = 0
  L1_2 = A0_2.state
  L1_2.black_spot = 0
  L1_2 = A0_2.state
  L1_2.chest_level = 0
  L2_2 = A0_2
  L1_2 = A0_2.update_seed
  L1_2(L2_2)
end

L9_1.cancel = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.state
  L3_2 = L3_2.attempts_last_update_at
  if A2_2 < L3_2 then
    L3_2 = A0_2.state
    A2_2 = L3_2.attempts_last_update_at
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_attempts
  L5_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L6_2 = L3_2 + A1_2
  if L6_2 < 0 then
    L6_2 = 0
  end
  L7_2 = A0_2.state
  L7_2.attempts = L6_2
  L7_2 = A0_2.state
  L7_2.attempts_last_update_at = A2_2
  L7_2 = A0_2.state
  L7_2.attempts_timer = L5_2
end

L9_1.add_attempts = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.treasure_settings
  L1_2 = L1_2.attempts_max_count
  return L1_2
end

L9_1.get_max_attempts = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.treasure_settings
  L1_2 = L1_2.attempts_cd
  return L1_2
end

L9_1.get_attempts_cd = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_max_attempts
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_attempts_cd
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.state
  L4_2 = L4_2.attempts_last_update_at
  L5_2 = A0_2.state
  L5_2 = L5_2.attempts
  L6_2 = A0_2.state
  L6_2 = L6_2.attempts_timer
  if L2_2 <= L5_2 then
    L7_2 = L5_2
    L8_2 = A1_2
    L9_2 = 0
    return L7_2, L8_2, L9_2
  end
  L7_2 = A1_2 - L4_2
  L7_2 = L7_2 + L6_2
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L7_2
  L10_2 = 0
  L8_2 = L8_2(L9_2, L10_2)
  L7_2 = L8_2
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L7_2 / L3_2
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2 * L3_2
  L9_2 = L7_2 - L9_2
  L10_2 = L5_2 + L8_2
  if L2_2 <= L10_2 then
    L9_2 = 0
    L10_2 = L2_2
  end
  L11_2 = L10_2
  L12_2 = A1_2 - L9_2
  L13_2 = L9_2
  return L11_2, L12_2, L13_2
end

L9_1.get_attempts = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = 0
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.state
  L4_2 = L4_2.attempts_last_buy_at
  if L3_2 > L4_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.state
  L4_2 = L4_2.attempts_buy_times
  return L4_2
end

L9_1.get_attempts_resets = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_attempts
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_attempts_cd
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_max_attempts
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_attempts_resets
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.pricing_system
  L7_2 = L7_2.by_times
  L8_2 = L6_2 + 1
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.treasure_attempts
  if not L7_2 then
    L8_2 = L0_1.pricing_system
    L8_2 = L8_2.by_times
    L9_2 = L0_1.pricing_system
    L9_2 = L9_2.by_times_sorted
    L9_2 = #L9_2
    L8_2 = L8_2[L9_2]
    L7_2 = L8_2.treasure_attempts
  end
  L8_2 = {}
  L8_2.current = L2_2
  L8_2.max = L5_2
  L9_2 = L4_2 + L3_2
  L9_2 = L9_2 - A1_2
  L8_2.next_get_time = L9_2
  L9_2 = L5_2 - L2_2
  L9_2 = L4_2 * L9_2
  L9_2 = L9_2 + L3_2
  L9_2 = L9_2 - A1_2
  L8_2.max_get_time = L9_2
  L8_2.purchase_cnt = L6_2
  L8_2.cost = L7_2
  L9_2 = L0_1.pricing_system
  L9_2 = L9_2.by_times_sorted
  L9_2 = #L9_2
  L8_2.purchase_max = L9_2
  return L8_2
end

L9_1.get_attempts_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_attempts
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.treasure_settings
  L3_2 = L3_2.compensation_coins_price
  L3_2 = L2_2 * L3_2
  return L3_2
end

L9_1.get_compensation = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_compensation
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if 0 < L2_2 then
    L3_2 = {}
    L4_2 = L4_1.mail_type
    L4_2 = L4_2.default
    L3_2.type = L4_2
    L3_2.title = "action.treasure.title"
    L3_2.text = "action.treasure_complete.text"
    L3_2.accept_action = "get_mail_reward"
    L4_2 = A1_2.exec_time
    L3_2.created_at = L4_2
    L4_2 = A1_2.exec_time
    L5_2 = L0_1.treasure_settings
    L5_2 = L5_2.season_rewards_letter_time
    L4_2 = L4_2 + L5_2
    L3_2.remove_at = L4_2
    L4_2 = {}
    L5_2 = {}
    L6_2 = L4_1.reward_type
    L6_2 = L6_2.money
    L5_2.type = L6_2
    L5_2.id = nil
    L5_2.amount = L2_2
    L4_2[1] = L5_2
    L3_2.rewards = L4_2
    L4_2 = {}
    L4_2.mechanics = "treasure"
    L4_2.is_action = "treasure"
    L5_2 = A0_2.state
    L5_2 = L5_2.season
    L4_2.action_id = L5_2
    L3_2.text_params = L4_2
    L4_2 = A1_2.ds
    L4_2 = L4_2.inbox
    L5_2 = L4_2
    L4_2 = L4_2.add_mail
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L3_2 = A0_2.state
  L3_2.season = 0
  L3_2 = A0_2.state
  L3_2.attempts = 0
  L3_2 = A0_2.state
  L3_2.level = 0
  L3_2 = A0_2.state
  L3_2.save_scores = 0
  L3_2 = A0_2.state
  L3_2.black_spot = 0
  L3_2 = A0_2.state
  L3_2.repeat_level = 0
  L3_2 = A0_2.state
  L3_2.chest_level = 0
  L3_2 = A1_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.remove_key
  L5_2 = "treasure_trophy_rewards"
  L3_2(L4_2, L5_2)
end

L9_1.complete_action = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2 + 1
  L2_2 = A1_2[L2_2]
  if L2_2 then
    L2_2 = A0_2 + 1
    L2_2 = A1_2[L2_2]
    L3_2 = L4_1.treasure_reward_type
    L3_2 = L3_2.black_spot
    if L2_2 == L3_2 then
      L2_2 = A0_2 + 2
      L2_2 = A1_2[L2_2]
      if L2_2 then
        L2_2 = A0_2 + 2
        L2_2 = A1_2[L2_2]
        L3_2 = L4_1.treasure_reward_type
        L3_2 = L3_2.black_spot
        if L2_2 == L3_2 then
          L2_2 = false
          return L2_2
        end
      end
      L2_2 = A0_2 - 1
      L2_2 = A1_2[L2_2]
      if L2_2 then
        L2_2 = A0_2 - 1
        L2_2 = A1_2[L2_2]
        L3_2 = L4_1.treasure_reward_type
        L3_2 = L3_2.black_spot
        if L2_2 == L3_2 then
          L2_2 = false
          return L2_2
        end
      end
    end
  end
  L2_2 = A0_2 - 1
  L2_2 = A1_2[L2_2]
  if L2_2 then
    L2_2 = A0_2 - 1
    L2_2 = A1_2[L2_2]
    L3_2 = L4_1.treasure_reward_type
    L3_2 = L3_2.black_spot
    if L2_2 == L3_2 then
      L2_2 = A0_2 - 2
      L2_2 = A1_2[L2_2]
      if L2_2 then
        L2_2 = A0_2 - 2
        L2_2 = A1_2[L2_2]
        L3_2 = L4_1.treasure_reward_type
        L3_2 = L3_2.black_spot
        if L2_2 == L3_2 then
          L2_2 = false
          return L2_2
        end
      end
      L2_2 = A0_2 + 1
      L2_2 = A1_2[L2_2]
      if L2_2 then
        L2_2 = A0_2 + 1
        L2_2 = A1_2[L2_2]
        L3_2 = L4_1.treasure_reward_type
        L3_2 = L3_2.black_spot
        if L2_2 == L3_2 then
          L2_2 = false
          return L2_2
        end
      end
    end
  end
  L2_2 = true
  return L2_2
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = A0_2.state
  L1_2 = L1_2.seed
  L2_2 = L3_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.treasure_levels
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = L3_2 + 5
  L6_2 = A0_2
  L5_2 = A0_2.get_special_rewards
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = {}
  L9_2 = 1
  L10_2 = L4_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L4_1.treasure_reward_type
    L13_2 = L13_2.common
    L8_2[L12_2] = L13_2
    L7_2[L12_2] = L12_2
  end
  L9_2 = {}
  L10_2 = 1
  L11_2 = L4_2 - 4
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L13_2 + 4
    L9_2[L13_2] = L14_2
  end
  L10_2 = 1
  L11_2 = L5_2.by_id_sorted
  L11_2 = #L11_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L15_2 = L2_2
    L14_2 = L2_2.random
    L16_2 = 1
    L17_2 = #L9_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L9_2[L14_2]
    L16_2 = L4_1.treasure_reward_type
    L16_2 = L16_2.special
    L8_2[L15_2] = L16_2
    L16_2 = L14_2 + 1
    L16_2 = L9_2[L16_2]
    L17_2 = L14_2 - 1
    L17_2 = L9_2[L17_2]
    if L16_2 then
      L18_2 = L15_2 + 1
      if L16_2 == L18_2 then
        L18_2 = table
        L18_2 = L18_2.remove
        L19_2 = L9_2
        L20_2 = L14_2 + 1
        L18_2(L19_2, L20_2)
      end
    end
    L18_2 = table
    L18_2 = L18_2.remove
    L19_2 = L9_2
    L20_2 = L14_2
    L18_2(L19_2, L20_2)
    if L17_2 then
      L18_2 = L15_2 - 1
      if L17_2 == L18_2 then
        L18_2 = table
        L18_2 = L18_2.remove
        L19_2 = L9_2
        L20_2 = L14_2 - 1
        L18_2(L19_2, L20_2)
      end
    end
  end
  L10_2 = L4_2
  L11_2 = 1
  L12_2 = -1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L8_2[L13_2]
    L15_2 = L4_1.treasure_reward_type
    L15_2 = L15_2.special
    if L14_2 == L15_2 or L13_2 <= 2 then
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L10_2 = 10
  L11_2 = 1
  L12_2 = 1
  L13_2 = #L7_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L7_2[L15_2]
    if L10_2 < L16_2 then
      L17_2 = L2_2
      L16_2 = L2_2.random
      L18_2 = L11_2
      L19_2 = L15_2 - 1
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L17_2 = L7_2[L16_2]
      L18_2 = L4_1.treasure_reward_type
      L18_2 = L18_2.black_spot
      L8_2[L17_2] = L18_2
      L17_2 = L7_2[L16_2]
      L6_2[L17_2] = true
      L11_2 = L15_2
      L10_2 = L10_2 + 10
    end
  end
  L12_2 = #L7_2
  L13_2 = 1
  L14_2 = -1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L7_2[L15_2]
    L16_2 = L6_2[L16_2]
    if L16_2 then
      L16_2 = table
      L16_2 = L16_2.remove
      L17_2 = L7_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    end
  end
  L12_2 = 1
  L13_2 = 4
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L2_2
    L16_2 = L2_2.random
    L18_2 = 1
    L19_2 = #L7_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L7_2[L16_2]
    L18_2 = L10_1
    L19_2 = L17_2
    L20_2 = L8_2
    L18_2 = L18_2(L19_2, L20_2)
    if L18_2 then
      L18_2 = L4_1.treasure_reward_type
      L18_2 = L18_2.black_spot
      L8_2[L17_2] = L18_2
      L18_2 = table
      L18_2 = L18_2.remove
      L19_2 = L7_2
      L20_2 = L16_2
      L18_2(L19_2, L20_2)
    else
      L18_2 = 0
      L19_2 = true
      L20_2 = L16_2
      L21_2 = 1
      while L19_2 do
        L18_2 = L18_2 + 1
        L20_2 = L20_2 + L21_2
        L22_2 = #L7_2
        if L20_2 > L22_2 then
          L21_2 = -1
          L20_2 = L16_2 + L21_2
        end
        L22_2 = L7_2[L20_2]
        L23_2 = L10_1
        L24_2 = L22_2
        L25_2 = L8_2
        L23_2 = L23_2(L24_2, L25_2)
        if not L23_2 then
          L23_2 = #L7_2
          if not (L18_2 > L23_2) then
            goto lbl_184
          end
        end
        L19_2 = false
        L23_2 = L4_1.treasure_reward_type
        L23_2 = L23_2.black_spot
        L8_2[L22_2] = L23_2
        L23_2 = table
        L23_2 = L23_2.remove
        L24_2 = L7_2
        L25_2 = L20_2
        L23_2(L24_2, L25_2)
        ::lbl_184::
      end
    end
  end
  return L8_2
end

L9_1.get_rewards_distribution = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.state
  L1_2 = L1_2.seed
  L2_2 = L3_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_special_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = 1
  L7_2 = L3_2.by_id_sorted
  L7_2 = #L7_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L5_2[L9_2] = L9_2
  end
  L6_2 = 1
  L7_2 = L3_2.by_id_sorted
  L7_2 = #L7_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = L2_2
    L10_2 = L2_2.random
    L12_2 = 1
    L13_2 = #L5_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L5_2[L10_2]
    L4_2[L9_2] = L11_2
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L5_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
  end
  return L4_2
end

L9_1.get_special_distribution = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.state
  L2_2 = L2_2.level
  L3_2 = L0_1.treasure_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = A1_2.throw
    L5_2 = "treasure level not exist"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards_distribution
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[L2_2]
  L6_2 = L4_1.treasure_reward_type
  L6_2 = L6_2.black_spot
  if L5_2 == L6_2 then
    L6_2 = A0_2.state
    L6_2 = L6_2.repeat_level
    if L6_2 == 1 then
      L7_2 = A0_2
      L6_2 = A0_2.level_up
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
      L6_2 = A0_2.state
      L6_2.repeat_level = 0
      L6_2 = A0_2.state
      L6_2.black_spot = 0
  end
  else
    L6_2 = L4_1.treasure_reward_type
    L6_2 = L6_2.black_spot
    if L5_2 == L6_2 then
      L6_2 = A0_2.state
      L6_2.black_spot = 1
    else
      L7_2 = A0_2
      L6_2 = A0_2.level_up
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = A0_2.state
  L7_2 = A0_2.state
  L7_2 = L7_2.save_scores
  L7_2 = L7_2 + 1
  L6_2.save_scores = L7_2
end

L9_1.on_level_play = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L2_2 = L2_2.level
  L3_2 = A0_2.state
  L4_2 = L2_2 + 1
  L3_2.level = L4_2
  A1_2.treasure_level_complete = L2_2
end

L9_1.level_up = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.black_spot
  L1_2 = L1_2 == 1
  return L1_2
end

L9_1.have_black_spot = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.state
  L3_2 = L3_2.level
  L4_2 = L0_1.treasure_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A2_2.throw
    L6_2 = "treasure level not exist"
    L5_2(L6_2)
  end
  L5_2 = A0_2.state
  L5_2 = L5_2.black_spot
  if L5_2 ~= 1 then
    L5_2 = A2_2.throw
    L6_2 = "treasure proceed not possible"
    L5_2(L6_2)
  end
  L5_2 = L4_2.price
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  if L5_2 > L6_2 then
    L7_2 = A2_2.throw
    L8_2 = "need more gems"
    L7_2(L8_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.spend_gems
  L9_2 = L5_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.state
  L7_2.repeat_level = 1
  A2_2.currency_price = L5_2
end

L9_1.on_level_proceed = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  if not A2_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_rewards_distribution
    L6_2 = L6_2(L7_2)
    A2_2 = L6_2
  end
  L6_2 = A2_2[A1_2]
  L7_2 = L0_1.treasure_levels
  L7_2 = L7_2.by_id
  L7_2 = L7_2[A1_2]
  if not L7_2 then
    L8_2 = L3_2
    L9_2 = L4_2
    return L8_2, L9_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.get_level_reward_def
  L10_2 = L7_2
  L11_2 = L6_2
  L12_2 = nil
  L13_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2[1] = L8_2
  L9_2 = L8_2.drop_type
  L10_2 = L4_1.drop_type
  L10_2 = L10_2.unknown
  L9_2 = L9_2 == L10_2
  if L9_2 then
    L11_2 = A0_2
    L10_2 = A0_2.get_level_reward_def
    L12_2 = L7_2
    L13_2 = L4_1.treasure_reward_type
    L13_2 = L13_2.common
    L14_2 = nil
    L15_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L3_2[2] = L10_2
    L11_2 = L10_2.drop_type
    L5_2[L11_2] = true
  else
    L10_2 = L8_2.drop_type
    L5_2[L10_2] = true
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = {}
    L13_2 = L4_1.drop_type
    L13_2 = L13_2.unknown
    L12_2.drop_type = L13_2
    L12_2.tag = "black_spot"
    L10_2(L11_2, L12_2)
  end
  L11_2 = A0_2
  L10_2 = A0_2.get_level_reward_def
  L12_2 = L7_2
  L13_2 = L4_1.treasure_reward_type
  L13_2 = L13_2.common
  L14_2 = L5_2
  L15_2 = A2_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = L4_2
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L11_2 = L10_2.drop_type
  L5_2[L11_2] = true
  L12_2 = A0_2
  L11_2 = A0_2.get_level_reward_def
  L13_2 = L7_2
  L14_2 = L4_1.treasure_reward_type
  L14_2 = L14_2.special
  L15_2 = L5_2
  L16_2 = A2_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L10_2 = L11_2
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = L4_2
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L11_2 = L3_2
  L12_2 = L4_2
  return L11_2, L12_2
end

L9_1.get_level_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.get_available_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.collect_drop_reward
    L11_2 = L7_2
    L12_2 = A1_2
    L13_2 = A2_2
    L14_2 = L8_2
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  end
end

L9_1.collect_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = {}
  L2_2 = A0_2.state
  L2_2 = L2_2.level
  L2_2 = L2_2 - 1
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards_distribution
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_level_rewards
    L10_2 = L7_2
    L11_2 = L3_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = ipairs
    L11_2 = L8_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.drop_type
      L16_2 = L4_1.drop_type
      L16_2 = L16_2.unknown
      L15_2 = L15_2 == L16_2
      if not L15_2 then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L1_2
        L18_2 = L14_2
        L16_2(L17_2, L18_2)
      end
    end
  end
  return L1_2
end

L9_1.get_available_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = A2_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.levels
    L11_2 = L11_2.by_group
    L11_2 = L11_2[A4_2]
    L12_2 = L11_2.drop_type
    L12_2 = A3_2[L12_2]
    if not L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.random
  L8_2 = 1
  L9_2 = #L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2[L6_2]
  return L7_2
end

L9_1.find_reward_def_filter = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A1_2.id
  L6_2 = A0_2.state
  L6_2 = L6_2.seed
  L7_2 = L5_2 * 100500
  L6_2 = L6_2 + L7_2
  L7_2 = L3_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = A1_2.group
  L9_2 = L4_1.treasure_reward_type
  L9_2 = L9_2.common
  if A2_2 == L9_2 then
    L10_2 = A0_2
    L9_2 = A0_2.get_rewards
    L9_2 = L9_2(L10_2)
    if A3_2 then
      L11_2 = A0_2
      L10_2 = A0_2.find_reward_def_filter
      L12_2 = L7_2
      L13_2 = L9_2
      L14_2 = A3_2
      L15_2 = L8_2
      return L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    else
      L11_2 = L7_2
      L10_2 = L7_2.random
      L12_2 = 1
      L13_2 = L9_2.by_id_sorted
      L13_2 = #L13_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L9_2.by_id
      L11_2 = L11_2[L10_2]
      L12_2 = L11_2.levels
      L12_2 = L12_2.by_group
      L12_2 = L12_2[L8_2]
      return L12_2
    end
  else
    L9_2 = L4_1.treasure_reward_type
    L9_2 = L9_2.special
    if A2_2 == L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.get_special_rewards
      L9_2 = L9_2(L10_2)
      if A3_2 then
        L11_2 = A0_2
        L10_2 = A0_2.find_reward_def_filter
        L12_2 = L7_2
        L13_2 = L9_2
        L14_2 = A3_2
        L15_2 = L8_2
        return L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      else
        L11_2 = A0_2
        L10_2 = A0_2.get_special_distribution
        L10_2 = L10_2(L11_2)
        L11_2 = 0
        L12_2 = 1
        L13_2 = L5_2
        L14_2 = 1
        for L15_2 = L12_2, L13_2, L14_2 do
          L16_2 = A4_2[L15_2]
          L17_2 = L4_1.treasure_reward_type
          L17_2 = L17_2.special
          if L16_2 == L17_2 then
            L11_2 = L11_2 + 1
          end
        end
        L12_2 = L10_2[L11_2]
        L13_2 = L9_2.by_id
        L13_2 = L13_2[L12_2]
        L14_2 = L13_2.levels
        L14_2 = L14_2.by_group
        L14_2 = L14_2[L8_2]
        return L14_2
      end
    else
      L9_2 = L4_1.treasure_reward_type
      L9_2 = L9_2.black_spot
      if A2_2 == L9_2 then
        L9_2 = {}
        L10_2 = L4_1.drop_type
        L10_2 = L10_2.unknown
        L9_2.drop_type = L10_2
        L9_2.tag = "black_spot"
        return L9_2
      end
    end
  end
end

L9_1.get_level_reward_def = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.state
  L5_2 = L5_2.chest_level
  L6_2 = A0_2.state
  L6_2 = L6_2.seed
  L7_2 = A3_2 * 100500
  L6_2 = L6_2 + L7_2
  L7_2 = L3_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = L2_1
  L9_2 = {}
  L9_2.rand = L7_2
  L9_2.level = L5_2
  L9_2.at = L4_2
  L8_2 = L8_2(L9_2)
  L9_2 = A2_2.drop_type
  L10_2 = L4_1.drop_type
  L10_2 = L10_2.unknown
  if L9_2 == L10_2 then
    L9_2 = A2_2.chest_type
    if L9_2 then
      L9_2 = {}
      L10_2 = L4_1.reward_type
      L10_2 = L10_2.none
      L9_2.type = L10_2
      L10_2 = L4_1.reward_type
      L10_2 = L10_2._tostring
      L11_2 = L4_1.reward_type
      L11_2 = L11_2.none
      L10_2 = L10_2[L11_2]
      L9_2.string_type = L10_2
      L10_2 = A2_2.chest_type
      L9_2.chest_type = L10_2
      L10_2 = A2_2.count
      L9_2.amount = L10_2
      return L9_2
  end
  else
    L9_2 = A2_2.drop_type
    L10_2 = L4_1.drop_type
    L10_2 = L10_2.unknown
    if L9_2 == L10_2 then
      L9_2 = A2_2.tag
      if L9_2 == "black_spot" then
        L9_2 = {}
        L10_2 = L4_1.reward_type
        L10_2 = L10_2.none
        L9_2.type = L10_2
        L10_2 = L4_1.reward_type
        L10_2 = L10_2._tostring
        L11_2 = L4_1.reward_type
        L11_2 = L11_2.none
        L10_2 = L10_2[L11_2]
        L9_2.string_type = L10_2
        L9_2.tag = "black_spot"
        return L9_2
    end
    else
      L9_2 = A2_2.drop_type
      L10_2 = L4_1.drop_type
      L10_2 = L10_2.rune_rnd
      if L9_2 == L10_2 then
        L9_2 = {}
        L10_2 = L4_1.extra_reward_type
        L10_2 = L10_2.rune_rnd
        L9_2.type = L10_2
        L10_2 = L4_1.extra_reward_type
        L10_2 = L10_2._tostring
        L11_2 = L4_1.extra_reward_type
        L11_2 = L11_2.rune_rnd
        L10_2 = L10_2[L11_2]
        L9_2.string_type = L10_2
        L10_2 = A2_2.quality
        L9_2.tag = L10_2
        L10_2 = A2_2.count
        L9_2.amount = L10_2
        return L9_2
      else
        L9_2 = A2_2.drop_type
        L10_2 = L4_1.drop_type
        L10_2 = L10_2.legend_soul_stone
        if L9_2 == L10_2 then
          L9_2 = {}
          L10_2 = L4_1.extra_reward_type
          L10_2 = L10_2.item
          L9_2.type = L10_2
          L9_2.string_type = "legend_soul_stone_rnd"
          L10_2 = A2_2.count
          L9_2.amount = L10_2
          return L9_2
        else
          L9_2 = A2_2.drop_type
          L10_2 = L4_1.drop_type
          L10_2 = L10_2.soul_stone
          if L9_2 == L10_2 then
            L9_2 = {}
            L10_2 = L4_1.extra_reward_type
            L10_2 = L10_2.item
            L9_2.type = L10_2
            L9_2.string_type = "soul_stone_rnd"
            L10_2 = A2_2.count
            L9_2.amount = L10_2
            return L9_2
          else
            L9_2 = {}
            L11_2 = L8_2
            L10_2 = L8_2.generate
            L12_2 = L9_2
            L13_2 = {}
            L14_2 = A2_2.drop_type
            L13_2.drop_type = L14_2
            L14_2 = A2_2.count
            L13_2.count = L14_2
            L14_2 = A2_2.quality
            L13_2.quality = L14_2
            L10_2(L11_2, L12_2, L13_2)
            L10_2 = L9_2[1]
            L11_2 = L4_1.extra_reward_type
            L11_2 = L11_2._tostring
            L12_2 = L10_2.type
            L11_2 = L11_2[L12_2]
            L10_2.string_type = L11_2
            return L10_2
          end
        end
      end
    end
  end
end

L9_1.convert_drop_reward = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L5_2 = A2_2.exec_time
  L6_2 = A0_2.state
  L6_2 = L6_2.chest_level
  L7_2 = A0_2.state
  L7_2 = L7_2.seed
  L8_2 = L3_1
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L2_1
  L10_2 = {}
  L10_2.rand = L8_2
  L10_2.level = L6_2
  L10_2.at = L5_2
  L9_2 = L9_2(L10_2)
  L10_2 = A2_2.ds
  L9_2._ds = L10_2
  L10_2 = 1
  L12_2 = A0_2
  L11_2 = A0_2.have_pass
  L13_2 = A2_2.exec_time
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2 = L0_1.treasure_settings
    L10_2 = L11_2.pass_multiplicator
  end
  L11_2 = A4_2.drop_type
  L12_2 = L4_1.drop_type
  L12_2 = L12_2.unknown
  if L11_2 == L12_2 then
    L11_2 = A4_2.chest_type
    if L11_2 then
      L11_2 = A3_2.chests
      if not L11_2 then
        L11_2 = {}
        A3_2.chests = L11_2
      end
      L11_2 = 1
      L12_2 = A4_2.count
      L12_2 = L12_2 * L10_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L15_2 = {}
        L16_2 = A4_2.chest_type
        L15_2.type = L16_2
        L15_2.level = L6_2
        L15_2.mechanics = "treasure"
        L16_2 = L6_1.generate
        L17_2 = A2_2
        L18_2 = L15_2
        L19_2 = A3_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L17_2 = ipairs
        L18_2 = L16_2 or L18_2
        if not L16_2 then
          L18_2 = {}
        end
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L22_2 = table
          L22_2 = L22_2.insert
          L23_2 = A3_2.rewards
          L24_2 = L21_2
          L22_2(L23_2, L24_2)
        end
        L15_2.rewards = L16_2
        L17_2 = A2_2.model
        L17_2 = L17_2.user
        L18_2 = L17_2
        L17_2 = L17_2.get_chest_level
        L19_2 = A2_2
        L17_2 = L17_2(L18_2, L19_2)
        L15_2.level = L17_2
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = A3_2.chests
        L19_2 = L15_2
        L17_2(L18_2, L19_2)
      end
  end
  else
    L11_2 = A4_2.drop_type
    L12_2 = L4_1.drop_type
    L12_2 = L12_2.rune_rnd
    if L11_2 == L12_2 then
      L11_2 = A4_2.quality
      L12_2 = L5_1.get_rnd_runes
      L13_2 = A2_2
      L14_2 = L11_2
      L15_2 = A4_2.count
      L15_2 = L15_2 * L10_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = ipairs
      L14_2 = L12_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = A3_2.rewards
        L20_2 = {}
        L21_2 = L4_1.reward_type
        L21_2 = L21_2.rune
        L20_2.type = L21_2
        L21_2 = L17_2.id
        L20_2.id = L21_2
        L20_2.level = 1
        L21_2 = L17_2.amount
        L20_2.amount = L21_2
        L18_2(L19_2, L20_2)
      end
      L13_2 = L5_1.register_rnd_runes
      L14_2 = A3_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    else
      L11_2 = A4_2.drop_type
      L12_2 = L4_1.drop_type
      L12_2 = L12_2.titans_rune_rnd
      if L11_2 == L12_2 then
        L11_2 = A4_2.quality
        L12_2 = L5_1.get_titans_rnd_runes
        L13_2 = A2_2
        L14_2 = L11_2
        L15_2 = A4_2.count
        L15_2 = L15_2 * L10_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L13_2 = ipairs
        L14_2 = L12_2
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L18_2 = table
          L18_2 = L18_2.insert
          L19_2 = A3_2.rewards
          L20_2 = {}
          L21_2 = L4_1.reward_type
          L21_2 = L21_2.titans_rune
          L20_2.type = L21_2
          L21_2 = L17_2.id
          L20_2.id = L21_2
          L20_2.level = 1
          L21_2 = L17_2.amount
          L20_2.amount = L21_2
          L18_2(L19_2, L20_2)
        end
        L13_2 = L5_1.register_rnd_runes
        L14_2 = A3_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      else
        L11_2 = {}
        L13_2 = L9_2
        L12_2 = L9_2.generate
        L14_2 = L11_2
        L15_2 = {}
        L16_2 = A4_2.drop_type
        L15_2.drop_type = L16_2
        L16_2 = A4_2.count
        L16_2 = L16_2 * L10_2
        L15_2.count = L16_2
        L16_2 = A4_2.quality
        L15_2.quality = L16_2
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = ipairs
        L13_2 = L11_2 or L13_2
        if not L11_2 then
          L13_2 = {}
        end
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = A3_2.rewards
          L19_2 = L16_2
          L17_2(L18_2, L19_2)
        end
      end
    end
  end
end

L9_1.collect_drop_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L3_2 = A0_2.root
      L3_2 = L3_2.donate
      L4_2 = L0_1.treasure_settings
      L4_2 = L4_2.pass_donate_id
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.last_purchased_at
      L4_2 = A0_2.root
      L4_2 = L4_2.donate
      L5_2 = L0_1.treasure_settings
      L5_2 = L5_2.advanced_pass_donate_id
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.last_purchased_at
      L5_2 = L2_2.start_at
      L5_2 = L3_2 > L5_2
      return L5_2
  end
  else
    L3_2 = false
    return L3_2
  end
end

L9_1.have_pass = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L3_2 = L0_1.treasure_settings
      L3_2 = L3_2.pass_donate_id
      L4_2 = A0_2.root
      L4_2 = L4_2.donate
      L4_2 = L4_2[L3_2]
      L4_2 = L4_2.last_purchased_at
      L5_2 = 0 < L4_2
      return L5_2
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.have_common_pass = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L0_1.treasure_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L0_1.treasure_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L9_1.get_donate_list = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_donate_list
      L3_2 = L3_2(L4_2)
      L4_2 = ipairs
      L5_2 = L3_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = A0_2.root
        L9_2 = L9_2.donate
        L9_2 = L9_2[L8_2]
        L9_2 = L9_2.last_purchased_at
        L10_2 = 0 < L9_2
        if L10_2 then
          return L8_2
        end
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L9_1.get_pass = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = L0_1.treasure_pass_rewards
  L2_2 = L2_2.by_donate_id
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = {}
  end
  return L2_2
end

L9_1.get_pass_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.is_action_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[treasure] action not active at: "
    L6_2 = A3_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = A2_2.args
  L4_2 = L4_2.product_id
  L6_2 = A0_2
  L5_2 = A0_2.get_pass
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    if L5_2 == L4_2 then
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "[treasure] duplicate donate: "
      L8_2 = A3_2
      L7_2 = L7_2 .. L8_2
      L6_2(L7_2)
      return
    else
      L6_2 = L0_1.treasure_settings
      L6_2 = L6_2.advanced_pass_donate_id
      if L5_2 == L6_2 then
        L6_2 = log
        L6_2 = L6_2.error
        L7_2 = "[treasure] now have advanced donate: "
        L8_2 = A3_2
        L7_2 = L7_2 .. L8_2
        L6_2(L7_2)
        return
      end
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_pass_rewards
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L6_2.rewards
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L4_1.extra_reward_type
    L13_2 = L13_2.gems
    if L12_2 == L13_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = {}
      L15_2 = L4_1.extra_reward_type
      L15_2 = L15_2.gems
      L14_2.type = L15_2
      L15_2 = A1_2.ds
      L15_2 = L15_2.user
      L16_2 = L15_2
      L15_2 = L15_2.get_vip_bonus_gems
      L17_2 = L11_2.amount
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.amount = L15_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = L11_2.type
      L13_2 = L4_1.extra_reward_type
      L13_2 = L13_2.legend_titan_soul_stone_rnd
      if L12_2 == L13_2 then
        L12_2 = A2_2.chests
        if not L12_2 then
          L12_2 = {}
        end
        A2_2.chests = L12_2
        L12_2 = L11_2.variants
        if not L12_2 then
          L12_2 = 1
        end
        L13_2 = {}
        L13_2.variants = L12_2
        L14_2 = L11_2.amount
        L14_2 = L14_2 / L12_2
        L13_2.amount = L14_2
        L14_2 = L8_1.drop_legend_titan_soul_stone_rnd
        L15_2 = A1_2
        L16_2 = L13_2
        L17_2 = A2_2.rewards
        L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = A2_2.chests
        L18_2 = {}
        L18_2.type = "legend"
        L18_2.level = L15_2
        L18_2.mechanics = "treasure"
        L18_2.rewards = L14_2
        L16_2(L17_2, L18_2)
      else
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A2_2.rewards
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
end

L9_1.do_purchase = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.road
    L2_2 = L2_2.list
    return L2_2
  end
  L2_2 = nil
  return L2_2
end

L9_1.get_trophy_rewards = L11_1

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

L9_1.get_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_reward
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  L5_2 = L3_2.is_donate
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.have_pass
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = A0_2.state
    L5_2 = L5_2.save_scores
    L6_2 = L3_2.progress_target
    L6_2 = A0_2
    L5_2 = A0_2.is_trophy_taken
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2 >= L6_2 and L5_2
  end
  return L5_2
end

L9_1.is_trophy_reward_avail = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.treasure_trophy_rewards
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.taken_at
  L2_2 = 0 < L2_2
  return L2_2
end

L9_1.is_trophy_taken = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.treasure_trophy_rewards
  L3_2 = L3_2[A1_2]
  L3_2.taken_at = A2_2
end

L9_1.take_trophy_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = pairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_avail
      L10_2 = L7_2.id
      L11_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.has_avail_trophy_reward = L11_1

function L11_1(A0_2)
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
      L8_2 = L8_2.save_scores
      if L7_2 > L8_2 then
        L7_2 = L6_2.progress_target
        L8_2 = A0_2.state
        L8_2 = L8_2.save_scores
        L7_2 = L7_2 - L8_2
        return L7_2
      end
    end
  end
  L2_2 = 0
  return L2_2
end

L9_1.get_progress_for_next_reward = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = pairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = math
      L8_2 = L8_2.max
      L9_2 = L1_2
      L10_2 = L7_2.progress_target
      L8_2 = L8_2(L9_2, L10_2)
      L1_2 = L8_2
    end
  end
  return L1_2
end

L9_1.get_max_trophy_progress = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = ipairs
  L3_2 = A1_2.road
  L3_2 = L3_2.list
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.reward_type
    L8_2 = L4_1.extra_reward_type
    L8_2 = L8_2.skin
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2
      L9_2 = {}
      L10_2 = L6_2.reward_id
      L9_2.id = L10_2
      L10_2 = L4_1.extra_reward_type
      L10_2 = L10_2.skin
      L9_2.type = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L0_1.treasure_pass_rewards
  L3_2 = L3_2.by_donate_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.rewards
    L8_2 = L8_2.by_num_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.type
      L13_2 = L4_1.extra_reward_type
      L13_2 = L13_2.skin
      if L12_2 == L13_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A0_2
        L14_2 = {}
        L15_2 = L11_2.id
        L14_2.id = L15_2
        L15_2 = L4_1.extra_reward_type
        L15_2 = L15_2.skin
        L14_2.type = L15_2
        L12_2(L13_2, L14_2)
      end
    end
  end
end

L9_1.find_skins = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  if A2_2 == 0 then
    L5_2 = A0_2
    L4_2 = A0_2.is_action_active
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = A0_2.root
      L4_2 = L4_2.actions
      L4_2 = L4_2.treasure
      L5_2 = L4_2
      L4_2 = L4_2.get_info
      L6_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L4_2.current_season
      L6_2 = L9_1.find_skins
      L7_2 = L3_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  if 0 < A2_2 then
    L4_2 = L0_1.treasure_seasons
    L4_2 = L4_2.by_id_sorted
    L4_2 = #L4_2
    L5_2 = 1
    L6_2 = -1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = L0_1.treasure_seasons
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
      L9_2 = L8_2.from
      if A1_2 <= L9_2 then
        L9_2 = L8_2.from
        L10_2 = A1_2 + A2_2
        if L9_2 <= L10_2 then
          L9_2 = L9_1.find_skins
          L10_2 = L3_2
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
      end
      else
        L9_2 = L8_2.from
        if A1_2 > L9_2 then
          break
        end
      end
    end
  end
  return L3_2
end

L9_1.get_skins_exeptions = L11_1
return L9_1
