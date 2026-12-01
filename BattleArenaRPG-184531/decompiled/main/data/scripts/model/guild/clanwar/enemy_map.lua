local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.guild.clanwar.map"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

L3_1.check_ready = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = ipairs
  L4_2 = L1_1.clanwar_map_configs
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_zone
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.clear
    L9_2(L10_2)
    L9_2 = L2_1.clanwar_zone_state
    L9_2 = L9_2.none
    L10_2 = L7_2.boss_max_points
    if L10_2 then
      L10_2 = L7_2.boss_max_points
      if 0 < L10_2 then
        L10_2 = L2_1.clanwar_zone_state
        L9_2 = L10_2.boss
      end
    end
    L11_2 = L8_2
    L10_2 = L8_2.set_state
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.get_max_points
    L10_2 = L10_2(L11_2)
    L8_2.points = L10_2
  end
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_zone
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.copy_defender
    L11_2 = L7_2.defenders
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.set_state
    L11_2 = L2_1.clanwar_zone_state
    L11_2 = L11_2.defended
    L9_2(L10_2, L11_2)
  end
end

L3_1.create_map = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tostring
    L11_2 = L9_2.locked_by
    L10_2 = L10_2(L11_2)
    if L10_2 == A2_2 then
      L9_2.locked_to = 0
      L9_2.locked_by = 0
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_zone
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.lock
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  return L6_2(L7_2, L8_2, L9_2, L10_2)
end

L3_1.lock_zone = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tostring
    L8_2 = L6_2.locked_by
    L7_2 = L7_2(L8_2)
    if L7_2 == A1_2 then
      L6_2.locked_to = 0
      L6_2.locked_by = 0
    end
  end
end

L3_1.unlock_by_user = L4_1
return L3_1
