local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.drop_with_arena"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.rune_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.relic_utils"
L5_1 = L5_1(L6_1)
L6_1 = {}

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.get_tournament_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L0_1.tournament_seasons
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L6_1.get_season_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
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

L6_1.get_max_trophy_progress = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = pairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.progress_target
      L9_2 = A0_2.state
      L9_2 = L9_2.souls
      if L8_2 > L9_2 then
        L8_2 = L7_2.progress_target
        L9_2 = A0_2.state
        L9_2 = L9_2.souls
        L8_2 = L8_2 - L9_2
        return L8_2
      end
    end
  end
  L3_2 = 0
  return L3_2
end

L6_1.get_progress_for_next_reward = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.road
    if L3_2 then
      L3_2 = L2_2.road
      L3_2 = L3_2.list
      return L3_2
    end
  end
  L3_2 = nil
  return L3_2
end

L6_1.get_trophy_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A2_2]
    return L4_2
  end
  L4_2 = nil
  return L4_2
end

L6_1.get_trophy_reward = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_season_def
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.id
  L5_2 = A0_2.state
  L5_2 = L5_2.season_id
  if L4_2 ~= L5_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_trophy_reward
  L6_2 = A1_2
  return L4_2(L5_2, L6_2)
end

L6_1.is_trophy_reward_taken = L7_1

function L7_1(A0_2, A1_2)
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

L6_1.has_trophy_reward = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = pairs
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

L6_1.has_avail_trophy_reward = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.id
    L4_2 = A0_2.state
    L4_2 = L4_2.season_id
    if L3_2 == L4_2 then
      L3_2 = A0_2.state
      L3_2 = L3_2.souls
      return L3_2
    end
  end
  L3_2 = 0
  return L3_2
end

L6_1.get_current_progress = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_season_def
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.id
  L5_2 = A0_2.state
  L5_2 = L5_2.season_id
  if L4_2 ~= L5_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.road
  L4_2 = L4_2.list
  if L4_2 then
    L5_2 = L4_2.by_id
    L5_2 = L5_2[A1_2]
    L6_2 = L5_2.is_donate
    if not L6_2 then
      L6_2 = true
      if L6_2 then
        goto lbl_32
      end
    end
    L6_2 = A0_2.root
    L6_2 = L6_2.tournament
    L7_2 = L6_2
    L6_2 = L6_2.has_pass
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    ::lbl_32::
    L7_2 = L6_2 or L7_2
    if L6_2 then
      L7_2 = A0_2.state
      L7_2 = L7_2.souls
      L8_2 = L5_2.progress_target
      L8_2 = A0_2
      L7_2 = A0_2.is_trophy_reward_taken
      L9_2 = A1_2
      L10_2 = A2_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L7_2 = L7_2 >= L8_2 and L7_2
    end
    return L7_2
  end
  L5_2 = false
  return L5_2
end

L6_1.is_trophy_reward_available = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  L2_2.season_id = A1_2
  L2_2 = A0_2.state
  L2_2.souls = 0
  L2_2 = A0_2.state
  L2_2.trophy_rewards = 0
end

L6_1.reset_rewards = L7_1

function L7_1(A0_2, A1_2)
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

L6_1.set_trophy_reward = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_season_def
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.id
    L5_2 = A0_2.state
    L5_2 = L5_2.season_id
    if L4_2 ~= L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.reset_rewards
      L6_2 = L3_2.id
      L4_2(L5_2, L6_2)
    end
    L4_2 = A0_2.state
    L5_2 = A0_2.state
    L5_2 = L5_2.souls
    L6_2 = A1_2 or L6_2
    if not A1_2 then
      L6_2 = 0
    end
    L5_2 = L5_2 + L6_2
    L4_2.souls = L5_2
  end
end

