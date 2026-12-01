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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_progress_target
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.select_variant
  L3_2 = L3_2(L4_2)
  if L3_2 then
    A0_2.variant = L3_2
    L4_2 = L0_1.quest_state
    L4_2 = L4_2.active
    A0_2.state = L4_2
    L4_2 = math
    L4_2 = L4_2.max
    L5_2 = 0
    L6_2 = A0_2.progress
    L6_2 = L6_2 - L2_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.progress = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.get_progress_target
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.progress
    if L4_2 <= L5_2 then
      L5_2 = L0_1.quest_state
      L5_2 = L5_2.complete
      A0_2.state = L5_2
    end
    A0_2.show_id = A1_2
  else
    L4_2 = L0_1.quest_state
    L4_2 = L4_2.taken
    A0_2.state = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.check_progress_type
  L4_2(L5_2)
end

L3_1.start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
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
  else
    L1_2 = A0_2.def
    L1_2 = L1_2.progress_type
    if L1_2 == "champion_privileges_lv" then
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
        L3_2 = A0_2.root
        L4_2 = L3_2
        L3_2 = L3_2.get_command_exec_time
        L3_2 = L3_2(L4_2)
        L4_2 = L1_2.ds
        L4_2 = L4_2.champion_privileges
        L5_2 = L4_2
        L4_2 = L4_2.get_current_level
        L6_2 = L3_2
        L4_2 = L4_2(L5_2, L6_2)
        A0_2.progress = L4_2
        if L2_2 <= L4_2 then
          L5_2 = L0_1.quest_state
          L5_2 = L5_2.complete
          A0_2.state = L5_2
        end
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

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = L0_1.quest_state
  L4_2 = L4_2.taken
  A0_2.state = L4_2
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.festive_event
  L6_2 = L4_2
  L5_2 = L4_2.get_modifier
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.def
  L6_2 = L6_2.quest_config
  L6_2 = L6_2.by_variant
  L7_2 = A0_2.variant
  L6_2 = L6_2[L7_2]
  if L6_2 then
    L7_2 = ipairs
    L8_2 = L6_2.rewards
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L3_1.apply_modifier
      L13_2 = L11_2.amount
      L14_2 = L5_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L11_2.type
      L14_2 = L0_1.reward_type
      L14_2 = L14_2.none
      if L13_2 == L14_2 then
        L14_2 = L4_2
        L13_2 = L4_2.add_scores
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        A1_2.festive_road_progress = L12_2
      else
        L13_2 = L11_2.type
        L14_2 = L0_1.reward_type
        L14_2 = L14_2.festive_item
        if L13_2 == L14_2 then
          L14_2 = L4_2
          L13_2 = L4_2.generate_festive_items_drop
          L15_2 = A2_2
          L16_2 = A3_2
          L17_2 = L12_2
          L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
          L14_2 = ipairs
          L15_2 = L13_2
          L14_2, L15_2, L16_2 = L14_2(L15_2)
          for L17_2, L18_2 in L14_2, L15_2, L16_2 do
            L19_2 = table
            L19_2 = L19_2.insert
            L20_2 = A1_2.rewards
            L21_2 = L18_2
            L19_2(L20_2, L21_2)
          end
          A1_2.festive_items = L13_2
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A1_2.rewards
          L15_2 = {}
          L16_2 = L11_2.type
          L15_2.type = L16_2
          L15_2.amount = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  else
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "invalid variant"
    L7_2(L8_2)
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
    L3_2 = A0_2.show_id
    L2_2.show_id = L3_2
    return L2_2
  end
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_type
  if L2_2 ~= "up_user_vip_level" then
    L2_2 = A0_2.def
    L2_2 = L2_2.progress_type
    if L2_2 ~= "champion_privileges_lv" then
      goto lbl_11
    end
  end
  A0_2.progress = A1_2
  goto lbl_14
  ::lbl_11::
  L2_2 = A0_2.progress
  L2_2 = L2_2 + A1_2
  A0_2.progress = L2_2
  ::lbl_14::
end

L3_1.add_progress = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.progress
  return L1_2
end

L3_1.get_progress = L4_1

function L4_1(A0_2)
  local L1_2
  A0_2.progress = 0
  L1_2 = L0_1.quest_state
  L1_2 = L1_2.inactive
  A0_2.state = L1_2
  A0_2.variant = 0
  A0_2.show_id = 0
end

L3_1.reset = L4_1
return L3_1
