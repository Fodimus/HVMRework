local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L4_1 = {}

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1[A0_2]
  if L1_2 then
    L1_2 = L3_1[A0_2]
    return L1_2
  end
  L1_2 = 1
  L2_2 = L0_1.team_levels
  L2_2 = L2_2.data
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L0_1.team_levels
    L5_2 = L5_2.data
    L5_2 = L5_2[L4_2]
    L6_2 = L5_2.unlocks
    if L6_2 ~= nil then
      L6_2 = 1
      L7_2 = L5_2.unlocks
      L7_2 = #L7_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = L5_2.unlocks
        L10_2 = L10_2[L9_2]
        if L10_2 == A0_2 then
          L11_2 = L5_2.level
          L3_1[A0_2] = L11_2
          L11_2 = L5_2.level
          return L11_2
        end
      end
    end
  end
  L3_1[A0_2] = 0
  L1_2 = 0
  return L1_2
end

L2_1.get_area_unlock_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = type
  L2_2 = L4_1[A0_2]
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = L4_1[A0_2]
    return L1_2
  end
  L1_2 = ipairs
  L2_2 = L0_1.chapters
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.unlocks
    if L6_2 ~= nil then
      L6_2 = ipairs
      L7_2 = L5_2.unlocks
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        if L10_2 == A0_2 then
          L11_2 = L5_2.id
          L4_1[A0_2] = L11_2
          L11_2 = L5_2.id
          return L11_2
        end
      end
    end
  end
  L4_1[A0_2] = false
  L1_2 = false
  return L1_2
end

L6_1 = {}
L6_1.midas = "playerlevel"
L6_1.chests = "playerlevel"
L6_1.market = "playerlevel"
L6_1.trade_ship = "playerlevel"
L6_1.pirate_ship = "playerlevel"
L6_1.pvp = "playerlevel"
L6_1.island_items = "playerlevel"
L6_1.enhance = "playerlevel"
L6_1.island_resources = "playerlevel"
L6_1.island_guardian = "playerlevel"
L6_1.spaceport = "playerlevel"
L6_1.guild = "playerlevel"
L6_1.challenge = "playerlevel"
L6_1.relic = "playerlevel"
L6_1.islands = "playerlevel"
L6_1.tower = "not_ready"
L6_1.bosses_portal = "not_ready"
L6_1.tournament = "playerlevel"
L6_1.never = "not_ready"
L6_1.social_vk = "social"
L6_1.social_fb = "social"
L6_1.social_mailru = "social"
L6_1.dungeon = "playerlevel"
L6_1.assignments = "playerlevel_pet"
L6_1.titans = "playerlevel"

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L6_1[A1_2]
  if not L2_2 then
    L2_2 = "playerlevel"
  end
  if L2_2 == "playerlevel" then
    L3_2 = L2_1.get_area_unlock_level
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.team
    L4_2 = L4_2.level
    if 0 < L3_2 and L3_2 <= L4_2 then
      L5_2 = true
      L6_2 = L2_2
      L7_2 = L3_2
      return L5_2, L6_2, L7_2
    else
      L5_2 = false
      L6_2 = L2_2
      L7_2 = L3_2
      return L5_2, L6_2, L7_2
    end
  elseif L2_2 == "campaignchapter" then
    L3_2 = L5_1
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = false
      L5_2 = L2_2
      return L4_2, L5_2
    end
    L5_2 = A0_2
    L4_2 = A0_2.check_chapter_available
    L6_2 = L3_2
    L7_2 = 1
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = true
      L5_2 = L2_2
      L6_2 = L3_2
      return L4_2, L5_2, L6_2
    end
    L4_2 = false
    L5_2 = L2_2
    L6_2 = L3_2
    return L4_2, L5_2, L6_2
  elseif L2_2 == "not_ready" then
    L3_2 = false
    L4_2 = L2_2
    return L3_2, L4_2
  elseif L2_2 == "campaignstage" then
    L3_2 = L0_1.settings
    L4_2 = "unlock_"
    L5_2 = A1_2
    L6_2 = "_stage_id"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L4_2 = false
      L5_2 = "not_ready"
      return L4_2, L5_2
    end
    L4_2 = A0_2.root
    L4_2 = L4_2.stages
    L4_2 = L4_2[L3_2]
    L5_2 = L4_2.stars
    L6_2 = L4_2.def
    L6_2 = L6_2.required_stars
    if not L6_2 then
      L6_2 = 1
    end
    if L5_2 >= L6_2 then
      L5_2 = true
      L6_2 = L2_2
      L7_2 = L3_2
      return L5_2, L6_2, L7_2
    end
    L5_2 = false
    L6_2 = L2_2
    L7_2 = L3_2
    return L5_2, L6_2, L7_2
  elseif L2_2 == "social" then
    L4_2 = A1_2
    L3_2 = A1_2.sub
    L5_2 = 8
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.get_context
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L4_2 = L4_2.get_platform
    L4_2 = L4_2(L5_2)
    if L4_2 == "vk_fx" then
      L4_2 = "vk"
    end
    L5_2 = L4_2 == L3_2
    L6_2 = L2_2
    return L5_2, L6_2
  elseif L2_2 == "playerlevel_pet" then
    L3_2 = L2_1.get_area_unlock_level
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.team
    L4_2 = L4_2.level
    if L3_2 <= L4_2 then
      L5_2 = true
      L6_2 = L2_2
      L7_2 = L3_2
      return L5_2, L6_2, L7_2
    else
      L5_2 = A0_2.root
      L5_2 = L5_2.pets
      L6_2 = L5_2
      L5_2 = L5_2.have_pet
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = true
        L7_2 = L2_2
        L8_2 = L3_2
        return L6_2, L7_2, L8_2
      else
        L6_2 = false
        L7_2 = L2_2
        L8_2 = L3_2
        return L6_2, L7_2, L8_2
      end
    end
  end
  L3_2 = true
  L4_2 = L2_2
  return L3_2, L4_2
