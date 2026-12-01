local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.quest"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2)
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
  else
    L4_2 = A0_2
    L3_2 = A0_2.is_video
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = L0_1.quest_state
      L3_2 = L3_2.taken
      A0_2.state = L3_2
    end
  end
end

L4_1.start = L5_1

function L5_1(A0_2)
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

L4_1.select_variant = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = L0_1.quest_state
  L1_2 = L1_2.inactive
  A0_2.state = L1_2
  A0_2.progress = 0
  A0_2.variant = 0
end

L4_1.reset = L5_1

function L5_1(A0_2)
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

L4_1.get_progress_target = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L0_1.quest_state
  L2_2 = L2_2.taken
  A0_2.state = L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.quest_config
  L2_2 = L2_2.by_variant
  L3_2 = A0_2.variant
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.rewards
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A1_2.rewards
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  else
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "invalid variant"
    L3_2(L4_2)
  end
end

L4_1.collect = L5_1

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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.state
  L3_2 = A0_2.parent
  L4_2 = L3_2
  L3_2 = L3_2.need_reset
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L0_1.quest_state
    L3_2 = L3_2.inactive
    return L3_2
  end
  return L2_2
end

L4_1.get_state = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_extra_data
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.video
    return L2_2
  end
end

L4_1.is_video = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.get_action_extra_data
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L4_1.get_extra_data = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L2_2 = L2_2.quest_config
  L2_2 = L2_2.by_variant
  L3_2 = A0_2.variant
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = {}
    L4_2 = A0_2.id
    L3_2.id = L4_2
    L4_2 = A0_2.variant
    L3_2.variant = L4_2
    L4_2 = A0_2.progress
    L3_2.progress = L4_2
    L4_2 = L2_2.rewards
    L3_2.rewards = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.get_progress_target
    L4_2 = L4_2(L5_2)
    L3_2.progress_target = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.get_state
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.state = L4_2
    L4_2 = A0_2.def
    L4_2 = L4_2.icon
    L3_2.icon = L4_2
    return L3_2
  end
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.progress
  L2_2 = L2_2 + A1_2
  A0_2.progress = L2_2
end

L4_1.add_progress = L5_1
return L4_1
