local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.quest"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.set_difficulty
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L0_1.quest_state
  L3_2 = L3_2.active
  A0_2.state = L3_2
  A0_2.progress = 0
  A0_2.position = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.get_progress_target
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.progress
  if L3_2 <= L4_2 then
    L4_2 = L0_1.quest_state
    L4_2 = L4_2.complete
    A0_2.state = L4_2
  end
end

L4_1.start = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = L0_1.quest_state
  L1_2 = L1_2.inactive
  A0_2.state = L1_2
  A0_2.position = 0
  A0_2.progress = 0
  A0_2.difficulty = 0
end

L4_1.stop = L5_1

function L5_1(A0_2, A1_2)
  if A1_2 == 1 or A1_2 == 2 or A1_2 == 3 then
    A0_2.difficulty = A1_2
  else
    A0_2.difficulty = 1
  end
end

L4_1.set_difficulty = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.difficulty
  L1_2 = L1_2.by_id_sorted
  L2_2 = A0_2.difficulty
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L1_2 = A0_2.def
    L1_2 = L1_2.difficulty
    L1_2 = L1_2.by_id_sorted
    L2_2 = A0_2.difficulty
    L1_2 = L1_2[L2_2]
    L1_2 = L1_2.progress_target
    return L1_2
  end
  L1_2 = 0
  return L1_2
end

L4_1.get_progress_target = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L0_1.quest_state
  L3_2 = L3_2.taken
  A0_2.state = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards_for_difficulty
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.type
      L10_2 = L0_1.reward_type
      L10_2 = L10_2.none
      if L9_2 == L10_2 then
        L9_2 = A0_2.root
        L9_2 = L9_2.actions
        L9_2 = L9_2.bingo_titans
        L10_2 = L9_2
        L9_2 = L9_2.add_scores
        L11_2 = L8_2.amount
        L9_2(L10_2, L11_2)
        L9_2 = L8_2.amount
        A1_2.bingo_titans_road_progress = L9_2
      else
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A1_2.rewards
        L11_2 = {}
        L12_2 = L8_2.type
        L11_2.type = L12_2
        L12_2 = L8_2.amount
        L11_2.amount = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  else
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "No rewards found for difficulty: "
    L6_2 = tostring
    L7_2 = A0_2.difficulty
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
end

L4_1.collect = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.bingo_titans
  L4_2 = L3_2
  L3_2 = L3_2.get_reward_coeficent
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.bingo_quest_rewards
  L4_2 = L4_2.by_id_sorted
  L5_2 = A0_2.difficulty
  L4_2 = L4_2[L5_2]
  L5_2 = ipairs
  L6_2 = L4_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.type
    L10_2.type = L11_2
    L11_2 = L9_2.amount
    L11_2 = L11_2 * L3_2
    L10_2.amount = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L2_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L2_2
end

L4_1.get_rewards_for_difficulty = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L0_1.quest_state
  L2_2 = L2_2.complete
  if L1_2 ~= L2_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_progress_target
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.progress
  L2_2 = L1_2 <= L2_2
  return L2_2
end

L4_1.is_complete = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L0_1.quest_state
  L2_2 = L2_2.taken
  L1_2 = L1_2 == L2_2
  return L1_2
end

L4_1.is_taken = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  return L1_2
end

L4_1.get_state = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_progress_target
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards_for_difficulty
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A0_2.id
  L4_2.id = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.progress_type
  L4_2.progress_type = L5_2
  L5_2 = A0_2.difficulty
  L4_2.difficulty = L5_2
  L5_2 = A0_2.progress
  L4_2.progress = L5_2
  L4_2.rewards = L3_2
  L4_2.progress_target = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.get_state
  L5_2 = L5_2(L6_2)
  L4_2.state = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.icon
  L4_2.icon = L5_2
  return L4_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  L3_2 = L0_1.quest_state
  L3_2 = L3_2.inactive
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.state
    L3_2 = L0_1.quest_state
    L3_2 = L3_2.taken
    if L2_2 ~= L3_2 then
      goto lbl_13
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_13::
  L2_2 = A0_2.progress
  L2_2 = L2_2 + A1_2
  A0_2.progress = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_progress_target
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.progress
  if L2_2 <= L3_2 then
    L3_2 = L0_1.quest_state
    L3_2 = L3_2.complete
    A0_2.state = L3_2
  end
end

L4_1.add_progress = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_progress_target
  L1_2 = L1_2(L2_2)
  A0_2.progress = L1_2
  L2_2 = L0_1.quest_state
  L2_2 = L2_2.complete
  A0_2.state = L2_2
end

L4_1.skip_quest = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.progress
  return L1_2
end

L4_1.get_progress = L5_1
return L4_1
