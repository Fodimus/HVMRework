local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "isometric_battle.tutorial.minigame_tower_unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.minigame_tower.minigame_tower"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)
L6_1 = 0.6

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L8_2 = L2_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.heroes
  L8_2 = L8_2[A1_2]
  L9_2 = L8_2
  L8_2 = L8_2.dump
  L8_2 = L8_2(L9_2)
  L9_2 = L3_1
  L10_2 = L8_2
  L11_2 = {}
  L11_2.hp = A2_2
  L11_2.is_boss = A7_2
  L12_2 = A3_2 or L12_2
  if not A3_2 then
    L12_2 = L6_1
  end
  L11_2.scale = L12_2
  L11_2.pos = A5_2
  L11_2.is_player = false
  L11_2.with_plus = false
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.put_to_scene
  L12_2 = {}
  L12_2.root = A4_2
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.start_animation
  L12_2 = "Idle"
  L13_2 = true
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2
  L10_2 = L9_2.set_dir
  L12_2 = -1
  L10_2(L11_2, L12_2)
  return L9_2
end

L5_1.load_hero = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.get_rooms_data
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2[1]
    if L2_2 then
      L2_2 = #L1_2
      return L2_2
    end
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.get_chest_room
  L3_2 = A0_2
  return L2_2(L3_2)
end

L5_1.get_chest_room = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.get_rooms_data
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2[1]
    if L2_2 then
      L2_2 = #L1_2
      if L2_2 == 4 then
        L3_2 = {}
        L4_2 = 1
        L5_2 = 2
        L6_2 = 1
        L7_2 = 3
        L3_2[1] = L4_2
        L3_2[2] = L5_2
        L3_2[3] = L6_2
        L3_2[4] = L7_2
        return L3_2
      elseif L2_2 == 3 then
        L3_2 = {}
        L4_2 = 1
        L5_2 = 2
        L6_2 = 3
        L3_2[1] = L4_2
        L3_2[2] = L5_2
        L3_2[3] = L6_2
        return L3_2
      end
    end
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.get_room_visuals
  L3_2 = A0_2
  return L2_2(L3_2)
end

L5_1.get_room_visuals = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = 3.5
  return L1_2
end

L5_1.get_stages_visible = L7_1
return L5_1
