local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "model.quest"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_progress_target
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.variant
  L3_2 = L3_2 + 1
  L4_2 = A0_2.def
  L4_2 = L4_2.quest_config
  L4_2 = L4_2.by_variant
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = L1_1.quest_state
    L4_2 = L4_2.taken
    A0_2.state = L4_2
    return
  end
  A0_2.variant = L3_2
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 0
  L6_2 = A0_2.progress
  L6_2 = L6_2 - L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.progress = L4_2
  L4_2 = A0_2.progress
  L6_2 = A0_2
  L5_2 = A0_2.get_progress_target
  L5_2 = L5_2(L6_2)
  if L4_2 >= L5_2 then
    L4_2 = L1_1.quest_state
    L4_2 = L4_2.complete
    if L4_2 then
      goto lbl_34
    end
  end
  L4_2 = L1_1.quest_state
  L4_2 = L4_2.active
  ::lbl_34::
  A0_2.state = L4_2
  A0_2.show_id = A1_2
end

L2_1.start = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.progress
  return L1_2
end

L2_1.get_progress = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.progress
  L2_2 = L2_2 + A1_2
  A0_2.progress = L2_2
end

L2_1.add_progress = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  L2_2 = L1_1.quest_state
  L2_2 = L2_2.complete
  L1_2 = L1_2 == L2_2
  return L1_2
end

L2_1.is_complete = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.depths_chaos_quests_trophy_road
  L5_2 = L3_2
  L4_2 = L3_2.get_modifier
  L6_2 = L2_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.def
  L5_2 = L5_2.quest_config
  L5_2 = L5_2.by_variant
  L6_2 = A0_2.variant
  L5_2 = L5_2[L6_2]
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L1_1.reward_type
    L12_2 = L12_2.none
    if L11_2 == L12_2 then
      L11_2 = math
      L11_2 = L11_2.ceil
      L12_2 = L10_2.amount
      L12_2 = L12_2 * L4_2
      L11_2 = L11_2(L12_2)
      L12_2 = L10_2.tag
      if L12_2 == "trophy" then
        L13_2 = L3_2
        L12_2 = L3_2.add_scores
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
        L12_2 = A1_2.depths_chaos_road_progress
        if not L12_2 then
          L12_2 = 0
        end
        L12_2 = L12_2 + L11_2
        A1_2.depths_chaos_road_progress = L12_2
      else
        L12_2 = L10_2.tag
        if L12_2 ~= "soul" then
          L12_2 = L10_2.tag
        end
        if L12_2 == "souls" then
          L12_2 = A0_2.root
          L12_2 = L12_2.depths_chaos_event
          L13_2 = L12_2
          L12_2 = L12_2.add_souls
          L14_2 = L11_2
          L15_2 = A1_2
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A1_2.rewards
      L13_2 = {}
      L14_2 = L10_2.type
      L13_2.type = L14_2
      L14_2 = L10_2.id
      L13_2.id = L14_2
      L14_2 = L10_2.amount
      L13_2.amount = L14_2
      L14_2 = L10_2.tag
      L13_2.tag = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = L1_1.quest_state
  L6_2 = L6_2.taken
  A0_2.state = L6_2
end

L2_1.collect = L3_1

function L3_1(A0_2)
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

L2_1.get_progress_target = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  return L1_2
end

L2_1.get_state = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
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
    L3_2 = L1_2.progress_target
    L2_2.progress_target = L3_2
    L3_2 = L1_2.rewards
    L2_2.rewards = L3_2
    L3_2 = A0_2.state
    L2_2.state = L3_2
    L3_2 = A0_2.def
    L3_2 = L3_2.icon
    L2_2.icon = L3_2
    L3_2 = A0_2.show_id
    L2_2.show_id = L3_2
    return L2_2
  end
end

L2_1.get_info = L3_1
return L2_1
