local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.quest"
L4_1 = L4_1(L5_1)
L5_1 = {}

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.hours
  L2_2 = L2_2 * 60
  L2_2 = L2_2 * 60
  L3_2 = A0_2.minutes
  L3_2 = L3_2 * 60
  L2_2 = L2_2 + L3_2
  L3_2 = A0_2.seconds
  L2_2 = L2_2 + L3_2
  L3_2 = A1_2.start
  L3_2 = L2_2 >= L3_2
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = {}
  L4_2 = L3_1.timestamp_to_time
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L5_2 = A1_2 + L5_2
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L1_1.quests_daily
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tostring
    L11_2 = L9_2.id
    L10_2 = L10_2(L11_2)
    L10_2 = A0_2[L10_2]
    L11_2 = L10_2.state
    L12_2 = L2_1.quest_state
    L12_2 = L12_2.active
    L11_2 = L11_2 == L12_2
    L12_2 = L9_2.window
    if L12_2 and A2_2 then
      L12_2 = L9_2.window
    end
    L12_2 = L9_2.window
    L12_2 = L12_2 == A2_2 or L12_2
    if A2_2 then
      L13_2 = L10_2.state
      L14_2 = L2_1.quest_state
      L14_2 = L14_2.taken
      if L13_2 == L14_2 then
        L12_2 = false
      end
    end
    if L12_2 then
      L13_2 = L10_2.def
      L13_2 = L13_2.show_time
      if L13_2 then
        L13_2 = L10_2.def
        L13_2 = L13_2.show_time
        L13_2 = L13_2.start
        if not L13_2 then
          L13_2 = L10_2.def
          L13_2 = L13_2.show_time
          L13_2 = L13_2.stop
        end
      end
      L14_2 = A0_2.root
      L15_2 = L14_2
      L14_2 = L14_2.get_context
      L14_2 = L14_2(L15_2)
      if L13_2 then
        L15_2 = L6_1
        L16_2 = L4_2
        L17_2 = L10_2.def
        L17_2 = L17_2.show_time
        L15_2 = L15_2(L16_2, L17_2)
        if L15_2 then
          L15_2 = L14_2.quests_processor
          L16_2 = L15_2
          L15_2 = L15_2.check_triggers
          L17_2 = L10_2
          L18_2 = A1_2
          L19_2 = false
          L20_2 = true
          L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
        end
      end
      if not L15_2 and (L13_2 or not L11_2) then
        L15_2 = L9_2.show_locked
        if not L15_2 then
          goto lbl_113
        end
        L15_2 = L14_2.quests_processor
        L16_2 = L15_2
        L15_2 = L15_2.check_triggers
        L17_2 = L10_2
        L18_2 = A1_2
        L19_2 = true
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
        if not L15_2 then
          goto lbl_113
        end
      end
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L3_2
      L17_2 = L10_2
      L15_2(L16_2, L17_2)
    end
    ::lbl_113::
  end
  return L3_2
end

L5_1.get_visible_quests = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.state
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.complete
    if L7_2 == L8_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.window
      if L7_2 and A1_2 then
        L7_2 = L6_2.def
        L7_2 = L7_2.window
        if L7_2 == A1_2 then
          goto lbl_26
        end
      end
      L7_2 = L6_2.def
      L7_2 = L7_2.window
      ::lbl_26::
      if not L7_2 and not A1_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.has_complete = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.state
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.taken
    if L7_2 ~= L8_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.window
      if L7_2 and A1_2 then
        L7_2 = L6_2.def
        L7_2 = L7_2.window
        if L7_2 == A1_2 then
          goto lbl_26
        end
      end
      L7_2 = L6_2.def
      L7_2 = L7_2.window
      ::lbl_26::
      if not L7_2 and not A1_2 then
        L7_2 = false
        return L7_2
      end
    end
  end
  L2_2 = true
  return L2_2
end

L5_1.all_taken = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.def
    L8_2 = L8_2.triggers
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.type
      L13_2 = L2_1.quest_trigger_type
      L13_2 = L13_2.payment_active
      if L12_2 == L13_2 then
        L12_2 = L11_2.value
        if L12_2 == A1_2 then
          return L6_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L5_1.get_active_donation_quest = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_donation_quest
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.state
  L4_2 = L2_1.quest_state
  L4_2 = L4_2.taken
  L3_2 = L3_2 == L4_2
  return L3_2
end

L5_1.is_donation_quest_taken = L7_1
return L5_1
