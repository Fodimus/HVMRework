local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L9_1 = "model.endless_bank_model"
L8_1 = L8_1(L9_1)
L9_1 = {}

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.titans_pve
  L2_2 = L1_2
  L1_2 = L1_2.get_active_season
  L1_2, L2_2 = L1_2(L2_2)
  return L2_2
end

L9_1.get_season_def = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.to
    L3_2 = A1_2 <= L3_2
  end
  return L3_2
end

L9_1.is_active = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.get_trophy_next_reward = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.get_rewards_by_target = L10_1

function L10_1(A0_2)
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

L9_1.get_max_trophy_progress = L10_1

function L10_1(A0_2)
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

L9_1.get_progress_for_next_reward = L10_1

function L10_1(A0_2)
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

L9_1.get_trophy_rewards = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.get_trophy_reward = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.is_trophy_reward_taken = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.has_trophy_reward = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.has_avail_trophy_reward = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.scores
  return L1_2
end

L9_1.get_current_progress = L10_1

function L10_1(A0_2, A1_2, A2_2)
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
    if L6_2 then
      L7_2 = A0_2.root
      L7_2 = L7_2.titans_pve
      L8_2 = L7_2
      L7_2 = L7_2.has_pass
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

L9_1.is_trophy_reward_available = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.scores = 0
  L1_2 = A0_2.state
  L1_2.trophy_rewards = 0
  L1_2 = A0_2.state
  L1_2.endless_chest_taken = 0
end

L9_1.reset = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.set_trophy_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.scores
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 + L4_2
  L2_2.scores = L3_2
end

