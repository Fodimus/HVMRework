local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2.active
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.last_activate_at
  L4_2 = A1_2.start_at
  L3_2 = L3_2 >= L4_2
  return L3_2
end

L2_1.is_active = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = L0_1.boss_battles
  L2_2 = L2_2.by_boss_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.level
    return L6_2
  end
end

L2_1.get_min_level = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.boss_settings
  L1_2 = L1_2.max_levels
  L2_2 = A0_2.root
  L2_2 = L2_2.bonus_cards
  L2_2 = L2_2.boss_attempts
  L3_2 = L2_2
  L2_2 = L2_2.apply
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L2_1.max_atempts = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
  L2_2 = A0_2.start_level
  L1_2 = L1_2 - L2_2
  L3_2 = A0_2
  L2_2 = A0_2.max_atempts
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L2_1.is_complete = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.chest
  L1_2 = L1_2 ~= 0
  return L1_2
end

L2_1.has_chest = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_level_def
  L3_2 = A0_2.level
  L3_2 = L3_2 - 1
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.chest
  L3_2 = L1_1.pve_boss_chest
  L3_2 = L3_2.first
  if L2_2 == L3_2 then
    L2_2 = L1_2.first_chest
    return L2_2
  else
    L2_2 = A0_2.chest
    L3_2 = L1_1.pve_boss_chest
    L3_2 = L3_2.other
    if L2_2 == L3_2 then
      L2_2 = L1_2.chest
      return L2_2
    end
  end
end

L2_1.get_ready_chest_def = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.level
  return L1_2
end

L2_1.get_level = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.progress
  return L1_2
end

L2_1.get_progress = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
  L2_2 = A0_2.start_level
  L1_2 = L1_2 - L2_2
  L1_2 = L1_2 + 1
  L3_2 = A0_2
  L2_2 = A0_2.max_atempts
  L2_2, L3_2 = L2_2(L3_2)
  return L1_2, L2_2, L3_2
end

L2_1.get_level_progress = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = L0_1.boss_battles
  L3_2 = L3_2.by_boss_id
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level
    if L7_2 == A1_2 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L2_1.get_level_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.is_hero_disabled
  L4_2 = A1_2.def
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = not L2_2
  return L2_2
end

L2_1.is_hero_available = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.progress = 0
  A0_2.last_activate_at = A1_2
  L2_2 = A0_2.level
  if L2_2 == 0 then
    L2_2 = math
    L2_2 = L2_2.max
    L4_2 = A0_2
    L3_2 = A0_2.get_min_level
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.root
    L4_2 = L4_2.user
    L4_2 = L4_2.team
    L4_2 = L4_2.level
    L5_2 = L0_1.boss_settings
    L5_2 = L5_2.open_level_sub
    L4_2 = L4_2 - L5_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.level = L2_2
    L2_2 = A0_2.level
    L2_2 = L2_2 - 1
    A0_2.completed_level = L2_2
  else
    L2_2 = math
    L2_2 = L2_2.max
    L4_2 = A0_2
    L3_2 = A0_2.get_min_level
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.completed_level
    L5_2 = L0_1.boss_settings
    L5_2 = L5_2.start_level_sub
    L4_2 = L4_2 - L5_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.level = L2_2
  end
  L2_2 = L0_1.boss_battles
  L2_2 = L2_2.by_boss_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = A0_2.level
  L5_2 = #L2_2
  L5_2 = L2_2[L5_2]
  L5_2 = L5_2.level
  L7_2 = A0_2
  L6_2 = A0_2.max_atempts
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 + 1
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.level = L3_2
  L3_2 = A0_2.level
  A0_2.start_level = L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.stages
  L4_2 = L3_2
  L3_2 = L3_2.get_current_chapter
  L3_2 = L3_2(L4_2)
  A0_2.chapter = L3_2
end

L2_1.start = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_level_def
  L3_2 = A0_2.level
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.level
  L3_2 = A0_2.completed_level
  if L2_2 > L3_2 then
    L2_2 = L1_2.first_chest
    return L2_2
  end
  L2_2 = L1_2.chest
  return L2_2
end

L2_1.get_win_chest_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league_level
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_ready_chest_def
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.type
  L4_2.type = L5_2
  L4_2.league = L2_2
  L4_2.level = L3_2
  L4_2.mechanics = "pve_boss"
  return L4_2
end

L2_1.get_open_chest = L3_1
return L2_1
