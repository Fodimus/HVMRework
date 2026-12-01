local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.minigame_towers
  L2_2 = L2_2.by_field_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2[1]
  return L3_2
end

L2_1.get_tower_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_tower_def
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "[minigame_towers] wrong field_id "
    L5_2 = A1_2
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
    return
  end
  L3_2 = L2_2.id
  L3_2 = A0_2[L3_2]
  L4_2 = L3_2
  L3_2 = L3_2.get_common_data
  return L3_2(L4_2)
end

L2_1.get_tower_data = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2[A1_2]
  L4_2 = L3_2
  L3_2 = L3_2.get_battle_data
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L2_1.get_battle_data = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L1_1.minigame_towers_map
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_tower_def
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.id
    L9_2 = A0_2[L9_2]
    L10_2 = L9_2
    L9_2 = L9_2.get_common_data
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2.stage
    L11_2 = L9_2.total_stages
    if L10_2 < L11_2 then
      if L2_2 then
        L10_2 = L2_2.id
        L1_2[L10_2] = L2_2
      end
      L10_2 = L7_2.id
      L1_2[L10_2] = L7_2
      break
    end
    L2_2 = L7_2
  end
  return L1_2
end

L2_1.active_buildings = L3_1
return L2_1
