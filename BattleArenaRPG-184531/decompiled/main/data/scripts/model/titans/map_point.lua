local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = "time_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  L2_2 = A0_2[L2_2]
  if L2_2 <= 0 then
    L2_2 = nil
  end
  L3_2 = "attacks_"
  L4_2 = A1_2
  L3_2 = L3_2 .. L4_2
  L3_2 = A0_2[L3_2]
  if L3_2 <= 0 then
    L3_2 = 0
  end
  L4_2 = L3_2 + 1
  L5_2 = 0
  L6_2 = A0_2.def
  L6_2 = L6_2.type
  L7_2 = L0_1.titans_map_point_type
  L7_2 = L7_2.main_boss
  if L6_2 == L7_2 then
    L6_2 = L1_1.titans_settings
    L5_2 = L6_2.main_boss_attack_price
  else
    L6_2 = A0_2.def
    L6_2 = L6_2.generate_info
    L6_2 = L6_2.complexity
    L6_2 = L6_2.by_id
    L6_2 = L6_2[A1_2]
    L7_2 = L6_2.attacks_price
    L5_2 = L7_2[L4_2]
    if not L5_2 then
      L7_2 = L6_2.attacks_price
      L7_2 = #L7_2
      L8_2 = L6_2.attacks_price
      L5_2 = L8_2[L7_2]
    end
  end
  L6_2 = {}
  L6_2.win_time = L2_2
  L6_2.attacks = L3_2
  L6_2.price = L5_2
  L8_2 = A0_2
  L7_2 = A0_2.get_attack_type
  L7_2 = L7_2(L8_2)
  L6_2.attack_type = L7_2
  return L6_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.win_time
  if L3_2 then
    L3_2 = L2_2.win_time
    L3_2 = 0 < L3_2
  end
  return L3_2
end

L4_1.is_completed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.def
  L3_2 = L2_2.protected_by
  L4_2 = L3_2[1]
  if not L4_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.parent
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.is_completed
    L12_2 = A1_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = true
      return L10_2
    end
  end
  L4_2 = false
  return L4_2
end

L4_1.is_available = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    L3_2 = "lock_defend"
    return L2_2, L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_completed
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.generate_info
    L3_2 = L2_2.replay
    L4_2 = "no_replay"
    return L3_2, L4_2
  end
  L2_2 = true
  return L2_2
end

L4_1.can_be_attacket = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.lock_all
  return L1_2
end

L4_1.need_save_units_state = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.win_time
  if L5_2 then
    L5_2 = L4_2.win_time
    if not (A2_2 < L5_2) then
      goto lbl_19
    end
  end
  L5_2 = "time_"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = A2_2
  L8_2 = 1
  L6_2 = L6_2(L7_2, L8_2)
  A0_2[L5_2] = L6_2
  ::lbl_19::
  L5_2 = "attacks_"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L6_2 = "attacks_"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L6_2 = A0_2[L6_2]
  L6_2 = L6_2 + 1
  A0_2[L5_2] = L6_2
  L5_2 = A0_2.def
  L5_2 = L5_2.type
  L6_2 = L0_1.titans_map_point_type
  L6_2 = L6_2.main_boss
  if L5_2 == L6_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2.titans_pve
    L6_2 = L5_2
    L5_2 = L5_2.spend_trophy
    L7_2 = L1_1.titans_settings
    L7_2 = L7_2.main_boss_attack_price
    L5_2(L6_2, L7_2)
    A3_2.spend_currency = "titan_trophy"
    L5_2 = L1_1.titans_settings
    L5_2 = L5_2.main_boss_attack_price
    A3_2.spend_price = L5_2
    L5_2 = {}
    A3_2.dnt_show_spent = L5_2
    L5_2 = A3_2.dnt_show_spent
    L5_2.titan_trophy = true
  end
end

L4_1.on_battle_win = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.need_save_units_state
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A2_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.ds
    L9_2 = L9_2.titans_pve_heroes
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L8_2.is_dead
    if L10_2 or L3_2 then
      L11_2 = L9_2
      L10_2 = L9_2.save_state
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
end

L4_1.save_units_state = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2
  L4_2 = A0_2.need_save_units_state
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.titans_pve_enemies
  L6_2 = ipairs
  L7_2 = A2_2.waves
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A2_2.battle_wave_skip
    if not L11_2 then
      L11_2 = 0
    end
    L11_2 = L11_2 + L9_2
    L12_2 = A3_2
    L13_2 = "_"
    L14_2 = A0_2.def
    L14_2 = L14_2.id
    L15_2 = "_"
    L16_2 = L11_2
    L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
    L12_2 = L5_2[L12_2]
    L13_2 = ipairs
    L14_2 = L10_2.enemies
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L17_2.is_dead
      if L18_2 or L4_2 then
        L18_2 = L17_2.id
        L18_2 = L12_2[L18_2]
        L19_2 = L18_2
        L18_2 = L18_2.save_state
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
      end
    end
  end
end

