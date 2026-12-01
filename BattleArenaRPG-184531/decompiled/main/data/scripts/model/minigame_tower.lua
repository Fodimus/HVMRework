local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.chest_drop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = "health_enemy"
L5_1 = "skin_enemy"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.minigame_towers_stages
  L1_2 = L1_2.by_tower_id
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = #L1_2
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = 0
  ::lbl_12::
  return L2_2
end

L3_1.total_stages = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.minigame_towers_stages
  L1_2 = L1_2.by_tower_id
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = A0_2.stage
    L2_2 = L2_2 + 1
    L2_2 = L1_2[L2_2]
    L2_2 = not L2_2
  end
  return L2_2
end

L3_1.is_completed = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    A1_2 = A0_2.stage
  end
  L2_2 = L2_1.minigame_towers_stages
  L2_2 = L2_2.by_tower_id
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = A1_2 + 1
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.stage
    if L9_2 == L3_2 then
      return L8_2
    end
  end
end

L3_1.stage_def = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.hero_start_atk
  L4_2 = pairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.rooms
    L9_2 = L9_2[L7_2]
    L10_2 = 1
    L11_2 = L8_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = L4_1
      L15_2 = L13_2
      L14_2 = L14_2 .. L15_2
      L14_2 = L9_2[L14_2]
      if L14_2 then
        L3_2 = L3_2 + L14_2
      end
    end
  end
  return L3_2
end

L3_1.culc_hero_attack_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = A0_2.progress
  if L3_2 ~= 0 then
    L3_2 = A0_2.progress
    L4_2 = L3_2
    L3_2 = L3_2.gmatch
    L5_2 = "(%d+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = tonumber
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L1_2[L7_2] = L2_2
      L2_2 = L2_2 + 1
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L3_1.completed_rooms = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.culc_hero_attack_data
  L4_2 = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.completed_rooms
  L5_2, L6_2 = L5_2(L6_2)
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L3_1.hero_attack_data = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = {}
  L4_2.hp = 0
  L5_2 = 1
  L6_2 = A2_2 - 1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L4_1
    L10_2 = L8_2
    L9_2 = L9_2 .. L10_2
    L9_2 = A1_2[L9_2]
    if L9_2 then
      L10_2 = L4_2.hp
      L10_2 = L10_2 + L9_2
      L4_2.hp = L10_2
      L10_2 = L5_1
      L11_2 = L8_2
      L10_2 = L10_2 .. L11_2
      L10_2 = A1_2[L10_2]
      L4_2.visual = L10_2
      L4_2.step = L8_2
    end
  end
  L5_2 = L4_2.hp
  if 0 < L5_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L3_2
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = {}
  L6_2 = L4_1
  L7_2 = A2_2
  L6_2 = L6_2 .. L7_2
  L6_2 = A1_2[L6_2]
  if not L6_2 then
    L6_2 = 0
  end
  L5_2.hp = L6_2
  L6_2 = L5_1
  L7_2 = A2_2
  L6_2 = L6_2 .. L7_2
  L6_2 = A1_2[L6_2]
  L5_2.visual = L6_2
  L5_2.step = A2_2
  L6_2 = L5_2.hp
  if 0 < L6_2 then
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L3_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = L3_2
  L7_2 = L4_2.hp
  L8_2 = L5_2.hp
  L7_2 = L7_2 + L8_2
  return L6_2, L7_2
end

L3_1.room_enemies = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.def
  L1_2.def = L2_2
  L2_2 = A0_2.stage
  L1_2.stage = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.total_stages
  L2_2 = L2_2(L3_2)
  L1_2.total_stages = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.is_completed
  L2_2 = L2_2(L3_2)
  L1_2.completed = L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.stars_count
  L1_2.need_stars = L2_2
  return L1_2
end

L3_1.get_common_data = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.get_common_data
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L2_2.rooms = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.completed_rooms
  L3_2, L4_2 = L3_2(L4_2)
  L6_2 = A0_2
  L5_2 = A0_2.stage_def
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = nil
    return L6_2
  end
  L2_2.hero_attack_step = L4_2
  L7_2 = A0_2
  L6_2 = A0_2.hero_attack_data
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.hero_attack_value = L6_2
  L6_2 = L5_2.rooms
  L6_2 = #L6_2
  L2_2.rooms_count = L6_2
  L6_2 = ipairs
  L7_2 = L5_2.rooms
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    L11_2 = L3_2[L11_2]
    if not L11_2 then
      L11_2 = L2_2.rooms
      L12_2 = L10_2.id
      L14_2 = A0_2
      L13_2 = A0_2.room_enemies
      L15_2 = L10_2
      L16_2 = L4_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L11_2[L12_2] = L13_2
    end
  end
  L6_2 = L2_2.rooms
  L7_2 = L2_2.rooms_count
  L6_2 = L6_2[L7_2]
  if L6_2 then
    L7_2 = L6_2[1]
    L8_2 = L5_2.boss_scale
    L7_2.scale = L8_2
  end
  return L2_2
