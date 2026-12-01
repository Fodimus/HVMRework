local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L1_1.is_unlocked = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = 0
  L2_2 = A0_2.root
  L2_2 = L2_2.stages
  L3_2 = ipairs
  L4_2 = L0_1.chapters
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = A0_2.root
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.check_chapter_unlock
    L11_2 = L8_2
    L12_2 = 1
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    if not L9_2 then
      break
    end
    L11_2 = 0
    L12_2 = ipairs
    L13_2 = L7_2.levels
    L13_2 = L13_2.by_level_sorted
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L18_2 = L2_2
      L17_2 = L2_2.get_stars_progress
      L19_2 = L8_2
      L20_2 = L16_2.level
      L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2)
      L11_2 = L11_2 + L17_2
    end
    L1_2 = L1_2 + L11_2
    L13_2 = L2_2
    L12_2 = L2_2.get_chapter_stars
    L14_2 = L8_2
    L12_2 = L12_2(L13_2, L14_2)
    L1_2 = L1_2 + L12_2
  end
  return L1_2
end

L1_1.calc_all_stars = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.calc_all_stars
    L2_2 = L2_2(L3_2)
  end
  L3_2 = ipairs
  L4_2 = L0_1.campaign_trophy_road
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.stars_target
    if L2_2 < L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.can_take
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        return L7_2
    end
    else
      L9_2 = A0_2
      L8_2 = A0_2.reward_is_complete
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        return L7_2
      end
    end
  end
  L3_2 = L0_1.campaign_trophy_road
  L3_2 = L3_2.by_id_sorted
  L4_2 = L0_1.campaign_trophy_road
  L4_2 = L4_2.by_id_sorted
  L4_2 = #L4_2
  L3_2 = L3_2[L4_2]
  return L3_2
end

L1_1.get_next_rew = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.calc_all_stars
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.stars_target
  L4_2 = A0_2
  L3_2 = A0_2.can_take
  L5_2 = A1_2
  L3_2 = L2_2 >= L3_2 and L3_2
  return L3_2
end

L1_1.reward_is_complete = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.rewards
  L2_2 = L2_2.last_id_taken
  L3_2 = A1_2.id
  L3_2 = L2_2 >= L3_2
  return L3_2
end

L1_1.reward_is_taken = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.reward_is_taken
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A1_2.id
    L2_2 = L2_2 - 1
    L3_2 = L0_1.campaign_trophy_road
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L5_2 = A0_2
      L4_2 = A0_2.reward_is_taken
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L4_2 = false
        return L4_2
      end
    end
    L4_2 = true
    return L4_2
  end
  L2_2 = false
  return L2_2
end

L1_1.can_take = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.rewards
  L1_2 = L1_2.last_id_taken
  L3_2 = A0_2
  L2_2 = A0_2.calc_all_stars
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.campaign_trophy_road
  L3_2 = L3_2.by_id_sorted
  L4_2 = L1_2 + 1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.stars_target
    L4_2 = L2_2 >= L4_2
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L1_1.has_available = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.rewards
  L1_2 = L1_2.last_id_taken
  if L1_2 == 0 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = L0_1.campaign_trophy_road
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = L0_1.campaign_trophy_road
    L3_2 = L3_2.by_id_sorted
    L4_2 = L0_1.campaign_trophy_road
    L4_2 = L4_2.by_id_sorted
    L4_2 = #L4_2
    L2_2 = L3_2[L4_2]
  end
  L3_2 = L2_2.stars_target
  return L3_2
end

L1_1.get_progress_taken = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_progress_taken
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L0_1.campaign_trophy_road
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.stars_target
    if L1_2 < L7_2 then
      return L6_2
    end
  end
end

L1_1.find_next_progress_reward = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.find_next_progress_reward
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.calc_all_stars
    L3_2 = L3_2(L4_2)
  end
  if L2_2 then
    L4_2 = L2_2.stars_target
    L4_2 = L2_2 or L4_2
    if not (L3_2 >= L4_2) or not L2_2 then
      L4_2 = nil
    end
    return L4_2
  end
end

L1_1.get_next_progress_reward = L2_1
return L1_1
