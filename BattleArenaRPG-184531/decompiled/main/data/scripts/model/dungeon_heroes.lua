local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear_units
  L1_2(L2_2)
end

L1_1.reset = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
end

L1_1.clear_units = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.restart
    L6_2(L7_2)
  end
end

L1_1.restart = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L1_2 = L1_2.heroes
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_unlocked
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = L6_2.level
      L8_2 = L0_1.dungeon_settings
      L8_2 = L8_2.min_hero_level
      if L7_2 >= L8_2 then
        L7_2 = L6_2.id
        L7_2 = A0_2[L7_2]
        L8_2 = L7_2
        L7_2 = L7_2.dump
        L7_2 = L7_2(L8_2)
        L8_2 = L7_2.is_dead
        if not L8_2 then
          L8_2 = false
          return L8_2
        end
      end
    end
  end
  L2_2 = true
  return L2_2
end

L1_1.all_died = L2_1
return L1_1
