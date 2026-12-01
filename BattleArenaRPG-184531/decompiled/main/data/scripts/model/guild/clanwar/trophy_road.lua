local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.drop_with_arena"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.rune_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = {}

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.actions
  L1_2 = L1_2.clanwar
  L1_2 = L1_2.season_id
  L2_2 = L0_1.clanwar_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  return L2_2
end

L5_1.get_season_def = L6_1

function L6_1(A0_2)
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

L5_1.get_max_trophy_progress = L6_1

function L6_1(A0_2)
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
      L8_2 = L8_2.scores
      if L7_2 > L8_2 then
        L7_2 = L6_2.progress_target
        L8_2 = A0_2.state
        L8_2 = L8_2.scores
        L7_2 = L7_2 - L8_2
        return L7_2
      end
    end
  end
  L2_2 = 0
  return L2_2
end

L5_1.get_progress_for_next_reward = L6_1

function L6_1(A0_2)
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

L5_1.get_trophy_rewards = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.get_trophy_reward = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.is_trophy_reward_taken = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.has_trophy_reward = L6_1

function L6_1(A0_2, A1_2)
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
  L3_2 = false
  return L3_2
end

L5_1.has_avail_trophy_reward = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.scores
  return L1_2
end

L5_1.get_current_progress = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_season_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_trophy_rewards
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.by_id
    L5_2 = L5_2[A1_2]
    L6_2 = L5_2.is_donate
    if not L6_2 then
      L6_2 = true
      if L6_2 then
        goto lbl_24
      end
    end
    L6_2 = A0_2.root
    L6_2 = L6_2.clanwar
    L7_2 = L6_2
    L6_2 = L6_2.has_pass
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    ::lbl_24::
    L7_2 = L6_2 or L7_2
    if L6_2 then
      L7_2 = A0_2.state
      L7_2 = L7_2.scores
      L8_2 = L5_2.progress_target
      L8_2 = A0_2
      L7_2 = A0_2.is_trophy_reward_taken
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 >= L8_2 and L7_2
    end
    return L7_2
  end
  L5_2 = false
  return L5_2
end

L5_1.is_trophy_reward_available = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.scores = 0
  L1_2 = A0_2.state
  L1_2.trophy_rewards = 0
end

L5_1.reset = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.scores = 0
end

L5_1.reset_scores = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.set_trophy_reward = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.add_scores = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_season_def
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A2_2.throw
    L6_2 = "clanwar not active"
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
        L8_2 = "clanwar trophy rewards is not avail"
        L7_2(L8_2)
      end
      L7_2 = L6_2.reward_type
      L8_2 = L2_1.extra_reward_type
      L8_2 = L8_2.rnd_clanwar_perk
      if L7_2 == L8_2 then
        L8_2 = A2_2
        L7_2 = A2_2.collect_random_clanwar_perk
        L9_2 = A1_2
        L10_2 = L6_2
        L11_2 = A2_2.rewards
        L7_2(L8_2, L9_2, L10_2, L11_2)
      else
        L7_2 = L6_2.reward_type
        L8_2 = L2_1.extra_reward_type
        L8_2 = L8_2.legend_soul_stone_rnd
        if L7_2 == L8_2 then
          L7_2 = A1_2.ds
          L7_2 = L7_2.user
          L8_2 = L7_2
          L7_2 = L7_2.get_chest_level
          L9_2 = A1_2
          L7_2 = L7_2(L8_2, L9_2)
          L8_2 = L1_1
          L9_2 = {}
          L10_2 = A1_2.rand
          L9_2.rand = L10_2
          L9_2.level = L7_2
          L10_2 = A1_2.exec_time
          L9_2.at = L10_2
          L8_2 = L8_2(L9_2)
          L9_2 = A1_2.ds
          L8_2._ds = L9_2
          L9_2 = L6_2.reward_variants
          if not L9_2 then
            L9_2 = 1
          end
          L10_2 = 1
          L11_2 = L9_2
          L12_2 = 1
          for L13_2 = L10_2, L11_2, L12_2 do
            L15_2 = L8_2
            L14_2 = L8_2.generate
            L16_2 = A2_2.rewards
            L17_2 = {}
            L18_2 = L2_1.drop_type
            L18_2 = L18_2.legend_soul_stone
            L17_2.drop_type = L18_2
            L18_2 = L6_2.reward_amount
            L17_2.count = L18_2
            L14_2(L15_2, L16_2, L17_2)
          end
        else
          L7_2 = L6_2.reward_type
          L8_2 = L2_1.extra_reward_type
          L8_2 = L8_2.rune_rnd
          if L7_2 == L8_2 then
            L8_2 = A0_2
            L7_2 = A0_2.collect_random_runes
            L9_2 = A1_2
            L10_2 = L6_2
            L11_2 = A2_2
            L7_2(L8_2, L9_2, L10_2, L11_2)
          else
            L7_2 = L6_2.reward_type
            L8_2 = L2_1.extra_reward_type
            L8_2 = L8_2.pair_chest
            if L7_2 == L8_2 then
              L7_2 = A1_2.ds
              L7_2 = L7_2.pair_chests
              L8_2 = L6_2.reward_id
              L7_2 = L7_2[L8_2]
              L9_2 = L7_2
              L8_2 = L7_2.is_available_to_get_now
              L10_2 = A1_2.exec_time
              L8_2, L9_2 = L8_2(L9_2, L10_2)
              if not L8_2 then
                L10_2 = A2_2.throw
                L11_2 = "chest is not available: "
                L12_2 = L9_2
                L11_2 = L11_2 .. L12_2
                L10_2(L11_2)
              end
              L11_2 = L7_2
              L10_2 = L7_2.on_chest_got
              L12_2 = A1_2.exec_time
              L14_2 = L7_2
              L13_2 = L7_2.is_play_along
              L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L13_2(L14_2)
              L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
              A2_2.force_checker = "chest_select"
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
                L9_2 = L4_1.drop_titan_soul_stone_rnd
                L10_2 = A1_2
                L11_2 = L8_2
                L12_2 = A2_2.rewards
                L9_2(L10_2, L11_2, L12_2)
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

L5_1.take_trophy_reward = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.reward_tag
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.get_rnd_runes
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.reward_amount
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L3_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L5_1.collect_random_runes = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.is_trophy_reward_available
      L11_2 = L8_2.id
      L12_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L9_2 = L8_2.is_donate
        if not L9_2 then
          L9_2 = L8_2.is_compensation
          if L9_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L2_2
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  end
  return L2_2
end

L5_1.get_my_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = A0_2.root
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.has_pass
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return L2_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.is_trophy_reward_taken
      L11_2 = L8_2.id
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L9_2 = L8_2.is_donate
        if L9_2 then
          L9_2 = L8_2.is_compensation
          if L9_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L2_2
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  end
  return L2_2
end

L5_1.get_my_pass_rewards = L6_1
return L5_1
