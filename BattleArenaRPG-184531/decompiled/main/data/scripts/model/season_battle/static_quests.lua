local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.season_battle.season_battle"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L1_2.ds
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.get_season_info
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return L2_2
  end
  L4_2 = ipairs
  L5_2 = L3_2.weeks
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2.quests
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.id
      L14_2 = A0_2[L14_2]
      L16_2 = L14_2
      L15_2 = L14_2.is_unlocked
      L17_2 = L13_2.category
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L15_2 = L14_2.state
        L16_2 = L1_1.quest_state
        L16_2 = L16_2.inactive
        if L15_2 == L16_2 then
          L15_2 = L8_2.id
          L16_2 = L1_2.ds
          L16_2 = L16_2.season_battle
          L16_2 = L16_2.state
          L16_2 = L16_2.current_week_id
          L16_2 = L16_2 + 1
          if not (L15_2 <= L16_2) then
            goto lbl_48
          end
        end
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L2_2
        L17_2 = {}
        L17_2.model = L14_2
        L18_2 = L13_2.category
        L17_2.category = L18_2
        L15_2(L16_2, L17_2)
      end
      ::lbl_48::
    end
  end
  return L2_2
end

L3_1.get_visible_quests = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.ds
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_season_info
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = ipairs
  L4_2 = L2_2.weeks
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.quests
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.id
      L13_2 = A0_2[L13_2]
      L14_2 = L13_2.state
      L15_2 = L1_1.quest_state
      L15_2 = L15_2.complete
      if L14_2 == L15_2 then
        L14_2 = true
        return L14_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.has_complete = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.state
    L8_2 = L1_1.quest_state
    L8_2 = L8_2.active
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.has_uncompleted = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = ipairs
  L4_2 = A1_2.quests
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = A0_2[L8_2]
    L10_2 = A0_2
    L9_2 = A0_2.can_be_accept
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.select_variant
      L11_2 = L7_2.category
      L12_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L10_2 = L1_1.quest_state
        L10_2 = L10_2.active
        L8_2.state = L10_2
        L8_2.progress = 0
      end
    end
  end
end

L3_1.accept_quests = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.id
  L2_2 = A0_2[L2_2]
  L3_2 = L2_2.state
  L4_2 = L1_1.quest_state
  L4_2 = L4_2.inactive
  L3_2 = L3_2 == L4_2
  L5_2 = L2_2
  L4_2 = L2_2.get_level_name
  L6_2 = A1_2.category
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L3_2 or L5_2
    if L3_2 then
      L5_2 = A0_2.root
      L5_2 = L5_2.season_battle
      L6_2 = L5_2
      L5_2 = L5_2.has_battle_pass
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
    end
    return L5_2
  end
  return L3_2
end

L3_1.can_be_accept = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
end

L3_1.reset = L4_1
return L3_1
