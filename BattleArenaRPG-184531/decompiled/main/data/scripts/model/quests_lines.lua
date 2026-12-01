local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.state
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.active
    if L7_2 ~= L8_2 then
      L7_2 = L6_2.state
      L8_2 = L2_1.quest_state
      L8_2 = L8_2.complete
      if L7_2 ~= L8_2 then
        goto lbl_26
      end
    end
    L8_2 = L6_2
    L7_2 = L6_2.check_unlock
    L9_2 = true
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
    ::lbl_26::
  end
  return L1_2
end

L3_1.get_visible_quests = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1.quests_lines
  L2_2 = L2_2.by_line_id
  L2_2 = L2_2[A1_2]
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = A0_2[L8_2]
    L9_2 = L8_2.state
    L10_2 = L2_1.quest_state
    L10_2 = L10_2.active
    if L9_2 ~= L10_2 then
      L9_2 = L8_2.state
      L10_2 = L2_1.quest_state
      L10_2 = L10_2.complete
      if L9_2 ~= L10_2 then
        goto lbl_21
      end
    end
    do return L8_2 end
    ::lbl_21::
  end
end

L3_1.get_next_quest = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.state
    L7_2 = L2_1.quest_state
    L7_2 = L7_2.complete
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.has_complete = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.state
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.active
    if L7_2 == L8_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.progress_type
      if L7_2 == A1_2 then
        return L6_2
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L3_1.get_active_with_event = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.settings
  L2_2 = L2_2.fb_connect_quest_id
  if L2_2 then
    L2_2 = A1_2.ds
    L2_2 = L2_2.quests_lines
    L3_2 = L1_1.settings
    L3_2 = L3_2.fb_connect_quest_id
    L2_2 = L2_2[L3_2]
    L3_2 = L2_1.quest_state
    L3_2 = L3_2.taken
    L2_2.state = L3_2
  end
end

L3_1.fix_quests = L4_1
return L3_1
