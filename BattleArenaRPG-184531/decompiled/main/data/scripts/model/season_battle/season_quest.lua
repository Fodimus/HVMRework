local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.quest"
L3_1 = L3_1(L4_1)
L4_1 = L2_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A0_2.def
  L5_2 = L5_2.variants
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.category
    if L9_2 == A1_2 then
      L9_2 = L8_2.level_from
      if L9_2 then
        L9_2 = L8_2.level_from
        if not (A2_2 >= L9_2) then
          goto lbl_30
        end
      end
      L9_2 = L8_2.level_to
      if L9_2 then
        L9_2 = L8_2.level_to
        if not (A2_2 <= L9_2) then
          goto lbl_30
        end
      end
      L10_2 = A0_2
      L9_2 = A0_2.can_achieve
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L3_2 = L8_2
        break
      end
    end
    ::lbl_30::
  end
  if L3_2 then
    L4_2 = L3_2.id
    A0_2.variant = L4_2
    L4_2 = true
    return L4_2
  end
end

L4_1.select_variant = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.variants
  L1_2 = L1_2.by_id
  L2_2 = A0_2.variant
  L1_2 = L1_2[L2_2]
  return L1_2
end

L4_1.get_variant_def = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_variant_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.reward_amount
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = 0
  ::lbl_9::
  return L2_2
end

L4_1.get_reward_amount = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_variant_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.progress_target
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = 100
  ::lbl_9::
  return L2_2
end

L4_1.get_progress_target = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.progress = 0
  L1_2 = L1_1.quest_state
  L1_2 = L1_2.inactive
  A0_2.state = L1_2
end

L4_1.reset = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.by_level
  L3_2 = L3_2[A1_2]
  if L3_2 then
    return A1_2
  end
  L3_2 = nil
  return L3_2
end

L4_1.get_level_name = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.by_level
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.season_battle
    L4_2 = L3_2
    L3_2 = L3_2.has_battle_pass
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = true
  return L3_2
end

L4_1.is_unlocked = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_type
  if L2_2 == "event_improve_skill" then
    L2_2 = A1_2.progress_target
    if not L2_2 then
      L2_2 = 0
    end
    L3_2 = pairs
    L4_2 = A0_2.root
    L4_2 = L4_2.heroes
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L7_2
      L8_2 = L7_2.is_unlocked
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.count_skills_can_be_improved
        L8_2 = L8_2(L9_2)
        L2_2 = L2_2 - L8_2
        if L2_2 <= 0 then
          L9_2 = true
          return L9_2
        end
      end
    end
    L3_2 = false
    return L3_2
  else
    L2_2 = A0_2.def
    L2_2 = L2_2.progress_type
    if L2_2 == "event_enchant_equipment" then
      L2_2 = A1_2.progress_target
      L4_2 = A0_2
      L3_2 = A0_2.get_progress
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 - L3_2
      L3_2 = pairs
      L4_2 = A0_2.root
      L4_2 = L4_2.heroes
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.is_unlocked
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.count_equipment_can_be_enchant
          L8_2 = L8_2(L9_2)
          L2_2 = L2_2 - L8_2
          if L2_2 <= 0 then
            L9_2 = true
            return L9_2
          end
        end
      end
      L3_2 = false
      return L3_2
    end
  end
  L2_2 = true
  return L2_2
end

L4_1.can_achieve = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_type
  if L2_2 ~= "event_improve_skill" then
    L2_2 = A0_2.def
    L2_2 = L2_2.progress_type
    if L2_2 ~= "event_enchant_equipment" then
      goto lbl_45
    end
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = ipairs
  L4_2 = A0_2.def
  L4_2 = L4_2.variants
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.category
    if L8_2 == A1_2 then
      L8_2 = L7_2.level_from
      if L8_2 then
        L8_2 = L7_2.level_from
        if not (L2_2 >= L8_2) then
          goto lbl_41
        end
      end
      L8_2 = L7_2.level_to
      if L8_2 then
        L8_2 = L7_2.level_to
        if not (L2_2 <= L8_2) then
          goto lbl_41
        end
      end
      L9_2 = A0_2
      L8_2 = A0_2.can_achieve
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
    ::lbl_41::
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_45::
  L2_2 = true
  return L2_2
end

L4_1.check_achieve = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_variant_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.category
    L2_2 = L2_2 == "video"
  end
  return L2_2
end

L4_1.is_video_quest = L5_1
return L4_1