L9_1.add_scores = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A0_2
  L4_2 = A0_2.get_season_def
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A2_2.throw
    L6_2 = "equality_arena not active"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.has_trophy_reward
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "trophy reward already taken"
    L5_2(L6_2)
  end
  L5_2 = {}
  A2_2.rewards = L5_2
  L5_2 = {}
  A2_2.chests_rewards = L5_2
  L5_2 = {}
  A2_2.chests = L5_2
  L5_2 = L4_2.road
  L5_2 = L5_2.list
  if L5_2 then
    L6_2 = L5_2.by_id
    L6_2 = L6_2[A3_2]
    if L6_2 then
      L6_2 = L5_2.by_id
      L6_2 = L6_2[A3_2]
      L7_2 = L6_2.progress_target
      L8_2 = A0_2.state
      L8_2 = L8_2.scores
      if L7_2 > L8_2 then
        L7_2 = A2_2.throw
        L8_2 = "not enough progress"
        L7_2(L8_2)
      end
      L8_2 = A0_2
      L7_2 = A0_2.is_trophy_reward_available
      L9_2 = A3_2
      L10_2 = A1_2.exec_time
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if not L7_2 then
        L7_2 = A2_2.throw
        L8_2 = "trophy rewards is not avail"
        L7_2(L8_2)
      end
      L7_2 = L6_2.reward_type
      L8_2 = L2_1.extra_reward_type
      L8_2 = L8_2.legend_soul_stone_rnd
      if L7_2 == L8_2 then
        L7_2 = L6_2.reward_variants
        if not L7_2 then
          L7_2 = 1
        end
        L8_2 = {}
        L8_2.variants = L7_2
        L9_2 = L6_2.reward_amount
        L9_2 = L9_2 / L7_2
        L8_2.amount = L9_2
        L9_2 = L6_1.drop_legend_soul_stone_rnd
        L10_2 = A1_2
        L11_2 = L8_2
        L12_2 = A2_2.chests_rewards
        L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A2_2.chests
        L13_2 = {}
        L13_2.type = "legend"
        L13_2.level = L10_2
        L13_2.mechanics = "titans_road"
        L13_2.rewards = L9_2
        L11_2(L12_2, L13_2)
      else
        L7_2 = L6_2.reward_type
        L8_2 = L2_1.extra_reward_type
        L8_2 = L8_2.soul_stone_rnd
        if L7_2 == L8_2 then
          L7_2 = L6_2.reward_variants
          if not L7_2 then
            L7_2 = 1
          end
          L8_2 = {}
          L8_2.variants = L7_2
          L9_2 = L6_2.reward_amount
          L9_2 = L9_2 / L7_2
          L8_2.amount = L9_2
          L9_2 = L6_1.drop_soul_stone_rnd
          L10_2 = A1_2
          L11_2 = L8_2
          L12_2 = A2_2.chests_rewards
          L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A2_2.chests
          L13_2 = {}
          L13_2.type = "heroes"
          L13_2.level = L10_2
          L13_2.mechanics = "titans_road"
          L13_2.rewards = L9_2
          L11_2(L12_2, L13_2)
        else
          L7_2 = L6_2.reward_type
          L8_2 = L2_1.extra_reward_type
          L8_2 = L8_2.titan_soul_stone_rnd
          if L7_2 == L8_2 then
            L7_2 = L6_2.reward_variants
            if not L7_2 then
              L7_2 = 1
            end
            L8_2 = {}
            L8_2.variants = L7_2
            L9_2 = L6_2.reward_amount
            L9_2 = L9_2 / L7_2
            L8_2.amount = L9_2
            L9_2 = L6_1.drop_titan_soul_stone_rnd
            L10_2 = A1_2
            L11_2 = L8_2
            L12_2 = A2_2.chests_rewards
            L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = A2_2.chests
            L13_2 = {}
            L13_2.type = "heroes"
            L13_2.level = L10_2
            L13_2.mechanics = "titans_road"
            L13_2.rewards = L9_2
            L11_2(L12_2, L13_2)
          else
            L7_2 = L6_2.reward_type
            L8_2 = L2_1.extra_reward_type
            L8_2 = L8_2.legend_titan_soul_stone_rnd
            if L7_2 == L8_2 then
              L7_2 = L6_2.reward_variants
              if not L7_2 then
                L7_2 = 1
              end
              L8_2 = {}
              L8_2.variants = L7_2
              L9_2 = L6_2.reward_amount
              L9_2 = L9_2 / L7_2
              L8_2.amount = L9_2
              L9_2 = L6_1.drop_legend_titan_soul_stone_rnd
              L10_2 = A1_2
              L11_2 = L8_2
              L12_2 = A2_2.chests_rewards
              L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = A2_2.chests
              L13_2 = {}
              L13_2.type = "legend"
              L13_2.level = L10_2
              L13_2.mechanics = "titans_road"
              L13_2.rewards = L9_2
              L11_2(L12_2, L13_2)
            else
              L7_2 = L6_2.reward_type
              L8_2 = L2_1.extra_reward_type
              L8_2 = L8_2.rune_rnd
              if L7_2 ~= L8_2 then
                L7_2 = L6_2.reward_type
                L8_2 = L2_1.extra_reward_type
                L8_2 = L8_2.titans_rune_rnd
                if L7_2 ~= L8_2 then
                  goto lbl_188
                end
              end
              L8_2 = A0_2
              L7_2 = A0_2.collect_random_runes
              L9_2 = A1_2
              L10_2 = L6_2
              L11_2 = A2_2
              L12_2 = L6_2.reward_type
              L13_2 = L2_1.extra_reward_type
              L13_2 = L13_2.titans_rune_rnd
              L12_2 = L12_2 == L13_2
              L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
              goto lbl_262
              ::lbl_188::
              L7_2 = L6_2.reward_type
              L8_2 = L2_1.extra_reward_type
              L8_2 = L8_2.titan_fragment_rnd
              if L7_2 == L8_2 then
                L8_2 = A0_2
                L7_2 = A0_2.collect_random_titan_fragment
                L9_2 = A1_2
                L10_2 = L6_2
                L11_2 = A2_2
                L7_2(L8_2, L9_2, L10_2, L11_2)
              else
                L7_2 = L6_2.reward_type
                L8_2 = L2_1.extra_reward_type
                L8_2 = L8_2.none
                if L7_2 == L8_2 then
                  L7_2 = L6_2.reward_tag
                  if L7_2 == "" then
                    goto lbl_262
                  end
                  L7_2 = L6_2.reward_tag
                  if L7_2 ~= "titans_advanced" then
                    L7_2 = L6_2.reward_tag
                    if L7_2 ~= "titans_mythical" then
                      goto lbl_219
                    end
                  end
                  L8_2 = A0_2
                  L7_2 = A0_2.take_titan_chest
                  L9_2 = A1_2
                  L10_2 = A2_2
                  L11_2 = L6_2
                  L7_2(L8_2, L9_2, L10_2, L11_2)
                  goto lbl_262
                  ::lbl_219::
                  L8_2 = A0_2
                  L7_2 = A0_2.take_chest
                  L9_2 = A1_2
                  L10_2 = A2_2
                  L11_2 = L6_2
                  L7_2(L8_2, L9_2, L10_2, L11_2)
                else
                  L7_2 = L6_2.reward_type
                  L8_2 = L2_1.extra_reward_type
                  L8_2 = L8_2.relic_rnd
                  if L7_2 == L8_2 then
                    L7_2 = L4_1.get_rnd_relic
                    L8_2 = A1_2
                    L9_2 = L6_2.reward_id
                    L7_2 = L7_2(L8_2, L9_2)
                    L8_2 = table
                    L8_2 = L8_2.insert
                    L9_2 = A2_2.rewards
                    L10_2 = {}
                    L11_2 = L2_1.reward_type
                    L11_2 = L11_2.relic
                    L10_2.type = L11_2
                    L11_2 = L7_2.id
                    L10_2.id = L11_2
                    L11_2 = L6_2.reward_amount
                    L10_2.amount = L11_2
                    L11_2 = L7_2.tag
                    L10_2.tag = L11_2
                    L8_2(L9_2, L10_2)
                  else
                    L7_2 = table
                    L7_2 = L7_2.insert
                    L8_2 = A2_2.rewards
                    L9_2 = {}
                    L10_2 = L6_2.reward_type
                    L9_2.type = L10_2
                    L10_2 = L6_2.reward_id
                    L9_2.id = L10_2
                    L10_2 = L6_2.reward_amount
                    L9_2.amount = L10_2
                    L10_2 = L6_2.reward_tag
                    L9_2.tag = L10_2
                    L7_2(L8_2, L9_2)
                  end
                end
              end
            end
          end
        end
      end
      ::lbl_262::
      L7_2 = ipairs
      L8_2 = A2_2.chests_rewards
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A2_2.rewards
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
      L7_2 = ipairs
      L8_2 = A2_2.rewards
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L13_2 = A2_2
        L12_2 = A2_2.add_item
        L14_2 = A1_2
        L15_2 = L11_2
        L16_2 = {}
        L12_2(L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.set_trophy_reward
  L8_2 = A3_2
  L6_2(L7_2, L8_2)
end

L9_1.take_trophy_reward = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
  L7_2 = 1
  L8_2 = A3_2.reward_amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L1_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "titans_road"
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A3_2.reward_tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.chests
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
      L19_2 = A2_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L9_1.take_chest = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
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
  L7_2 = nil
  L8_2 = ipairs
  L9_2 = L0_1.titans_dock_chests
  L9_2 = L9_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.chest_type_name
    L14_2 = A3_2.reward_tag
    if L13_2 == L14_2 then
      L7_2 = L12_2
      break
    end
  end
  if L7_2 then
    L8_2 = A1_2.ds
    L8_2 = L8_2.titans_dock_chests
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L10_2 = L8_2
    L9_2 = L8_2.on_opened
    L11_2 = A1_2
    L12_2 = A3_2.reward_amount
    L13_2 = A2_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = L8_2
    L9_2 = L8_2.get_seed
    L11_2 = A1_2
    L12_2 = L7_2.id
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L5_1
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    L11_2 = 1
    L12_2 = A3_2.reward_amount
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = {}
      L16_2 = L7_2.chest_type_name
      L15_2.type = L16_2
      L15_2.level = L5_2
      L15_2.mechanics = "titans_road"
      L15_2.drop_rand = L10_2
      L16_2 = L1_1.generate
      L17_2 = A1_2
      L18_2 = {}
      L19_2 = A3_2.reward_tag
      L18_2.type = L19_2
      L18_2.level = L5_2
      L18_2.mechanics = "titans_road"
      L19_2 = A2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A2_2.chests
      L19_2 = {}
      L20_2 = A3_2.reward_tag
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
        L23_2 = A2_2.rewards
        L24_2 = L21_2
        L22_2(L23_2, L24_2)
      end
    end
    L12_2 = L8_2
    L11_2 = L8_2.set_seed
    L13_2 = L10_2.seed
    L11_2(L12_2, L13_2)
  end
end

L9_1.take_titan_chest = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.reward_tag
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = L3_1.get_titans_rnd_runes
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A2_2.reward_amount
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      goto lbl_18
    end
  end
  L6_2 = L3_1.get_rnd_runes
  L7_2 = A1_2
  L8_2 = L5_2
  L9_2 = A2_2.reward_amount
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  ::lbl_18::
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A3_2.rewards
    L14_2 = {}
    if A4_2 then
      L15_2 = L2_1.reward_type
      L15_2 = L15_2.titans_rune
      if L15_2 then
        goto lbl_34
      end
    end
    L15_2 = L2_1.reward_type
    L15_2 = L15_2.rune
    ::lbl_34::
    L14_2.type = L15_2
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L14_2.level = 1
    L15_2 = L11_2.amount
    L14_2.amount = L15_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = L3_1.register_rnd_runes
  L8_2 = A3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

L9_1.collect_random_runes = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.reward_tag
  L4_2 = L4_2(L5_2)
  L5_2 = L7_1.get_rnd_fragments
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.reward_amount
  L9_2 = A2_2.reward_variants
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.titan_item
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L7_1.register_rnd_fragments
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L9_1.collect_random_titan_fragment = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    L4_2 = L2_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.progress_target
    L5_2 = L4_2
    L7_2 = A0_2
    L6_2 = A0_2.get_current_progress
    L8_2 = A1_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    return L5_2, L6_2, L7_2, L8_2
  end
end

L9_1.get_endless_bank_progress = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2
  L4_2 = A0_2.get_endless_bank_progress
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 <= L4_2 then
    L6_2 = A2_2.throw
    L7_2 = "not enough scores"
    L6_2(L7_2)
  end
  L6_2 = A1_2.model
  L6_2 = L6_2.titans_pve
  L7_2 = L6_2
  L6_2 = L6_2.get_pass
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A2_2.throw
    L8_2 = "does not have pass"
    L7_2(L8_2)
  end
  L7_2 = L8_1
  L8_2 = L7_2
  L7_2 = L7_2.get_chest_price
  L9_2 = A3_2
  L10_2 = A0_2.state
  L10_2 = L10_2.endless_chest_taken
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L8_1
  L9_2 = L8_2
  L8_2 = L8_2.get_progress_endless_bank
  L10_2 = A3_2
  L11_2 = A0_2.state
  L11_2 = L11_2.endless_chest_taken
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L5_2 - L4_2
  L9_2 = L9_2 - L8_2
  if L7_2 <= L9_2 then
    L10_2 = A2_2.chests
    if not L10_2 then
      L10_2 = {}
    end
    A2_2.chests = L10_2
    L10_2 = A2_2.rewards
    if not L10_2 then
      L10_2 = {}
    end
    A2_2.rewards = L10_2
    L10_2 = A2_2.chests_rewards
    if not L10_2 then
      L10_2 = {}
    end
    A2_2.chests_rewards = L10_2
    L10_2 = A0_2.state
    L11_2 = A0_2.state
    L11_2 = L11_2.endless_chest_taken
    L11_2 = L11_2 + 1
    L10_2.endless_chest_taken = L11_2
    L10_2 = 1
    L11_2 = A0_2.root
    L11_2 = L11_2.titans_pve
    L12_2 = L11_2
    L11_2 = L11_2.has_pass
    L13_2 = A1_2.exec_time
    L14_2 = L0_1.titans_settings
    L14_2 = L14_2.legend_pass_donate_id
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L11_2 = L0_1.titans_settings
      L10_2 = L11_2.legend_pass_endless_bank_multiplier
    else
      L11_2 = A0_2.root
      L11_2 = L11_2.titans_pve
      L12_2 = L11_2
      L11_2 = L11_2.has_pass
      L13_2 = A1_2.exec_time
      L14_2 = L0_1.titans_settings
      L14_2 = L14_2.advanced_pass_donate_id
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L11_2 = L0_1.titans_settings
        L10_2 = L11_2.advanced_pass_endless_bank_multiplier
      end
    end
    L11_2 = A3_2.type
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.titan_soul_stone_rnd
    if L11_2 == L12_2 then
      L11_2 = L6_1.drop_titan_soul_stone_rnd
      L12_2 = A1_2
      L13_2 = {}
      L14_2 = A3_2.amount
      L14_2 = L14_2 * L10_2
      L13_2.amount = L14_2
      L14_2 = A2_2.chests_rewards
      L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.chests
      L15_2 = {}
      L15_2.type = "heroes"
      L15_2.level = L12_2
      L15_2.mechanics = "endless_bank"
      L15_2.rewards = L11_2
      L13_2(L14_2, L15_2)
    end
    L11_2 = ipairs
    L12_2 = A2_2.chests_rewards
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A2_2
      L16_2 = A2_2.add_item
      L18_2 = A1_2
      L19_2 = L15_2
      L20_2 = {}
      L16_2(L17_2, L18_2, L19_2, L20_2)
    end
  end
end

L9_1.take_endless_bank_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_endless_bank_progress
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L0_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.titan_road
    L6_2 = L8_1
    L7_2 = L6_2
    L6_2 = L6_2.get_progress_endless_bank
    L8_2 = L5_2
    L9_2 = A0_2.state
    L9_2 = L9_2.endless_chest_taken
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L8_1
    L8_2 = L7_2
    L7_2 = L7_2.get_chest_price
    L9_2 = L5_2
    L10_2 = A0_2.state
    L10_2 = L10_2.endless_chest_taken
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2 - L3_2
    L8_2 = L8_2 - L6_2
    if L7_2 <= L8_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.endless_bank_ready = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.reward_type
      L9_2 = L2_1.reward_type
      L9_2 = L9_2.titans_skin
      if L8_2 == L9_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L1_2
        L10_2 = L7_2.reward_id
        L8_2(L9_2, L10_2)
      end
    end
  end
  return L1_2
end

L9_1.has_titan_skin_reward = L10_1
return L9_1