end

L2_1.unlock_require = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.unlock_require
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L2_1.check_area_unlock = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L2_2 = L2_2.stages
  L3_2 = nil
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.stages
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    if L9_2 then
      L10_2 = L9_2.level
      if L10_2 == A1_2 then
        if L3_2 then
          L10_2 = tonumber
          L11_2 = L8_2.id
          L10_2 = L10_2(L11_2)
          if not (L3_2 < L10_2) then
            goto lbl_28
          end
        end
        L10_2 = L8_2.stars
        if 0 < L10_2 then
          L3_2 = L8_2.id
        end
      end
    end
    ::lbl_28::
  end
  L4_2 = L3_2 or L4_2
  if not L3_2 then
    L4_2 = 0
  end
  return L4_2
end

L2_1.get_stage_progress = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L0_1.chapters
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L0_1.chapters
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.id
    L8_2 = A0_2
    L7_2 = A0_2.check_chapter_available
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      return L6_2
    end
  end
end

L2_1.get_max_chapter = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_stage_progress
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = pairs
  L4_2 = L0_1.stages
  L4_2 = L4_2.by_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.required_stage
    if L8_2 == L2_2 then
      return L7_2
    end
  end
  L3_2 = nil
  return L3_2
end

L2_1.get_next_stage = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.team
  L3_2 = L3_2.level
  L4_2 = L0_1.chapters
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L5_2 = false
    L6_2 = 99999
    return L5_2, L6_2
  end
  L5_2 = L4_2.levels
  L5_2 = L5_2[A2_2]
  if not L5_2 then
    L6_2 = false
    L7_2 = 99999
    return L6_2, L7_2
  end
  L6_2 = L5_2.unlock_level
  if L3_2 < L6_2 then
    L6_2 = false
    L7_2 = L5_2.unlock_level
    return L6_2, L7_2
  else
    L6_2 = true
    L7_2 = L5_2.unlock_level
    return L6_2, L7_2
  end
end

L2_1.check_chapter_unlock = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.check_chapter_unlock
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L5_2 = false
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = L0_1.chapters
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L6_2 = L5_2.levels
  L6_2 = L6_2[A2_2]
  if not L6_2 then
    L7_2 = false
    L8_2 = "undefined"
    return L7_2, L8_2
  end
  L7_2 = L6_2.required_stage
  if not L7_2 or L7_2 == 0 then
    L8_2 = true
    return L8_2
  end
  L8_2 = A0_2.root
  L8_2 = L8_2.stages
  L8_2 = L8_2[L7_2]
  L9_2 = L8_2
  L8_2 = L8_2.is_completed
  L8_2 = L8_2(L9_2)
  L3_2 = L8_2
  L8_2 = L3_2
  L9_2 = "stage"
  return L8_2, L9_2
end

L2_1.check_chapter_available = L7_1
return L2_1
