local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.unit_utils"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_data
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = 0
    L7_2 = pairs
    L8_2 = A0_2.root
    L8_2 = L8_2.heroes
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.is_unlocked
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = L11_2.rank
        if L5_2 <= L12_2 then
          L6_2 = L6_2 + 1
        end
      end
    end
    return L6_2
  end
  L1_2 = 0
  return L1_2
end

L3_1.progress_multi_hero_rank = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2.root
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_unlocked
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.get_equip_count
      L7_2 = L7_2(L8_2)
      if L1_2 < L7_2 then
        L1_2 = L7_2
      end
    end
  end
  return L1_2
end

L3_1.progress_max_hero_equip = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_data
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L6_2 = L6_2.stages
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.stars
    if 0 < L6_2 then
      L7_2 = A0_2.def
      L7_2 = L7_2.progress_target
      return L7_2
    end
  end
  L1_2 = 0
  return L1_2
end

L3_1.progress_complete_stage = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  return L1_2
end

L3_1.progress_team_level = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.progress_data
  if L1_2 then
    L1_2 = A0_2.def
    L1_2 = L1_2.progress_data
    L1_2 = L1_2[1]
  end
  if L1_2 then
    L2_2 = L0_1.units
    L2_2 = L2_2.by_id
    L2_2 = L2_2[L1_2]
    if L2_2 then
      L2_2 = A0_2.root
      L2_2 = L2_2.heroes
      L2_2 = L2_2[L1_2]
      L3_2 = L2_2
      L2_2 = L2_2.is_unlocked
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = 1
        return L2_2
      end
    end
  end
  L2_2 = 0
  return L2_2
end

L3_1.progress_unlock_hero = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.stats
  L1_2 = L1_2.friends_vk
  return L1_2
end

L3_1.progress_social_friends_vk = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L1_2 = L1_2.league
  return L1_2
end

L3_1.progress_pvp_arena_league_change = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.stats
  L1_2 = L1_2.guild_join_time
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.guild_left_at
  if L1_2 > L2_2 then
    L1_2 = A0_2.def
    L1_2 = L1_2.progress_target
    if L1_2 then
      goto lbl_16
    end
  end
  L1_2 = 0
  ::lbl_16::
  return L1_2
end

L3_1.progress_squad_invite_accepted = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L3_2 = L2_2.unlock
  if L3_2 then
    L3_2 = L2_2.unlock
    if L3_2 ~= "" then
      L3_2 = A0_2.root
      L3_2 = L3_2.user
      L4_2 = L3_2
      L3_2 = L3_2.check_area_unlock
      L5_2 = L2_2.unlock
      L3_2, L4_2 = L3_2(L4_2, L5_2)
      if not L3_2 and L4_2 == "playerlevel" and A1_2 then
        L5_2 = true
        return L5_2
      end
      L5_2 = L3_2
      L6_2 = L4_2
      return L5_2, L6_2
    end
  end
  L3_2 = true
  return L3_2
end

L3_1.check_unlock = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L1_1.quest_state
  L2_2 = L2_2.complete
  L1_2 = L1_2 == L2_2
  return L1_2
end

L3_1.is_complete = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L1_1.quest_state
  L2_2 = L2_2.active
  L1_2 = L1_2 == L2_2
  return L1_2
end

L3_1.is_active = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = "progress_"
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_type
  L1_2 = L1_2 .. L2_2
  L2_2 = L3_1[L1_2]
  if L2_2 then
    L2_2 = L3_1[L1_2]
    L3_2 = A0_2
    return L2_2(L3_2)
  else
  end
  L2_2 = A0_2.progress
  return L2_2
end

L3_1.get_progress = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.def
  L2_2 = L1_1.quest_state
  L2_2 = L2_2.active
  A0_2.state = L2_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "quest"
  L4_2 = L1_2.id
  L5_2 = "->active"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L1_2.progress_type
  if L2_2 == "login" then
    L2_2 = L1_2.progress_target
    A0_2.progress = L2_2
  else
    A0_2.progress = 0
  end
end

L3_1.start = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.progress_target
  return L1_2
end

L3_1.get_progress_target = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  return L2_2
end

L3_1.get_state = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L3_1.can_achieve = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L0_1.get_level_rewards
  L5_2 = A0_2.def
  L5_2 = L5_2.rewards
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L3_1.get_rewards = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L3_1.have_modificator = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = A0_2.progress
  L3_2 = L3_2 + A1_2
  L5_2 = A0_2
  L4_2 = A0_2.get_progress_target
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.progress = L2_2
end

L3_1.add_progress = L4_1
return L3_1
