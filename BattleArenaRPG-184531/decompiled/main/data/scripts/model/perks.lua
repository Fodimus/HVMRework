local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L0_1.perks
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.hidden
    if not L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.available_for_season
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2.name
        L9_2 = A0_2[L9_2]
        L7_2(L8_2, L9_2)
      end
    end
  end
  return L1_2
end

L2_1.get_visible_perks = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.current_week
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.season
  L3_2 = L3_2.rewards
  L3_2 = L3_2.by_id
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.reward_type
    L10_2 = L1_1.extra_reward_type
    L10_2 = L10_2.perk
    if L9_2 == L10_2 then
      L9_2 = L8_2.reward_id
      L10_2 = A1_2.id
      if L9_2 == L10_2 then
        L9_2 = true
        return L9_2
      end
    end
  end
  L4_2 = false
  return L4_2
end

L2_1.available_for_season = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L2_1.get = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.add
  L2_2(L3_2)
end

L2_1.add = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = L0_1.perks
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.name
    L6_2 = A0_2[L6_2]
    L7_2 = L6_2
    L6_2 = L6_2.reset
    L6_2(L7_2)
  end
  L1_2 = A0_2.root
  L1_2 = L1_2.special_stages
  L2_2 = L1_2
  L1_2 = L1_2.reset_perks
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L2_2 = L1_2
  L1_2 = L1_2.reset_perk
  L1_2(L2_2)
end

L2_1.reset = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2[A1_2]
  L5_2 = L4_2
  L4_2 = L4_2.apply
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

L2_1.apply = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = assert
  L3_2 = L0_1.perks
  L3_2 = L3_2.by_name
  L3_2 = L3_2[A1_2]
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.levels
  L3_2 = #L3_2
  return L3_2
end

L2_1.get_max_level = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = L0_1.perks
  L2_2 = L2_2.by_name
  L2_2 = L2_2[A1_2]
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L2_1.exist = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.perks
  L3_2 = L3_2.by_name
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L4_2 = error
    L5_2 = "unknown perk "
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
  L4_2 = A0_2[A1_2]
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = L4_2.level
  end
  if L5_2 ~= 0 then
    L6_2 = L3_2.levels
    L6_2 = L6_2[L5_2]
    if L6_2 then
      goto lbl_31
    end
  end
  L6_2 = L3_2.action
  if L6_2 == "multiply" then
    L6_2 = 100
    if L6_2 then
      goto lbl_30
    end
  end
  L6_2 = 0
  ::lbl_30::
  do return L6_2 end
  ::lbl_31::
  L6_2 = L3_2.levels
  L6_2 = L6_2[L5_2]
  L6_2 = L6_2.modifier
  return L6_2
end

L2_1.get_modifier = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.current_week
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.season
  L3_2 = L3_2.rewards
  L3_2 = L3_2.by_id_sorted
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.reward_type
    L10_2 = L1_1.extra_reward_type
    L10_2 = L10_2.perk
    if L9_2 == L10_2 then
      L9_2 = L8_2.reward_id
      L10_2 = A1_2.id
      if L9_2 == L10_2 then
        L9_2 = L8_2.level_name
        return L9_2
      end
    end
  end
  L4_2 = "golden"
  return L4_2
end

L2_1.get_request_pass = L3_1
return L2_1
