local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.quest"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_progress_target
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.select_variant
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A0_2.variant = L2_2
    L3_2 = L0_1.quest_state
    L3_2 = L3_2.active
    A0_2.state = L3_2
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = 0
    L5_2 = A0_2.progress
    L5_2 = L5_2 - L1_2
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.progress = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.get_progress_target
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.progress
    if L3_2 <= L4_2 then
      L4_2 = L0_1.quest_state
      L4_2 = L4_2.complete
      A0_2.state = L4_2
    end
  else
    L3_2 = L0_1.quest_state
    L3_2 = L3_2.taken
    A0_2.state = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_progress_type
  L3_2(L4_2)
end

L3_1.start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L1_2 = L1_2.progress_type
  if L1_2 == "up_user_vip_level" then
    L1_2 = A0_2.state
    L2_2 = L0_1.quest_state
    L2_2 = L2_2.active
    if L1_2 == L2_2 then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.get_context
      L1_2 = L1_2(L2_2)
      L3_2 = A0_2
      L2_2 = A0_2.get_progress_target
      L2_2 = L2_2(L3_2)
      L3_2 = L1_2.ds
      L3_2 = L3_2.user
      L4_2 = L3_2
      L3_2 = L3_2.get_vip_level
      L3_2 = L3_2(L4_2)
      A0_2.progress = L3_2
      if L2_2 <= L3_2 then
        L4_2 = L0_1.quest_state
        L4_2 = L4_2.complete
        A0_2.state = L4_2
      end
    end
  end
end

L3_1.check_progress_type = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.variant
  L1_2 = L1_2 + 1
  L2_2 = A0_2.def
  L2_2 = L2_2.quest_config
  L2_2 = L2_2.by_variant
  L2_2 = L2_2[L1_2]
  if L2_2 then
    return L1_2
  end
  L3_2 = nil
  return L3_2
end

L3_1.select_variant = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.quest_config
  L1_2 = L1_2.by_variant
  L2_2 = A0_2.variant
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.progress_target
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = 0
  ::lbl_12::
  return L2_2
end

L3_1.get_progress_target = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L0_1.quest_state
  L3_2 = L3_2.taken
  A0_2.state = L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.military_missions
  L4_2 = L3_2
  L3_2 = L3_2.get_modifier
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.def
  L4_2 = L4_2.quest_config
  L4_2 = L4_2.by_variant
  L5_2 = A0_2.variant
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = ipairs
    L6_2 = L4_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L3_1.apply_modifier
      L11_2 = L9_2.amount
      L12_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.type
      L12_2 = L0_1.reward_type
      L12_2 = L12_2.none
      if L11_2 == L12_2 then
        L11_2 = A0_2.root
        L11_2 = L11_2.actions
        L11_2 = L11_2.military_missions
        L12_2 = L11_2
        L11_2 = L11_2.add_scores
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
        A1_2.military_road_progress = L10_2
      else
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2.rewards
        L13_2 = {}
        L14_2 = L9_2.type
        L13_2.type = L14_2
        L13_2.amount = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  else
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "invalid variant"
    L5_2(L6_2)
  end
end

L3_1.collect = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A0_2 * A1_2
  return L2_2(L3_2)
end

L3_1.apply_modifier = L4_1

function L4_1(A0_2)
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

L3_1.is_complete = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  return L1_2
end

L3_1.get_state = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L1_2 = L1_2.quest_config
  L1_2 = L1_2.by_variant
  L2_2 = A0_2.variant
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = {}
    L3_2 = A0_2.id
    L2_2.id = L3_2
    L3_2 = A0_2.variant
    L2_2.variant = L3_2
    L3_2 = A0_2.progress
    L2_2.progress = L3_2
    L3_2 = L1_2.rewards
    L2_2.rewards = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.get_progress_target
    L3_2 = L3_2(L4_2)
    L2_2.progress_target = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.get_state
    L3_2 = L3_2(L4_2)
    L2_2.state = L3_2
    L3_2 = A0_2.def
    L3_2 = L3_2.icon
    L2_2.icon = L3_2
    return L2_2
  end
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_type
  if L2_2 == "up_user_vip_level" then
    A0_2.progress = A1_2
  else
    L2_2 = A0_2.progress
    L2_2 = L2_2 + A1_2
    A0_2.progress = L2_2
  end
end

L3_1.add_progress = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.progress
  return L1_2
end

L3_1.get_progress = L4_1
return L3_1
