local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L3_1 = "skin_enemy"

function L4_1(A0_2, A1_2)
  A0_2.stage = 0
  A0_2.progress = 0
end

L2_1._init = L4_1

function L4_1(A0_2)
  local L1_2
  A0_2.stage = 0
  A0_2.progress = 0
  A0_2._enemy_hp = nil
end

L2_1.reset = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L2_2.stage = 0
  L2_2.completed = false
  L3_2 = {}
  L2_2.rooms = L3_2
  A0_2.tower_id = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.completed_rooms
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = 0
  L7_2 = A0_2
  L6_2 = A0_2.stage_def
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = nil
    return L7_2
  end
  L7_2 = A0_2._enemy_hp
  if not L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.calculate_enemy_hp
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2.hero_attack_step = L4_2
  L8_2 = A0_2
  L7_2 = A0_2.hero_attack_data
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L2_2.hero_attack_value = L7_2
  L7_2 = L6_2.rooms
  L7_2 = #L7_2
  L2_2.rooms_count = L7_2
  L7_2 = ipairs
  L8_2 = L6_2.rooms
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.id
    L12_2 = L3_2[L12_2]
    if not L12_2 then
      L12_2 = L2_2.rooms
      L13_2 = L11_2.id
      L15_2 = A0_2
      L14_2 = A0_2.room_enemies
      L16_2 = L11_2
      L17_2 = L4_2
      L18_2 = L11_2.id
      L19_2 = L2_2.rooms_count
      L18_2 = L18_2 == L19_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      L12_2[L13_2] = L14_2
    end
  end
  L7_2 = L2_2.rooms
  L8_2 = L2_2.rooms_count
  L7_2 = L7_2[L8_2]
  if L7_2 then
    L8_2 = L7_2[1]
    L9_2 = L6_2.boss_scale
    L8_2.scale = L9_2
  end
  return L2_2
end

L2_1.get_battle_data = L4_1

function L4_1(A0_2)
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

L2_1.completed_rooms = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.culc_hero_attack_data
  L4_2 = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.completed_rooms
  L5_2, L6_2 = L5_2(L6_2)
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L2_1.hero_attack_data = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.start_attack_value
  L4_2 = pairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.room_enemies
    L11_2 = A1_2.rooms
    L11_2 = L11_2[L7_2]
    L12_2 = L8_2
    L13_2 = A1_2.rooms
    L13_2 = #L13_2
    L13_2 = L7_2 == L13_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L3_2 = L3_2 + L10_2
  end
  return L3_2
end

L2_1.culc_hero_attack_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    A1_2 = A0_2.stage
  end
  L2_2 = L1_1.isometric_tutorial_tower_battle
  L2_2 = L2_2.by_tower_id
  L3_2 = A0_2.tower_id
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

L2_1.stage_def = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2._enemy_hp
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = {}
  L6_2 = 0
  L7_2 = 1
  L8_2 = A2_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L4_2[L10_2]
    if L11_2 and 0 < L11_2 then
      L12_2 = {}
      L12_2.hp = L11_2
      L13_2 = L3_1
      L14_2 = L10_2
      L13_2 = L13_2 .. L14_2
      L13_2 = A1_2[L13_2]
      L12_2.visual = L13_2
      L12_2.step = L10_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L6_2 = L6_2 + L11_2
    end
  end
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L2_1.room_enemies = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L9_2 = L3_2.rooms
  L9_2 = #L9_2
  L9_2 = A1_2 == L9_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L7_2 = L4_2 >= L6_2
  return L7_2
end

L2_1.is_successful_attack_by_step = L4_1

function L4_1(A0_2, A1_2)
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

L2_1.is_successful_attack = L4_1

function L4_1(A0_2, A1_2)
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

L2_1.attack_room = L4_1

function L4_1(A0_2, A1_2)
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

L2_1.lose_room = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
    L15_2 = A1_2.rooms
    L15_2 = #L15_2
    L15_2 = L10_2 == L15_2
    L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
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

L2_1.find_win_path = L4_1

function L4_1(A0_2, A1_2)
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

L2_1.complete_room = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.completed_rooms
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[A1_2]
  L3_2 = L3_2 ~= nil
  return L3_2
end

L2_1.room_completed = L4_1

function L4_1(A0_2, A1_2)
  A0_2.progress = 0
end

L2_1.on_tower_battle_start = L4_1
L4_1 = {}
L5_1 = {}
L6_1 = 1
L7_1 = 0
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1[1] = L5_1
L5_1 = {}
L6_1 = 0.8
L7_1 = 0.2
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1[2] = L5_1
L5_1 = {}
L6_1 = 0.8
L7_1 = 0.2
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1[3] = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L3_2 = A1_2.rooms
  L3_2 = #L3_2
  L4_2 = A0_2.start_attack_value
  L5_2 = 0
  L6_2 = L4_2 - 5
  if L6_2 <= 0 then
    L6_2 = 1
  end
  L7_2 = 1
  L8_2 = L3_2 - 1
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = {}
    L2_2[L10_2] = L11_2
    L11_2 = L4_1[L10_2]
    L12_2 = 1
    L13_2 = 2
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = L11_2[L15_2]
      if not L16_2 then
        L16_2 = 0
      end
      L17_2 = math
      L17_2 = L17_2.floor
      L18_2 = L6_2 * L16_2
      L17_2 = L17_2(L18_2)
      L18_2 = L2_2[L10_2]
      L18_2[L15_2] = L17_2
      L5_2 = L5_2 + L17_2
    end
    L12_2 = L5_2 + L4_2
    L6_2 = L12_2 - 5
  end
  L7_2 = {}
  L8_2 = L6_2
  L7_2[1] = L8_2
  L2_2[L3_2] = L7_2
  A0_2._enemy_hp = L2_2
end

L2_1.calculate_enemy_hp = L5_1
return L2_1