L6_1.set_souls = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.exec_time
  L6_2 = A0_2
  L5_2 = A0_2.get_season_def
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "tournament not active"
    L6_2(L7_2)
  end
  L6_2 = L5_2.id
  L7_2 = A0_2.state
  L7_2 = L7_2.season_id
  if L6_2 ~= L7_2 then
    L7_2 = A0_2
    L6_2 = A0_2.reset_rewards
    L8_2 = L5_2.id
    L6_2(L7_2, L8_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.has_trophy_reward
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "trophy reward already taken"
    L6_2(L7_2)
  end
  L6_2 = {}
  A2_2.chests = L6_2
  L6_2 = {}
  A2_2.rewards = L6_2
  L6_2 = L5_2.road
  L6_2 = L6_2.list
  if L6_2 then
    L7_2 = L6_2.by_id
    L7_2 = L7_2[A3_2]
    if L7_2 then
      L7_2 = L6_2.by_id
      L7_2 = L7_2[A3_2]
      L8_2 = L7_2.progress_target
      L9_2 = A0_2.state
      L9_2 = L9_2.souls
      if L8_2 > L9_2 then
        L8_2 = A2_2.throw
        L9_2 = "not enough progress"
        L8_2(L9_2)
      end
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_available
      L10_2 = A3_2
      L11_2 = A1_2.exec_time
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        L8_2 = A2_2.throw
        L9_2 = "tournament trophy rewards is not avail"
        L8_2(L9_2)
      end
      L8_2 = L7_2.reward_type
      L9_2 = L3_1.extra_reward_type
      L9_2 = L9_2.none
      if L8_2 == L9_2 then
        L8_2 = L7_2.reward_tag
        if L8_2 ~= "" then
          L9_2 = A0_2
          L8_2 = A0_2.take_chest
          L10_2 = A1_2
          L11_2 = A2_2
          L12_2 = L7_2
          L8_2(L9_2, L10_2, L11_2, L12_2)
      end
      else
        L8_2 = L7_2.reward_type
        L9_2 = L3_1.extra_reward_type
        L9_2 = L9_2.relic_rnd
        if L8_2 == L9_2 then
          L8_2 = L5_1.get_rnd_relic
          L9_2 = A1_2
          L10_2 = L7_2.reward_id
          L8_2 = L8_2(L9_2, L10_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.rewards
          L11_2 = {}
          L12_2 = L3_1.reward_type
          L12_2 = L12_2.relic
          L11_2.type = L12_2
          L12_2 = L8_2.id
          L11_2.id = L12_2
          L12_2 = L7_2.reward_amount
          L11_2.amount = L12_2
          L12_2 = L8_2.tag
          L11_2.tag = L12_2
          L9_2(L10_2, L11_2)
        else
          L8_2 = L7_2.reward_type
          L9_2 = L3_1.extra_reward_type
          L9_2 = L9_2.legend_soul_stone_rnd
          if L8_2 == L9_2 then
            L8_2 = A1_2.ds
            L8_2 = L8_2.user
            L9_2 = L8_2
            L8_2 = L8_2.get_chest_level
            L10_2 = A1_2
            L8_2 = L8_2(L9_2, L10_2)
            L9_2 = L1_1
            L10_2 = {}
            L11_2 = A1_2.rand
            L10_2.rand = L11_2
            L10_2.level = L8_2
            L11_2 = A1_2.exec_time
            L10_2.at = L11_2
            L9_2 = L9_2(L10_2)
            L10_2 = A1_2.ds
            L9_2._ds = L10_2
            L10_2 = L7_2.reward_variants
            if not L10_2 then
              L10_2 = 1
            end
            L11_2 = 1
            L12_2 = L10_2
            L13_2 = 1
            for L14_2 = L11_2, L12_2, L13_2 do
              L16_2 = L9_2
              L15_2 = L9_2.generate
              L17_2 = A2_2.rewards
              L18_2 = {}
              L19_2 = L3_1.drop_type
              L19_2 = L19_2.legend_soul_stone
              L18_2.drop_type = L19_2
              L19_2 = L7_2.reward_amount
              L18_2.count = L19_2
              L15_2(L16_2, L17_2, L18_2)
            end
          else
            L8_2 = L7_2.reward_type
            L9_2 = L3_1.extra_reward_type
            L9_2 = L9_2.titan_soul_stone_rnd
            if L8_2 == L9_2 then
              L8_2 = A1_2.ds
              L8_2 = L8_2.user
              L9_2 = L8_2
              L8_2 = L8_2.get_chest_level
              L10_2 = A1_2
              L8_2 = L8_2(L9_2, L10_2)
              L9_2 = L1_1
              L10_2 = {}
              L11_2 = A1_2.rand
              L10_2.rand = L11_2
              L10_2.level = L8_2
              L11_2 = A1_2.exec_time
              L10_2.at = L11_2
              L9_2 = L9_2(L10_2)
              L10_2 = A1_2.ds
              L9_2._ds = L10_2
              L10_2 = L7_2.reward_variants
              if not L10_2 then
                L10_2 = 1
              end
              L11_2 = 1
              L12_2 = L10_2
              L13_2 = 1
              for L14_2 = L11_2, L12_2, L13_2 do
                L16_2 = L9_2
                L15_2 = L9_2.generate
                L17_2 = A2_2.rewards
                L18_2 = {}
                L19_2 = L3_1.drop_type
                L19_2 = L19_2.titan_soul_stone
                L18_2.drop_type = L19_2
                L19_2 = L7_2.reward_amount
                L18_2.count = L19_2
                L15_2(L16_2, L17_2, L18_2)
              end
            else
              L8_2 = L7_2.reward_type
              L9_2 = L3_1.extra_reward_type
              L9_2 = L9_2.rune_rnd
              if L8_2 == L9_2 then
                L9_2 = A0_2
                L8_2 = A0_2.collect_random_runes
                L10_2 = A1_2
                L11_2 = L7_2
                L12_2 = A2_2
                L8_2(L9_2, L10_2, L11_2, L12_2)
              else
                L8_2 = table
                L8_2 = L8_2.insert
                L9_2 = A2_2.rewards
                L10_2 = {}
                L11_2 = L7_2.reward_type
                L10_2.type = L11_2
                L11_2 = L7_2.reward_id
                L10_2.id = L11_2
                L11_2 = L7_2.reward_amount
                L10_2.amount = L11_2
                L11_2 = L7_2.reward_tag
                L10_2.tag = L11_2
                L8_2(L9_2, L10_2)
              end
            end
          end
        end
      end
      L8_2 = ipairs
      L9_2 = A2_2.rewards
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L14_2 = A2_2
        L13_2 = A2_2.add_item
        L15_2 = A1_2
        L16_2 = L12_2
        L17_2 = {}
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.set_trophy_reward
  L9_2 = A3_2
  L7_2(L8_2, L9_2)
end

L6_1.take_trophy_reward = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.reward_tag
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.get_rnd_runes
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
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L4_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L6_1.collect_random_runes = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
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
    L11_2 = L2_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "tournament"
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

L6_1.take_chest = L7_1
return L6_1