L4_1.save_opponent_state = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.type
  L2_2 = L0_1.titans_map_point_type
  L2_2 = L2_2.main_boss
  if L1_2 == L2_2 then
    L1_2 = "titan_trophy"
    return L1_2
  else
    L1_2 = "titan_attack"
    return L1_2
  end
end

L4_1.get_attack_type = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = tonumber
  L3_2 = A0_2.parent
  L3_2 = L3_2.state
  L3_2 = L3_2.seed
  L2_2 = L2_2(L3_2)
  L3_2 = tonumber
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 * A1_2
  L4_2 = L4_2 * 99
  L4_2 = L2_2 + L4_2
  return L4_2
end

L4_1.get_rewards_seed = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = L1_2.protected_by
  L3_2 = L2_2[1]
  L3_2 = not L3_2
  return L3_2
end

L4_1.is_free = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.random_element
  L5_2 = A0_2
  return L3_2(L4_2, L5_2)
end

L4_1.choose_rewards_variant = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A0_2 * A1_2
  return L2_2(L3_2)
end

L4_1.apply_modifier = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = A0_2.def
  L3_2 = L3_2.generate_info
  L4_2 = {}
  L5_2 = L3_2.complexity
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L7_2 = A0_2
  L6_2 = A0_2.get_rewards_seed
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.is_completed
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = L5_2.replay_rewards
    if L7_2 then
      L7_2 = L5_2.replay_rewards
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = L4_1.choose_rewards_variant
        L8_2 = L5_2.replay_rewards
        L9_2 = L6_2 * 3
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L1_1.titans_map_rewards
        L8_2 = L8_2.by_id
        L8_2 = L8_2[L7_2]
        if L8_2 then
          L9_2 = L8_2.rewards
          if L9_2 then
            L9_2 = {}
            L10_2 = A0_2.root
            L10_2 = L10_2.titans_pve
            L12_2 = L10_2
            L11_2 = L10_2.get_modifier
            L13_2 = A2_2
            L11_2 = L11_2(L12_2, L13_2)
            L12_2 = ipairs
            L13_2 = L8_2.rewards
            L13_2 = L13_2.by_n_sorted
            L12_2, L13_2, L14_2 = L12_2(L13_2)
            for L15_2, L16_2 in L12_2, L13_2, L14_2 do
              L17_2 = L16_2.type
              L18_2 = L0_1.reward_type
              L18_2 = L18_2.titans_coins
              if L17_2 == L18_2 and 1 < L11_2 then
                L17_2 = table
                L17_2 = L17_2.insert
                L18_2 = L9_2
                L19_2 = L3_1.wraptable
                L20_2 = L16_2
                L21_2 = {}
                L22_2 = L4_1.apply_modifier
                L23_2 = L16_2.amount
                L24_2 = L11_2
                L22_2 = L22_2(L23_2, L24_2)
                L21_2.amount = L22_2
                L21_2.color = "#67EF54"
                L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L19_2(L20_2, L21_2)
                L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
              else
                L17_2 = table
                L17_2 = L17_2.insert
                L18_2 = L9_2
                L19_2 = L16_2
                L17_2(L18_2, L19_2)
              end
            end
            L4_2.replay_rewards_list = L9_2
          end
        end
      end
    end
  else
    L7_2 = L5_2.rewards
    L7_2 = L7_2[1]
    if L7_2 then
      L7_2 = L4_1.choose_rewards_variant
      L8_2 = L5_2.rewards
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L1_1.titans_map_rewards
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
      L4_2.rewards_list = L8_2
    end
    L7_2 = L5_2.drop_rewards
    L7_2 = L7_2[1]
    if L7_2 then
      L7_2 = L4_1.choose_rewards_variant
      L8_2 = L5_2.drop_rewards
      L9_2 = L6_2 * 2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L1_1.titans_map_drop_rewards
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
      L4_2.drop_rewards_list = L8_2
    end
  end
  return L4_2
end

L4_1.get_rewards_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = A0_2.def
  L3_2 = L3_2.generate_info
  L5_2 = A0_2
  L4_2 = A0_2.is_completed
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = L3_2.complexity
    L4_2 = L4_2.by_id
    L4_2 = L4_2[A1_2]
    L4_2 = L4_2.first_points_bonus
    L2_2 = L4_2 or L2_2
    if not L4_2 then
      L2_2 = 0
    end
  end
  L4_2 = L3_2.complexity
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = L4_2.points_min
  L5_2 = L5_2 + L2_2
  L6_2 = L4_2.points_max
  L6_2 = L6_2 + L2_2
  L7_2 = L5_2
  L8_2 = L6_2
  L9_2 = L2_2
  return L7_2, L8_2, L9_2
end

L4_1.get_scores_range = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.price
  L4_2 = L1_1.titans_settings
  L4_2 = L4_2.exp_per_attack
  L3_2 = L3_2 * L4_2
  return L3_2
end

L4_1.get_exp_reward = L5_1
return L4_1