end

L3_1.get_battle_data = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = string
  L2_2 = L2_2.format
  L3_2 = "%d;"
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.progress
  if L3_2 == 0 then
    A0_2.progress = L2_2
  else
    L3_2 = A0_2.progress
    L4_2 = L2_2
    L3_2 = L3_2 .. L4_2
    A0_2.progress = L3_2
  end
end

L3_1.complete_room = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L6_2 = A0_2
  L5_2 = A0_2.culc_hero_attack_data
  L7_2 = A1_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = A2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.room_enemies
    L13_2 = A1_2.rooms
    L13_2 = L13_2[L10_2]
    L14_2 = A4_2
    L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
    if L5_2 >= L12_2 then
      L13_2 = L0_1.copy
      L14_2 = A2_2
      L13_2 = L13_2(L14_2)
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L13_2
      L16_2 = L9_2
      L14_2(L15_2, L16_2)
      L14_2 = next
      L15_2 = L13_2
      L14_2 = L14_2(L15_2)
      if not L14_2 then
        L14_2 = true
        return L14_2
      end
      L14_2 = L0_1.copy
      L15_2 = A3_2
      L14_2 = L14_2(L15_2)
      L14_2[L10_2] = A4_2
      L16_2 = A0_2
      L15_2 = A0_2.find_win_path
      L17_2 = A1_2
      L18_2 = L13_2
      L19_2 = L14_2
      L20_2 = A4_2 + 1
      return L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
    end
  end
  L6_2 = false
  return L6_2
end

L3_1.find_win_path = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.stage_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.completed_rooms
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L2_2.rooms
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    L11_2 = L3_2[L11_2]
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2
      L13_2 = L10_2.id
      L11_2(L12_2, L13_2)
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.find_win_path
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L3_2
  L11_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if L6_2 then
    return
  end
  A0_2.progress = 0
end

L3_1.lose_room = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.stage_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.hero_attack_data
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.room_enemies
  L7_2 = L3_2.rooms
  L7_2 = L7_2[A1_2]
  L8_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L4_2 >= L6_2
  return L7_2
end

L3_1.is_successful_attack_by_step = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.completed_rooms
  L2_2, L3_2 = L2_2(L3_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_successful_attack_by_step
  L6_2 = A1_2
  L7_2 = L3_2
  return L4_2(L5_2, L6_2, L7_2)
end

L3_1.is_successful_attack = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.completed_rooms
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[A1_2]
  L3_2 = L3_2 ~= nil
  return L3_2
end

L3_1.room_completed = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.completed_rooms
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L2_2[A1_2]
  if L4_2 then
    L4_2 = false
    L5_2 = "Room already completed"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.stage_def
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.rooms
  L5_2 = L5_2[A1_2]
  if not L5_2 then
    L5_2 = false
    L6_2 = "No room "
    L7_2 = A1_2
    L6_2 = L6_2 .. L7_2
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_successful_attack_by_step
  L7_2 = A1_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.complete_room
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    L5_2 = true
    return L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.lose_room
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = false
  return L5_2
end

L3_1.attack_room = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.stage_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.completed_rooms
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = L3_2.rooms
  L6_2 = L6_2[L5_2]
  if L6_2 then
    L6_2 = nil
    L7_2 = "Wrong completed rooms count "
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    return L6_2, L7_2
  end
  A0_2.progress = 0
  L6_2 = A0_2.stage
  L6_2 = L6_2 + 1
  A0_2.stage = L6_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L8_2 = L2_1.pvp_arena_leagues
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L6_2]
  if L8_2 then
    L9_2 = L8_2.chest_level
    L7_2 = L9_2 or L7_2
    if not L9_2 then
    end
  end
  L9_2 = L3_2.chest_type
  if L9_2 == "" then
    L9_2 = "money_gold_shop"
  end
  L10_2 = L1_1.generate
  L11_2 = A1_2
  L12_2 = {}
  L12_2.type = L9_2
  L12_2.level = L7_2
  L12_2.mechanics = "minigame_tower"
  L13_2 = A2_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  return L10_2
end

L3_1.give_stage_reward = L6_1
return L3_1
